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
    sscanf(string, "%f %f %f %d %f %lf %lf %u", &clouds.cover, &clouds.base, &clouds.top, &clouds.seed,
           &clouds.overcast, &clouds.runX, &clouds.runY, &clouds.runTime);
  }

  clouds.cover = Clampf01(clouds.cover);
  clouds.overcast = Clampf01(clouds.overcast);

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
  field->time = 0;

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
    cloud->drift = Vec3_Zero();
    cloud->opacity = 1.f;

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
 * @return The value wrapped into `[0, size)`.
 */
static double Weather_Wrap(double value, double size) {

  const double wrapped = fmod(value, size);

  return wrapped < 0. ? wrapped + size : wrapped;
}

/**
 * @see bg_clouds.h
 */
Vec3d Weather_CloudRun(const WeatherClouds *clouds, const PMoveWind *wind, uint32_t time) {

  const double seconds = ((int64_t) time - (int64_t) clouds->runTime) * .001;
  const double speed = Maxf(wind->speed, 0.f);

  const double yaw = Radians(wind->angle);

  return MakeVec3d(clouds->runX + cos(yaw) * speed * seconds, clouds->runY + sin(yaw) * speed * seconds, 0.);
}

/**
 * @see bg_clouds.h
 */
Vec3d Weather_CloudDrift(const WeatherCloudField *field, const PMoveWind *wind, uint32_t time) {

  const Vec3d run = Weather_CloudRun(&field->clouds, wind, time);

  // the mean wind at the clouds' bases, above the world's floor, which is above the height to which
  // the wind grows for any cloud that it carries, as a multiple of the wind at 10 m
  const double profile = Pm_WindProfile(field->clouds.base - field->bounds.mins.z);

  return MakeVec3d(run.x * profile, run.y * profile, 0.);
}

/**
 * @see bg_clouds.h
 */
void Weather_DriftCloudField(WeatherCloudField *field, const PMoveWind *wind, uint32_t time) {

  field->time = time;

  // every cloud's base is the field's, so that the wind carries each alike
  const Vec3d drift = Weather_CloudDrift(field, wind, time);

  const double yaw = Radians(wind->angle);
  const double dx = cos(yaw), dy = sin(yaw);

  const Vec3 mins = field->bounds.mins, size = Box3_Size(field->bounds);

  WeatherCloud *cloud = field->cloud;
  for (int32_t i = 0; i < field->numClouds; i++, cloud++) {

    if (size.x <= 0.f || size.y <= 0.f) {
      cloud->drift = Vec3_Zero();
      cloud->opacity = 1.f;
      continue;
    }

    const double x = mins.x + Weather_Wrap(cloud->center.x - mins.x + drift.x, size.x);
    const double y = mins.y + Weather_Wrap(cloud->center.y - mins.y + drift.y, size.y);

    cloud->drift = MakeVec3((float) (x - cloud->center.x), (float) (y - cloud->center.y), 0.f);

    // it fades out as it nears an edge that the wind's heading carries it across, and in from the
    // other; in a calm too, so that the wind may rise or fall without fading any at once
    double edge = WEATHER_CLOUD_WRAP_MARGIN;
    if (fabs(dx) > 1e-3) {
      edge = fmin(edge, fmin(x - mins.x, mins.x + size.x - x));
    }
    if (fabs(dy) > 1e-3) {
      edge = fmin(edge, fmin(y - mins.y, mins.y + size.y - y));
    }

    const float t = Clampf01((float) (edge / WEATHER_CLOUD_WRAP_MARGIN));
    cloud->opacity = t * t * (3.f - 2.f * t);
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

    if (cloud->opacity <= 0.f) {
      continue;
    }

    if (!Weather_SegmentIntersectsBox(a, dir, length, Box3_Translate(cloud->bounds, cloud->drift))) {
      continue;
    }

    const Vec4 *puff = field->puffs + cloud->firstPuff;
    for (int32_t j = 0; j < cloud->numPuffs; j++, puff++) {

      const float core = puff->w * WEATHER_PUFF_CORE;
      const Vec3 toCenter = Vec3_Subtract(Vec3_Add(puff->xyz, cloud->drift), a);

      const float along = Vec3_Dot(toCenter, dir);
      const float across = Vec3_Dot(toCenter, toCenter) - along * along;
      if (across >= core * core) {
        continue;
      }

      const float half = sqrtf(core * core - across);
      const float enter = Maxf(0.f, along - half), leave = Minf(length, along + half);
      if (leave > enter) {
        depth += (leave - enter) * cloud->opacity;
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
float Weather_CloudTransmission(float depth) {
  return expf(-3.f * Maxf(depth, 0.f) / WEATHER_CLOUD_OPAQUE);
}

/**
 * @see bg_clouds.h
 */
Box3 Weather_CloudExtents(const WeatherCloudField *field) {

  float reach = 0.f;

  const WeatherCloud *cloud = field->cloud;
  for (int32_t i = 0; i < field->numClouds; i++, cloud++) {
    reach = Maxf(reach, Maxf(Maxf(cloud->center.x - cloud->bounds.mins.x, cloud->bounds.maxs.x - cloud->center.x),
                             Maxf(cloud->center.y - cloud->bounds.mins.y, cloud->bounds.maxs.y - cloud->center.y)));
  }

  Box3 extents = field->bounds;

  extents.mins.x -= reach;
  extents.mins.y -= reach;
  extents.maxs.x += reach;
  extents.maxs.y += reach;

  return extents;
}

/**
 * @see bg_clouds.h
 */
void Weather_CloudDepthMap(const WeatherCloudField *field, const Vec3 dir, const Box3 bounds, int32_t size, float *depth) {

  memset(depth, 0, size * size * sizeof(*depth));

  // a light at the horizon would cast each puff's shadow across leagues, and past what a texel
  // index holds
  if (size < 3 || dir.z < .01f) {
    return;
  }

  const float width = (bounds.maxs.x - bounds.mins.x) / size;
  const float height = (bounds.maxs.y - bounds.mins.y) / size;
  if (width <= 0.f || height <= 0.f) {
    return;
  }

  // how far across the plane the line toward the light runs, for each metre that it rises
  const float kx = dir.x / dir.z, ky = dir.y / dir.z;

  // a sphere's shadow along the light, on the plane, is an ellipse, as long across the light as the
  // sphere is broad, and longer along it as the light is low: these are its reach across the axes
  const float ex = sqrtf(1.f + kx * kx), ey = sqrtf(1.f + ky * ky);

  const float base = field->clouds.base;

  const WeatherCloud *cloud = field->cloud;
  for (int32_t i = 0; i < field->numClouds; i++, cloud++) {

    if (cloud->opacity <= 0.f) {
      continue;
    }

    const Vec4 *puff = field->puffs + cloud->firstPuff;
    for (int32_t j = 0; j < cloud->numPuffs; j++, puff++) {

      const float core = puff->w * WEATHER_PUFF_CORE;

      // its heart, carried along the line toward the light to the plane, which is no nearer to or
      // farther from a line parallel to it than the heart is
      const Vec3 center = Vec3_Add(puff->xyz, cloud->drift);
      const float cx = center.x - kx * (center.z - base);
      const float cy = center.y - ky * (center.z - base);

      // the texels whose centres the ellipse may hold, within the map's clear edge
      const int32_t x0 = Maxi(1, (int32_t) ceilf((cx - core * ex - bounds.mins.x) / width - .5f));
      const int32_t x1 = Mini(size - 2, (int32_t) floorf((cx + core * ex - bounds.mins.x) / width - .5f));
      const int32_t y0 = Maxi(1, (int32_t) ceilf((cy - core * ey - bounds.mins.y) / height - .5f));
      const int32_t y1 = Mini(size - 2, (int32_t) floorf((cy + core * ey - bounds.mins.y) / height - .5f));

      for (int32_t y = y0; y <= y1; y++) {

        const float wy = bounds.mins.y + (y + .5f) * height - cy;

        float *out = depth + y * size;
        for (int32_t x = x0; x <= x1; x++) {

          const float wx = bounds.mins.x + (x + .5f) * width - cx;

          // the square of the distance from the heart to the line through the texel toward the light
          const float along = wx * dir.x + wy * dir.y;
          const float across = wx * wx + wy * wy - along * along;
          if (across >= core * core) {
            continue;
          }

          out[x] += 2.f * sqrtf(core * core - across) * cloud->opacity;
        }
      }
    }
  }
}

/**
 * @see bg_clouds.h
 */
void Weather_CloudShadowMap(const WeatherCloudField *field, const Vec3 dir, const Box3 bounds, int32_t size,
                            float *depth, uint8_t *texels) {

  assert(size <= WEATHER_CLOUD_SHADOW_MAX_SIZE);

  Weather_CloudDepthMap(field, dir, bounds, size, depth);

  // the light that passes, softened across the rows, in place, and then down the columns, by a
  // binomial kernel, whose deviation is a texel
  static const float kernel[5] = { 1.f / 16.f, 4.f / 16.f, 6.f / 16.f, 4.f / 16.f, 1.f / 16.f };

  float row[WEATHER_CLOUD_SHADOW_MAX_SIZE + 4];

  for (int32_t y = 0; y < size; y++) {
    float *in = depth + y * size;

    for (int32_t x = 0; x < size; x++) {
      row[x + 2] = Weather_CloudTransmission(in[x]);
    }

    row[0] = row[1] = row[size + 2] = row[size + 3] = 1.f;

    for (int32_t x = 0; x < size; x++) {
      in[x] = kernel[0] * row[x] + kernel[1] * row[x + 1] + kernel[2] * row[x + 2] + kernel[3] * row[x + 3] + kernel[4] * row[x + 4];
    }
  }

  for (int32_t y = 0; y < size; y++) {

    const float *in[5];
    for (int32_t i = 0; i < 5; i++) {
      const int32_t r = y + i - 2;
      in[i] = r >= 0 && r < size ? depth + r * size : NULL;
    }

    uint8_t *out = texels + y * size;
    for (int32_t x = 0; x < size; x++) {

      float light = 0.f;
      for (int32_t i = 0; i < 5; i++) {
        light += kernel[i] * (in[i] ? in[i][x] : 1.f);
      }

      out[x] = (uint8_t) (Clampf01(light) * 255.f + .5f);
    }
  }

  // and the edge clear, that a sampler clamped to it finds no cloud beyond the map
  for (int32_t i = 0; i < size; i++) {
    texels[i] = texels[(size - 1) * size + i] = 255;
    texels[i * size] = texels[i * size + size - 1] = 255;
  }
}

/**
 * @see bg_clouds.h
 */
float Weather_CloudDensity(const WeatherCloudField *field, const Vec3 point, float reach) {

  float density = 0.f;

  const WeatherCloud *cloud = field->cloud;
  for (int32_t i = 0; i < field->numClouds; i++, cloud++) {

    if (cloud->opacity <= 0.f) {
      continue;
    }

    const float margin = (reach - 1.f) * cloud->radius;
    if (!Box3_ContainsPoint(Box3_Expand(Box3_Translate(cloud->bounds, cloud->drift), Maxf(margin, 0.f)), point)) {
      continue;
    }

    const Vec4 *puff = field->puffs + cloud->firstPuff;
    for (int32_t j = 0; j < cloud->numPuffs; j++, puff++) {

      const float d = Vec3_Distance(point, Vec3_Add(puff->xyz, cloud->drift)) / (puff->w * reach);
      if (d < 1.f) {
        const float t = Clampf01((1.f - d) / (1.f - .6f));
        density = Maxf(density, t * t * (3.f - 2.f * t) * cloud->opacity);
      }
    }
  }

  return density;
}
