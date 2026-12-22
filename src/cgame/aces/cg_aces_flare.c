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

#include "cg_aces_flare.h"

/**
 * @return A number in [0, 1], the same for the same input, and unrelated to its neighbours'.
 */
static float Cg_FlareHash(uint32_t i) {

  i = (i ^ 61u) ^ (i >> 16);
  i *= 9u;
  i ^= i >> 4;
  i *= 0x27d4eb2du;
  i ^= i >> 15;

  return (i & 0xffff) / 65535.f;
}

/**
 * @see cg_aces_flare.h
 */
float Cg_FlareBrightness(uint32_t time, int32_t number) {

  time += (uint32_t) number * 7919u;

  const float t = MILLIS_TO_SECONDS(time % 600000u) * 2.f * (float) M_PI;

  const float waves = .5f * sinf(t * 3.1f) + .3f * sinf(t * 7.3f) + .2f * sinf(t * 13.7f);

  const uint32_t step = time / CG_FLARE_SPUTTER_INTERVAL;
  const float ease = (time % CG_FLARE_SPUTTER_INTERVAL) / (float) CG_FLARE_SPUTTER_INTERVAL;
  const float sputter = Mixf(Cg_FlareHash(step), Cg_FlareHash(step + 1), ease);

  return 1.f + .25f * waves + .7f * (sputter - .5f);
}

/**
 * @see cg_aces_flare.h
 */
int32_t Cg_FlareTrail(Vec3 *trail, const Vec3 origin, Vec3 *puffs) {

  const float distance = Vec3_Distance(*trail, origin);
  if (distance < CG_FLARE_TRAIL_SPACING) {
    return 0;
  }

  const Vec3 dir = Vec3_Scale(Vec3_Subtract(origin, *trail), 1.f / distance);
  const int32_t count = (int32_t) (distance / CG_FLARE_TRAIL_SPACING);

  const int32_t laid = Mini(count, CG_FLARE_TRAIL_PUFFS);
  for (int32_t i = 0; i < laid; i++) {
    puffs[i] = Vec3_Fmaf(*trail, (i + Randomf()) * CG_FLARE_TRAIL_SPACING, dir);
  }

  *trail = count > CG_FLARE_TRAIL_PUFFS ? origin : Vec3_Fmaf(*trail, count * CG_FLARE_TRAIL_SPACING, dir);

  return laid;
}
