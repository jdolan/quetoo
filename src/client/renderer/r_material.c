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

#include "shared/md5.h"

/**
 * @brief The variant of the materials' textures for the load pass, such as a season, `winter`, or
 * empty for none, which the client sets from the client game as each load pass begins.
 */
static struct {
  char variant[MAX_QPATH];
} module;

/**
 * @brief Sets the variant of the materials' textures for the load pass about to begin: each texture
 * `<name>` resolves as `<name>-<variant>`, and its normalmap and specularmap as
 * `<name>-<variant>_norm` and `<name>-<variant>_spec`, where those exist, and as the material's own
 * variant's or as itself where they do not. See `Material_ResolveVariant`.
 * @details The client sets it before `R_BeginLoading`, as the client game answers it, and to
 * none as the client game shuts down, so that a game that sets none sees no change. A material
 * kept from a load pass in another variant is resolved again as the pass registers it, and its
 * textures loaded again only if they differ, so that only one variant's are ever loaded.
 * @param variant The variant, or `NULL` or empty for none.
 */
void R_SetMaterialVariant(const char *variant) {

  if (Str_Compare(module.variant, variant ?: "")) {
    Com_Debug(DEBUG_RENDERER, "Material variant: %s\n", variant && *variant ? variant : "none");
  }

  Str_Copy(module.variant, variant ?: "", sizeof(module.variant));
}

/**
 * @brief Frees a material's collision material.
 */
static void R_FreeMaterial(RenderMedia *self) {

  Material_Free(((RenderMaterial *) self)->def);
}

/**
 * @brief Loads an animation for a material stage.
 */
static RenderAnimation *R_LoadStageAnimation(const RenderMaterial *material, RenderStage *stage, int32_t index) {

  const RenderImage *images[stage->def->animation.numFrames];
  const RenderImage **out = images;

  for (int32_t i = 0; i < stage->def->animation.numFrames; i++, out++) {

    Asset *frame = &stage->def->animation.frames[i];
    if (*frame->path) {
      *out = R_LoadImage(frame->path, IMG_MATERIAL);
    } else {
      *out = R_LoadImage("textures/common/notex", IMG_MATERIAL);
      Com_Warn("Failed to resolve frame: %d: %s\n", i, stage->def->asset.name);
    }
  }

  return R_CreateAnimation(va("%s_%d_animation", material->media.name, index), stage->def->animation.numFrames, images);
}

/**
 * @brief Appends a stage to a material's stage list.
 */
static void R_AppendStage(RenderMaterial *m, RenderStage *s) {

  if (m->stages == NULL) {
    m->stages = s;
  } else {
    RenderStage *stages = m->stages;
    while (stages->next) {
      stages = stages->next;
    }
    stages->next = s;
  }
}

/**
 * @brief One of the surfaces a material resolves from disk.
 */
typedef struct {
  const Asset *asset;
  SDL_Surface *surface;
} RenderMaterialSurface;

/**
 * @brief `ThreadFunction` which decodes the material surface in `thread->data`.
 */
static ident R_LoadMaterialSurface(Thread *thread) {

  RenderMaterialSurface *surface = thread->data;

  surface->surface = Img_LoadSurface(surface->asset->path);

  return NULL;
}

/**
 * @brief Decodes the named material surfaces, one ThreadPool job per surface.
 * @details Image decode is the dominant cost of a material load, and it touches
 * neither the GPU nor the media cache, so the diffusemap, normalmap, specularmap,
 * tintmap and heightmap are decoded concurrently.
 */
static void R_LoadMaterialSurfaces(RenderMaterialSurface *surfaces, size_t count) {

  ThreadPoolWork *work[count];

  for (size_t i = 0; i < count; i++) {
    if (*surfaces[i].asset->path) {
      work[i] = $(threadPool, execute, R_LoadMaterialSurface, surfaces + i);
    } else {
      work[i] = NULL;
    }
  }

  for (size_t i = 0; i < count; i++) {
    $(threadPool, wait, work[i]);
  }
}

/**
 * @brief Rescales a decoded material surface to the requested size.
 * @details A material surface's alpha is data, a normalmap's height or a specularmap's gloss, not
 * coverage, so it is copied, not blended: SDL blends a surface with alpha by default, which would
 * scale its color by its alpha. The scaling is bilinear: a map at half the diffusemap's size, as a
 * terrain's ground may have, would otherwise be lit and shine in blocks of its own texels.
 */
static SDL_Surface *R_ResizeMaterialSurface(SDL_Surface *surface, int32_t w, int32_t h, const char *path) {

  if (w || h) {
    if (surface->w != w || surface->h != h) {
      Com_Warn("Material asset %s is not %dx%d, resizing..\n", path, w, h);

      SDL_Surface *scaled = SDL_CreateSurface(w, h, SDL_PIXELFORMAT_RGBA32);
      SDL_SetSurfaceBlendMode(surface, SDL_BLENDMODE_NONE);
      SDL_BlitSurfaceScaled(surface, NULL, scaled, NULL, SDL_SCALEMODE_LINEAR);

      SDL_DestroySurface(surface);
      surface = scaled;
    }
  }

  return surface;
}

/**
 * @brief Creates a solid-color material surface.
 */
static SDL_Surface *R_CreateMaterialSurface(int32_t w, int32_t h, Color32 color) {

  SDL_Surface *surface = SDL_CreateSurface(w, h, SDL_PIXELFORMAT_RGBA32);

  SDL_memset4(surface->pixels, color.rgba, w * h);

  return surface;
}

/**
 * @brief Normalizes height data in a normalmap's alpha channel.
 */
static void R_NormalizeMaterialHeightmap(SDL_Surface *normalmap) {

  const int32_t w = normalmap->w;
  const int32_t h = normalmap->h;

  bool hasHeightmap = false;
  Color32 *pixels = normalmap->pixels;
  for (int32_t i = 0; i < w * h; i++) {
    if (pixels[i].a != 255) {
      hasHeightmap = true;
      break;
    }
  }

  if (!hasHeightmap) {
    return;
  }

  float min = 255.f;
  float max = 0.f;

  for (int32_t i = 0; i < w * h; i++) {
    min = Minf(min, pixels[i].a);
    max = Maxf(max, pixels[i].a);
  }

  const float range = max - min;

  if (range > 0.f) {
    for (int32_t i = 0; i < w * h; i++) {
      pixels[i].a = (pixels[i].a - min) / range * 255.f;
    }
  }
}

/**
 * @brief Derives a grayscale specular map from a diffuse map.
 * @details What a surface scatters says nothing of what it reflects, but its cracks and its dirt are dark in both. So it
 * is the diffuse's luminance, less the (p + 2) / 8 by which the shader scales a highlight of the material's specularity.
 */
static SDL_Surface *R_CreateSpecularmap(const SDL_Surface *diffusemap, float specularity) {

  const float scale = powf(8.f / (powf(1.f + specularity, 4.f) + 2.f), 1.f / 2.2f);

  const Color32 *in = diffusemap->pixels;

  SDL_Surface *specularmap = SDL_CreateSurface(diffusemap->w, diffusemap->h, SDL_PIXELFORMAT_RGBA32);
  Color32 *out = specularmap->pixels;

  for (int32_t i = 0; i < diffusemap->w; i++) {
    for (int32_t j = 0; j < diffusemap->h; j++, in++, out++) {
      out->r = out->g = out->b = (byte) Clampf((in->r + in->g + in->b) / 3.f * scale + .5f, 0.f, 255.f);
      out->a = 255;
    }
  }

  return specularmap;
}

/**
 * @brief Decides whether a material's stages fold into its base pass, which is so only when every one of them is of a kind
 * that the base fragment applies in the order that they blend: up to two that darken the ground by one texture, as the ground's
 * grass does (`zero one_minus_src_color`), and then a detail stage, which blends by its alpha. A stage of any other kind --
 * scrolling, warped, animated, lit, envmapped, a subview, emissive, pulsed or of another blend -- keeps its own pass, and with it
 * all the rest. Nothing is written into a `.mat` for it.
 */
static void R_ResolveMaterialFold(RenderMaterial *material) {

  material->fold.flags = 0;
  material->fold.darken[0] = material->fold.darken[1] = material->fold.detail = NULL;

  int32_t flags = 0;
  const RenderMedia *darkenMedia = NULL;

  for (const RenderStage *stage = material->stages; stage; stage = stage->next) {

    const MaterialStage *def = stage->def;

    // a stage that draws nothing, or the detail stage not last, is not one that the base pass can stand for
    if (!(stage->flags & STAGE_DRAW) || stage->media == NULL || stage->media->type != R_MEDIA_IMAGE || (flags & MATERIAL_FOLD_DETAIL)) {
      return;
    }

    if (stage->flags & STAGE_DETAIL) {

      const int32_t allowed = STAGE_TEXTURE | STAGE_BLEND | STAGE_COLOR | STAGE_FADE | STAGE_LIGHTING | STAGE_DETAIL | STAGE_DRAW;

      if ((stage->flags & ~allowed) || stage->detail == NULL ||
          def->blend.src != BLEND_SRC_ALPHA || def->blend.dest != BLEND_ONE_MINUS_SRC_ALPHA) {
        return;
      }

      material->fold.detail = stage;
      flags |= MATERIAL_FOLD_DETAIL | ((stage->flags & STAGE_COLOR) ? MATERIAL_FOLD_DETAIL_COLOR : 0);
      continue;
    }

    const int32_t allowed = STAGE_TEXTURE | STAGE_BLEND | STAGE_SCALE_S | STAGE_SCALE_T | STAGE_FADE | STAGE_DRAW;

    if ((stage->flags & ~allowed) || def->blend.src != BLEND_ZERO || def->blend.dest != BLEND_ONE_MINUS_SRC_COLOR) {
      return;
    }

    // the two share the one sampler that the base pass has to spare
    if (darkenMedia && darkenMedia != stage->media) {
      return;
    }

    const int32_t n = (flags & MATERIAL_FOLD_DARKEN_0) ? 1 : 0;
    if (n == 1 && (flags & MATERIAL_FOLD_DARKEN_1)) {
      return;
    }

    darkenMedia = stage->media;
    material->fold.darken[n] = stage;
    flags |= MATERIAL_FOLD_DARKEN_0 << n;
  }

  material->fold.flags = flags;
}

/**
 * @brief Resolves the media for a material's stages.
 */
static void R_ResolveMaterialStages(RenderMaterial *material) {
  int32_t numStages = 0;

  const Material *def = material->def;
  for (const MaterialStage *cs = def->stages; cs; cs = cs->next, numStages++) {

    RenderStage *stage = (RenderStage *) Mem_LinkMalloc(sizeof(RenderStage), material);
    stage->def = cs;
    stage->flags = cs->flags;

    if (stage->flags & STAGE_MASK_SUBVIEW) {

      const int32_t surface = (stage->flags & STAGE_PORTAL) ? SURF_PORTAL : SURF_REFLECT;

      if (!(def->surface & surface)) {
        Com_Warn("%s stage %d draws a subview its surface does not show\n", def->name, numStages);
        stage->flags &= ~STAGE_MASK_SUBVIEW;
      }
    }

    if (*stage->def->asset.path) {
      if (stage->def->flags & STAGE_ANIMATION) {
        stage->media = (RenderMedia *) R_LoadStageAnimation(material, stage, numStages);
      } else {
        stage->media = (RenderMedia *) R_LoadImage(stage->def->asset.path, IMG_MATERIAL);
      }

      assert(stage->media);

      R_RegisterDependency((RenderMedia *) material, stage->media);
    }

    if ((stage->flags & STAGE_DETAIL) && *stage->def->detail.map.path) {
      stage->detail = (RenderMedia *) R_LoadImage(stage->def->detail.map.path, IMG_DATA);

      if (stage->detail) {
        R_RegisterDependency((RenderMedia *) material, stage->detail);
      } else {
        Com_Warn("%s stage %d: Couldn't load detail map %s\n", def->name, numStages, stage->def->detail.map.path);
        stage->flags &= ~STAGE_DETAIL;
      }
    }

    R_AppendStage(material, stage);
  }

  R_ResolveMaterialFold(material);

  Com_Debug(DEBUG_RENDERER, "Resolved material %s with %d stages\n", material->def->name, numStages);
}

/**
 * @brief The version of the compressed textures that `R_LoadMaterialTexture` saves. Raise it when the
 * fix-ups it makes to the layers, or the encoder, change, and every saved file is made again.
 */
#define MATERIAL_TEXTURE_VERSION 3

/**
 * @brief A saved texture is a DDS file, whose header has 44 unused bytes at offset 32: the key of
 * what it was made of, and the material's color, which would take the diffusemap to find.
 */
#define MATERIAL_TEXTURE_KEY 32
#define MATERIAL_TEXTURE_COLOR (MATERIAL_TEXTURE_KEY + 16)

/**
 * @return True if layered materials are compressed: the setting is on, and the device samples BC7.
 */
static bool R_MaterialTextureCompression(void) {

  return r_textureCompression->integer &&
    $(renderContext.device, textureSupportsFormat, SDL_GPU_TEXTUREFORMAT_BC7_RGBA_UNORM, SDL_GPU_TEXTURETYPE_2D_ARRAY, SDL_GPU_TEXTUREUSAGE_SAMPLER);
}

/**
 * @brief Resolves the name of the file where the material's compressed texture is saved, in a directory
 * of its own: mappers link `textures` and `models` in their write directory to their sources. A material
 * with any map in a variant, a season, has a file for each, so that they do not take turns to overwrite one.
 */
static void R_MaterialTexturePath(const RenderMaterial *material, char *path, size_t size) {

  const Material *def = material->def;
  const Asset *maps[] = { &def->diffusemap, &def->normalmap, &def->heightmap, &def->specularmap, &def->tintmap };

  bool variant = false;
  for (size_t i = 0; i < lengthof(maps) && *material->variant; i++) {
    variant |= strstr(maps[i]->path, material->variant) != NULL;
  }

  char name[MAX_OS_PATH];
  StripExtension(material->media.name, name, sizeof(name));

  Str_Format(path, size, "cache/%s%s%s.dds", name, variant ? "." : "", variant ? material->variant : "");
}

/**
 * @brief Resolves the key of the material's texture: a hash of the version, and the path, size and
 * modification time of each of its maps. A map that is edited, replaced or repackaged changes it,
 * whatever dates it has, so a saved texture never hides the change.
 * @return False if the material has no diffusemap, or names a map that is not there. Such a material
 * is loaded as ever, with its warning each time, and nothing is saved for it.
 */
static bool R_MaterialTextureKey(const Material *def, byte key[16]) {

  const Asset *maps[] = { &def->diffusemap, &def->normalmap, &def->specularmap, &def->tintmap, &def->heightmap };

  Md5Context md5;
  Md5_Init(&md5);

  const int32_t version = MATERIAL_TEXTURE_VERSION;
  Md5_Update(&md5, &version, sizeof(version));

  for (size_t i = 0; i < lengthof(maps); i++) {

    // a material without a heightmap keeps the key, and so the saved texture, that it had before there were any
    if (maps[i] == &def->heightmap && !*maps[i]->path) {
      continue;
    }

    int64_t size = -1, modified = -1;
    if (*maps[i]->path && !Img_StatSurface(maps[i]->path, &size, &modified)) {
      return false;
    }

    Md5_Update(&md5, maps[i]->path, strlen(maps[i]->path) + 1);
    Md5_Update(&md5, &size, sizeof(size));
    Md5_Update(&md5, &modified, sizeof(modified));
  }

  // a specularmap that is derived from the diffusemap is the specularity's too
  if (!*def->specularmap.path) {
    Md5_Update(&md5, &def->specularity, sizeof(def->specularity));
  }

  Md5_Finalize(&md5, key);
  return *def->diffusemap.path;
}

/**
 * @return True if every texel of the surface is opaque.
 */
static bool R_IsOpaqueSurface(const SDL_Surface *surface) {

  const Color32 *pixel = surface->pixels;
  for (int32_t i = 0; i < surface->w * surface->h; i++, pixel++) {
    if (pixel->a != 255) {
      return false;
    }
  }

  return true;
}

/**
 * @brief Makes the material's texture from a saved file, if it is good: made from the maps that the
 * material has now, whole, and of the kind that `R_SaveMaterialTexture` writes, which the shaders sample.
 * A file may come with a downloaded map, so it is not trusted to be.
 * @return True if the material has its texture, its size, layers and color.
 */
static bool R_LoadSavedMaterialTexture(RenderMaterial *material, const char *path, const byte key[16]) {

  Resource *resource = $$(Resource, resourceWithName, path);
  if (resource == NULL) {
    return false;
  }

  Texture *texture = NULL;

  const Data *data = resource->data;
  if (data->length >= MATERIAL_TEXTURE_COLOR + 4 && !memcmp(data->bytes + MATERIAL_TEXTURE_KEY, key, 16)) {
    texture = $(alloc(Texture), initWithResource, renderContext.device, resource);
  }

  if (texture && (texture->type != SDL_GPU_TEXTURETYPE_2D_ARRAY ||
                  texture->format != SDL_GPU_TEXTUREFORMAT_BC7_RGBA_UNORM ||
                  texture->layerCountOrDepth != (*material->def->tintmap.path ? 4 : 3))) {
    texture = release(texture);
  }

  if (texture) {
    Color32 color;
    memcpy(&color, data->bytes + MATERIAL_TEXTURE_COLOR, sizeof(color));

    material->color = Color32_Color(color);
    material->texture->width = texture->size.w;
    material->texture->height = texture->size.h;
    material->texture->depth = texture->layerCountOrDepth;
    material->texture->texture = texture;
  }

  release(resource);

  return texture != NULL;
}

/**
 * @brief Compresses the material's layers, and saves them, with the key and the color, in the file that
 * `R_LoadSavedMaterialTexture` reads. A file that cannot be saved is warned of once, and the texture is made.
 * @return The texture, made from the file's bytes, or `NULL` if it can't be compressed.
 */
static Texture *R_SaveMaterialTexture(const RenderMaterial *material, const char *path, const byte key[16],
                                      const void *layers, int32_t levels) {

  const RenderImage *image = material->texture;

  Data *data = $$(Texture, compress, &(SDL_GPUTextureCreateInfo) {
    .type = SDL_GPU_TEXTURETYPE_2D_ARRAY,
    .format = SDL_GPU_TEXTUREFORMAT_BC7_RGBA_UNORM,
    .width = image->width,
    .height = image->height,
    .layer_count_or_depth = image->depth,
    .num_levels = levels,
  }, layers, threadPool);

  if (data == NULL) {
    return NULL;
  }

  const Color32 color = Color_Color32(material->color);

  memcpy(data->bytes + MATERIAL_TEXTURE_KEY, key, 16);
  memcpy(data->bytes + MATERIAL_TEXTURE_COLOR, &color, sizeof(color));

  static bool warned;

  File *file = Fs_OpenWrite(path);
  if (file) {
    const bool written = Fs_Write(file, data->bytes, 1, data->length) == (int64_t) data->length;
    if (!Fs_Close(file) || !written) {
      Fs_Delete(path);
      file = NULL;
    }
  }

  if (file == NULL && !warned) {
    Com_Warn("Failed to save %s, compressed textures are not kept\n", path);
    warned = true;
  }

  Resource *resource = $(alloc(Resource), initWithData, data, path);
  Texture *texture = $(alloc(Texture), initWithResource, renderContext.device, resource);

  release(resource);
  release(data);

  return texture;
}

/**
 * @brief Loads the material's texture, from the diffusemap, normalmap, specularmap and tintmap that
 * its collision material resolves, with its heightmap in the normalmap's alpha, in place of any it had.
 */
static void R_LoadMaterialTexture(RenderMaterial *material) {

  const Material *def = material->def;

  material->texture->texture = release(material->texture->texture);

  const bool layered = def->context == ASSET_CONTEXT_TEXTURES ||
                       def->context == ASSET_CONTEXT_MODELS ||
                       def->context == ASSET_CONTEXT_PLAYERS;

  char path[MAX_OS_PATH];
  byte key[16];

  const bool compressed = layered && R_MaterialTextureCompression() && R_MaterialTextureKey(def, key);

  if (compressed) {
    R_MaterialTexturePath(material, path, sizeof(path));

    if (R_LoadSavedMaterialTexture(material, path, key)) {
      $(material->texture->texture, setName, material->texture->media.name);
      return;
    }
  }

  RenderMaterialSurface surfaces[] = {
    { .asset = &def->diffusemap },
    { .asset = &def->normalmap },
    { .asset = &def->specularmap },
    { .asset = &def->tintmap },
    { .asset = &def->heightmap },
  };

  R_LoadMaterialSurfaces(surfaces, layered ? lengthof(surfaces) : 1);

  // a stand-in for a map that would not load is warned of at each load, and so it is never saved
  bool whole = compressed;
  for (size_t i = 0; i < lengthof(surfaces); i++) {
    whole &= !*surfaces[i].asset->path || surfaces[i].surface;
  }

  SDL_Surface *diffusemap = NULL;
  if (*def->diffusemap.path) {
    if ((diffusemap = surfaces[0].surface)) {
      Com_Debug(DEBUG_RENDERER, "Loaded diffusemap %s for %s\n", def->diffusemap.path, def->basename);
    } else {
      if (def->context == ASSET_CONTEXT_PLAYERS) {
        Com_Debug(DEBUG_RENDERER, "Failed to load diffusemap %s for %s\n", def->diffusemap.path, def->basename);
      } else {
        Com_Warn("Failed to load diffusemap %s for %s\n", def->diffusemap.path, def->basename);
      }
      diffusemap = Img_LoadSurface("textures/common/notex");
    }
  } else {
    if (def->context == ASSET_CONTEXT_PLAYERS) {
      // third-party player models frequently omit skins for decorative or FX-only surfaces
      Com_Debug(DEBUG_RENDERER, "Failed to load diffusemap for %s\n", def->basename);
    } else {
      Com_Warn("Failed to load diffusemap for %s\n", def->basename);
    }
    diffusemap = Img_LoadSurface("textures/common/notex");
  }

  const int32_t w = material->texture->width = diffusemap->w;
  const int32_t h = material->texture->height = diffusemap->h;

  material->color = Img_Color(diffusemap);

  const size_t layerSize = w * h * 4;

  if (layered) {

    SDL_Surface *normalmap = NULL;
    if (*def->normalmap.path) {
      normalmap = surfaces[1].surface;
      if (normalmap == NULL) {
        Com_Warn("Failed to load normalmap %s for %s\n", def->normalmap.path, def->basename);
        normalmap = R_CreateMaterialSurface(w, h, MakeColor32(127, 127, 255, 255));
      } else {
        normalmap = R_ResizeMaterialSurface(normalmap, w, h, def->normalmap.path);
      }
    } else {
      normalmap = R_CreateMaterialSurface(w, h, MakeColor32(127, 127, 255, 255));
    }

    // a heightmap of its own is the height that parallax reads, in the normalmap's alpha: a JPEG
    // normalmap has no alpha to hold it
    if (*def->heightmap.path) {
      SDL_Surface *heightmap = surfaces[4].surface;
      if (heightmap == NULL) {
        Com_Warn("Failed to load heightmap %s for %s\n", def->heightmap.path, def->basename);
      } else {
        heightmap = R_ResizeMaterialSurface(heightmap, w, h, def->heightmap.path);

        if (!R_IsOpaqueSurface(normalmap)) {
          Com_Warn("Heightmap %s replaces the height in normalmap %s for %s\n",
                   def->heightmap.path, def->normalmap.path, def->basename);
        }

        Color32 *out = normalmap->pixels;
        const Color32 *in = heightmap->pixels;
        for (int32_t i = 0; i < w * h; i++) {
          out[i].a = in[i].r;
        }

        SDL_DestroySurface(heightmap);
      }
    }

    R_NormalizeMaterialHeightmap(normalmap);

    SDL_Surface *specularmap = NULL;
    if (*def->specularmap.path) {
      specularmap = surfaces[2].surface;
      if (specularmap == NULL) {
        Com_Warn("Failed to load specularmap %s for %s\n", def->specularmap.path, def->basename);
        specularmap = R_CreateSpecularmap(diffusemap, def->specularity);
      } else {
        specularmap = R_ResizeMaterialSurface(specularmap, w, h, def->specularmap.path);
      }
    } else {
      specularmap = R_CreateSpecularmap(diffusemap, def->specularity);
    }

    // few materials have a tintmap, and the rest go without its layer, which would be as large as any other
    SDL_Surface *tintmap = NULL;
    if (*def->tintmap.path) {
      tintmap = surfaces[3].surface;
      if (tintmap == NULL) {
        Com_Warn("Failed to load tintmap %s for %s\n", def->tintmap.path, def->basename);
      } else {
        tintmap = R_ResizeMaterialSurface(tintmap, w, h, def->tintmap.path);
      }
    }

    material->texture->depth = tintmap ? 4 : 3;

    byte *data = malloc(layerSize * material->texture->depth);

    memcpy(data + 0 * layerSize, diffusemap->pixels, layerSize);
    memcpy(data + 1 * layerSize, normalmap->pixels, layerSize);
    memcpy(data + 2 * layerSize, specularmap->pixels, layerSize);
    if (tintmap) {
      memcpy(data + 3 * layerSize, tintmap->pixels, layerSize);
    }

    const int32_t levels = (int32_t) floorf(log2f((float) Mini(w, h))) + 1;

    // BC7 takes whole blocks, so a size that is not a multiple of 4 stays as it is. So does a diffusemap with
    // any transparency: BC7 moves the alpha of texels that sit on an alpha test's cutoff by a step, and a grate
    // has a tenth of them there: e6girdergrate passes 4 points fewer at level 0 (63.3% against 67.3%), and
    // speckles show. The material can not tell, for a map's faces may be alpha-tested where it is not.
    if (whole && !(w % 4) && !(h % 4) && R_IsOpaqueSurface(diffusemap)) {
      material->texture->texture = R_SaveMaterialTexture(material, path, key, data, levels);
    }

    if (material->texture->texture == NULL) {

      material->texture->texture = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
        .type = SDL_GPU_TEXTURETYPE_2D_ARRAY,
        .format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM,
        .width = w,
        .height = h,
        .layer_count_or_depth = material->texture->depth,
        .num_levels = levels,
        .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER | SDL_GPU_TEXTUREUSAGE_COLOR_TARGET,
      }, data);

      CommandBuffer *commands = $(renderContext.device, acquireCommandBuffer);
      $(commands, generateMipmaps, material->texture->texture->texture);
      $(commands, submit);
      release(commands);
    }

    free(data);

    SDL_DestroySurface(normalmap);
    SDL_DestroySurface(specularmap);
    SDL_DestroySurface(tintmap);

  } else {

    material->texture->texture = $(renderContext.device, createTexture, &(SDL_GPUTextureCreateInfo) {
      .type = SDL_GPU_TEXTURETYPE_2D,
      .format = SDL_GPU_TEXTUREFORMAT_R8G8B8A8_UNORM,
      .width = w,
      .height = h,
      .layer_count_or_depth = 1,
      .num_levels = 1,
      .usage = SDL_GPU_TEXTUREUSAGE_SAMPLER,
    }, diffusemap->pixels);
  }

  $(material->texture->texture, setName, material->texture->media.name);

  SDL_DestroySurface(diffusemap);
}

/**
 * @brief Removes the media from the material's dependencies, if none of its stages uses it.
 */
static void R_ReleaseStageMedia(RenderMaterial *material, RenderMedia *media) {

  for (const RenderStage *stage = material->stages; stage; stage = stage->next) {
    if (stage->media == media) {
      return;
    }
  }

  if (material->media.dependencies) {
    ListNode *node = $(material->media.dependencies, nodeForElement, media);
    if (node) {
      $(material->media.dependencies, removeNode, node);
    }
  }
}

/**
 * @brief Loads the image of each of the material's stages whose texture resolved to another path,
 * and releases the one it replaces. The stages are kept, so that a flare that points to one may.
 */
static void R_ReloadMaterialStageImages(RenderMaterial *material) {

  for (RenderStage *stage = material->stages; stage; stage = stage->next) {

    if (stage->media == NULL || stage->media->type != R_MEDIA_IMAGE || !*stage->def->asset.path) {
      continue;
    }

    char key[MAX_QPATH];
    StripExtension(stage->def->asset.path, key, sizeof(key));

    if (!Str_Compare(key, stage->media->name)) {
      continue;
    }

    RenderImage *image = R_LoadImage(stage->def->asset.path, IMG_MATERIAL);
    if (image == NULL) {
      continue;
    }

    RenderMedia *replaced = stage->media;

    stage->media = (RenderMedia *) image;
    R_RegisterDependency((RenderMedia *) material, stage->media);

    R_ReleaseStageMedia(material, replaced);
  }
}

/**
 * @brief Resolves the textures of a material kept from a load pass in another variant again in this
 * one, and loads again those that resolve to other paths: its texture, if its diffusemap, normalmap,
 * heightmap, specularmap or tintmap does, and the image of each stage that does. The material is kept, and so
 * are the models that hold it, and a material with no variant loads nothing.
 */
static void R_ResolveMaterialVariant(RenderMaterial *material) {

  Material *def = material->def;

  const Asset maps[] = { def->diffusemap, def->normalmap, def->heightmap, def->specularmap, def->tintmap };

  const int32_t count = Material_ResolveVariant(def, module.variant);

  Str_Copy(material->variant, module.variant, sizeof(material->variant));

  const Asset *resolved[] = { &def->diffusemap, &def->normalmap, &def->heightmap, &def->specularmap, &def->tintmap };

  for (size_t i = 0; i < lengthof(maps); i++) {
    if (Str_Compare(maps[i].path, resolved[i]->path)) {
      Com_Debug(DEBUG_RENDERER, "Reloading %s for %s\n", resolved[i]->path, def->name);
      R_LoadMaterialTexture(material);
      break;
    }
  }

  R_ReloadMaterialStageImages(material);

  if (count) {
    Com_Debug(DEBUG_RENDERER, "Resolved %d texture(s) of %s in %s\n", count, def->name, material->variant);
  }
}

/**
 * @brief Registers a material's stage media dependencies, and resolves its textures again first if
 * it was kept from a load pass in another variant.
 */
static void R_RegisterMaterial(RenderMedia *self) {
  RenderMaterial *material = (RenderMaterial *) self;

  if (Str_Compare(material->variant, module.variant)) {
    R_ResolveMaterialVariant(material);
  }

  for (RenderStage *stage = material->stages; stage; stage = stage->next) {
    if (stage->media) {
      R_RegisterDependency(self, stage->media);
    }
  }
}

/**
 * @brief Resolves the textures that a renderer material's collision material names, in the load pass's variant.
 */
static void R_ResolveMaterialAssets(RenderMaterial *material) {

  Material_Resolve(material->def);

  if (*module.variant) {
    const int32_t count = Material_ResolveVariant(material->def, module.variant);
    if (count) {
      Com_Debug(DEBUG_RENDERER, "Resolved %d texture(s) of %s in %s\n", count, material->def->name, module.variant);
    }
  }
}

/**
 * @brief Creates a renderer material from a collision material, its textures resolved in the load
 * pass's variant.
 */
static RenderMaterial *R_ResolveMaterial(Material *def) {
  char key[MAX_QPATH];

  Material_Path(def->name, key, sizeof(key), def->context);

  RenderMaterial *material = (RenderMaterial *) R_AllocMedia(key, sizeof(RenderMaterial), R_MEDIA_MATERIAL);
  material->def = def;

  // resolved in the variant below, before it is registered, so that it is not resolved again
  Str_Copy(material->variant, module.variant, sizeof(material->variant));

  material->media.Register = R_RegisterMaterial;
  material->media.Free = R_FreeMaterial;

  R_RegisterMedia((RenderMedia *) material);

  material->texture = (RenderImage *) R_AllocMedia(va("%s_texture", material->media.name), sizeof(RenderImage), R_MEDIA_IMAGE);
  material->texture->type = IMG_MATERIAL;
  material->texture->media.Free = R_FreeImage;

  R_RegisterDependency((RenderMedia *) material, (RenderMedia *) material->texture);

  R_ResolveMaterialAssets(material);

  R_LoadMaterialTexture(material);

  R_ResolveMaterialStages(material);

  return material;
}

/**
 * @brief Frees the render stages of the material and resolves them again from its collision
 * material, after the editor changes its stage list, flags or assets.
 * @remarks The media of the old stages are released as dependencies of the material, so that media
 * which no stage uses any more can be freed, and so that a stage animation that the new stages
 * replace by name is not left in the list after it is freed.
 */
void R_ReloadMaterialStages(RenderMaterial *material) {

  List *dependencies = material->media.dependencies;

  RenderStage *stage = material->stages;
  while (stage) {
    RenderStage *next = stage->next;

    if (stage->media && dependencies) {
      ListNode *node = $(dependencies, nodeForElement, stage->media);
      if (node) {
        $(dependencies, removeNode, node);
      }
    }

    Mem_Free(stage);
    stage = next;
  }

  material->stages = NULL;

  R_ResolveMaterialStages(material);
}

/**
 * @brief Loads the material, or, if it is loaded, reads its file, its textures and its stages' images again. The material is kept, as
 * are the images, and so are the models that hold them, but what it was made from is freed.
 */
RenderMaterial *R_ReloadMaterial(const char *name, AssetContext context) {

  RenderMaterial *material = R_FindMaterial(name, context);
  if (material == NULL) {
    return R_LoadMaterial(name, context);
  }

  Material *def = material->def;

  material->def = Material_Load(def->name, def->context);
  Str_Copy(material->variant, module.variant, sizeof(material->variant));

  R_ResolveMaterialAssets(material);

  R_LoadMaterialTexture(material);

  R_ReloadMaterialStages(material);

  for (const RenderStage *stage = material->stages; stage; stage = stage->next) {

    if (stage->media && stage->media->type == R_MEDIA_ANIMATION) {
      const RenderAnimation *animation = (const RenderAnimation *) stage->media;
      for (int32_t i = 0; i < animation->numFrames; i++) {
        R_ReloadImage((RenderImage *) animation->frames[i]);
      }
    } else if (stage->media) {
      R_ReloadImage((RenderImage *) stage->media);
    }

    if (stage->detail) {
      R_ReloadImage((RenderImage *) stage->detail);
    }
  }

  Material_Free(def);

  return material;
}

/**
 * @brief Populates per-draw material uniforms.
 */
void R_MaterialUniforms(const RenderMaterial *material, int32_t surface, RenderMaterialUniforms *out) {

  const Material *def = material->def;

  memset(out, 0, sizeof(*out));

  // the metal flag is the material's own, so that a map need not be baked again for it
  out->surface = surface | (def->surface & SURF_METAL);
  out->alphaTest = def->alphaTest * r_alphaTest->value;
  out->roughness = def->roughness * r_roughness->value;
  out->specularity = def->specularity * r_specularity->value;
  // The ray offset squares parallax, so scale its square root to reduce relief linearly.
  const float relief = .25f * (R_QualityLevel(r_parallaxQuality) + 1);
  out->parallax = def->parallax * r_parallax->value * sqrtf(relief);
  out->parallaxPlane = def->parallaxPlane;
}

/**
 * @brief Returns a stable drift value for a draw or entity stage.
 */
float R_StageDriftHash(const void *a, const void *b) {
  uint32_t h = (uint32_t) ((uintptr_t) a >> 4) ^ (uint32_t) ((uintptr_t) b >> 4);
  h ^= h >> 16;
  h *= 0x7feb352dU;
  h ^= h >> 15;
  h *= 0x846ca68bU;
  h ^= h >> 16;
  return h / (float) UINT32_MAX;
}

/**
 * @return The weight of a blend factor, given the source color and alpha and a destination color.
 */
static float R_StageBlendWeight(MaterialBlend blend, float color, float alpha, float dest) {
  switch (blend) {
    case BLEND_ZERO:                return 0.f;
    case BLEND_ONE:                 return 1.f;
    case BLEND_SRC_COLOR:           return color;
    case BLEND_ONE_MINUS_SRC_COLOR: return 1.f - color;
    case BLEND_SRC_ALPHA:           return alpha;
    case BLEND_ONE_MINUS_SRC_ALPHA: return 1.f - alpha;
    case BLEND_DST_COLOR:           return dest;
    default:                        return 1.f;
  }
}

/**
 * @brief Finds the stage color and alpha under which @p blend leaves the destination unchanged.
 * @details A stage fades by approaching this value, because what "gone" means depends on the
 * blend function: black for an additive stage, white for a multiplicative one, zero alpha for an
 * alpha blended one. Opaque overwrite (`one zero`) has none, and `false` is returned.
 */
static bool R_StageFadeNeutral(MaterialStageBlend blend, float *color, float *alpha) {

  static const float candidates[] = { 0.f, 1.f, .5f };

  for (size_t i = 0; i < lengthof(candidates); i++) {
    for (size_t j = 0; j < lengthof(candidates); j++) {

      const float c = candidates[i], a = candidates[j];
      bool neutral = true;

      for (float dest = .25f; dest < 1.f; dest += .5f) {
        const float result = c * R_StageBlendWeight(blend.src, c, a, dest) +
                             dest * R_StageBlendWeight(blend.dest, c, a, dest);
        if (fabsf(result - dest) > 1e-4f) {
          neutral = false;
          break;
        }
      }

      if (neutral) {
        *color = c;
        *alpha = a;
        return true;
      }
    }
  }

  return false;
}

/**
 * @brief Populates stage uniforms and resolves stage textures.
 */
bool R_StageUniforms(const RenderView *view, const RenderEntity *entity, const RenderBspDrawElements *draw, const RenderStage *stage,
                     RenderMaterialUniforms *out, SDL_GPUTexture **texture, SDL_GPUTexture **textureNext) {

  const MaterialStage *def = stage->def;

  // a detail stage whose map did not resolve or load has lost STAGE_DETAIL, and is not an ordinary stage: its
  // texture would cover the ground to the end of its fade, which is far worse than no stage
  if (def->detail.size > 0.f && !(stage->flags & STAGE_DETAIL)) {
    return false;
  }

  out->lerp = 0.f;

  out->flags = stage->flags;
  out->color = def->color.vec4;
  out->stOrigin = draw ? draw->stOrigin : Vec2_Zero();
  out->stretch = MakeVec2(def->stretch.amplitude, def->stretch.hz);
  out->scroll = MakeVec2(def->scroll.s, def->scroll.t);
  out->scale = MakeVec2(def->scale.s, def->scale.t);
  out->terrain = MakeVec2(def->terrain.floor, def->terrain.ceil);
  out->warp = MakeVec2(def->warp.hz, def->warp.amplitude);
  out->pulse = def->pulse.hz;
  out->drift = 0.f;
  out->rotate = def->rotate.hz;
  out->dirtmap = def->dirtmap.intensity;
  out->lighting = def->lighting.intensity;
  out->emissive = def->emissive;
  out->shell = def->shell.radius;
  out->envmap = def->envmap.amount;

  out->fadeNear = def->fade.start;
  out->fadeFar = def->fade.end;

  // a detail map covers a square centered on the origin, its first row at the north
  if (stage->flags & STAGE_DETAIL) {
    out->detailX = -def->detail.size * 0.5f;
    out->detailY = def->detail.size * 0.5f;
    out->detailScale = 1.f / def->detail.size;
  }
  // the fog takes its part of every stage, and a fading stage fades, by approaching this value
  if (!R_StageFadeNeutral(def->blend, &out->neutralColor, &out->neutralAlpha)) {
    out->neutralColor = -1.f;
  }

  *texture = NULL;
  *textureNext = NULL;

  // a subview stage names no asset: it draws the layer its face was rendered into, which the
  // shader reads from the subview array. The sampler still needs a binding it will not read.
  //
  // Without a layer -- the cvar off, the pool spent, the face culled, or the view itself a
  // subview -- the stage has nothing to draw, and the shader would paint the placeholder over
  // the surface. This is the same test `R_PushBspSubviewLayer` makes
  if (stage->flags & STAGE_MASK_SUBVIEW) {

    if (draw == NULL || draw->subview == NULL || view->type == VIEW_SUBVIEW) {
      return false;
    }

    if (draw->subview->layer < 0) {
      return false;
    }

    *texture = *textureNext = renderContext.nullTexture->texture;
    return true;
  }

  // nor does a sky's reflection, which reads the level's sky
  if (stage->flags & STAGE_ENVMAP_SKY) {
    *texture = *textureNext = renderContext.nullTexture->texture;
    return true;
  }

  if (stage->media == NULL) {
    return false;
  }

  switch (stage->media->type) {
    case R_MEDIA_IMAGE:
    case R_MEDIA_ATLAS_IMAGE: {
      const RenderImage *image = (const RenderImage *) stage->media;
      if (image->texture) {
        *texture = image->texture->texture;
        *textureNext = image->texture->texture;
      }
    }
      break;

    case R_MEDIA_ANIMATION: {
      const RenderAnimation *animation = (const RenderAnimation *) stage->media;
      if (animation->numFrames == 0) {
        return false;
      }

      int32_t frame;
      float lerp = 0.f;

      if (def->animation.fps == 0.f && entity != NULL) {
        frame = entity->frame;
        if (def->flags & STAGE_ANIM_LERP) {
          lerp = entity->lerp;
        }
      } else {
        const float drift = def->animation.drift * R_StageDriftHash(entity ? (const void *) entity : (const void *) draw, stage);
        const float frameF = (view->ticks / 1000.f + drift) * def->animation.fps;
        frame = (int32_t) frameF;
        if (def->flags & STAGE_ANIM_LERP) {
          lerp = frameF - floorf(frameF);
        }
      }

      const RenderImage *cur = animation->frames[((frame % animation->numFrames) + animation->numFrames) % animation->numFrames];
      *texture = cur->texture ? cur->texture->texture : NULL;

      if (def->flags & STAGE_ANIM_LERP) {
        const RenderImage *next = animation->frames[(((frame + 1) % animation->numFrames) + animation->numFrames) % animation->numFrames];
        *textureNext = next->texture ? next->texture->texture : NULL;
        out->lerp = lerp;
      } else {
        *textureNext = *texture;
      }
    }
      break;

    default:
      return false;
  }

  // a detail stage reads its map in the next frame's place: it has no animation
  if ((stage->flags & STAGE_DETAIL) && stage->detail) {
    const RenderImage *map = (const RenderImage *) stage->detail;
    *textureNext = map->texture ? map->texture->texture : NULL;
  }

  return *texture != NULL && *textureNext != NULL;
}

/**
 * @brief The textures that a material's folded stages are drawn with: the detail stage's, its map, and the darkening stages'.
 * @return True if the material folds, and each of them has loaded.
 */
bool R_MaterialFolds(const RenderMaterial *material, SDL_GPUTexture *textures[3]) {

  if (!material->fold.flags) {
    return false;
  }

  textures[0] = textures[1] = textures[2] = renderContext.nullTexture->texture;

  if (material->fold.detail) {
    const RenderImage *tile = (const RenderImage *) material->fold.detail->media;
    const RenderImage *map = (const RenderImage *) material->fold.detail->detail;

    if (!tile->texture || !map->texture) {
      return false;
    }

    textures[0] = tile->texture->texture;
    textures[1] = map->texture->texture;
  }

  const RenderStage *darken = material->fold.darken[0];
  if (darken) {
    const RenderImage *image = (const RenderImage *) darken->media;

    if (!image->texture) {
      return false;
    }

    textures[2] = image->texture->texture;
  }

  return true;
}

/**
 * @brief Populates the uniforms of a draw whose material's stages are folded into its base pass.
 * @param distance The distance from the eye to the block that holds the draw, by which a stage that fades is left out where the
 * block lies wholly beyond it.
 * @return The folded stages that the draw has (`MATERIAL_FOLD_*`), which are none if the block is past all of them.
 */
int32_t R_FoldUniforms(const RenderMaterial *material, int32_t surface, float distance, RenderMaterialUniforms *out) {

  R_MaterialUniforms(material, surface, out);

  int32_t fold = 0;

  for (int32_t i = 0; i < 2; i++) {

    const RenderStage *stage = material->fold.darken[i];
    if (stage == NULL) {
      continue;
    }

    const MaterialStage *def = stage->def;
    const bool fades = (stage->flags & STAGE_FADE) != 0;

    if (fades && distance > def->fade.end) {
      continue;
    }

    out->foldDarken[i] = MakeVec4(
      (stage->flags & STAGE_SCALE_S) ? def->scale.s : 1.f,
      (stage->flags & STAGE_SCALE_T) ? def->scale.t : 1.f,
      fades ? def->fade.start : 0.f,
      fades ? def->fade.end : 0.f);

    fold |= MATERIAL_FOLD_DARKEN_0 << i;
  }

  const RenderStage *detail = material->fold.detail;
  if (detail) {

    const MaterialStage *def = detail->def;

    if (!(detail->flags & STAGE_FADE) || distance <= def->fade.end) {

      out->color = def->color.vec4;
      out->lighting = def->lighting.intensity;
      out->fadeNear = def->fade.start;
      out->fadeFar = (detail->flags & STAGE_FADE) ? def->fade.end : 0.f;

      out->detailX = -def->detail.size * 0.5f;
      out->detailY = def->detail.size * 0.5f;
      out->detailScale = 1.f / def->detail.size;

      fold |= MATERIAL_FOLD_DETAIL | (material->fold.flags & MATERIAL_FOLD_DETAIL_COLOR);
    }
  }

  out->fold = fold;

  return fold & (MATERIAL_FOLD_DARKEN_0 | MATERIAL_FOLD_DARKEN_1 | MATERIAL_FOLD_DETAIL);
}

/**
 * @brief Finds an existing material for the specified name and context.
 */
RenderMaterial *R_FindMaterial(const char *name, AssetContext context) {
  char key[MAX_QPATH];
  char basename[MAX_QPATH];
  
  StripExtension(name, basename, sizeof(basename));
  Material_Path(basename, key, sizeof(key), context);

  return (RenderMaterial *) R_FindMedia(key, R_MEDIA_MATERIAL);
}

/**
 * @brief Loads a material for the specified asset name and context.
 */
RenderMaterial *R_LoadMaterial(const char *name, AssetContext context) {

  if (name == NULL || *name == '\0') {
    Com_Warn("Empty material name\n");
    return NULL;
  }

  RenderMaterial *material = R_FindMaterial(name, context);
  if (material == NULL) {

    Material *def = Material_Load(name, context);

    material = R_ResolveMaterial(def);
  }

  assert(material->def);

  return material;
}

/**
 * @brief Saves one dirty material during enumeration.
 */
static void R_SaveMaterials_enumerator(const RenderMedia *media, void *data) {

  if (media->type == R_MEDIA_MATERIAL) {
    RenderMaterial *material = (RenderMaterial *) media;
    if (material->def->dirty) {
      if (Material_Save(material->def)) {
        material->def->dirty = false;
        (*(int32_t *) data)++;
      }
    }
  }
}

/**
 * @brief Saves all dirty materials.
 */
void R_SaveMaterials_f(void) {

  int32_t count = 0;

  R_EnumerateMedia(R_SaveMaterials_enumerator, &count);

  Com_Print("Saved %d material(s)\n", count);
}
