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

#include "cg_local.h"
#include "cg_entity_instance.h"
#include "cg_grass.h"

/**
 * @brief The edge of the grid cell in which models that stand in no BSP block are instanced together.
 */
#define CG_INSTANCED_CELL 2048.f

/**
 * @see cg_entity_instance.h
 */
int64_t Cg_EntityInstancedKey(const Vec3 point, float cell) {

  if (cell <= 0.f) {
    const RenderBspModel *bsp = cgi.WorldModel()->bsp;

    const RenderBspBlock *block = bsp->blocks;
    for (int32_t i = 0; i < bsp->numBlocks; i++, block++) {
      if (Box3_ContainsPoint(block->node->bounds, point)) {
        return i;
      }
    }

    cell = CG_INSTANCED_CELL;
  }

  const int64_t x = (int64_t) floorf(point.x / cell), y = (int64_t) floorf(point.y / cell);

  return -1 - ((((x + 0x8000) & 0xffff) << 16) | ((y + 0x8000) & 0xffff));
}

/**
 * @see cg_entity_instance.h
 */
int32_t Cg_MaskChannel(const Entity *channel) {

  const char *channels = "rgb";
  const char *c = (channel->parsed & ENTITY_STRING) ? strchr(channels, tolower(*channel->string)) : NULL;

  return c && *c ? (int32_t) (c - channels) : 1;
}

/**
 * @see cg_entity_instance.h
 */
byte *Cg_LoadMask(const char *name, int32_t channel, void *owner, int32_t *width, int32_t *height) {

  SDL_Surface *surface = cgi.LoadSurface(name);
  if (!surface) {
    return NULL;
  }

  byte *mask = cgi.LinkMalloc(surface->w * surface->h, owner);

  const byte *pixels = surface->pixels;
  for (int32_t y = 0; y < surface->h; y++) {
    for (int32_t x = 0; x < surface->w; x++) {
      mask[y * surface->w + x] = pixels[y * surface->pitch + x * 4 + channel];
    }
  }

  *width = surface->w;
  *height = surface->h;

  SDL_DestroySurface(surface);

  return mask;
}

/**
 * @see cg_entity_instance.h
 */
byte *Cg_LoadColorMap(const char *name, void *owner, int32_t *width, int32_t *height) {

  // a colour map is a texture, the ground's, say, and so loads in the level's variant, where it has
  // one, as the ground does: grass in a season is tinted by that season's ground
  SDL_Surface *surface = NULL;

  const char *variant = Cg_MaterialVariant();
  if (variant && *variant) {
    char stripped[MAX_QPATH];
    StripExtension(name, stripped, sizeof(stripped));

    surface = cgi.LoadSurface(va("%s_%s", stripped, variant));
  }

  if (!surface) {
    surface = cgi.LoadSurface(name);
  }

  if (!surface) {
    return NULL;
  }

  Cg_ColorMapSize(surface->w, surface->h, GRASS_COLORMAP_SIZE, width, height);

  byte *colormap = cgi.LinkMalloc((size_t) *width * *height * 3, owner);

  Cg_ColorMapShrink(surface->pixels, surface->pitch, 4, surface->w, surface->h, colormap, *width, *height);

  SDL_DestroySurface(surface);

  return colormap;
}
