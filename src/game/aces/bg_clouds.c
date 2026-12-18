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

#include "bg_clouds.h"

/**
 * @see bg_clouds.h
 */
WeatherClouds Weather_ParseClouds(const char *string) {

  WeatherClouds clouds = { .base = WEATHER_CLOUD_BASE, .top = WEATHER_CLOUD_TOP };

  if (string && *string) {
    sscanf(string, "%f %f %f %d", &clouds.cover, &clouds.base, &clouds.top, &clouds.seed);
  }

  clouds.cover = Clampf01(clouds.cover);

  return clouds;
}

/**
 * @brief The field's own generator, a xorshift, so that every build of it draws the same numbers.
 * @return The next number, from 0 up to 1.
 */
static float Weather_Random(uint32_t *state) {

  uint32_t x = *state;
  x ^= x << 13;
  x ^= x >> 17;
  x ^= x << 5;
  *state = x;

  return (x >> 8) / 16777216.f;
}

/**
 * @return A number from the generator between the two.
 */
static float Weather_RandomRange(uint32_t *state, float min, float max) {
  return min + (max - min) * Weather_Random(state);
}

/**
 * @brief A point from the generator in the unit disc, by rejection, which needs no trigonometry, so
 * that it is the same wherever it is built.
 */
static void Weather_RandomDisc(uint32_t *state, float *u, float *v) {

  do {
    *u = Weather_RandomRange(state, -1.f, 1.f);
    *v = Weather_RandomRange(state, -1.f, 1.f);
  } while (*u * *u + *v * *v > 1.f);
}

/**
 * @see bg_clouds.h
 */
void Weather_BuildCloudField(const WeatherClouds *clouds, const Box3 bounds, WeatherCloudField *field) {

  field->clouds = *clouds;
  field->bounds = bounds;
  field->numClouds = 0;
  field->numPuffs = 0;

  const float thickness = clouds->top - clouds->base;
  if (clouds->cover <= 0.f || thickness <= 0.f) {
    return;
  }

  uint32_t state = (uint32_t) clouds->seed * 2654435761u ^ 0x5bd1e995u;
  if (!state) {
    state = 1;
  }

  const Vec3 size = Box3_Size(bounds);
  const float area = size.x * size.y;
  const float target = Clampf01(clouds->cover) * area;

  // each cloud as broad as it is tall, or broader, though a shallow layer still makes clouds of size
  const float scale = Clampf(thickness, 300.f, 1500.f);

  float covered = 0.f;
  while (covered < target && field->numClouds < WEATHER_MAX_CLOUDS) {

    // many small clouds and a few great ones, and the greater the taller, as a field of cumulus grows
    const float size = Weather_Random(&state);
    const float radius = (.12f + .6f * size * size) * scale + 120.f;
    const float height = Clampf((.3f + .7f * size) * Weather_RandomRange(&state, .8f, 1.2f), .25f, 1.f) * thickness;

    const int32_t numPuffs = 16 + (int32_t) (radius / 40.f);
    if (field->numPuffs + numPuffs > WEATHER_MAX_PUFFS) {
      break;
    }

    WeatherCloud *cloud = &field->cloud[field->numClouds++];

    cloud->center = MakeVec3(Weather_RandomRange(&state, bounds.mins.x, bounds.maxs.x),
                             Weather_RandomRange(&state, bounds.mins.y, bounds.maxs.y),
                             clouds->base);
    cloud->radius = radius;
    cloud->height = height;
    cloud->bounds = Box3_Null();
    cloud->firstPuff = field->numPuffs;
    cloud->numPuffs = numPuffs;

    for (int32_t i = 0; i < numPuffs; i++) {

      float u, v;
      Weather_RandomDisc(&state, &u, &v);

      float r, spread, z;

      // the first two fifths lie along the base, which is flat beneath them; the rest heap up into a dome
      if (i < numPuffs * 2 / 5) {
        r = radius * Weather_RandomRange(&state, .28f, .4f);
        spread = radius - r;
        z = clouds->base + .55f * r;
      } else {
        const float up = Weather_Random(&state);
        r = radius * Weather_RandomRange(&state, .25f, .42f) * (1.f - .35f * up);
        spread = (radius - r) * .9f * sqrtf(Maxf(0.f, 1.f - up * up));
        z = clouds->base + .55f * r + Maxf(0.f, height - 1.1f * r) * up;
      }

      const Vec3 center = MakeVec3(cloud->center.x + u * spread, cloud->center.y + v * spread, z);

      field->puffs[field->numPuffs++] = Vec3_ToVec4(center, r);
      cloud->bounds = Box3_Union(cloud->bounds, Box3_FromCenterRadius(center, r));
    }

    covered += (float) M_PI * radius * radius;
  }
}

/**
 * @return True if the segment, from its start along its unit direction for its length, passes
 * through the box.
 */
static bool Weather_SegmentIntersectsBox(const Vec3 start, const Vec3 dir, float length, const Box3 box) {

  float enter = 0.f, leave = length;

  for (int32_t i = 0; i < 3; i++) {
    if (fabsf(dir.xyz[i]) < 1e-6f) {
      if (start.xyz[i] < box.mins.xyz[i] || start.xyz[i] > box.maxs.xyz[i]) {
        return false;
      }
      continue;
    }

    float t0 = (box.mins.xyz[i] - start.xyz[i]) / dir.xyz[i];
    float t1 = (box.maxs.xyz[i] - start.xyz[i]) / dir.xyz[i];
    if (t0 > t1) {
      const float t = t0;
      t0 = t1;
      t1 = t;
    }

    enter = Maxf(enter, t0);
    leave = Minf(leave, t1);

    if (enter > leave) {
      return false;
    }
  }

  return true;
}

/**
 * @brief The share of a puff's radius that is its core, which hides what is behind it: the rest is
 * the thin vapor of its edge.
 */
#define WEATHER_PUFF_CORE .85f

/**
 * @see bg_clouds.h
 */
float Weather_CloudDepth(const WeatherCloudField *field, const Vec3 a, const Vec3 b) {

  float length;
  const Vec3 dir = Vec3_NormalizeLength(Vec3_Subtract(b, a), &length);
  if (length <= 0.f) {
    return 0.f;
  }

  float depth = 0.f;

  const WeatherCloud *cloud = field->cloud;
  for (int32_t i = 0; i < field->numClouds; i++, cloud++) {

    if (!Weather_SegmentIntersectsBox(a, dir, length, cloud->bounds)) {
      continue;
    }

    const Vec4 *puff = field->puffs + cloud->firstPuff;
    for (int32_t j = 0; j < cloud->numPuffs; j++, puff++) {

      const float core = puff->w * WEATHER_PUFF_CORE;
      const Vec3 toCenter = Vec3_Subtract(puff->xyz, a);

      const float along = Vec3_Dot(toCenter, dir);
      const float across = Vec3_Dot(toCenter, toCenter) - along * along;
      if (across >= core * core) {
        continue;
      }

      const float half = sqrtf(core * core - across);
      const float enter = Maxf(0.f, along - half), leave = Minf(length, along + half);
      if (leave > enter) {
        depth += leave - enter;
      }
    }
  }

  return depth;
}

/**
 * @see bg_clouds.h
 */
bool Weather_CloudsHide(const WeatherCloudField *field, const Vec3 a, const Vec3 b) {
  return Weather_CloudDepth(field, a, b) > WEATHER_CLOUD_OPAQUE;
}

/**
 * @see bg_clouds.h
 */
float Weather_CloudDensity(const WeatherCloudField *field, const Vec3 point, float reach) {

  float density = 0.f;

  const WeatherCloud *cloud = field->cloud;
  for (int32_t i = 0; i < field->numClouds; i++, cloud++) {

    const float margin = (reach - 1.f) * cloud->radius;
    if (!Box3_ContainsPoint(Box3_Expand(cloud->bounds, Maxf(margin, 0.f)), point)) {
      continue;
    }

    const Vec4 *puff = field->puffs + cloud->firstPuff;
    for (int32_t j = 0; j < cloud->numPuffs; j++, puff++) {

      const float d = Vec3_Distance(point, puff->xyz) / (puff->w * reach);
      if (d < 1.f) {
        const float t = Clampf01((1.f - d) / (1.f - .6f));
        density = Maxf(density, t * t * (3.f - 2.f * t));
      }
    }
  }

  return density;
}
