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
 * @brief The phases of the moon that a level may name, and its age at each, in days.
 */
static const struct {
  const char *name;
  float age;
} phases[] = {
  { "new", 0.f },
  { "first", WEATHER_LUNATION * .25f },
  { "full", WEATHER_LUNATION * .5f },
  { "last", WEATHER_LUNATION * .75f },
};

/**
 * @see bg_weather.h
 */
bool Weather_ParseMoon(const char *string, float *age) {

  if (!string || !*string) {
    return false;
  }

  for (size_t i = 0; i < lengthof(phases); i++) {
    if (!Str_CaseCompare(string, phases[i].name)) {
      *age = phases[i].age;
      return true;
    }
  }

  char *end;
  const float days = strtof(string, &end);
  if (end == string || *end != '\0' || days < 0.f || days > WEATHER_LUNATION) {
    return false;
  }

  *age = days;
  return true;
}

/**
 * @see bg_weather.h
 */
float Weather_MoonAgeOfDay(int32_t day) {
  return fmodf(WEATHER_MOON_EPOCH + (day - 1), WEATHER_LUNATION);
}

/**
 * @see bg_weather.h
 */
const char *Weather_MoonPhaseName(float age) {

  static const char *names[] = {
    "new", "waxing crescent", "first quarter", "waxing gibbous",
    "full", "waning gibbous", "last quarter", "waning crescent",
  };

  const float phase = fmodf(age / WEATHER_LUNATION + 1.f / 16.f, 1.f);

  return names[Mini((int32_t) (phase * 8.f), 7)];
}

/**
 * @see bg_weather.h
 */
float Weather_MoonIllumination(float age) {
  return .5f * (1.f - cosf(2.f * (float) M_PI * age / WEATHER_LUNATION));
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
Vec3 Weather_MoonDirection(float hours, int32_t day, float latitude, float age) {

  // how far east of the sun the moon has come along the ecliptic, and where along it that is: the
  // sun's longitude is a quarter turn behind the season's angle, so that its declination is the
  // sun's of Weather_Declination
  const float elongation = 2.f * (float) M_PI * age / WEATHER_LUNATION;
  const float longitude = 2.f * (float) M_PI / 365.f * (day + 10) - (float) M_PI * .5f + elongation;

  const float declination = asinf(sinf(Radians(23.44f)) * sinf(longitude));
  const float hourAngle = Radians(15.f * (hours - 12.f)) - elongation;
  const float phi = Radians(latitude);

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
 * @return The hours that have passed since the sun's epoch, at the level's time, in milliseconds.
 */
static double Weather_Elapsed(const WeatherSun *sun, uint32_t time) {

  if (sun->rate > 0.f && time > sun->epoch) {
    return sun->rate * (double) (time - sun->epoch) / (60. * 60. * 1000.);
  }

  return 0.;
}

/**
 * @see bg_weather.h
 */
float Weather_TimeOfDay(const WeatherSun *sun, uint32_t time) {

  const double hours = fmod(sun->time + Weather_Elapsed(sun, time), 24.);

  return (float) (hours < 0. ? hours + 24. : hours);
}

/**
 * @see bg_weather.h
 */
float Weather_MoonAge(const WeatherSun *sun, uint32_t time) {

  const double age = fmod(sun->moon + Weather_Elapsed(sun, time) / 24., WEATHER_LUNATION);

  return (float) (age < 0. ? age + WEATHER_LUNATION : age);
}

/**
 * @return The direction in the sky turned into the world's, whose north is at the yaw, in degrees.
 */
static Vec3 Weather_ToWorld(const Vec3 dir, float north) {

  const float angle = Radians(north - 90.f);
  const float c = cosf(angle), s = sinf(angle);

  return MakeVec3(dir.x * c - dir.y * s, dir.x * s + dir.y * c, dir.z);
}

/**
 * @see bg_weather.h
 */
Vec3 Weather_SunAt(const WeatherSun *sun, uint32_t time) {

  const Vec3 dir = Weather_SunDirection(Weather_TimeOfDay(sun, time), sun->day, sun->latitude);

  return Weather_ToWorld(dir, sun->north);
}

/**
 * @see bg_weather.h
 */
Vec3 Weather_MoonAt(const WeatherSun *sun, uint32_t time) {

  const Vec3 dir = Weather_MoonDirection(Weather_TimeOfDay(sun, time), sun->day, sun->latitude, Weather_MoonAge(sun, time));

  return Weather_ToWorld(dir, sun->north);
}

/**
 * @see bg_weather.h
 */
float Weather_Light(const WeatherSun *sun, uint32_t time, float overcast) {

  const float day = Smoothstepf(-12.f, 0.f, Weather_SunElevation(Weather_SunAt(sun, time)));
  if (day >= 1.f) {
    return 1.f;
  }

  // the moon's light grows faster than its lit share, as the real moon's does
  const float risen = Smoothstepf(-1.f, 12.f, Weather_SunElevation(Weather_MoonAt(sun, time)));
  const float full = powf(Weather_MoonIllumination(Weather_MoonAge(sun, time)), 1.5f);
  const float clear = 1.f - Clampf01(overcast);

  const float moon = WEATHER_MOONLIGHT * risen * full * Mixf(.15f, 1.f, clear * clear);

  return day + (1.f - day) * moon;
}

/**
 * @see bg_weather.h
 */
void Weather_AnchorSun(WeatherSun *sun, const Vec3 direction, bool keepLatitude) {

  const Vec3 dir = Vec3_Normalize(direction);

  if (!keepLatitude) {

    // the sun's elevation at the hour, over the latitudes, is R cos(latitude - peak): its sine is
    // sin(latitude) sin(declination) + cos(latitude) cos(declination) cos(hour angle)
    const float elevation = Radians(Clampf(Weather_SunElevation(dir), 1.f, 90.f));
    const float declination = Radians(Weather_Declination(sun->day));
    const float hourAngle = Radians(15.f * (sun->time - 12.f));

    const float a = sinf(declination), b = cosf(declination) * cosf(hourAngle);
    const float r = sqrtf(a * a + b * b);
    const float peak = atan2f(a, b);

    // where the elevation is beyond the hour's reach, the highest it reaches, at the peak
    const float spread = r > 0.f ? acosf(Clampf(sinf(elevation) / r, -1.f, 1.f)) : 0.f;

    const float lower = Degrees(peak - spread), upper = Degrees(peak + spread);

    // the nearer to the Somme of those that the latitudes reach, else the nearer of the two
    const bool lowerReached = fabsf(lower) <= 80.f, upperReached = fabsf(upper) <= 80.f;
    const bool nearer = fabsf(lower - WEATHER_LATITUDE) < fabsf(upper - WEATHER_LATITUDE);

    float latitude;
    if (lowerReached != upperReached) {
      latitude = lowerReached ? lower : upper;
    } else {
      latitude = nearer ? lower : upper;
    }

    sun->latitude = Clampf(latitude, -80.f, 80.f);
  }

  // the sky turned about the zenith, so that the sun's bearing at its time is the direction's
  const Vec3 sky = Weather_SunDirection(sun->time, sun->day, sun->latitude);
  if (hypotf(dir.x, dir.y) < .001f || hypotf(sky.x, sky.y) < .001f) {
    return;
  }

  const float bearing = Degrees(atan2f(dir.y, dir.x)) - Degrees(atan2f(sky.y, sky.x));

  sun->north = fmodf(90.f + bearing + 720.f, 360.f);
}

/**
 * @see bg_weather.h
 */
WeatherSun Weather_ParseSun(const char *string) {

  WeatherSun sun = WEATHER_SUN_DEFAULT;
  sun.moon = -1.f;

  if (string && *string) {
    sscanf(string, "%f %f %d %f %u %f %f", &sun.time, &sun.rate, &sun.day, &sun.latitude, &sun.epoch, &sun.north, &sun.moon);
  }

  sun.time = Clampf(sun.time, 0.f, 24.f);
  sun.day = Maxi(1, Mini(sun.day, 365));
  sun.latitude = Clampf(sun.latitude, -90.f, 90.f);
  sun.rate = Maxf(0.f, sun.rate);

  if (sun.moon < 0.f || sun.moon > WEATHER_LUNATION) {
    sun.moon = Weather_MoonAgeOfDay(sun.day);
  }

  return sun;
}

/**
 * @see bg_weather.h
 */
WeatherPrecipitation Weather_ParsePrecipitation(const char *string) {

  WeatherPrecipitation precipitation = { 0 };

  if (string && *string) {
    sscanf(string, "%f %f %f", &precipitation.rain, &precipitation.snow, &precipitation.ash);
  }

  precipitation.rain = Weather_ClampIntensity(precipitation.rain);
  precipitation.snow = Weather_ClampIntensity(precipitation.snow);
  precipitation.ash = Weather_ClampIntensity(precipitation.ash);

  return precipitation;
}

/**
 * @see bg_weather.h
 */
float Weather_ClampIntensity(float intensity) {
  return Clampf(intensity, 0.f, WEATHER_MAX_INTENSITY);
}

/**
 * @see bg_weather.h
 */
float Weather_Intensity(const WeatherPrecipitation *precipitation) {
  return Maxf(precipitation->rain, Maxf(precipitation->snow, precipitation->ash));
}

/**
 * @see bg_weather.h
 */
float Weather_Visibility(const WeatherPrecipitation *precipitation) {

  // what each hides adds up: the extinctions of the air, the rain, the snow and the ash are summed
  float extinction = 1.f / WEATHER_CLEAR_VISIBILITY;

  if (precipitation->rain > 0.f) {
    extinction += 1.f / (WEATHER_RAIN_VISIBILITY * powf(precipitation->rain, -1.2f));
  }

  if (precipitation->snow > 0.f) {
    extinction += 1.f / (WEATHER_SNOW_VISIBILITY * powf(precipitation->snow, -1.2f));
  }

  if (precipitation->ash > 0.f) {
    extinction += 1.f / (WEATHER_ASH_VISIBILITY * powf(precipitation->ash, -1.2f));
  }

  return 1.f / extinction;
}

/**
 * @see bg_weather.h
 */
float Weather_Overcast(const WeatherPrecipitation *precipitation) {

  const float intensity = Weather_Intensity(precipitation);
  if (intensity <= 0.f) {
    return 0.f;
  }

  return Clampf01(.5f + .5f * intensity);
}

/**
 * @brief The most roofs above one another that a vertical is traced through to find its sky.
 */
#define WEATHER_SKY_ROOFS 4

/**
 * @see bg_weather.h
 */
bool Weather_TraceSky(WeatherTrace Trace, const Vec3 point, const Box3 bounds, float step, float *sky, float *ground) {

  const float top = bounds.maxs.z + 1.f, bottom = bounds.mins.z - 1.f;

  Vec3 from = MakeVec3(point.x, point.y, Clampf(point.z, bottom, top));
  const Vec3 above = MakeVec3(point.x, point.y, top);
  bool open = false;

  for (int32_t i = 0; i < WEATHER_SKY_ROOFS && !open; i++) {
    const CollisionTrace tr = Trace(from, above, Box3_Zero(), 0, CONTENTS_MASK_SOLID);

    if (tr.allSolid) {
      return false;
    }

    // nothing above: an open world, unless the trace left a roof, or the world's hull, for its outside
    if (tr.fraction == 1.f && (tr.startSolid || i)) {
      return false;
    }

    // or a roof: the sky may be above it, so look again from within it
    open = tr.fraction == 1.f || (tr.surface & SURF_SKY);
    from.z = open ? tr.end.z : tr.end.z + step;
  }

  if (!open) {
    return false;
  }

  // the trace down ignores a brush that it starts in, so where a roof meets the sky, and the sky is
  // found from within the roof, it would run on through the roof to the floor of the room beneath it
  const CollisionTrace tr = Trace(from, MakeVec3(point.x, point.y, bottom), Box3_Zero(), 0,
                                  CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);

  // and nothing falls where there is nothing to fall on, as outside the world's hull
  if (tr.startSolid || tr.fraction == 1.f) {
    return false;
  }

  *sky = from.z;
  *ground = tr.end.z;

  return true;
}
