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

#include "tests_aces.h"
#include "bg_clouds.h"
#include "cg_aces_ambience.h"
#include "collision/entity.h"

/**
 * @file
 * @brief Aces's cloud tests: the field of cumulus that the server and every client build alike, and
 * what it hides. The sun's and the precipitation's are every game's, in check_weather.c.
 */

/**
 * @brief The fields of clouds that the tests build, which are too large for the stack.
 */
static WeatherCloudField fieldA, fieldB;

/**
 * @brief The bounds of a level 16 km across, as cappy's.
 */
#define TEST_CLOUD_BOUNDS ((Box3) { .mins = { { -8112.f, -8112.f, -64.f } }, .maxs = { { 8112.f, 8112.f, 6064.f } } })

/**
 * @brief A field of clouds is a function of its clouds and its bounds alone: built twice, it is the
 * puffs sit on its base and beneath its top, and more cover makes more clouds.
 */
START_TEST(check_Aces_WeatherCloudField) {

  const WeatherClouds clouds = Weather_ParseClouds("0.4 1500 2400 7");
  ck_assert_float_eq(clouds.cover, .4f);
  ck_assert_float_eq(clouds.base, 1500.f);
  ck_assert_float_eq(clouds.top, 2400.f);
  ck_assert_int_eq(clouds.seed, 7);

  Weather_BuildCloudField(&clouds, TEST_CLOUD_BOUNDS, &fieldA);
  Weather_BuildCloudField(&clouds, TEST_CLOUD_BOUNDS, &fieldB);

  Test_Report("a field of 40%% cover over 16 km: %d clouds, %d puffs\n", fieldA.numClouds, fieldA.numPuffs);

  ck_assert_int_gt(fieldA.numClouds, 50);
  ck_assert_int_eq(fieldA.numClouds, fieldB.numClouds);
  ck_assert_int_eq(fieldA.numPuffs, fieldB.numPuffs);
  ck_assert(!memcmp(fieldA.cloud, fieldB.cloud, fieldA.numClouds * sizeof(fieldA.cloud[0])));
  ck_assert(!memcmp(fieldA.puffs, fieldB.puffs, fieldA.numPuffs * sizeof(fieldA.puffs[0])));

  for (int32_t i = 0; i < fieldA.numPuffs; i++) {
    const Vec4 puff = fieldA.puffs[i];
    ck_assert_float_ge(puff.z, clouds.base);
    ck_assert_float_le(puff.z, clouds.top);
  }

  // another seed, another field
  const WeatherClouds other = Weather_ParseClouds("0.4 1500 2400 8");
  Weather_BuildCloudField(&other, TEST_CLOUD_BOUNDS, &fieldB);
  ck_assert(memcmp(fieldA.puffs, fieldB.puffs, 16 * sizeof(fieldA.puffs[0])));

  // more cover, more clouds; and none, none
  const WeatherClouds overcast = Weather_ParseClouds("0.9 1500 2400 7");
  Weather_BuildCloudField(&overcast, TEST_CLOUD_BOUNDS, &fieldB);
  ck_assert_int_gt(fieldB.numClouds, fieldA.numClouds);

  const WeatherClouds clear = Weather_ParseClouds("");
  ck_assert_float_eq(clear.cover, 0.f);
  ck_assert_float_eq(clear.base, WEATHER_CLOUD_BASE);
  Weather_BuildCloudField(&clear, TEST_CLOUD_BOUNDS, &fieldB);
  ck_assert_int_eq(fieldB.numClouds, 0);
  ck_assert_int_eq(fieldB.numPuffs, 0);
} END_TEST

/**
 * @brief A cloud hides what is behind it: a line through its heart is hidden, and one that passes
 * above all the clouds' tops, or beneath their bases, is not. Within a puff, the cloud is dense;
 * far from every cloud, it is clear.
 */
START_TEST(check_Aces_WeatherCloudSight) {

  const WeatherClouds clouds = Weather_ParseClouds("0.4 1500 2400 7");
  Weather_BuildCloudField(&clouds, TEST_CLOUD_BOUNDS, &fieldA);

  const WeatherCloud *cloud = &fieldA.cloud[0];
  const Vec4 heart = fieldA.puffs[cloud->firstPuff];

  // across the heart of the first cloud, from a kilometre either side of it
  const Vec3 a = Vec3_Add(heart.xyz, MakeVec3(-1000.f, 0.f, 0.f));
  const Vec3 b = Vec3_Add(heart.xyz, MakeVec3(1000.f, 0.f, 0.f));

  Test_Report("through the heart of a cloud: %.0f m of it\n", Weather_CloudDepth(&fieldA, a, b));

  ck_assert_float_gt(Weather_CloudDepth(&fieldA, a, b), WEATHER_CLOUD_OPAQUE);
  ck_assert(Weather_CloudsHide(&fieldA, a, b));
  ck_assert(Weather_CloudsHide(&fieldA, b, a));

  // above every top, and beneath every base, nothing is hidden
  const Vec3 high = MakeVec3(a.x, a.y, clouds.top + 100.f), highEnd = MakeVec3(b.x, b.y, clouds.top + 100.f);
  const Vec3 low = MakeVec3(a.x, a.y, clouds.base - 100.f), lowEnd = MakeVec3(b.x, b.y, clouds.base - 100.f);
  ck_assert_float_eq(Weather_CloudDepth(&fieldA, high, highEnd), 0.f);
  ck_assert(!Weather_CloudsHide(&fieldA, low, lowEnd));

  // a short line that ends at the cloud's edge sees into it no farther than its edge
  ck_assert_float_eq(Weather_CloudDepth(&fieldA, a, a), 0.f);

  ck_assert_float_eq(Weather_CloudDensity(&fieldA, heart.xyz, 1.f), 1.f);
  ck_assert_float_eq(Weather_CloudDensity(&fieldA, MakeVec3(a.x, a.y, clouds.base - 500.f), 1.f), 0.f);
  ck_assert_float_eq(Weather_CloudDensity(&fieldA, high, 1.f), 0.f);

  // the haze about a puff reaches beyond it, thinner
  const Vec3 edge = Vec3_Add(heart.xyz, MakeVec3(0.f, 0.f, -1.1f * heart.w));
  ck_assert_float_gt(Weather_CloudDensity(&fieldA, edge, 1.4f), Weather_CloudDensity(&fieldA, edge, 1.f));
} END_TEST

/**
 * @brief The wind carries the clouds: each as far as the mean wind at its height blows in the time,
 * wrapped about the field's bounds, and faded near the edges that it carries it across, but not
 * near the others; and from moment to moment a cloud moves on smoothly, but where it wraps, where it
 * is unseen. In a calm, none moves, and they fade as its heading would carry them.
 */
START_TEST(check_Aces_WeatherCloudDrift) {

  const WeatherClouds clouds = Weather_ParseClouds("0.4 1500 2400 7");
  const Box3 bounds = TEST_CLOUD_BOUNDS;
  const Vec3 size = Box3_Size(bounds);

  Weather_BuildCloudField(&clouds, bounds, &fieldA);

  // a calm carries nothing, however long, and fades only near the edges that its heading crosses, the
  // east and the west, as a wind that rose would carry the clouds across them
  Weather_DriftCloudField(&fieldA, &(PMoveWind) { 0 }, 3600000);
  for (int32_t i = 0; i < fieldA.numClouds; i++) {
    const WeatherCloud *cloud = &fieldA.cloud[i];
    ck_assert(Vec3_Equal(cloud->drift, Vec3_Zero()));

    const float edge = Minf(cloud->center.x - bounds.mins.x, bounds.maxs.x - cloud->center.x);
    if (edge >= WEATHER_CLOUD_WRAP_MARGIN) {
      ck_assert_float_eq(cloud->opacity, 1.f);
    }
  }

  // 10 m/s at 10 m, and so twice that at the clouds' heights, toward the east, for an hour: some 72 km,
  // four times and more across the field
  const PMoveWind east = { .speed = 10.f, .angle = 0.f };
  Weather_DriftCloudField(&fieldA, &east, 3600000);
  ck_assert_uint_eq(fieldA.time, 3600000);

  int32_t faded = 0;
  for (int32_t i = 0; i < fieldA.numClouds; i++) {
    const WeatherCloud *cloud = &fieldA.cloud[i];

    const double speed = 10. * Pm_WindProfile(cloud->center.z - bounds.mins.z);
    const double run = fmod(cloud->center.x - bounds.mins.x + speed * 3600., size.x);
    const float x = cloud->center.x + cloud->drift.x;

    ck_assert_float_eq_tol(x, bounds.mins.x + run, .5f);
    ck_assert_float_ge(x, bounds.mins.x);
    ck_assert_float_le(x, bounds.maxs.x);
    ck_assert_float_eq(cloud->drift.y, 0.f);
    ck_assert_float_eq(cloud->drift.z, 0.f);

    // faded only near the edges that the wind crosses, the east and the west
    const float edge = Minf(x - bounds.mins.x, bounds.maxs.x - x);
    if (edge < WEATHER_CLOUD_WRAP_MARGIN) {
      ck_assert_float_lt(cloud->opacity, 1.f);
      faded++;
    } else {
      ck_assert_float_eq(cloud->opacity, 1.f);
    }
  }

  Test_Report("an hour of a 10 m/s wind: %d of %d clouds fading at the edges\n", faded, fieldA.numClouds);

  // second by second, each moves on by the wind's run in it, but where it wraps, where it is unseen
  Weather_BuildCloudField(&clouds, bounds, &fieldB);
  Weather_DriftCloudField(&fieldB, &east, 0);

  int32_t wraps = 0;
  for (uint32_t time = 1000; time <= 900000; time += 1000) {

    memcpy(fieldA.cloud, fieldB.cloud, sizeof(fieldA.cloud));
    Weather_DriftCloudField(&fieldB, &east, time);

    for (int32_t i = 0; i < fieldB.numClouds; i++) {
      const WeatherCloud *before = &fieldA.cloud[i], *after = &fieldB.cloud[i];

      const float speed = 10.f * Pm_WindProfile(after->center.z - bounds.mins.z);
      const float step = after->drift.x - before->drift.x;

      if (fabsf(step - speed) < .05f) {
        continue;
      }

      ck_assert_float_eq_tol(step, speed - size.x, .05f);
      ck_assert_float_lt(before->opacity, .01f);
      ck_assert_float_lt(after->opacity, .01f);
      wraps++;
    }
  }

  Test_Report("a quarter hour of it: %d clouds wrapped about, each unseen as it did\n", wraps);
  ck_assert_int_gt(wraps, 0);
} END_TEST

/**
 * @brief The game's field and every client's agree at the same time: built from the same `CS_CLOUDS`,
 * and carried by the same wind to the same time, the level's, which is the time of the server's frames
 * that the client reads, every cloud is in the same place; and the clouds' sight and density follow
 * them there, the same for a bot as for a player.
 */
START_TEST(check_Aces_WeatherCloudDriftAgrees) {

  const PMoveWind wind = { .speed = 7.f, .angle = 30.f, .gust = 4.f, .turbulence = 2.f };
  const uint32_t time = 754325;

  // the game's, as it publishes the clouds and carries them on to the level's time
  const WeatherClouds clouds = Weather_ParseClouds("0.4 1500 2400 7");
  Weather_BuildCloudField(&clouds, TEST_CLOUD_BOUNDS, &fieldA);
  Weather_DriftCloudField(&fieldA, &wind, time);

  // a client's, from the string the game publishes, carried on to the client's time
  const WeatherClouds parsed = Weather_ParseClouds(va(WEATHER_CLOUDS_FORMAT, clouds.cover, clouds.base, clouds.top, clouds.seed,
                                                      clouds.overcast, clouds.runX, clouds.runY, clouds.runTime));
  Weather_BuildCloudField(&parsed, TEST_CLOUD_BOUNDS, &fieldB);
  Weather_DriftCloudField(&fieldB, &wind, time);

  ck_assert_int_eq(fieldA.numClouds, fieldB.numClouds);
  ck_assert(!memcmp(fieldA.cloud, fieldB.cloud, fieldA.numClouds * sizeof(fieldA.cloud[0])));

  // the gusts and the eddies do not jitter them: the mean wind alone carries them
  Weather_DriftCloudField(&fieldB, &(PMoveWind) { .speed = 7.f, .angle = 30.f }, time);
  ck_assert(!memcmp(fieldA.cloud, fieldB.cloud, fieldA.numClouds * sizeof(fieldA.cloud[0])));

  // a cloud that the wind has carried well within the field, whose heart is where it has carried it
  const WeatherCloud *cloud = NULL;
  for (int32_t i = 0; i < fieldA.numClouds && !cloud; i++) {
    if (fieldA.cloud[i].opacity == 1.f && Vec3_Length(fieldA.cloud[i].drift) > 2000.f) {
      cloud = &fieldA.cloud[i];
    }
  }
  ck_assert_ptr_nonnull(cloud);

  const Vec3 heart = Vec3_Add(fieldA.puffs[cloud->firstPuff].xyz, cloud->drift);
  const Vec3 a = Vec3_Add(heart, MakeVec3(0.f, -1000.f, 0.f)), b = Vec3_Add(heart, MakeVec3(0.f, 1000.f, 0.f));

  ck_assert_float_eq(Weather_CloudDensity(&fieldA, heart, 1.f), 1.f);
  ck_assert_float_eq(Weather_CloudDensity(&fieldB, heart, 1.f), 1.f);
  ck_assert(Weather_CloudsHide(&fieldA, a, b));
  ck_assert_float_eq(Weather_CloudDepth(&fieldA, a, b), Weather_CloudDepth(&fieldB, a, b));
} END_TEST

/**
 * @brief The texels on a side of the maps of the clouds' shadows that the tests draw, as many as the
 * client game's.
 */
#define TEST_CLOUD_SHADOW_SIZE 1024

/**
 * @brief The maps of the clouds' depth and shadows that the tests draw.
 */
static float shadowDepth[TEST_CLOUD_SHADOW_SIZE * TEST_CLOUD_SHADOW_SIZE];
static uint8_t shadowTexels[TEST_CLOUD_SHADOW_SIZE * TEST_CLOUD_SHADOW_SIZE];

/**
 * @return The direction toward a light at the azimuth and the elevation, in degrees.
 */
static Vec3 Test_LightDirection(float azimuth, float elevation) {

  const float a = Radians(azimuth), e = Radians(elevation);

  return MakeVec3(cosf(a) * cosf(e), sinf(a) * cosf(e), sinf(e));
}

/**
 * @return The depth of the clouds along the whole of the line through the point toward the light:
 * from well beneath their bases to well above their tops, in two segments from the point, as the
 * nearer a segment begins to a puff, the less `Weather_CloudDepth` rounds the line's distance from it.
 */
static float Test_CloudLineDepth(const WeatherCloudField *field, const Vec3 point, const Vec3 dir) {

  const float below = Maxf(point.z - (field->clouds.base - 2000.f), 0.f);
  const float above = Maxf(field->clouds.top + 2000.f - point.z, 0.f);

  return Weather_CloudDepth(field, point, Vec3_Fmaf(point, -below / dir.z, dir)) +
         Weather_CloudDepth(field, point, Vec3_Fmaf(point, above / dir.z, dir));
}

/**
 * @return The share of the light that the map of the clouds' shadows passes to the point, as the
 * renderer finds it: carried along the light to the plane of the clouds' bases, behind the clouds'
 * drift since the map was drawn, and read between its four nearest texels, clamped to its edge.
 */
static float Test_CloudShadow(const WeatherCloudField *field, const Box3 bounds, const Vec3 dir, const Vec2 offset, const Vec3 point) {

  const float base = field->clouds.base;

  const float x = point.x + dir.x / dir.z * (base - point.z) - (bounds.mins.x + offset.x);
  const float y = point.y + dir.y / dir.z * (base - point.z) - (bounds.mins.y + offset.y);

  const float u = x / (bounds.maxs.x - bounds.mins.x) * TEST_CLOUD_SHADOW_SIZE - .5f;
  const float v = y / (bounds.maxs.y - bounds.mins.y) * TEST_CLOUD_SHADOW_SIZE - .5f;

  const int32_t u0 = (int32_t) floorf(u), v0 = (int32_t) floorf(v);
  const float s = u - u0, t = v - v0;

  float texel[2][2];
  for (int32_t j = 0; j < 2; j++) {
    for (int32_t i = 0; i < 2; i++) {
      const int32_t tu = Clampf(u0 + i, 0, TEST_CLOUD_SHADOW_SIZE - 1);
      const int32_t tv = Clampf(v0 + j, 0, TEST_CLOUD_SHADOW_SIZE - 1);
      texel[j][i] = shadowTexels[tv * TEST_CLOUD_SHADOW_SIZE + tu] / 255.f;
    }
  }

  const float light = Mixf(Mixf(texel[0][0], texel[0][1], s), Mixf(texel[1][0], texel[1][1], s), t);
  const float beneath = Clampf01(1.f - (point.z - base) / (field->clouds.top - base));

  return Mixf(1.f, light, beneath);
}

/**
 * @brief How well the map of the clouds' shadows agrees with the light that reaches points on the
 * ground through the clouds, as the sun's glare finds it.
 */
typedef struct {
  int32_t points, agree, shadowed;
  float error;
} TestCloudShadowAgreement;

/**
 * @return How well the map, read as the renderer reads it, agrees with the light that the clouds of
 * the field pass to points on the ground across the middle of it, the share of them in shadow or in
 * light alike, and the mean difference of the light.
 */
static TestCloudShadowAgreement Test_CloudShadowAgreement(const WeatherCloudField *field, const Box3 bounds, const Vec3 dir,
                                                          const Vec2 offset) {

  TestCloudShadowAgreement agreement = { 0 };

  uint32_t state = 0x2545f491;
  for (int32_t i = 0; i < 20000; i++) {

    state ^= state << 13, state ^= state >> 17, state ^= state << 5;
    const float x = ((state >> 8) / 16777216.f - .5f) * 8000.f;
    state ^= state << 13, state ^= state >> 17, state ^= state << 5;
    const float y = ((state >> 8) / 16777216.f - .5f) * 8000.f;

    const Vec3 point = MakeVec3(x, y, 0.f);

    const float light = Weather_CloudTransmission(Test_CloudLineDepth(field, point, dir));
    const float shadow = Test_CloudShadow(field, bounds, dir, offset, point);

    agreement.points++;
    agreement.agree += (light < .5f) == (shadow < .5f);
    agreement.shadowed += light < .5f;
    agreement.error += fabsf(light - shadow);
  }

  agreement.error /= agreement.points;

  return agreement;
}

/**
 * @brief The map of the clouds' depth along the light holds, at each texel, what the light finds
 * along the line through it, `Weather_CloudDepth`, wherever the wind has carried them and however
 * high or low the light; and its edge is clear. The map of their shadows, read where each point on
 * the ground is carried along the light to the plane of their bases, shades the point as much as the
 * clouds dim the light that reaches it, but at the edges of their shadows, which it softens.
 */
START_TEST(check_Aces_WeatherCloudShadowMap) {

  const WeatherClouds clouds = Weather_ParseClouds("0.4 1500 2400 7");
  const PMoveWind wind = { .speed = 8.f, .angle = 30.f };

  Weather_BuildCloudField(&clouds, TEST_CLOUD_BOUNDS, &fieldA);
  Weather_DriftCloudField(&fieldA, &wind, 600000);

  const Box3 bounds = Weather_CloudExtents(&fieldA);

  // the extents hold every puff, wherever the wind carries it, as the field wraps their clouds about
  for (int32_t i = 0; i < fieldA.numClouds; i++) {
    const WeatherCloud *cloud = &fieldA.cloud[i];
    const Box3 drifted = Box3_Translate(cloud->bounds, cloud->drift);
    ck_assert_float_ge(drifted.mins.x, bounds.mins.x - .01f);
    ck_assert_float_ge(drifted.mins.y, bounds.mins.y - .01f);
    ck_assert_float_le(drifted.maxs.x, bounds.maxs.x + .01f);
    ck_assert_float_le(drifted.maxs.y, bounds.maxs.y + .01f);
  }

  const float elevations[] = { 70.f, 35.f, 12.f };

  for (size_t e = 0; e < lengthof(elevations); e++) {

    const Vec3 dir = Test_LightDirection(120.f, elevations[e]);

    Weather_CloudDepthMap(&fieldA, dir, bounds, TEST_CLOUD_SHADOW_SIZE, shadowDepth);

    const float width = (bounds.maxs.x - bounds.mins.x) / TEST_CLOUD_SHADOW_SIZE;
    const float height = (bounds.maxs.y - bounds.mins.y) / TEST_CLOUD_SHADOW_SIZE;

    int32_t texels = 0, clouded = 0;
    float worst = 0.f;

    for (int32_t y = 0; y < TEST_CLOUD_SHADOW_SIZE; y += 7) {
      for (int32_t x = 0; x < TEST_CLOUD_SHADOW_SIZE; x += 7) {

        const float depth = shadowDepth[y * TEST_CLOUD_SHADOW_SIZE + x];

        if (x == 0 || y == 0 || x == TEST_CLOUD_SHADOW_SIZE - 1 || y == TEST_CLOUD_SHADOW_SIZE - 1) {
          ck_assert_float_eq(depth, 0.f);
          continue;
        }

        const Vec3 point = MakeVec3(bounds.mins.x + (x + .5f) * width, bounds.mins.y + (y + .5f) * height, clouds.base);
        const float expected = Test_CloudLineDepth(&fieldA, point, dir);

        // within the rounding of Weather_CloudDepth, whose chords through the rims of puffs a few
        // kilometres off are uncertain by a metre or two
        worst = Maxf(worst, fabsf(depth - expected));
        ck_assert_float_eq_tol(depth, expected, 2.f + .002f * expected);

        texels++;
        clouded += depth > 0.f;
      }
    }

    Weather_CloudShadowMap(&fieldA, dir, bounds, TEST_CLOUD_SHADOW_SIZE, shadowDepth, shadowTexels);

    for (int32_t i = 0; i < TEST_CLOUD_SHADOW_SIZE; i++) {
      ck_assert_uint_eq(shadowTexels[i], 255);
      ck_assert_uint_eq(shadowTexels[(TEST_CLOUD_SHADOW_SIZE - 1) * TEST_CLOUD_SHADOW_SIZE + i], 255);
      ck_assert_uint_eq(shadowTexels[i * TEST_CLOUD_SHADOW_SIZE], 255);
      ck_assert_uint_eq(shadowTexels[i * TEST_CLOUD_SHADOW_SIZE + TEST_CLOUD_SHADOW_SIZE - 1], 255);
    }

    const TestCloudShadowAgreement agreement = Test_CloudShadowAgreement(&fieldA, bounds, dir, Vec2_Zero());

    Test_Report("the sun at %.0f degrees: %d of %d texels clouded, within %.3f m of the clouds' depth; "
                "%.1f%% of the ground shaded, as the map shades it at %.2f%% of points, the light within %.3f\n",
                elevations[e], clouded, texels, worst, 100.f * agreement.shadowed / agreement.points,
                100.f * agreement.agree / agreement.points, agreement.error);

    ck_assert_int_gt(clouded, texels / 10);
    ck_assert_int_gt(agreement.shadowed, agreement.points / 10);
    ck_assert_int_gt(agreement.agree, agreement.points * 98 / 100);
    ck_assert_float_lt(agreement.error, .05f);
  }
} END_TEST

/**
 * @brief The wind carries every cloud alike, `Weather_CloudDrift`, but where it wraps them about the
 * field: so that the map of their shadows, carried as far, shades the ground as the clouds that the
 * wind has carried on since it was drawn dim the light, without being drawn anew; and uncarried, it
 * would not.
 */
START_TEST(check_Aces_WeatherCloudShadowDrift) {

  const WeatherClouds clouds = Weather_ParseClouds("0.4 1500 2400 7");
  const Box3 field = TEST_CLOUD_BOUNDS;
  const Vec3 size = Box3_Size(field);
  const PMoveWind wind = { .speed = 9.f, .angle = 210.f };
  const uint32_t drawn = 754325, later = drawn + 20000;

  Weather_BuildCloudField(&clouds, field, &fieldA);
  Weather_DriftCloudField(&fieldA, &wind, drawn);

  // each cloud has drifted as the field has, about which it wraps
  const Vec3d drift = Weather_CloudDrift(&fieldA, &wind, drawn);
  for (int32_t i = 0; i < fieldA.numClouds; i++) {
    const WeatherCloud *cloud = &fieldA.cloud[i];

    const double x = fmod(cloud->drift.x - drift.x, size.x), y = fmod(cloud->drift.y - drift.y, size.y);
    ck_assert_float_lt(Minf(fabs(x), size.x - fabs(x)), .05f);
    ck_assert_float_lt(Minf(fabs(y), size.y - fabs(y)), .05f);
  }

  const Box3 bounds = Weather_CloudExtents(&fieldA);
  const Vec3 dir = Test_LightDirection(300.f, 50.f);

  Weather_CloudShadowMap(&fieldA, dir, bounds, TEST_CLOUD_SHADOW_SIZE, shadowDepth, shadowTexels);

  // the clouds drift on, and the map with them, by as far as the wind carries them in the time
  memcpy(&fieldB, &fieldA, sizeof(fieldA));
  Weather_DriftCloudField(&fieldB, &wind, later);

  const Vec3d moved = Weather_CloudDrift(&fieldB, &wind, later);
  const Vec2 offset = MakeVec2((float) (moved.x - drift.x), (float) (moved.y - drift.y));

  const TestCloudShadowAgreement carried = Test_CloudShadowAgreement(&fieldB, bounds, dir, offset);
  const TestCloudShadowAgreement left = Test_CloudShadowAgreement(&fieldB, bounds, dir, Vec2_Zero());

  Test_Report("20 s on, the clouds %.0f m on: the map carried with them agrees at %.2f%% of points, "
              "the light within %.3f; left where it was drawn, %.2f%%, within %.3f\n",
              Vec2_Length(offset), 100.f * carried.agree / carried.points, carried.error,
              100.f * left.agree / left.points, left.error);

  ck_assert_float_gt(Vec2_Length(offset), 200.f);
  ck_assert_int_gt(carried.agree, carried.points * 98 / 100);
  ck_assert_float_lt(carried.error, .05f);
  ck_assert_int_lt(left.agree, carried.agree - carried.points / 20);
} END_TEST

/**
 * @brief The seasons an ambient sound is heard in, and the shares it keeps in each.
 */
START_TEST(check_Aces_AmbientSeasons) {

  const char *seasons = "spring summer:.8 autumn:.3";

  ck_assert_float_eq(Cg_AmbientSeasonShare(seasons, "spring"), 1.f);
  ck_assert_float_eq(Cg_AmbientSeasonShare(seasons, "summer"), .8f);
  ck_assert_float_eq(Cg_AmbientSeasonShare(seasons, "autumn"), .3f);
  ck_assert_float_eq(Cg_AmbientSeasonShare(seasons, "winter"), 0.f);

  // a name is not a prefix of another
  ck_assert_float_eq(Cg_AmbientSeasonShare("summers", "summer"), 0.f);
  ck_assert_float_eq(Cg_AmbientSeasonShare("winter", "winter"), 1.f);

  // no key names every season
  ck_assert_float_eq(Cg_AmbientSeasonShare("", "winter"), 1.f);
  ck_assert_float_eq(Cg_AmbientSeasonShare(NULL, "winter"), 1.f);

  Test_Report("seasons \"%s\": spring %.1f, summer %.1f, autumn %.1f, winter %.1f\n", seasons,
         Cg_AmbientSeasonShare(seasons, "spring"), Cg_AmbientSeasonShare(seasons, "summer"),
         Cg_AmbientSeasonShare(seasons, "autumn"), Cg_AmbientSeasonShare(seasons, "winter"));
} END_TEST

/**
 * @brief The engine and the rush of the air drown the ambience as the aircraft speeds up, and are
 * heard in full only at rest.
 */
START_TEST(check_Aces_AmbientEngine) {

  ck_assert_float_eq(Cg_AmbientEngineShare(0.f, 0.f), 1.f);
  ck_assert_float_eq_tol(Cg_AmbientEngineShare(1.f, 0.f), .5f, 1e-6f);
  ck_assert_float_lt(Cg_AmbientEngineShare(.5f, 20.f), Cg_AmbientEngineShare(.5f, 5.f));
  ck_assert_float_lt(Cg_AmbientEngineShare(1.f, 40.f), .25f);
  ck_assert_float_gt(Cg_AmbientEngineShare(1.f, 40.f), 0.f);

  Test_Report("share left: stopped %.2f, idling on the ground %.2f, full power at 40 m/s %.2f\n",
         Cg_AmbientEngineShare(0.f, 0.f), Cg_AmbientEngineShare(.2f, 0.f), Cg_AmbientEngineShare(1.f, 40.f));
} END_TEST

/**
 * @brief Reads cappy's ambient `misc_sound` beds from its scenarios in ACES_DATA, and the gains they have through
 * the day and the year, at the aerodrome and climbing away: the numbers that a listener hears, as the
 * client game computes them. Skipped if they are not there.
 */
typedef struct {
  char name[32];
  SoundAmbient ambient;
  char seasons[MAX_BSP_ENTITY_VALUE];
  bool global;
} Test_Bed;

static int32_t Test_ReadBeds(Test_Bed *beds, int32_t max) {

  const char *data = getenv("ACES_DATA") ?: ACES_DATA_DEFAULT;

  char path[MAX_OS_PATH];
  snprintf(path, sizeof(path), "%s/scenarios/cappy/_ambience.ent", data);

  FILE *file = fopen(path, "rb");
  if (!file) {
    return 0;
  }

  fseek(file, 0, SEEK_END);
  const long size = ftell(file);
  fseek(file, 0, SEEK_SET);

  char *text = calloc(1, size + 1);
  ck_assert_ptr_nonnull(text);
  ck_assert_int_eq((long) fread(text, 1, size, file), size);
  fclose(file);

  // the entities that are global beds, one in a block: found as the text stands, for the brushes' sake
  int32_t count = 0;
  for (char *c = text; (c = strstr(c, "\"classname\" \"misc_sound\"")) && count < max; c += 20) {
    char *open = c;
    while (open > text && *open != '{') {
      open--;
    }
    char *close = strchr(c, '}');
    ck_assert_ptr_nonnull(close);

    char *block = calloc(1, close - open + 3);
    memcpy(block, open, close - open + 1);

    List *entities = Entity_LoadAll(block);
    free(block);

    const Entity *e = entities->head->element;
    if (!Str_Compare(Entity_Value(e, "attenuation")->string, "none")) {
      Test_Bed *bed = beds + count++;
      Str_Copy(bed->name, Entity_Value(e, "sound")->string, sizeof(bed->name));
      Str_Copy(bed->seasons, Entity_Value(e, "seasons")->string, sizeof(bed->seasons));
      bed->global = true;

      bed->ambient = (SoundAmbient) { .volume = 1.f, .fade = 4.f, .rain = 1.f, .snow = 1.f };
      if (Entity_Value(e, "volume")->parsed & ENTITY_FLOAT) {
        bed->ambient.volume = Entity_Value(e, "volume")->value;
      }
      bed->ambient.ceiling = Entity_Value(e, "ceiling")->value;
      if (Entity_Value(e, "sun")->parsed & ENTITY_VEC2) {
        bed->ambient.timed = true;
        bed->ambient.sunMin = Entity_Value(e, "sun")->vec2.x;
        bed->ambient.sunMax = Entity_Value(e, "sun")->vec2.y;
      }
      if (Entity_Value(e, "fade")->parsed & ENTITY_FLOAT) {
        bed->ambient.fade = Entity_Value(e, "fade")->value;
      }
      if (Entity_Value(e, "rain")->parsed & ENTITY_FLOAT) {
        bed->ambient.rain = Entity_Value(e, "rain")->value;
      }
      if (Entity_Value(e, "snow")->parsed & ENTITY_FLOAT) {
        bed->ambient.snow = Entity_Value(e, "snow")->value;
      }
    }

    for (const ListNode *node = entities->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(entities);
  }

  free(text);
  return count;
}

/**
 * @return The gain of the bed as the client game gives it: the bed's own, the season's share, and the engine's.
 */
static float Test_BedGain(const Test_Bed *bed, const char *season, float elevation, float rain, float snow, float height,
                          float power, float speed) {

  const SoundAmbientListener listener = { .elevation = elevation, .rain = rain, .snow = snow, .height = height };

  return Sound_AmbientGain(&bed->ambient, &listener) * Cg_AmbientSeasonShare(bed->seasons, season) *
         Cg_AmbientEngineShare(power, speed);
}

START_TEST(check_Aces_AmbientCappy) {

  Test_Bed beds[8];
  const int32_t count = Test_ReadBeds(beds, lengthof(beds));
  if (!count) {
    fprintf(stderr, "check_Aces_AmbientCappy: SKIPPED: cappy's beds are not in ACES_DATA\n");
    return;
  }
  ck_assert_int_eq(count, 4);

  const Test_Bed *day = NULL, *dawn = NULL, *crickets = NULL;
  for (int32_t i = 0; i < count; i++) {
    if (!strcmp(beds[i].name, "ambient/birds_day")) day = beds + i;
    if (!strcmp(beds[i].name, "ambient/birds_dawn")) dawn = beds + i;
    if (!strcmp(beds[i].name, "ambient/crickets_a")) crickets = beds + i;
  }
  ck_assert_ptr_nonnull(day);
  ck_assert_ptr_nonnull(dawn);
  ck_assert_ptr_nonnull(crickets);

  static const struct { const char *label; float elevation; } times[] = {
    { "noon", 60.f }, { "dawn", 2.f }, { "dusk", -2.f }, { "twilight", -6.f }, { "night", -30.f }
  };
  static const char *seasons[] = { "summer", "winter" };

  Test_Report("gains on the ground, at rest, engine stopped (clear / light rain / snow):\n");
  Test_Report("%-9s %-7s", "", "");
  for (int32_t i = 0; i < count; i++) {
    Test_Report(" %-17s", beds[i].name + 8);
  }
  Test_Report("\n");

  for (size_t s = 0; s < lengthof(seasons); s++) {
    for (size_t t = 0; t < lengthof(times); t++) {
      Test_Report("%-9s %-7s", times[t].label, seasons[s]);
      for (int32_t i = 0; i < count; i++) {
        Test_Report(" %.2f/%.2f/%.2f    ",
               Test_BedGain(beds + i, seasons[s], times[t].elevation, 0.f, 0.f, 0.f, 0.f, 0.f),
               Test_BedGain(beds + i, seasons[s], times[t].elevation, .5f, 0.f, 0.f, 0.f, 0.f),
               Test_BedGain(beds + i, seasons[s], times[t].elevation, 0.f, 1.f, 0.f, 0.f, 0.f));
      }
      Test_Report("\n");
    }
  }

  Test_Report("\nclimbing away at noon, summer; engine at 0.7 and the speed rising from rest to 40 m/s with the height:\n");
  for (float height = 0.f; height <= 120.f; height += 20.f) {
    const float speed = Minf(40.f, height * .5f);
    Test_Report("%4.0f m %4.1f m/s  birds_day %.3f  birds_dawn %.3f  (no engine: %.3f)\n", height, speed,
           Test_BedGain(day, "summer", 60.f, 0.f, 0.f, height, .7f, speed),
           Test_BedGain(dawn, "summer", 60.f, 0.f, 0.f, height, .7f, speed),
           Test_BedGain(day, "summer", 60.f, 0.f, 0.f, height, 0.f, 0.f));
  }

  // by day the birds sing, and no crickets; by night the crickets, and no birds
  ck_assert_float_gt(Test_BedGain(day, "summer", 60.f, 0.f, 0.f, 0.f, 0.f, 0.f), .3f);
  ck_assert_float_eq(Test_BedGain(crickets, "summer", 60.f, 0.f, 0.f, 0.f, 0.f, 0.f), 0.f);
  ck_assert_float_gt(Test_BedGain(crickets, "summer", -30.f, 0.f, 0.f, 0.f, 0.f, 0.f), .3f);
  ck_assert_float_eq(Test_BedGain(day, "summer", -30.f, 0.f, 0.f, 0.f, 0.f, 0.f), 0.f);

  // the chorus is at dawn, and not at noon or at night
  ck_assert_float_gt(Test_BedGain(dawn, "summer", 2.f, 0.f, 0.f, 0.f, 0.f, 0.f), .3f);
  ck_assert_float_eq(Test_BedGain(dawn, "summer", 60.f, 0.f, 0.f, 0.f, 0.f, 0.f), 0.f);
  ck_assert_float_eq(Test_BedGain(dawn, "summer", -30.f, 0.f, 0.f, 0.f, 0.f, 0.f), 0.f);

  // no crickets in winter, and fewer birds; rain quiets the birds, and snow all but silences them
  ck_assert_float_eq(Test_BedGain(crickets, "winter", -30.f, 0.f, 0.f, 0.f, 0.f, 0.f), 0.f);
  ck_assert_float_lt(Test_BedGain(day, "winter", 60.f, 0.f, 0.f, 0.f, 0.f, 0.f), .5f * Test_BedGain(day, "summer", 60.f, 0.f, 0.f, 0.f, 0.f, 0.f));
  ck_assert_float_lt(Test_BedGain(day, "summer", 60.f, .5f, 0.f, 0.f, 0.f, 0.f), .75f * Test_BedGain(day, "summer", 60.f, 0.f, 0.f, 0.f, 0.f, 0.f));
  ck_assert_float_lt(Test_BedGain(day, "summer", 60.f, 0.f, 1.f, 0.f, 0.f, 0.f), .15f * Test_BedGain(day, "summer", 60.f, 0.f, 0.f, 0.f, 0.f, 0.f));

  // none is heard at 100 m, or in a climb at speed
  for (int32_t i = 0; i < count; i++) {
    ck_assert_float_eq(Test_BedGain(beds + i, "summer", 60.f, 0.f, 0.f, 100.f, 0.f, 0.f), 0.f);
  }
  ck_assert_float_lt(Test_BedGain(day, "summer", 60.f, 0.f, 0.f, 30.f, .7f, 20.f), .35f * Test_BedGain(day, "summer", 60.f, 0.f, 0.f, 0.f, 0.f, 0.f));

} END_TEST

/**
 * @brief A change of the wind carries the clouds on from where they are: the game takes the wind's run
 * at the time of the change, and publishes it with the clouds, from which every client builds the
 * same field, carried on by the new wind. A cloud does not move at the change, but by no more than the
 * run's millimetre, and after it, it moves on at the new wind's speed. Carried from where the field was
 * built, as though the new wind had always blown, the clouds would jump by kilometres.
 */
START_TEST(check_Aces_WeatherCloudWindChange) {

  const Box3 bounds = TEST_CLOUD_BOUNDS;
  const PMoveWind before = { .speed = 6.f, .angle = 30.f };
  const PMoveWind after = { .speed = 15.f, .angle = 30.f };
  const PMoveWind turned = { .speed = 6.f, .angle = 120.f };
  const uint32_t change = 754325;

  // the game's clouds, as the level began, carried to the moment of the change
  const WeatherClouds initial = Weather_ParseClouds("0.4 1500 2400 7");
  Weather_BuildCloudField(&initial, bounds, &fieldA);
  Weather_DriftCloudField(&fieldA, &before, change);

  WeatherClouds clouds = initial;

  // the game takes the run at the change, and publishes it, and each side builds from the string
  const Vec3d run = Weather_CloudRun(&clouds, &before, change);
  clouds.runX = run.x;
  clouds.runY = run.y;
  clouds.runTime = change;

  const WeatherClouds published = Weather_ParseClouds(va(WEATHER_CLOUDS_FORMAT, clouds.cover, clouds.base, clouds.top,
                                                         clouds.seed, clouds.overcast, clouds.runX, clouds.runY, clouds.runTime));
  ck_assert_uint_eq(published.runTime, change);

  for (size_t w = 0; w < 2; w++) {
    const PMoveWind *wind = w ? &turned : &after;

    // carried from where the field was built, the new wind would put them kilometres away: as far as
    // the nearer way about the field
    Weather_BuildCloudField(&initial, bounds, &fieldB);
    Weather_DriftCloudField(&fieldB, wind, change);

    float jumped = 0.f;
    for (int32_t i = 0; i < fieldA.numClouds; i++) {
      const Vec3 size = Box3_Size(bounds);
      const Vec3 d = Vec3_Subtract(fieldA.cloud[i].drift, fieldB.cloud[i].drift);
      const float x = fabsf(d.x) > .5f * size.x ? size.x - fabsf(d.x) : fabsf(d.x);
      const float y = fabsf(d.y) > .5f * size.y ? size.y - fabsf(d.y) : fabsf(d.y);
      jumped = Maxf(jumped, sqrtf(x * x + y * y));
    }

    Weather_BuildCloudField(&published, bounds, &fieldB);
    Weather_DriftCloudField(&fieldB, wind, change);

    float moved = 0.f;
    int32_t wrapped = 0;
    for (int32_t i = 0; i < fieldA.numClouds; i++) {
      const float d = Vec3_Distance(fieldA.cloud[i].drift, fieldB.cloud[i].drift);
      if (d > 1000.f) {
        wrapped++; // where it was wrapping about the field as the wind changed, the other side of it
        continue;
      }
      moved = Maxf(moved, d);
    }

    Test_Report("the wind %s at %.1f s: the clouds move %.4f m, where they would jump %.0f m\n",
                w ? "turns from 30 to 120 degrees" : "rises from 6 to 15 m/s", change * .001f, moved, jumped);

    ck_assert_int_eq(wrapped, 0);
    ck_assert_float_lt(moved, .01f);
    ck_assert_float_gt(jumped, 1000.f);
  }

  // a second after the rise, each has moved on at the new wind's speed at its height
  Weather_BuildCloudField(&published, bounds, &fieldA);
  Weather_DriftCloudField(&fieldA, &after, change);
  memcpy(fieldB.cloud, fieldA.cloud, sizeof(fieldA.cloud));
  Weather_DriftCloudField(&fieldA, &after, change + 1000);

  for (int32_t i = 0; i < fieldA.numClouds; i++) {
    const float speed = 15.f * Pm_WindProfile(fieldA.cloud[i].center.z - bounds.mins.z);
    const float step = Vec3_Distance(fieldA.cloud[i].drift, fieldB.cloud[i].drift);
    if (step < 1000.f) {
      ck_assert_float_eq_tol(step, speed, .05f);
    }
  }

  // and a rise or a fall of the wind, into a calm or out of one, fades no cloud at once
  Weather_DriftCloudField(&fieldA, &after, change);
  Weather_DriftCloudField(&fieldB, &(PMoveWind) { .speed = 0.f, .angle = 30.f }, change);
  for (int32_t i = 0; i < fieldA.numClouds; i++) {
    ck_assert_float_eq_tol(fieldA.cloud[i].opacity, fieldB.cloud[i].opacity, 1e-4f);
  }
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddWeatherTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_WeatherCloudField);
  tcase_add_test(tcase, check_Aces_WeatherCloudSight);
  tcase_add_test(tcase, check_Aces_WeatherCloudDrift);
  tcase_add_test(tcase, check_Aces_WeatherCloudDriftAgrees);
  tcase_add_test(tcase, check_Aces_WeatherCloudWindChange);
  tcase_add_test(tcase, check_Aces_WeatherCloudShadowMap);
  tcase_add_test(tcase, check_Aces_WeatherCloudShadowDrift);
  tcase_add_test(tcase, check_Aces_AmbientSeasons);
  tcase_add_test(tcase, check_Aces_AmbientEngine);
  tcase_add_test(tcase, check_Aces_AmbientCappy);
}
