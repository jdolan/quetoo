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

#include "cg_aces.h"

/**
 * @file
 * @brief The sky as the client sees it: the sun and the clouds. The server publishes the time of
 * day, from which the sun's place follows at every moment, as it does on the server. The sun turns
 * the level's `light_sun`, and its elevation colors its light, the ambient light, the sky and the
 * fog: the light through the most air, at dawn and dusk, is the dimmest and the reddest. The sun is
 * drawn in the sky, where the world, the clouds and the aircraft hide it as they come between, and a
 * pilot who looks into it is dazzled. The rain, the snow and the ash are every game's, in
 * cg_weather.c; with clouds, they fall from their bases, and above them the sky is clear.
 *
 * The clouds are the field that the server's clouds build, the same as the game's: each a cluster of
 * puffs, drawn as soft sprites that cover what is behind them, lit by the sun on top and shaded
 * beneath, and sorted from the farthest. A pilot in one sees nothing but its white, and is hidden.
 */

/**
 * @brief The colors of the daylight, by the sun's elevation, between which the light is mixed: the
 * sky's tint, the glow of the sky about the sun, the tint of the ambient light, and of the fog.
 */
static const struct {
  float elevation;
  Vec3 sky;
  Vec3 glow;
  Vec3 ambient;
  Vec3 fog;
} daylightColors[] = {
  { -2.f, { { .42f, .38f, .48f } }, { { .30f, .10f, .05f } }, { { .50f, .47f, .60f } }, { { .36f, .33f, .42f } } },
  {  0.f, { { .62f, .52f, .55f } }, { { .70f, .26f, .07f } }, { { .62f, .57f, .64f } }, { { .76f, .56f, .46f } } },
  {  4.f, { { .84f, .71f, .64f } }, { { .60f, .30f, .10f } }, { { .78f, .72f, .68f } }, { { .94f, .78f, .62f } } },
  { 10.f, { { .96f, .88f, .80f } }, { { .30f, .18f, .08f } }, { { .90f, .86f, .83f } }, { { 1.f, .92f, .82f } } },
  { 20.f, { { 1.f, .97f, .94f } }, { { .12f, .09f, .05f } }, { { .95f, .93f, .92f } }, { { 1.f, .98f, .95f } } },
  { 35.f, { { 1.f, 1.f, 1.f } }, { { .06f, .05f, .04f } }, { { 1.f, 1.f, 1.f } }, { { 1.f, 1.f, 1.f } } },
};

/**
 * @brief How much each of red, green and blue of the sun's light the air takes from it, for each air
 * mass beyond one: the blue the most, as it scatters it across the sky, and a share of all three,
 * the haze's.
 */
static const Vec3 extinction = { { .045f, .08f, .16f } };

/**
 * @brief The brightness of the sun's disc in the sky, at noon: well beyond white, so that it blooms.
 */
#define CG_SUN_DISC 10.f

/**
 * @brief The distance from the eye, in metres, at which the glare of the sun is drawn: before the
 * world, and behind the cockpit, whose frame may still hide it.
 */
#define CG_SUN_GLARE_DISTANCE 8.f

/**
 * @brief The angle, in degrees, from the sun within which a pilot looking toward it is dazzled.
 */
#define CG_SUN_GLARE_ANGLE 35.f

/**
 * @brief The light of the sky that the clouds are lit by beneath, before the daylight's tint.
 */
static const Vec3 cloudSkyLight = { { .6f, .63f, .7f } };

/**
 * @brief The size of a puff's sprite, as a multiple of its radius: its texture's vapor is a little
 * smaller than the square that holds it.
 */
#define CG_CLOUD_PUFF_SIZE 2.6f

/**
 * @brief The opacity of a puff's sprite, at its densest.
 */
#define CG_CLOUD_PUFF_OPACITY 1.f

/**
 * @brief The fog, in metres, that the eye sees through within a cloud.
 */
#define CG_CLOUD_WHITEOUT 30.f

/**
 * @brief The multiple of a puff's radius to which the whiteout reaches about it, and within which its
 * sprite fades out, for the whiteout to take it: close to a puff, its sprite would fill the view, and
 * many of them, one over another, would cost a frame to draw.
 */
#define CG_CLOUD_REACH 1.35f

/**
 * @brief The distance, in metres, beyond which no cloud is drawn, unless the horizon is farther.
 */
#define CG_CLOUD_DISTANCE 12000.f

/**
 * @brief The clouds' field, which `CS_CLOUDS` builds over the world, the same as the game's.
 */
static WeatherCloudField cloudField;

static struct {
  /**
   * @brief The time of day, `CS_SUN`.
   */
  WeatherSun sun;

  /**
   * @brief The season the level loaded in, whose textures it shows until the next, though the sun's
   * path follows the season as the server changes it; or `NULL` before any level.
   */
  const char *season;

  /**
   * @brief True if the level has a `light_sun`, which the time of day turns. A level without one is
   * lit as its map has it, and has no sun drawn in its sky.
   */
  bool hasSun;

  /**
   * @brief The direction toward the sun, and its elevation, in degrees, this frame.
   */
  Vec3 direction;
  float elevation;

  /**
   * @brief How much of each of red, green and blue of the sun's light reaches the ground this frame,
   * through the air it comes through, and how much of it lights the world, which none does once the
   * sun is down.
   */
  Vec3 transmission;
  float light;

  /**
   * @brief The clouds, `CS_CLOUDS`, the sprite of their puffs, and the density of the cloud at the
   * eye this frame.
   */
  WeatherClouds clouds;
  RenderImage *puff;
  float cloudDensity;
} module;

/**
 * @return The air mass that the sun's light comes through at the elevation, in degrees, as a
 * multiple of the air above: Kasten and Young's, which is some 38 at the horizon.
 */
static float Cg_AirMass(float elevation) {

  const float e = Maxf(elevation, 0.f);

  return 1.f / (sinf(Radians(e)) + .50572f * powf(e + 6.07995f, -1.6364f));
}

/**
 * @return The share of each of red, green and blue of the sun's light that comes through the air
 * at the elevation, in degrees, relative to that at the zenith.
 */
static Vec3 Cg_Transmission(float elevation) {

  const float airMass = Cg_AirMass(elevation) - 1.f;

  return MakeVec3(expf(-extinction.x * airMass), expf(-extinction.y * airMass), expf(-extinction.z * airMass));
}

/**
 * @brief Mixes the colors of the daylight for the sun's elevation, in degrees.
 */
static void Cg_Daylight(float elevation, Vec3 *sky, Vec3 *glow, Vec3 *ambient, Vec3 *fog) {

  const size_t last = lengthof(daylightColors) - 1;

  size_t i = 0;
  while (i < last && daylightColors[i + 1].elevation <= elevation) {
    i++;
  }

  if (i == last || elevation <= daylightColors[0].elevation) {
    *sky = daylightColors[i].sky;
    *glow = daylightColors[i].glow;
    *ambient = daylightColors[i].ambient;
    *fog = daylightColors[i].fog;
    return;
  }

  const float mix = (elevation - daylightColors[i].elevation) / (daylightColors[i + 1].elevation - daylightColors[i].elevation);

  *sky = Vec3_Mix(daylightColors[i].sky, daylightColors[i + 1].sky, mix);
  *glow = Vec3_Mix(daylightColors[i].glow, daylightColors[i + 1].glow, mix);
  *ambient = Vec3_Mix(daylightColors[i].ambient, daylightColors[i + 1].ambient, mix);
  *fog = Vec3_Mix(daylightColors[i].fog, daylightColors[i + 1].fog, mix);
}

/**
 * @see cg_aces.h
 */
void Cg_ParseSun(void) {
  module.sun = Weather_ParseSun(cgi.ConfigString(CS_SUN));
}

/**
 * @see cg_aces.h
 */
const char *Cg_LoadSeason(void) {

  module.season = Weather_SeasonName(Weather_ParseSun(cgi.ConfigString(CS_SUN)).day);

  return module.season;
}

/**
 * @see cg_aces.h
 */
const char *Cg_Season(void) {
  return module.season ?: "summer";
}

/**
 * @see cg_aces.h
 */
void Cg_ParseClouds(void) {

  module.clouds = Weather_ParseClouds(cgi.ConfigString(CS_CLOUDS));

  const CollisionBsp *bsp = cgi.Bsp();
  if (bsp && bsp->numModels) {
    Weather_BuildCloudField(&module.clouds, bsp->models[0].bounds, &cloudField);
  } else {
    cloudField.numClouds = cloudField.numPuffs = 0;
  }
}

/**
 * @see cg_aces.h
 */
bool Cg_CloudsHide(const Vec3 eye, const Vec3 point) {
  return Weather_CloudsHide(&cloudField, eye, point);
}

/**
 * @see cg_aces.h
 */
float Cg_PrecipitationCeiling_Aces(void) {
  return cloudField.numClouds ? module.clouds.base : MAX_WORLD_DIST;
}

/**
 * @see cg_aces.h
 */
void Cg_LoadSky(void) {

  Cg_ParseSun();
  Cg_ParseClouds();

  module.puff = cgi.LoadImage("sprites/cumulus", IMG_SPRITE);

  module.hasSun = false;

  const CollisionBsp *bsp = cgi.Bsp();
  for (int32_t i = 0; i < bsp->numEntities; i++) {
    if (!Str_Compare(cgi.EntityValue(bsp->entities[i], "classname")->string, "light_sun")) {
      module.hasSun = true;
      break;
    }
  }
}

/**
 * @brief Places the sun for the time of day, and colors the view's ambient light, sky and fog by its
 * elevation, its light dimmed under an overcast.
 */
static void Cg_UpdateSun(void) {

  if (!module.hasSun) {
    return;
  }

  const float hours = Weather_TimeOfDay(&module.sun, cgi.client->time);

  module.direction = Weather_SunDirection(hours, module.sun.day, module.sun.latitude);
  module.elevation = Weather_SunElevation(module.direction);

  module.transmission = Cg_Transmission(module.elevation);

  // the light fades out as the sun sets, rather than lighting the world from beneath
  const float set = Clampf01((module.elevation + 1.f) / 3.f);
  module.light = set * set * (3.f - 2.f * set);

  Vec3 sky, glow, ambient, fog;
  Cg_Daylight(module.elevation, &sky, &glow, &ambient, &fog);

  cgi.view->ambient = Vec3_Multiply(cgi.view->ambient, ambient);
  cgi.view->fogColor = Vec3_Multiply(cgi.view->fogColor, fog);

  cgi.view->skyTint = sky;
  cgi.view->sunGlow = glow;
  cgi.view->sunDirection = module.direction;

  // the disc reddens less than the light, as the eye sees it, and sinks below the horizon
  const Vec3 disc = MakeVec3(powf(module.transmission.x, .25f), powf(module.transmission.y, .25f), powf(module.transmission.z, .25f));
  const float sunk = Clampf01((module.elevation + 1.5f) / 2.f);

  cgi.view->sunColor = Vec3_Scale(disc, CG_SUN_DISC * sunk);

  // an overcast hides the sun, and spreads its light about the sky
  const float overcast = Cg_Overcast();
  const float clear = 1.f - overcast;

  module.light *= Mixf(.05f, 1.f, clear * clear);
  cgi.view->ambient = Vec3_Scale(cgi.view->ambient, 1.f + .5f * overcast);
  cgi.view->sunColor = Vec3_Scale(cgi.view->sunColor, clear * clear);
  cgi.view->sunGlow = Vec3_Scale(cgi.view->sunGlow, clear);
}

/**
 * @brief Whites out the view within a cloud: a fog of its lit vapor, through which only some tens
 * of metres are seen, and which hides the sky; and lightly at its edge, as the eye enters it.
 */
static void Cg_UpdateCloudFog(void) {

  module.cloudDensity = Weather_CloudDensity(&cloudField, cgi.view->origin, CG_CLOUD_REACH);
  if (module.cloudDensity <= 0.f) {
    return;
  }

  const float density = module.cloudDensity;

  // the distance closes geometrically, so that it narrows evenly as the eye goes in
  const float outside = cgi.view->fogFar > cgi.view->fogNear ? cgi.view->fogFar : WEATHER_CLEAR_VISIBILITY;
  cgi.view->fogFar = expf(Mixf(logf(outside), logf(CG_CLOUD_WHITEOUT), density));
  cgi.view->fogNear = Mixf(Minf(cgi.view->fogNear, cgi.view->fogFar * .5f), 0.f, density);

  // its vapor is lit as the cloud's middle is
  const Vec3 vapor = Vec3_Scale(cgi.view->skyTint, .82f * (1.f - .35f * Cg_Overcast()));
  cgi.view->fogColor = Vec3_Mix(cgi.view->fogColor, vapor, density);
  cgi.view->fogHaze = Maxf(cgi.view->fogHaze, 90.f * density);

  cgi.view->skyFog = Maxf(cgi.view->skyFog, density);
}

/**
 * @see cg_aces.h
 */
void Cg_UpdateSky(void) {

  Cg_UpdateSun();

  Cg_UpdateCloudFog();
}

/**
 * @brief Turns the level's sun, the first of the view's directional lights, which its `light_sun`
 * adds, to where the time of day places it, colored and dimmed by the air its light comes through.
 * Once the sun has set, it is put out, and casts no shadows.
 */
static void Cg_TurnSun(void) {

  if (cgi.view->numDirectionalLights == 0) {
    return;
  }

  RenderLight *light = &cgi.view->directionalLights[0];

  if (module.light <= 0.f) {
    memmove(light, light + 1, (cgi.view->numDirectionalLights - 1) * sizeof(*light));
    cgi.view->numDirectionalLights--;
    return;
  }

  // the light comes from no lower than a degree above the horizon, from where it still falls on
  // the ground, rather than skimming it, or shining up through it
  Vec3 dir = module.direction;
  const float lowest = sinf(Radians(1.f));
  if (dir.z < lowest) {
    const float horizontal = sqrtf(dir.x * dir.x + dir.y * dir.y) ?: 1.f;
    const float scale = sqrtf(1.f - lowest * lowest) / horizontal;
    dir = MakeVec3(dir.x * scale, dir.y * scale, lowest);
  }

  light->direction = Vec3_Negate(dir);
  light->color = Vec3_Multiply(light->color, module.transmission);
  light->intensity *= module.light;
}

/**
 * @return How much of the sun the eye sees, from 0 to 1: none if the world or an aircraft is in the
 * way, or if it has set. Land so far off that it is lost in the sky toward the horizon hides it no
 * more than it is seen.
 */
static float Cg_SunVisibility(void) {

  if (module.elevation < -1.f) {
    return 0.f;
  }

  const Vec3 eye = cgi.view->origin;
  const Vec3 end = Vec3_Fmaf(eye, MAX_WORLD_DIST, module.direction);

  float visibility = Clampf01((module.elevation + 1.f) / 2.f);

  // the clouds dim it, as far as their vapor is thick between
  visibility *= expf(-Weather_CloudDepth(&cloudField, eye, Vec3_Fmaf(eye, 16000.f, module.direction)) / 15.f);
  if (visibility <= .001f) {
    return 0.f;
  }

  const CollisionTrace tr = cgi.Trace(eye, end, Box3_Zero(), Cg_Self(), CONTENTS_MASK_SOLID);
  if (tr.fraction < 1.f && !(tr.surface & SURF_SKY)) {

    const Vec2 horizon = cgi.view->fogHorizon;
    if (horizon.y <= horizon.x) {
      return 0.f;
    }

    const float lost = Clampf01((Vec3_Distance(eye, tr.end) - horizon.x) / (horizon.y - horizon.x));
    visibility *= lost * lost * (3.f - 2.f * lost);
  }

  return visibility;
}

/**
 * @brief Adds the glare of the sun, where the pilot looks toward it and sees it: a haze of its light
 * over the view, and a starburst about it, both brighter the nearer it is to where they look. It is
 * what makes an attack out of the sun an ambush.
 */
static void Cg_AddSunGlare(void) {

  const float facing = Vec3_Dot(cgi.view->forward, module.direction);
  const float threshold = cosf(Radians(CG_SUN_GLARE_ANGLE));
  if (facing <= threshold) {
    return;
  }

  const float visibility = Cg_SunVisibility();
  if (visibility <= 0.f) {
    return;
  }

  const float look = (facing - threshold) / (1.f - threshold);
  const float glare = visibility * look * look * (1.f - Cg_Overcast());

  const Vec3 color = Vec3_Scale(cgi.view->sunColor, 1.f / CG_SUN_DISC);
  const Vec3 origin = Vec3_Fmaf(cgi.view->origin, CG_SUN_GLARE_DISTANCE, module.direction);

  cgi.AddSprite(cgi.view, &(RenderSprite) {
    .origin = origin,
    .size = CG_SUN_GLARE_DISTANCE * 1.2f,
    .media = (RenderMedia *) cgameMedia.sprites.particle2,
    .color = Vec3_Scale(color, .9f * glare),
  });

  cgi.AddSprite(cgi.view, &(RenderSprite) {
    .origin = origin,
    .size = CG_SUN_GLARE_DISTANCE * .45f,
    .media = (RenderMedia *) cgameMedia.sprites.flash,
    .rotation = Radians(cgi.view->angles.y * .5f),
    .color = Vec3_Scale(color, 1.5f * glare),
  });
}

/**
 * @return The light that falls on a puff, from the sky beneath and about it, and from the sun on its
 * sunward side and its top: the light of a cloud's top is the sun's, and of its base the sky's.
 */
static Vec3 Cg_PuffLight(const WeatherCloud *cloud, const Vec4 *puff, const Vec3 sky, const Vec3 sun) {

  const float height = Clampf01((puff->z - module.clouds.base) / Maxf(cloud->height, 1.f));

  const Vec3 middle = MakeVec3(cloud->center.x, cloud->center.y, cloud->center.z + .4f * cloud->height);
  const Vec3 outward = Vec3_Normalize(Vec3_Subtract(puff->xyz, middle));

  const float facing = .5f + .5f * Vec3_Dot(outward, module.direction);
  const float lit = Clampf01(.3f + .7f * facing) * (.3f + .7f * height);

  return Vec3_Add(Vec3_Scale(sky, .7f + .3f * height), Vec3_Scale(sun, .7f * lit));
}

/**
 * @return The hash of the puff's index, from 0 to 1, which leans its sprite a little either way: its
 * texture is lit from above, and stays upright.
 */
static float Cg_PuffSpin(int32_t index) {

  uint32_t h = (uint32_t) index * 0x9e3779b9u;
  h ^= h >> 15;
  h *= 0x2c1b3c6du;
  h ^= h >> 12;

  return (h & 0xffff) / 65536.f;
}

/**
 * @brief Adds the clouds that the view may see, each puff a sprite that covers what is behind it,
 * facing the eye, upright to the world, and leaning a little of its own. A cloud beyond the horizon,
 * or behind the eye, is left out, and a puff the eye is within fades, for the whiteout to take it.
 */
static void Cg_AddClouds(void) {

  if (!cloudField.numClouds || !module.puff) {
    return;
  }

  const Vec3 eye = cgi.view->origin;
  const Vec3 forward = cgi.view->forward;

  float horizon = cgi.view->fogHorizon.y > 0.f ? cgi.view->fogHorizon.y : CG_CLOUD_DISTANCE;

  // nothing is seen beyond the fog, as in rain or within a cloud
  if (cgi.view->fogFar > cgi.view->fogNear) {
    horizon = Minf(horizon, cgi.view->fogFar);
  }

  // the cone of the view, widened to its corners
  const float tanX = tanf(Radians(cgi.view->fov.x * .5f)), tanY = tanf(Radians(cgi.view->fov.y * .5f));
  const float cone = atanf(sqrtf(tanX * tanX + tanY * tanY));

  // the light of the sky beneath, and of the sun above, which an overcast dims
  const Vec3 sky = Vec3_Scale(Vec3_Multiply(cloudSkyLight, cgi.view->skyTint), 1.f - .3f * Cg_Overcast());
  Vec3 sun = Vec3_Scale(module.transmission, .95f * module.light);
  if (!module.hasSun) {
    sun = Vec3_Scale(Vec3_One(), .6f);
  }

  const WeatherCloud *cloud = cloudField.cloud;
  for (int32_t i = 0; i < cloudField.numClouds; i++, cloud++) {

    const Vec3 center = Box3_Center(cloud->bounds);
    const float radius = Box3_Radius(cloud->bounds);

    float distance;
    const Vec3 dir = Vec3_NormalizeLength(Vec3_Subtract(center, eye), &distance);
    if (distance - radius > horizon) {
      continue;
    }

    if (distance > radius) {
      const float angle = acosf(Clampf(Vec3_Dot(dir, forward), -1.f, 1.f));
      if (angle - asinf(Minf(radius / distance, 1.f)) > cone) {
        continue;
      }
    }

    const Vec4 *puff = cloudField.puffs + cloud->firstPuff;
    for (int32_t j = 0; j < cloud->numPuffs; j++, puff++) {

      float d;
      const Vec3 toEye = Vec3_NormalizeLength(Vec3_Subtract(eye, puff->xyz), &d);

      // close to a puff, its sprite would fill the view, and within it be a flat card about the eye:
      // the whiteout is the puff there; and beyond the fog, it is lost
      const float fade = Clampf01((d - .9f * puff->w) / ((CG_CLOUD_REACH - .9f) * puff->w));
      if (fade <= 0.f || d - puff->w > horizon) {
        continue;
      }

      // facing the eye, upright to the world, unless it is directly above or beneath
      Vec3 up = Vec3_Subtract(Vec3_Up(), Vec3_Scale(toEye, toEye.z));
      if (Vec3_Length(up) < .05f) {
        up = Vec3_Subtract(MakeVec3(1.f, 0.f, 0.f), Vec3_Scale(toEye, toEye.x));
      }
      up = Vec3_Normalize(up);

      const Vec3 right = Vec3_Cross(toEye, up);
      const Vec3 euler = Vec3_EulerVectors(toEye, right, up);

      cgi.AddSprite(cgi.view, &(RenderSprite) {
        .origin = puff->xyz,
        .size = CG_CLOUD_PUFF_SIZE * puff->w,
        .media = (RenderMedia *) module.puff,
        .dir = toEye,
        .rotation = Radians(euler.z + 24.f * (Cg_PuffSpin(cloud->firstPuff + j) - .5f)),
        .color = Cg_PuffLight(cloud, puff, sky, sun),
        .flags = SPRITE_BLEND,
        .opacity = CG_CLOUD_PUFF_OPACITY * fade,
      });
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AddSky(void) {

  if (module.hasSun) {
    Cg_TurnSun();
    Cg_AddSunGlare();
  }

  Cg_AddClouds();
}
