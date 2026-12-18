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

#include "bg_weather.h"

/**
 * @brief The seasons, and the day of the year that stands for each: the middle of its months, as the
 * weather counts them, so that summer's sun is July's and autumn's October's.
 */
static const struct {
  const char *name;
  int32_t day;
} seasons[] = {
  { "winter", 15 },
  { "spring", 105 },
  { "summer", 196 },
  { "autumn", 288 },
  { "fall", 288 },
};

/**
 * @see bg_weather.h
 */
bool Weather_ParseTime(const char *string, float *hours) {

  if (!string) {
    return false;
  }

  int32_t h, m = 0;
  char trailing;

  const int32_t count = sscanf(string, "%d:%d%c", &h, &m, &trailing);
  if (count < 1 || count > 2 || h < 0 || h > 24 || m < 0 || m > 59 || (h == 24 && m)) {
    return false;
  }

  if (count == 1 && strchr(string, ':')) {
    return false;
  }

  *hours = h + m / 60.f;
  return true;
}

/**
 * @see bg_weather.h
 */
bool Weather_ParseSeason(const char *string, int32_t *day) {

  if (!string) {
    return false;
  }

  for (size_t i = 0; i < lengthof(seasons); i++) {
    if (!Str_CaseCompare(string, seasons[i].name)) {
      *day = seasons[i].day;
      return true;
    }
  }

  return false;
}

/**
 * @see bg_weather.h
 */
const char *Weather_SeasonName(int32_t day) {

  // the seasons as the months count them: winter is December to February, and so on
  if (day < 60 || day >= 335) {
    return "winter";
  } else if (day < 152) {
    return "spring";
  } else if (day < 244) {
    return "summer";
  } else {
    return "autumn";
  }
}

/**
 * @see bg_weather.h
 */
float Weather_Declination(int32_t day) {
  return -23.44f * cosf(2.f * (float) M_PI / 365.f * (day + 10));
}

/**
 * @see bg_weather.h
 */
Vec3 Weather_SunDirection(float hours, int32_t day, float latitude) {

  const float hourAngle = Radians(15.f * (hours - 12.f));
  const float declination = Radians(Weather_Declination(day));
  const float phi = Radians(latitude);

  // the sun on the celestial sphere, turned into the sky of the latitude: east, north and up
  const Vec3 dir = MakeVec3(
    -cosf(declination) * sinf(hourAngle),
    sinf(declination) * cosf(phi) - cosf(declination) * cosf(hourAngle) * sinf(phi),
    sinf(declination) * sinf(phi) + cosf(declination) * cosf(hourAngle) * cosf(phi)
  );

  return Vec3_Normalize(dir);
}

/**
 * @see bg_weather.h
 */
float Weather_SunElevation(const Vec3 direction) {
  return Degrees(asinf(Clampf(direction.z, -1.f, 1.f)));
}

/**
 * @see bg_weather.h
 */
void Weather_Daylight(const WeatherSun *sun, float *dawn, float *dusk) {

  const float declination = Radians(Weather_Declination(sun->day));
  const float phi = Radians(sun->latitude);
  const float elevation = Radians(WEATHER_DAWN_ELEVATION);

  // the hour angle at which the sun crosses the elevation of dawn, either side of noon
  const float cosHourAngle = (sinf(elevation) - sinf(phi) * sinf(declination)) / (cosf(phi) * cosf(declination));

  const float hourAngle = Degrees(acosf(Clampf(cosHourAngle, -1.f, 1.f)));

  *dawn = 12.f - hourAngle / 15.f;
  *dusk = 12.f + hourAngle / 15.f;
}

/**
 * @see bg_weather.h
 */
float Weather_TimeOfDay(const WeatherSun *sun, uint32_t time) {

  float dawn, dusk;
  Weather_Daylight(sun, &dawn, &dusk);

  double hours = Clampf(sun->time, dawn, dusk);

  const double length = dusk - dawn;
  if (length <= 0.) {
    return hours;
  }

  if (sun->rate > 0.f && time > sun->epoch) {
    hours += sun->rate * (double) (time - sun->epoch) / (60. * 60. * 1000.);

    // the night does not fall: past dusk, the next day dawns
    if (hours > dusk) {
      hours = dawn + fmod(hours - dawn, length);
    }
  }

  return (float) hours;
}

/**
 * @see bg_weather.h
 */
WeatherSun Weather_ParseSun(const char *string) {

  WeatherSun sun = WEATHER_SUN_DEFAULT;

  if (string && *string) {
    sscanf(string, "%f %f %d %f %u", &sun.time, &sun.rate, &sun.day, &sun.latitude, &sun.epoch);
  }

  sun.day = Maxi(1, Mini(sun.day, 365));
  sun.latitude = Clampf(sun.latitude, -90.f, 90.f);
  sun.rate = Maxf(0.f, sun.rate);

  return sun;
}

/**
 * @see bg_weather.h
 */
WeatherPrecipitation Weather_ParsePrecipitation(const char *string) {

  WeatherPrecipitation precipitation = { 0 };

  if (string && *string) {
    sscanf(string, "%f %f", &precipitation.rain, &precipitation.snow);
  }

  precipitation.rain = Clampf01(precipitation.rain);
  precipitation.snow = Clampf01(precipitation.snow);

  return precipitation;
}

/**
 * @see bg_weather.h
 */
float Weather_Visibility(const WeatherPrecipitation *precipitation) {

  // what each hides adds up: the extinctions of the air, the rain and the snow are summed
  float extinction = 1.f / WEATHER_CLEAR_VISIBILITY;

  if (precipitation->rain > 0.f) {
    extinction += 1.f / (WEATHER_RAIN_VISIBILITY * powf(precipitation->rain, -1.2f));
  }

  if (precipitation->snow > 0.f) {
    extinction += 1.f / (WEATHER_SNOW_VISIBILITY * powf(precipitation->snow, -1.2f));
  }

  return 1.f / extinction;
}

/**
 * @see bg_weather.h
 */
float Weather_Overcast(const WeatherPrecipitation *precipitation) {

  const float intensity = Maxf(precipitation->rain, precipitation->snow);
  if (intensity <= 0.f) {
    return 0.f;
  }

  return Clampf01(.5f + .5f * intensity);
}

/**
 * @see bg_weather.h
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
 * @see bg_weather.h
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
 * @see bg_weather.h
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
 * @see bg_weather.h
 */
bool Weather_CloudsHide(const WeatherCloudField *field, const Vec3 a, const Vec3 b) {
  return Weather_CloudDepth(field, a, b) > WEATHER_CLOUD_OPAQUE;
}

/**
 * @see bg_weather.h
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
