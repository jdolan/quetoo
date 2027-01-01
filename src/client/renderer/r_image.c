/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
 *
 * See the GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#include "r_local.h"

/**
 * @brief Fixed cubemap mip level count.
 */
#define IMG_CUBEMAP_LEVELS 8

/**
 * @brief Pending screenshot type.
 */
static RenderScreenshotType pendingScreenshot;

/**
 * @brief Initializes image output directories.
 */
void R_InitImages(void) {
  Fs_Mkdir("screenshots");
}

/**
 * @brief Copies interior texels to the cubemap face border.
 */
static void R_FixupCubemapFace(SDL_Surface *side) {

  if (!side || side->w < 2 || side->h < 2) {
    return;
  }

  SDL_LockSurface(side);

  const int32_t bpp = SDL_BYTESPERPIXEL(side->format);
  byte *pixels = side->pixels;
  const int32_t pitch = side->pitch;

  memcpy(pixels, pixels + pitch, side->w * bpp);
  memcpy(pixels + (side->h - 1) * pitch, pixels + (side->h - 2) * pitch, side->w * bpp);

  for (int32_t y = 0; y < side->h; y++) {
    byte *row = pixels + y * pitch;
    memcpy(row, row + bpp, bpp);
    memcpy(row + (side->w - 1) * bpp, row + (side->w - 2) * bpp, bpp);
  }

  SDL_UnlockSurface(side);
}

/**
 * @brief A screenshot on its way to the thread pool: its pixels, and the path it was named for
 * when it was taken.
 */
typedef struct {
  /**
   * @brief The pixels, in BGR24.
   */
  SDL_Surface *surface;

  /**
   * @brief The format: `"tga"`, `"jpg"` or `"png"`.
   */
  const char *format;

  /**
   * @brief The path, with the format's extension.
   */
  char path[MAX_QPATH];
} RenderScreenshot;

/**
 * @brief Encodes and writes the screenshot, and frees it.
 * @return True if it was written.
 */
static bool R_WriteScreenshot(RenderScreenshot *screenshot) {

  char dir[MAX_QPATH];
  Dirname(screenshot->path, dir);
  Fs_Mkdir(dir);

  SDL_Surface *surface = screenshot->surface;

  // Image writers take packed BGR24; SDL surfaces may pad each row.
  const size_t rowBytes = (size_t) surface->w * 3;
  byte *pixels = Mem_Malloc(rowBytes * surface->h);
  for (int32_t y = 0; y < surface->h; y++) {
    memcpy(pixels + y * rowBytes, (byte *) surface->pixels + y * surface->pitch, rowBytes);
  }

  const char *path = screenshot->path;

  bool res;
  if (!Str_Compare(screenshot->format, "tga")) {
    res = Img_WriteTGA(path, pixels, surface->w, surface->h);
  } else if (!Str_Compare(screenshot->format, "jpg")) {
    res = Img_WriteJPG(path, pixels, surface->w, surface->h, 95);
  } else {
    res = Img_WritePNG(path, pixels, surface->w, surface->h);
  }

  if (res) {
    Com_Print("Saved %s\n", path);
  } else {
    Com_Warn("Failed to write %s\n", path);
  }

  Mem_Free(pixels);
  SDL_DestroySurface(surface);
  Mem_Free(screenshot);

  return res;
}

/**
 * @brief `ThreadFunction` which encodes and writes the screenshot in `thread->data`.
 */
static ident R_Screenshot_encode(Thread *thread) {

  assert(thread->data);

  R_WriteScreenshot(thread->data);

  return NULL;
}

/**
 * @brief Downloads a texture into a bottom-up BGR24 surface.
 */
static SDL_Surface *R_ReadTexture(const Texture *texture) {

  if (texture->format != SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM &&
      texture->format != SDL_GPU_TEXTUREFORMAT_B8G8R8A8_UNORM) {
    Com_Warn("Unsupported texture format %d for screenshot\n", texture->format);
    return NULL;
  }

  const int32_t w = texture->size.w, h = texture->size.h;

  SDL_Surface *surface = SDL_CreateSurface(w, h, SDL_PIXELFORMAT_BGR24);
  if (!surface) {
    return NULL;
  }

  $(texture, downloadSurface, surface);

  SDL_FlipSurface(surface, SDL_FLIP_VERTICAL);

  return surface;
}

/**
 * @brief Returns the type of the screenshot pending this frame, if any.
 */
RenderScreenshotType R_PendingScreenshot(void) {
  return pendingScreenshot;
}

/**
 * @brief Captures the resolved color buffer if a screenshot is pending.
 */
void R_Screenshot(void) {

  if (pendingScreenshot == SCREENSHOT_NONE) {
    return;
  }

  const Texture *texture = $(renderContext.device->framebuffer, resolveColorTexture, 0);

  SDL_Surface *surface = texture ? R_ReadTexture(texture) : NULL;
  if (surface) {

    RenderScreenshot *screenshot = Mem_Malloc(sizeof(*screenshot));
    screenshot->surface = surface;

    if (!Str_Compare(r_screenshotFormat->string, "tga")) {
      screenshot->format = "tga";
    } else if (!Str_Compare(r_screenshotFormat->string, "jpg")) {
      screenshot->format = "jpg";
    } else {
      screenshot->format = "png";
    }

    // Named now, and to the millisecond by the wall clock alone, so that a run of screenshots
    // sorts in the order it was taken.
    SDL_Time now = 0;
    SDL_GetCurrentTime(&now);

    SDL_DateTime date = { 0 };
    SDL_TimeToDateTime(now, &date, true);

    Str_Format(screenshot->path, sizeof(screenshot->path),
               "screenshots/%04d-%02d-%02d-%02d-%02d-%02d.%03d.%s",
               date.year, date.month, date.day, date.hour, date.minute, date.second,
               date.nanosecond / 1000000, screenshot->format);

    $(threadPool, detach, R_Screenshot_encode, screenshot);
  }

  pendingScreenshot = SCREENSHOT_NONE;
}

/**
 * @brief Writes the frame last rendered to the path, a `.png` in the write directory, before it returns.
 */
bool R_SaveScreenshot(const char *path) {

  const Texture *texture = $(renderContext.device->framebuffer, resolveColorTexture, 0);

  SDL_Surface *surface = texture ? R_ReadTexture(texture) : NULL;
  if (surface == NULL) {
    return false;
  }

  RenderScreenshot *screenshot = Mem_Malloc(sizeof(*screenshot));
  screenshot->surface = surface;
  screenshot->format = "png";
  Str_Copy(screenshot->path, path, sizeof(screenshot->path));

  return R_WriteScreenshot(screenshot);
}

/**
 * @brief The most rendered frames whose download may be in flight at once.
 */
#define MAX_VIDEO_FRAMES 4

/**
 * @brief A rendered frame whose download may still be in flight.
 */
typedef struct {
  SDL_Surface *surface;
  Fence *fence;
  uint64_t timestamp;
} RenderVideoFrame;

static struct {
  RenderVideoFrameCallback callback;
  RenderVideoFrameFilter filter;
  void *data;
  RenderVideoFrame frames[MAX_VIDEO_FRAMES];
  int32_t numFrames;
} video;

/**
 * @brief Delivers downloaded frames to the video frame callback, in the order they were rendered.
 * @param block True to wait for every frame in flight, false to stop at the first still in flight.
 */
static void R_DeliverVideoFrames(bool block) {

  while (video.numFrames) {
    const RenderVideoFrame frame = video.frames[0];

    bool downloaded = true;
    if (block) {
      downloaded = $(frame.fence, wait);
    } else if (!$(frame.fence, query)) {
      break;
    }

    release(frame.fence);

    video.numFrames--;
    memmove(video.frames, video.frames + 1, video.numFrames * sizeof(RenderVideoFrame));

    if (downloaded && video.callback) {
      video.callback(frame.surface, frame.timestamp, video.data);
    } else {
      SDL_DestroySurface(frame.surface);
    }
  }
}

/**
 * @brief Sets the callback that receives each rendered frame, or `NULL` to stop reading them back.
 * @param filter Decides which frames to read back, or `NULL` to read back every frame.
 * @details Frames still in flight are first delivered to the current callback. The callback is
 * kept across a renderer restart.
 */
void R_SetVideoFrameCallback(RenderVideoFrameCallback callback, RenderVideoFrameFilter filter, void *data) {

  R_DeliverVideoFrames(true);

  video.callback = callback;
  video.filter = filter;
  video.data = data;
}

/**
 * @brief Delivers the frames whose download has completed, and, if a video frame callback is set,
 * begins downloading the frame just rendered, unless the filter skips it.
 */
void R_ReadVideoFrame(void) {

  R_DeliverVideoFrames(false);

  if (!video.callback || video.numFrames == MAX_VIDEO_FRAMES) {
    return;
  }

  uint64_t timestamp = SDL_GetTicksNS();
  if (video.filter && !video.filter(&timestamp, video.data)) {
    return;
  }

  const Texture *texture = $(renderContext.device->framebuffer, resolveColorTexture, 0);
  if (!texture) {
    return;
  }

  SDL_Surface *surface = SDL_CreateSurface(texture->size.w, texture->size.h, SDL_PIXELFORMAT_BGR24);
  if (!surface) {
    Com_Warn("Couldn't create video frame surface: %s\n", SDL_GetError());
    return;
  }

  video.frames[video.numFrames++] = (RenderVideoFrame) {
    .surface = surface,
    .fence = $(texture, downloadSurfaceAsync, surface),
    .timestamp = timestamp,
  };
}

/**
 * @brief Waits for the frames in flight and delivers them, before the render device goes away.
 */
void R_FlushVideoFrames(void) {
  R_DeliverVideoFrames(true);
}

/**
 * @brief Sets the screenshot type for this frame.
 */
void R_Screenshot_f(void) {

  if (!Str_Compare(Cmd_Argv(1), "view")) {
    pendingScreenshot = SCREENSHOT_VIEW;
  } else {
    pendingScreenshot = SCREENSHOT_DEFAULT;
  }
}

/**
 * @brief Retains persistent image media.
 */
bool R_RetainImage(RenderMedia *self) {

  switch (((RenderImage *) self)->type) {
    case IMG_PROGRAM:
      return true;
    default:
      return false;
  }
}

/**
 * @brief Frees an image texture.
 */
void R_FreeImage(RenderMedia *media) {

  RenderImage *image = (RenderImage *) media;

  image->texture = release(image->texture);
}

/**
 * @brief Makes the texture of an image that is not a cubemap from the surface, in place of any it had.
 */
static void R_SetImageSurface(RenderImage *image, SDL_Surface *surface) {

  release(image->texture);

  image->width = surface->w;
  image->height = surface->h;

  image->texture = $(renderContext.device, createTextureFromSurface, surface, SDL_GPU_TEXTUREUSAGE_SAMPLER, image->type != IMG_DATA);
}

/**
 * @brief Reads the image of a material's stage again, in place, so that whatever holds it draws the file as it is now. One that is
 * in an atlas, or whose file is gone, is left as it is.
 */
void R_ReloadImage(RenderImage *image) {

  if (image->media.type != R_MEDIA_IMAGE || (image->type != IMG_MATERIAL && image->type != IMG_DATA)) {
    return;
  }

  SDL_Surface *surface = Img_LoadSurface(image->media.name);
  if (surface) {
    R_SetImageSurface(image, surface);
    $(image->texture, setName, image->media.name);
    SDL_DestroySurface(surface);
  }
}

/**
 * @brief Loads an image by name.
 */
RenderImage *R_LoadImage(const char *name, RenderImageType type) {
  char key[MAX_QPATH];
  RenderImage *image;

  if (!name || !name[0]) {
    Com_Error(ERROR_DROP, "NULL name\n");
  }

  StripExtension(name, key, sizeof(key));

  image = (RenderImage *) R_FindMedia(key, R_MEDIA_IMAGE);
  if (image) {
    return image;
  }

  image = (RenderImage *) R_FindMedia(key, R_MEDIA_ATLAS_IMAGE);
  if (image) {
    return image;
  }

  SDL_Surface *surface = Img_LoadSurface(name);

  if (!surface) {
    Com_Debug(DEBUG_RENDERER, "Couldn't load %s\n", name);
    return NULL;
  }

  image = (RenderImage *) R_AllocMedia(key, sizeof(RenderImage), R_MEDIA_IMAGE);

  image->media.Retain = R_RetainImage;
  image->media.Free = R_FreeImage;

  image->type = type;

  if (type == IMG_CUBEMAP || type == IMG_SKY_LAYER) {

    image->width = surface->w / 4;
    image->height = surface->h / 3;

    const Vec2s offsets[] = {
      MakeVec2s(2, 1),
      MakeVec2s(0, 1),
      MakeVec2s(3, 1),
      MakeVec2s(1, 1),
      MakeVec2s(1, 0),
      MakeVec2s(1, 2)
    };

    const int32_t rotations[] = {
      1,
      3,
      2,
      0,
      0,
      2
    };

    image->depth = 6;

    const size_t faceSize = image->width * image->height * 4;
    byte *data = malloc(faceSize * 6);

    for (size_t i = 0; i < 6; i++) {

      SDL_Surface *side = SDL_CreateSurface(image->width, image->height, SDL_PIXELFORMAT_RGB24);

      SDL_BlitSurface(surface, &(const SDL_Rect) {
        .x = image->width * offsets[i].x,
        .y = image->height * offsets[i].y,
        .w = image->width,
        .h = image->height
      }, side, &(SDL_Rect) {
        .x = 0,
        .y = 0,
        .w = image->width,
        .h = image->height
      });

      if (rotations[i]) {
        SDL_Surface *rotated = Img_RotateSurface(side, rotations[i]);

        if (rotated != side) {
          SDL_DestroySurface(side);
          side = rotated;
        }
      }

      R_FixupCubemapFace(side);

      SDL_Surface *rgba = SDL_ConvertSurface(side, SDL_PIXELFORMAT_RGBA32);
      for (int32_t y = 0; y < image->height; y++) {
        memcpy(data + i * faceSize + y * image->width * 4,
               (const byte *) rgba->pixels + y * rgba->pitch,
               image->width * 4);
      }
      SDL_DestroySurface(rgba);

      SDL_DestroySurface(side);
    }

    // a sky family's layer is sampled only by its blend, at its own size, and needs no mipmaps
    const bool mipmap = type == IMG_CUBEMAP;
    const int32_t levels = mipmap ? Mini(IMG_CUBEMAP_LEVELS,
                                         (int32_t) floorf(log2f((float) Mini(image->width, image->height))) + 1) : 1;

    image->texture = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
      .type = SDL_GPU_TEXTURETYPE_CUBE,
      .format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM,
      .width = image->width,
      .height = image->height,
      .layer_count_or_depth = 6,
      .num_levels = levels,
      .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER | (mipmap ? SDL_GPU_TEXTUREUSAGE_COLOR_TARGET : 0),
    }, data);

    free(data);

    if (mipmap) {
      CommandBuffer *commands = $(renderContext.device, acquireCommandBuffer);
      $(commands, generateMipmaps, image->texture->texture);
      $(commands, submit);
      release(commands);
    }
  } else {
    R_SetImageSurface(image, surface);
  }

  $(image->texture, setName, image->media.name);

  R_RegisterMedia((RenderMedia *) image);

  SDL_DestroySurface(surface);

  return image;
}

/**
 * @brief Dump the image to the specified output file.
 */
static void R_DumpImage(const RenderImage *image, const char *output, bool mipmap, bool raw) {
}

/**
 * @brief Enumerates loaded images for dumping.
 */
static void R_DumpImages_enumerator(const RenderMedia *media, void *data) {

  if (media->type == R_MEDIA_IMAGE) {
    const RenderImage *image = (const RenderImage *) media;
    char path[MAX_OS_PATH];

    Str_Format(path, sizeof(path), "imgdmp/%s", image->media.name);

    R_DumpImage(image, path, true, false);
  }
}

/**
 * @brief Console command to dump all loaded images to disk.
 */
void R_DumpImages_f(void) {

  Com_Print("Dumping media... ");

  Fs_Mkdir("imgdmp");

  R_EnumerateMedia(R_DumpImages_enumerator, NULL);
}
