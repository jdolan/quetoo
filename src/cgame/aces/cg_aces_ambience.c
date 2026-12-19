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

#include "cg_aces_ambience.h"

/**
 * @brief The engine's power, at full, takes this much of an ambient sound; and the speed over the
 * ground, between the first and the second, in metres per second, this much more.
 */
#define CG_AMBIENT_ENGINE_POWER .5f
#define CG_AMBIENT_SPEED_HEARD 8.f
#define CG_AMBIENT_SPEED_DROWNED 30.f
#define CG_AMBIENT_SPEED_SHARE .6f

/**
 * @see cg_aces_ambience.h
 */
float Cg_AmbientSeasonShare(const char *seasons, const char *season) {

  if (!seasons || !*seasons) {
    return 1.f;
  }

  const size_t length = strlen(season);

  for (const char *c = seasons; *c;) {

    while (*c == ' ' || *c == '\t') {
      c++;
    }

    const char *word = c;
    while (*c && *c != ' ' && *c != '\t' && *c != ':') {
      c++;
    }

    const bool match = (size_t) (c - word) == length && !strncmp(word, season, length);

    float share = 1.f;
    if (*c == ':') {
      char *end;
      share = strtof(c + 1, &end);
      c = end;
    }

    if (match) {
      return Clampf01(share);
    }

    while (*c && *c != ' ' && *c != '\t') {
      c++;
    }
  }

  return 0.f;
}

/**
 * @see cg_aces_ambience.h
 */
float Cg_AmbientEngineShare(float power, float speed) {

  const float s = Clampf01((speed - CG_AMBIENT_SPEED_HEARD) / (CG_AMBIENT_SPEED_DROWNED - CG_AMBIENT_SPEED_HEARD));
  const float flying = s * s * (3.f - 2.f * s);

  return (1.f - CG_AMBIENT_ENGINE_POWER * Clampf01(power)) * (1.f - CG_AMBIENT_SPEED_SHARE * flying);
}
