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

#include "image.h"

#if defined(HAVE_JXL)
#include <jxl/decode.h>
#include <jxl/thread_parallel_runner.h>

/**
 * @brief The most pixels that either side of a JPEG-XL image may have: no texture may be larger, and a
 * small file from any server can claim a size that would exhaust memory.
 */
#define MAX_JXL_SIZE 16384

/**
 * @brief The first and the largest size, in bytes, of the buffer for a JPEG that a JPEG-XL image was repacked from.
 */
#define MIN_JXL_JPEG_BUFFER (1 << 20)
#define MAX_JXL_JPEG_BUFFER (1 << 28)

/**
 * @brief The fewest parts of an image, each of 256 pixels square, that are worth starting threads for.
 */
#define MIN_JXL_THREADED_PARTS 16

/**
 * @brief The JxlParallelRunner that shares an image's parts among threads, once it has enough of them.
 * @details `opaque` is where the threads are kept, for the one image. Most textures are small, and
 * a material's are decoded in parallel already, so those start none.
 */
static JxlParallelRetCode Img_RunJXL(void *opaque, void *decoder, JxlParallelRunInit init, JxlParallelRunFunction func,
                                     uint32_t start, uint32_t end) {
  void **threads = opaque;

  if (end - start >= MIN_JXL_THREADED_PARTS) {
    if (!*threads) {
      *threads = JxlThreadParallelRunnerCreate(NULL, SDL_GetNumLogicalCPUCores());
    }
    if (*threads) {
      return JxlThreadParallelRunner(*threads, decoder, init, func, start, end);
    }
  }

  const JxlParallelRetCode ret = init(decoder, 1);
  if (ret == JXL_PARALLEL_RET_SUCCESS) {
    for (uint32_t i = start; i < end; i++) {
      func(decoder, i, 0);
    }
  }

  return ret;
}

/**
 * @brief Gives the decoder a buffer for the JPEG that the image was repacked from, or a larger one.
 * @return True if it has one, or false if the JPEG is larger than any may be.
 */
static bool Img_GrowJXLBuffer(JxlDecoder *decoder, uint8_t **jpeg, size_t *size) {

  const size_t written = *jpeg ? *size - JxlDecoderReleaseJPEGBuffer(decoder) : 0;

  *size = *jpeg ? *size * 2 : MIN_JXL_JPEG_BUFFER;
  if (*size > MAX_JXL_JPEG_BUFFER) {
    return SDL_SetError("JPEG exceeds %d bytes", MAX_JXL_JPEG_BUFFER);
  }

  uint8_t *buffer = SDL_realloc(*jpeg, *size);
  if (!buffer) {
    return false;
  }

  *jpeg = buffer;
  return JxlDecoderSetJPEGBuffer(decoder, buffer + written, *size - written) == JXL_DEC_SUCCESS;
}

/**
 * @brief Decodes a JPEG-XL image, the first frame if it is animated.
 * @details One that was repacked from a JPEG, and kept what it takes, is turned back into that JPEG, which is decoded as
 * any other is, so that the image is the same, pixel for pixel. jxlfu.py keeps it for data, and not for color. libjxl's own pixels of a JPEG are not: it enlarges the colors of one that holds
 * them at half the size in another way, and a normalmap of that kind came out as much as 78 of 255 different.
 * @return The surface, or NULL, with the error that `SDL_GetError` gives.
 */
static SDL_Surface *Img_DecodeJXL(const void *data, size_t len) {

  JxlDecoder *decoder = JxlDecoderCreate(NULL);
  if (!decoder) {
    SDL_SetError("Failed to create a JPEG-XL decoder");
    return NULL;
  }

  const JxlPixelFormat format = {
    .num_channels = 4,
    .data_type = JXL_TYPE_UINT8,
    .endianness = JXL_NATIVE_ENDIAN
  };

  void *threads = NULL;
  JxlDecoderSetParallelRunner(decoder, Img_RunJXL, &threads);

  JxlDecoderSubscribeEvents(decoder, JXL_DEC_BASIC_INFO | JXL_DEC_JPEG_RECONSTRUCTION | JXL_DEC_FULL_IMAGE);
  JxlDecoderSetUnpremultiplyAlpha(decoder, JXL_TRUE);
  JxlDecoderSetInput(decoder, data, len);
  JxlDecoderCloseInput(decoder);

  SDL_Surface *surf = NULL;
  JxlBasicInfo info = { 0 };
  uint8_t *jpeg = NULL;
  size_t jpegSize = 0;
  JxlDecoderStatus status;

  while ((status = JxlDecoderProcessInput(decoder)) != JXL_DEC_FULL_IMAGE) {

    if (status == JXL_DEC_BASIC_INFO) {

      JxlDecoderGetBasicInfo(decoder, &info);

      if (info.xsize > MAX_JXL_SIZE || info.ysize > MAX_JXL_SIZE) {
        SDL_SetError("%ux%u exceeds %d pixels a side", info.xsize, info.ysize, MAX_JXL_SIZE);
        break;
      }
    } else if (status == JXL_DEC_JPEG_RECONSTRUCTION || status == JXL_DEC_JPEG_NEED_MORE_OUTPUT) {

      if (!Img_GrowJXLBuffer(decoder, &jpeg, &jpegSize)) {
        break;
      }
    } else if (status == JXL_DEC_NEED_IMAGE_OUT_BUFFER) {

      // SDL pads no row of 4 byte pixels, so the surface's pitch is also libjxl's
      SDL_DestroySurface(surf);
      if (!(surf = SDL_CreateSurface(info.xsize, info.ysize, SDL_PIXELFORMAT_RGBA32))) {
        break;
      }

      if (JxlDecoderSetImageOutBuffer(decoder, &format, surf->pixels, (size_t) surf->pitch * surf->h) != JXL_DEC_SUCCESS) {
        SDL_SetError("Unexpected size");
        break;
      }
    } else {
      SDL_SetError("Corrupt or truncated JPEG-XL data");
      break;
    }
  }

  if (status != JXL_DEC_FULL_IMAGE) {
    SDL_DestroySurface(surf);
    surf = NULL;
  } else if (jpeg) {
    const size_t size = jpegSize - JxlDecoderReleaseJPEGBuffer(decoder);
    SDL_DestroySurface(surf);
    surf = IMG_LoadTyped_IO(SDL_IOFromConstMem(jpeg, size), true, "JPG");
  }

  SDL_free(jpeg);

  JxlDecoderDestroy(decoder);

  if (threads) {
    JxlThreadParallelRunnerDestroy(threads);
  }

  return surf;
}
#else

/**
 * @brief Fails, as this build has no libjxl.
 */
static SDL_Surface *Img_DecodeJXL(const void *data, size_t len) {
  SDL_SetError("This build of " PRODUCT_NAME " does not support JPEG-XL");
  return NULL;
}
#endif

/**
 * @brief Loads the specified image from the game filesystem.
 */
static SDL_Surface *Img_LoadSurface_(const char *name, const char *type) {
  SDL_Surface *surf = NULL;

  char path[MAX_QPATH];
  Str_Format(path, sizeof(path), "%s.%s", name, type);

  void *buf;
  int64_t len;
  if ((len = Fs_Load(path, &buf)) != -1) {

    SDL_IOStream *rw;
    if ((rw = SDL_IOFromConstMem(buf, (int32_t) len))) {

      const bool jxl = !Str_Compare(type, "jxl");

      SDL_Surface *s;
      if ((s = jxl ? Img_DecodeJXL(buf, len) : IMG_LoadTyped_IO(rw, 0, type))) {

        if (s->format != SDL_PIXELFORMAT_RGBA32) {
          surf = SDL_ConvertSurface(s, SDL_PIXELFORMAT_RGBA32);
          SDL_DestroySurface(s);
        } else {
          surf = s;
        }
      } else if (jxl) {
        // a build without libjxl would otherwise read as a texture that is missing
        Com_Warn("Failed to decode %s: %s\n", path, SDL_GetError());
      }
      SDL_CloseIO(rw);
    }
    Fs_Free(buf);
  }

  return surf;
}

/**
 * @brief The formats that `Img_LoadSurface` tries, in order. JPEG-XL is last, so that a name that has
 * one of the others loads as it did.
 */
static const char *imageExtensions[] = { "svg", "png", "jpg", "tga", "jxl" };

/**
 * @brief Loads the specified image from the game filesystem, trying all supported formats.
 */
SDL_Surface *Img_LoadSurface(const char *name) {

  char basename[MAX_QPATH];
  StripExtension(name, basename, sizeof(basename));

  for (size_t i = 0; i < lengthof(imageExtensions); i++) {
    SDL_Surface *surf = Img_LoadSurface_(basename, imageExtensions[i]);
    if (surf) {
      return surf;
    }
  }

  Com_Warn("Failed to load %s\n", basename);
  return NULL;
}

/**
 * @brief Stats the file that `Img_LoadSurface` would load for the specified name, without loading it.
 * @return True if there is one.
 */
bool Img_StatSurface(const char *name, int64_t *size, int64_t *modified) {

  char basename[MAX_QPATH];
  StripExtension(name, basename, sizeof(basename));

  for (size_t i = 0; i < lengthof(imageExtensions); i++) {
    FsStat stat;
    if (Fs_Stat(va("%s.%s", basename, imageExtensions[i]), &stat)) {
      *size = stat.size;
      *modified = stat.modified;
      return true;
    }
  }

  return false;
}

/**
 * @brief Loads an image from the specified constant memory.
 */
SDL_Surface *Img_LoadSurfaceFromData(const void *data, size_t len) {

  SDL_Surface *surf = NULL;

  SDL_IOStream *io = SDL_IOFromConstMem(data, len);
  if (io) {
    surf = IMG_Load_IO(io, false);
    SDL_CloseIO(io);

    if (surf) {
      if (surf->format != SDL_PIXELFORMAT_RGBA32) {
        SDL_Surface *converted = SDL_ConvertSurface(surf, SDL_PIXELFORMAT_RGBA32);
        SDL_DestroySurface(surf);
        surf = converted;
      }
    }
  }

  return surf;
}

/**
 * @brief Resolves the average color of the pixels which exceed the highpass filter.
 */
Color Img_ColorHighPass(const SDL_Surface *surf, float filter) {

  Color out = COLOR_RGB_WHITE;

  if (surf) {
    float max = 0.f;

    // first find the brightest sample
    const int32_t *pixel = surf->pixels;
    for (int32_t i = 0; i < surf->w * surf->h; i++, pixel++) {
      const Color c = Color4bv(*pixel);
      const float f = Vec3_Hmaxf(c.vec3);
      if (f > max) {
        max = f;
      }
    }

    // now accumulate the ones that pass the filter

    Vec3 accumulator = Vec3_Zero();
    int32_t passed = 0;

    pixel = surf->pixels;
    for (int32_t i = 0; i < surf->w * surf->h; i++, pixel++) {
      const Color c = Color4bv(*pixel);

      if (Vec3_Hmaxf(c.vec3) >= filter * max) {
        accumulator = Vec3_Add(accumulator, c.vec3);
        passed++;
      }
    }

    if (passed > 0) {
      out = Color3fv(Vec3_Scale(accumulator, 1.f / passed));
    }
  }

  return out;
}

/**
 * @brief Resolves the average color of the specified surface.
 */
Color Img_Color(const SDL_Surface *surf) {
  return Img_ColorHighPass(surf, 0.f);
}

/**
 * @brief Applies a Gaussian blur to the specified surface, in-place.
 * @param surf The surface to blur.
 * @param radius The blur radius in pixels. Three passes of box blur are applied to approximate a Gaussian.
 */
void Img_BlurSurface(SDL_Surface *surf, int32_t radius) {

  if (!surf || radius <= 0) {
    return;
  }

  const int32_t w = surf->w;
  const int32_t h = surf->h;
  const int32_t bpp = SDL_BYTESPERPIXEL(surf->format);

  uint8_t *temp = Mem_Malloc(w * h * bpp);

  SDL_LockSurface(surf);

  const int32_t pitch = surf->pitch;

  for (int32_t pass = 0; pass < 3; pass++) {

    // Horizontal pass: surface -> temp
    for (int32_t y = 0; y < h; y++) {
      for (int32_t x = 0; x < w; x++) {
        int32_t sum[4] = { 0, 0, 0, 0 };
        int32_t count = 0;
        for (int32_t dx = -radius; dx <= radius; dx++) {
          const int32_t sx = Maxi(0, Mini(x + dx, w - 1));
          const uint8_t *p = (uint8_t *) surf->pixels + y * pitch + sx * bpp;
          for (int32_t c = 0; c < bpp; c++) {
            sum[c] += p[c];
          }
          count++;
        }
        uint8_t *dst = temp + (y * w + x) * bpp;
        for (int32_t c = 0; c < bpp; c++) {
          dst[c] = (uint8_t) (sum[c] / count);
        }
      }
    }

    // Vertical pass: temp -> surface
    for (int32_t y = 0; y < h; y++) {
      for (int32_t x = 0; x < w; x++) {
        int32_t sum[4] = { 0, 0, 0, 0 };
        int32_t count = 0;
        for (int32_t dy = -radius; dy <= radius; dy++) {
          const int32_t sy = Maxi(0, Mini(y + dy, h - 1));
          const uint8_t *p = temp + (sy * w + x) * bpp;
          for (int32_t c = 0; c < bpp; c++) {
            sum[c] += p[c];
          }
          count++;
        }
        uint8_t *dst = (uint8_t *) surf->pixels + y * pitch + x * bpp;
        for (int32_t c = 0; c < bpp; c++) {
          dst[c] = (uint8_t) (sum[c] / count);
        }
      }
    }
  }

  SDL_UnlockSurface(surf);
  Mem_Free(temp);
}

// Quick access of a pixel address
#define SDL_PIXEL_AT(surf, x, y) \
((byte *)surf->pixels + ((y) * surf->pitch) + (x) * SDL_BYTESPERPIXEL(surf->format))

// helper macro which copies an SDL pixel from one surf to another
#define SDL_COPY_PIXEL(from, to, src_x, src_y, dst_x, dst_y) \
memcpy(SDL_PIXEL_AT(to, dst_x, dst_y), SDL_PIXEL_AT(from, src_x, src_y), SDL_BYTESPERPIXEL(from->format))

/**
 * @brief Rotate an SDL surface counter-clockwise by the number of rotations specified.
 * @param surf Surface to rotate. It is not modified.
 * @param numRotations Number of 90-degree rotations to rotate by.
 * @return Either a reference to "surf" if the surface was not rotated, or a new surface.
 */
SDL_Surface *Img_RotateSurface(SDL_Surface *surf, int32_t numRotations) {

  numRotations %= 4;

  if (!numRotations) {
    return surf;
  }

  if (surf->w != surf->h) {
    Com_Error(ERROR_FATAL, "Only works on square images :(\n");
  }

  SDL_LockSurface(surf);

  SDL_Surface *output = SDL_CreateSurface(surf->w, surf->h, surf->format);

  SDL_LockSurface(output);

  switch (numRotations) {
    case 1:
      for (int32_t y = 0; y < surf->h; y++) {
        for (int32_t x = 0; x < surf->w; x++) {
          SDL_COPY_PIXEL(surf, output, surf->w - y - 1, x, x, y);
        }
      }
      break;
    case 2:
      for (int32_t y = 0; y < surf->h; y++) {
        for (int32_t x = 0; x < surf->w; x++) {
          SDL_COPY_PIXEL(surf, output, surf->w - x - 1, surf->h - y - 1, x, y);
        }
      }
      break;
    case 3:
      for (int32_t y = 0; y < surf->h; y++) {
        for (int32_t x = 0; x < surf->w; x++) {
          SDL_COPY_PIXEL(surf, output, y, surf->h - x - 1, x, y);
        }
      }
      break;
  }

  SDL_UnlockSurface(output);

  SDL_UnlockSurface(surf);

  return output;
}

/**
 * @brief Write pixel data to a PNG file.
 */
bool Img_WritePNG(const char *path, byte *data, uint32_t width, uint32_t height) {
  SDL_IOStream *f;
  const char *realPath = Fs_RealPath(path);

  if (!(f = SDL_IOFromFile(realPath, "wb"))) {
    Com_Warn("Failed to open to %s\n", realPath);
    return false;
  }

  byte *buffer = Mem_Malloc(width * height * 3);

  // Flip pixels vertically
  for (size_t i = 0; i < height; i++) {
    memcpy(buffer + (height - i - 1) * width * 3, data + i * width * 3, 3 * width);
  }

  SDL_Surface *ss = SDL_CreateSurfaceFrom(width, height, SDL_PIXELFORMAT_BGR24, buffer, width * 3);
  IMG_SavePNG_IO(ss, f, 0);

  SDL_DestroySurface(ss);
  Mem_Free(buffer);
  SDL_CloseIO(f);
  return true;
}

/**
 * @brief Write pixel data to a JPEG file.
 */
bool Img_WriteJPG(const char *path, byte *data, uint32_t width, uint32_t height, int32_t quality) {
  SDL_IOStream *f;
  const char *realPath = Fs_RealPath(path);

  if (!(f = SDL_IOFromFile(realPath, "wb"))) {
    Com_Warn("Failed to open to %s\n", realPath);
    return false;
  }

  byte *buffer = Mem_Malloc(width * height * 3);

  // Flip pixels vertically
  for (size_t i = 0; i < height; i++) {
    memcpy(buffer + (height - i - 1) * width * 3, data + i * width * 3, 3 * width);
  }

  SDL_Surface *ss = SDL_CreateSurfaceFrom(width, height, SDL_PIXELFORMAT_BGR24, buffer, width * 3);
  IMG_SaveJPG_IO(ss, f, 0, quality);

  SDL_DestroySurface(ss);
  Mem_Free(buffer);
  SDL_CloseIO(f);
  return true;
}

// there are _0 and _1 in here just to prevent padding
// and so I can control the bytes explicitly. Dumb C.
typedef struct {
  uint8_t IDLength;                   /* 00h  Size of Image ID field */
  uint8_t ColorMapType;               /* 01h  Color map type */
  uint8_t ImageType;                  /* 02h  Image type code */
  uint8_t CMapStart_0, CMapStart_1;   /* 03h  Color map origin */
  uint8_t CMapLength_0, CMapLength_1; /* 05h  Color map length */
  uint8_t CMapDepth;                  /* 07h  Depth of color map entries */
  uint8_t XOffset_0, XOffset_1;       /* 08h  X origin of image */
  uint8_t YOffset_0, YOffset_1;       /* 0Ah  Y origin of image */
  uint16_t Width;                     /* 0Ch  Width of image */
  uint16_t Height;                    /* 0Eh  Height of image */
  uint8_t PixelDepth;                 /* 10h  Image pixel size */
  uint8_t ImageDescriptor;            /* 11h  Image descriptor byte */
} TgaHeader;

/**
 * @brief Write pixel data to a TGA file.
 */
bool Img_WriteTGA(const char *path, byte *data, uint32_t width, uint32_t height) {
  SDL_IOStream *f;
  const char *realPath = Fs_RealPath(path);

  if (!(f = SDL_IOFromFile(realPath, "wb"))) {
    Com_Warn("Failed to open to %s\n", realPath);
    return false;
  }

  const TgaHeader header = {
    0, // no image data
    0, // no colormap
    2, // truecolor, no colormap, no encoding
    0, 0, // colormap
    0, 0, // colormap
    0, // colormap
    0, 0, // X origin
    0, 0, // Y origin
    width, // width
    height, // height
    24, // depth
    0 //descriptor
  };

  // write TGA header
  SDL_WriteIO(f, &header, 18);

  // write TGA data
  SDL_WriteIO(f, data, width * height * 3);

  SDL_CloseIO(f);
  return true;
}

/**
 * @brief Write pixel data to a PBM file.
 */
bool Img_WritePBM(const char *path, byte *data, uint32_t width, uint32_t height, uint32_t bpp) {
  SDL_IOStream *f;
  const char *realPath = Fs_RealPath(path);

  if (!(f = SDL_IOFromFile(realPath, "wb"))) {
    Com_Warn("Failed to open to %s\n", realPath);
    return false;
  }

  char header[256];

  if (bpp == 4) {
    Str_Format(header, sizeof(header), "PF\n%u %u\n%f\n", width, height, -1.0f);
  }
  else {
    Str_Format(header, sizeof(header), "P6\n%u %u\n%d\n", width, height, bpp == 2 ? 65535 : 255);
  }

  // write PBM header
  SDL_WriteIO(f, header, Str_Length(header));

  // output buffer
  byte *buffer = Mem_Malloc(width * height * 3 * bpp);
  memcpy(buffer, data, width * height * 3 * bpp);

  // possible input/output buffers in needed formats
  const uint8_t *bufferUint8In = data;
  uint8_t *bufferUint8Out = buffer;

  const uint16_t *bufferUint16In = (uint16_t *)data;
  uint16_t *bufferUint16Out = (uint16_t *)buffer;

  const float *bufferFloatIn = (float *)data;
  float *bufferFloatOut = (float *)buffer;

  const uint8_t *chunk = NULL;

  // swap to big endian and flip pixels vertically (if needed)
  for (size_t i = 0; i < height; i++) {
    for (size_t j = 0; j < width * 3; j++) {
      size_t indexIn = i * width * 3 + j;
      size_t indexOut = (height - i - 1) * width * 3 + j;

      switch (bpp) {
        case 1:
          bufferUint8Out[indexOut] = bufferUint8In[indexIn];
          break;
        case 2:
          chunk = (const uint8_t *)(&bufferUint16In[indexIn]);
          bufferUint16Out[indexOut] = (chunk[1] << 0) | (chunk[0] << 8);
          break;
        case 4:
          bufferFloatOut[indexOut] = bufferFloatIn[indexIn];
          break;
      }
    }
  }

  SDL_WriteIO(f, buffer, width * height * 3 * bpp);

  Mem_Free(buffer);

  SDL_CloseIO(f);
  return true;
}
