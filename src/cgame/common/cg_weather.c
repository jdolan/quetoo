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

/**
 * @file
 * @brief The weather as the client sees it, in every game: the rain, the snow and the ash that the
 * server decides.
 *
 * They fall about the eye, from a grid of cells in the air that falls with them and drifts with the
 * wind, each holding a drop, a flake or none, by a hash of its place: nothing is kept from one frame
 * to the next, and they are where they would be however fast the eye moves through them. A drop is
 * drawn as a streak along its motion past the eye, so that rain met at speed streams past; a flake
 * that hardly moves past the eye is a dot. They hide the distance in their fog, and overcast the sky.
 *
 * They fall only where the sky is open above: the client traces each column of the air near the eye
 * up to the sky, past any roof, and down from the sky to the first surface beneath it, once, while
 * the column stays near the eye, and draws a drop only between the two. So it does not rain indoors,
 * under a bridge or in a hangar, and it rains on the roofs. Rain splashes where it lands, and is
 * heard the louder the more of the sky is open about the eye.
 *
 * The time of day turns the level's `light_sun` to where the sun is, if the level, or the server,
 * names a time, or the module's world has a day of its own: the server's path for it passes through
 * where the map aims it at the level's time, or keeps to the compass of a world built to one. The
 * sun's elevation colors its light, the ambient light, the sky and the fog: the light through the
 * most air, at dawn and dusk, is the dimmest and the reddest, and after dusk the night falls. The sun
 * is drawn in the sky, where the world hides it as it comes between, and so is the moon, in its phase;
 * once the sun has set, the moon lights the world through the same `light_sun`, dim and cool, and
 * brightens the night sky. A level whose sky is a family of skies, a day's, a golden hour's and a
 * night's, sees them blended by the sun's elevation, its day's and golden hour's turned to the sun. A
 * level that names no time keeps its sun where its map aims it, its color as it is, and its sky as it
 * is painted, with no sun drawn in it.
 *
 * @details Their sizes, speeds and distances are a metre's, drawn at the module's scale,
 * `cgameUnitsPerMetre`: a unit to the metre in aces, and to the inch in Quetoo.
 */

/**
 * @brief A layer of a precipitation about the eye: the radius, in metres, within which it is drawn,
 * the size of the cells of its grid, each of which holds a drop or a flake, or none, and the width
 * of each. Each falls in two, a fine one close about the eye, and a coarse one beyond it, so that the
 * air is thick with it near the eye, for no more drops than a few thousand.
 */
typedef struct {
  float radius;
  float cell;
  float width;
} CGamePrecipitationLayer;

/**
 * @brief A precipitation, as it falls: its layers, the speed, in metres per second, at which it
 * falls, how far, in metres, it sways as it falls, and the seed of its cells' hash.
 */
typedef struct {
  CGamePrecipitationLayer layers[2];
  float speed;
  float sway;
  uint32_t seed;
} CGamePrecipitationKind;

static const CGamePrecipitationKind rain = {
  .layers = {
    { .radius = 12.f, .cell = 1.5f, .width = .008f },
    { .radius = 40.f, .cell = 4.f, .width = .014f },
  },
  .speed = 9.f,
  .seed = 0x7a1
};

static const CGamePrecipitationKind snow = {
  .layers = {
    { .radius = 10.f, .cell = 1.5f, .width = .07f },
    { .radius = 30.f, .cell = 4.f, .width = .1f },
  },
  .speed = 1.2f,
  .sway = .3f,
  .seed = 0x5e0
};

static const CGamePrecipitationKind ash = {
  .layers = {
    { .radius = 8.f, .cell = 1.f, .width = .06f },
    { .radius = 24.f, .cell = 2.5f, .width = .09f },
  },
  .speed = .8f,
  .sway = .5f,
  .seed = 0xa54
};

/**
 * @brief The time, in seconds, over which a drop or a flake is streaked along its motion past the eye:
 * the eye's persistence, as a camera's shutter.
 */
#define CG_PRECIPITATION_STREAK .07f

/**
 * @brief The fog's color in rain, in snow and in ash, before the daylight's tint.
 */
static const Vec3 rainFog = { { .58f, .61f, .66f } };
static const Vec3 snowFog = { { .82f, .84f, .88f } };
static const Vec3 ashFog = { { .46f, .43f, .40f } };

/**
 * @brief The color that a flake of ash darkens what is behind it by.
 */
static const Vec3 ashColor = { { .34f, .32f, .3f } };

/**
 * @brief The height, in metres, over which the precipitation's haze thins by a factor of e above the
 * height that it falls from, and the overcast it falls from clears as the eye climbs above it: so
 * that the haze has no top to be seen, from beneath or from above.
 */
#define CG_PRECIPITATION_ABOVE 250.f

/**
 * @brief A column of the sky mask: which it is, in columns of its mask's width from the world's
 * origin, and the heights, in world units, of the sky above it and of the first surface beneath the
 * sky, between which the precipitation falls in it. Where the sky is not open above it, the sky is no
 * higher than the floor, and nothing falls in it.
 */
typedef struct {
  int32_t x, y;
  float sky, floor;
} CGameSkyColumn;

/**
 * @brief The columns on a side of a sky mask, which wraps about the world, so that each column near
 * the eye has its own place in it and keeps it while it stays near: a power of two, and more than the
 * columns across its radius.
 */
#define CG_SKY_MASK_SIZE 64

/**
 * @brief The sky over the air near the eye, column by column: fine, close about the eye, where a drop
 * is seen at the eaves and in the doorways, and coarse beyond. Each is the width of its columns and
 * the radius within which they are kept traced, in metres, the columns, and the eye's column at the
 * last pass that left none untraced, after which none is traced again until the eye moves on.
 */
typedef struct {
  float width;
  float radius;
  CGameSkyColumn columns[CG_SKY_MASK_SIZE * CG_SKY_MASK_SIZE];
  int32_t eyeX, eyeY;
  bool complete;
} CGameSkyMask;

static CGameSkyMask fineMask = { .width = .5f, .radius = 12.f };
static CGameSkyMask coarseMask = { .width = 2.f, .radius = 40.f };

/**
 * @brief The most columns traced each frame. A column not yet traced holds nothing, so that the
 * precipitation fills in about the eye as a level loads, the nearest first, over a few frames.
 */
#define CG_SKY_MASK_BUDGET 256

/**
 * @brief The most roofs above one another that a column is traced through to find its sky.
 */
#define CG_SKY_MASK_ROOFS 4

/**
 * @brief How far, in metres, into a roof a column's trace starts again, to find what is above it.
 */
#define CG_SKY_MASK_STEP .05f

/**
 * @brief The rings that rain splashes where it lands, per square metre each second in a downpour,
 * within the radius, in metres, about the eye.
 */
#define CG_RAIN_SPLASHES 1.5f
#define CG_RAIN_SPLASH_RADIUS 8.f

/**
 * @brief The colors of the daylight, by the sun's elevation, between which the light is mixed: the
 * tint of a sky of one cubemap, the glow of the sky about the sun, the tint of the ambient light, and
 * of the fog; and the tint of a family of skies, whose layers are painted for their times of day, and
 * which only the twilight between the golden hour's and the night's dims. Below the first, it is night.
 */
static const struct {
  float elevation;
  Vec3 sky;
  Vec3 glow;
  Vec3 ambient;
  Vec3 fog;
  Vec3 layered;
} daylightColors[] = {
  { -18.f, { { .05f, .06f, .10f } }, { { 0.f, 0.f, 0.f } }, { { .36f, .38f, .52f } }, { { .05f, .06f, .09f } }, { { 1.f, 1.f, 1.f } } },
  { -12.f, { { .07f, .08f, .14f } }, { { .02f, .01f, .01f } }, { { .38f, .39f, .52f } }, { { .07f, .08f, .12f } }, { { 1.f, 1.f, 1.f } } },
  {  -6.f, { { .20f, .19f, .28f } }, { { .14f, .05f, .03f } }, { { .42f, .41f, .50f } }, { { .19f, .18f, .25f } }, { { .82f, .8f, .86f } } },
  {  -2.f, { { .42f, .38f, .48f } }, { { .30f, .10f, .05f } }, { { .50f, .47f, .60f } }, { { .36f, .33f, .42f } }, { { .95f, .92f, .96f } } },
  {   0.f, { { .62f, .52f, .55f } }, { { .70f, .26f, .07f } }, { { .62f, .57f, .64f } }, { { .76f, .56f, .46f } }, { { 1.f, 1.f, 1.f } } },
  {   4.f, { { .84f, .71f, .64f } }, { { .60f, .30f, .10f } }, { { .78f, .72f, .68f } }, { { .94f, .78f, .62f } }, { { 1.f, 1.f, 1.f } } },
  {  10.f, { { .96f, .88f, .80f } }, { { .30f, .18f, .08f } }, { { .90f, .86f, .83f } }, { { 1.f, .92f, .82f } }, { { 1.f, 1.f, 1.f } } },
  {  20.f, { { 1.f, .97f, .94f } }, { { .12f, .09f, .05f } }, { { .95f, .93f, .92f } }, { { 1.f, .98f, .95f } }, { { 1.f, 1.f, 1.f } } },
  {  35.f, { { 1.f, 1.f, 1.f } }, { { .06f, .05f, .04f } }, { { 1.f, 1.f, 1.f } }, { { 1.f, 1.f, 1.f } }, { { 1.f, 1.f, 1.f } } },
};

/**
 * @brief The sun's elevations, in degrees, between which a family of skies passes from its golden
 * hour's to its day's, and from its golden hour's to its night's: the golden hour's is seen alone
 * between them, about sunrise and sunset, and the night's alone from nautical dusk to nautical dawn.
 */
#define CG_SKY_GOLDEN_DAY_LOW 2.f
#define CG_SKY_GOLDEN_DAY_HIGH 14.f
#define CG_SKY_GOLDEN_NIGHT_HIGH -3.f
#define CG_SKY_GOLDEN_NIGHT_LOW -12.f

/**
 * @brief An overcast hides the sun, and spreads its light about the sky. Under a full overcast by day,
 * the sky's light rises by a share of a clear sky's, and the overcast itself lights the world from
 * above, gray, with this share of the light that the sun it hides would have given level ground, at
 * its height and through the air it shines through: darker than the sun's, as an overcast is, and
 * darker in the morning and the evening than at noon, as the sun is. At night, the sky's light rises
 * by less, as much as the moon's and the stars' light is spread.
 */
#define CG_OVERCAST_DAY 1.f
#define CG_OVERCAST_NIGHT .5f
#define CG_OVERCAST_LIGHT .5f

/**
 * @brief The tint that a full moon high in the sky gives the night: the sky's, which it lights a deep
 * blue, and the ambient light's, which it adds to, as a multiple of the night's.
 */
static const Vec3 moonlitSky = { { 1.5f, 1.7f, 2.2f } };
static const Vec3 moonlitAmbient = { { 1.8f, 2.f, 2.4f } };

/**
 * @brief The color of the moon's light, which is the sun's, the eye seeing it bluer at night.
 */
static const Vec3 moonColor = { { .62f, .74f, 1.f } };

/**
 * @brief The weights of red, green and blue in a color's brightness, by which an overcast grays the
 * light it spreads.
 */
static const Vec3 luminance = { { .2126f, .7152f, .0722f } };

/**
 * @brief How much each of red, green and blue of the sun's light the air takes from it, for each air
 * mass beyond one: the blue the most, as it scatters it across the sky, and a share of all three,
 * the haze's.
 */
static const Vec3 extinction = { { .045f, .08f, .16f } };

static struct {
  /**
   * @brief The time of day, `CS_SUN`, and whether there is one.
   */
  WeatherSun time;
  bool timed;

  /**
   * @brief True if the level has a `light_sun`, which the time of day turns. A level without one is
   * lit as its map has it, and has no sun drawn in its sky.
   */
  bool hasSun;

  /**
   * @brief The sun and the moon this frame, and how dark it is.
   */
  CGameSun sun;
  CGameMoon moon;
  float darkness;

  /**
   * @brief The light of the sky this frame, by the sun's elevation and the moon.
   */
  Vec3 skyLight;

  /**
   * @brief The light of an overcast from above this frame, by day, as a share of the sun's, gray.
   */
  float overcastLight;

  /**
   * @brief The precipitation, `CS_PRECIPITATION`, and how overcast it makes the sky this frame.
   */
  WeatherPrecipitation precipitation;
  float overcast;

  /**
   * @brief How hard it rains at the eye this frame, beneath what it falls from and an open sky.
   */
  float rainAtEye;

  /**
   * @brief The eye's velocity, smoothed, by which the drops stream past it, and where and when it was
   * last.
   */
  Vec3 eyeVelocity;
  Vec3 lastEye;
  uint32_t lastTime;

  /**
   * @brief The wind at the eye this frame, and how far, in metres, it has carried the precipitation's
   * grid, east and north, by the client's time `driftTime`: the wind summed frame by frame, so that the
   * grid moves at the wind's speed as it changes, and not at the change of the wind times the time.
   */
  Vec3 wind;
  double drift[2];
  uint32_t driftTime;
} module;

/**
 * @brief The tail of `Cg_WindAt`: still air.
 */
static Vec3 Cg_WindAt_Common(const Vec3 point) {
  return Vec3_Zero();
}

CGameWindAtHook Cg_WindAt = Cg_WindAt_Common;

/**
 * @brief The tail of `Cg_PrecipitationCeiling`: the precipitation falls from above the world.
 */
static float Cg_PrecipitationCeiling_Common(void) {
  return MAX_WORLD_DIST;
}

CGamePrecipitationCeilingHook Cg_PrecipitationCeiling = Cg_PrecipitationCeiling_Common;

/**
 * @brief The tail of `Cg_SkyOvercast`: no overcast but the precipitation's.
 */
static float Cg_SkyOvercast_Common(void) {
  return 0.f;
}

CGameSkyOvercastHook Cg_SkyOvercast = Cg_SkyOvercast_Common;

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
 * @return The share of its light that the sun gives at the elevation, in degrees, which fades out as it sets,
 * rather than lighting the world from beneath.
 */
static float Cg_SunLight(float elevation) {
  return Smoothstepf(-1.f, 2.f, elevation);
}

/**
 * @brief Mixes the colors of the daylight for the sun's elevation, in degrees.
 */
static void Cg_Daylight(float elevation, bool layered, Vec3 *sky, Vec3 *glow, Vec3 *ambient, Vec3 *fog) {

  const size_t last = lengthof(daylightColors) - 1;

  size_t i = 0;
  while (i < last && daylightColors[i + 1].elevation <= elevation) {
    i++;
  }

  if (i == last || elevation <= daylightColors[0].elevation) {
    *sky = layered ? daylightColors[i].layered : daylightColors[i].sky;
    *glow = daylightColors[i].glow;
    *ambient = daylightColors[i].ambient;
    *fog = daylightColors[i].fog;
    return;
  }

  const float mix = (elevation - daylightColors[i].elevation) / (daylightColors[i + 1].elevation - daylightColors[i].elevation);

  if (layered) {
    *sky = Vec3_Mix(daylightColors[i].layered, daylightColors[i + 1].layered, mix);
  } else {
    *sky = Vec3_Mix(daylightColors[i].sky, daylightColors[i + 1].sky, mix);
  }
  *glow = Vec3_Mix(daylightColors[i].glow, daylightColors[i + 1].glow, mix);
  *ambient = Vec3_Mix(daylightColors[i].ambient, daylightColors[i + 1].ambient, mix);
  *fog = Vec3_Mix(daylightColors[i].fog, daylightColors[i + 1].fog, mix);
}

/**
 * @return True if the world's sky is a family of skies, whose layers the view blends.
 */
static bool Cg_SkyIsFamily(void) {

  const RenderModel *world = cgi.WorldModel();
  if (!world || !world->bsp) {
    return false;
  }

  for (int32_t i = 0; i < SKY_LAYERS; i++) {
    if (world->bsp->skyLayers[i]) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Blends a family of skies by the sun's elevation: its golden hour's about sunrise and sunset,
 * its day's above, and its night's below, its day's and its golden hour's turned so that the side of
 * each that its own sun lit, which faces east as it is painted, faces the sun, wherever it is.
 */
static void Cg_BlendSky(const CGameSun *sun) {

  const float e = sun->elevation;

  const float day = Smoothstepf(CG_SKY_GOLDEN_DAY_LOW, CG_SKY_GOLDEN_DAY_HIGH, e);
  const float night = Smoothstepf(CG_SKY_GOLDEN_NIGHT_HIGH, CG_SKY_GOLDEN_NIGHT_LOW, e);

  const float yaw = Degrees(atan2f(sun->direction.y, sun->direction.x));

  cgi.view->skyBlend = (RenderSkyBlend) {
    .weights = { day, Maxf(0.f, 1.f - day - night), night },
    .yaws = { yaw, yaw, 0.f },
  };
}

/**
 * @see cg_weather.h
 */
void Cg_ParseSun(void) {

  const char *string = cgi.ConfigString(CS_SUN);

  module.time = Weather_ParseSun(string);
  module.timed = *string != '\0';
}

/**
 * @see cg_weather.h
 */
const CGameSun *Cg_Sun(void) {
  return &module.sun;
}

/**
 * @see cg_weather.h
 */
const CGameMoon *Cg_Moon(void) {
  return &module.moon;
}

/**
 * @see cg_weather.h
 */
float Cg_Darkness(void) {
  return module.darkness;
}

/**
 * @see cg_weather.h
 */
Vec3 Cg_SkyLight(void) {
  return module.sun.shines ? module.skyLight : Vec3_One();
}

/**
 * @see cg_weather.h
 */
void Cg_ParsePrecipitation(void) {
  module.precipitation = Weather_ParsePrecipitation(cgi.ConfigString(CS_PRECIPITATION));
}

/**
 * @see cg_weather.h
 */
const WeatherPrecipitation *Cg_Precipitation(void) {
  return &module.precipitation;
}

/**
 * @see cg_weather.h
 */
float Cg_Overcast(void) {
  return module.overcast;
}

/**
 * @see cg_weather.h
 */
void Cg_LoadWeather(void) {

  Cg_ParseSun();
  Cg_ParsePrecipitation();

  module.sun = (CGameSun) { .shines = false };
  module.moon = (CGameMoon) { .shines = false };
  module.darkness = 0.f;
  module.hasSun = false;

  const CollisionBsp *bsp = cgi.Bsp();
  for (int32_t i = 0; i < bsp->numEntities; i++) {
    if (!Str_Compare(cgi.EntityValue(bsp->entities[i], "classname")->string, "light_sun")) {
      module.hasSun = true;
      break;
    }
  }

  // the level's columns are traced anew, as they come near the eye
  CGameSkyMask *masks[] = { &fineMask, &coarseMask };
  for (size_t i = 0; i < lengthof(masks); i++) {
    for (size_t j = 0; j < lengthof(masks[i]->columns); j++) {
      masks[i]->columns[j] = (CGameSkyColumn) { .x = INT32_MIN, .y = INT32_MIN };
    }
    masks[i]->complete = false;
  }

  module.overcast = 0.f;
  module.eyeVelocity = Vec3_Zero();
  module.lastTime = 0;

  module.overcastLight = 0.f;

  module.wind = Vec3_Zero();
  module.drift[0] = module.drift[1] = 0.0;
  module.driftTime = 0;
}

/**
 * @brief Thickens the fog to the visibility through the precipitation, which grays it, beneath the
 * height that it falls from: a line of sight is fogged for as much of it as runs through the
 * precipitation, from beneath it or from above it alike. The overcast that it falls from veils the
 * sky, and clears as the eye climbs above it. The sky's own overcast, the module's, hides the sun as
 * much, at every height, but fogs nothing.
 */
static void Cg_UpdatePrecipitation(void) {

  const WeatherPrecipitation *p = &module.precipitation;
  const float metre = cgameUnitsPerMetre;

  const float ceiling = Cg_PrecipitationCeiling();
  const float falloff = CG_PRECIPITATION_ABOVE * metre;

  // the precipitation's overcast, as thick at every height that it falls through; and as the eye
  // sees the sky through it, which clears as its haze thins above that
  const float falling = Weather_Overcast(p);
  const float overcast = falling * expf(-Maxf(cgi.view->origin.z - ceiling, 0.f) / falloff);

  module.overcast = Maxf(overcast, Clampf01(Cg_SkyOvercast()));

  if (falling <= 0.f) {
    return;
  }

  const float visibility = Weather_Visibility(p) * metre;

  // the map's fog, which lies at every height, or the precipitation's, whichever is the thicker
  if (cgi.view->fogFar <= cgi.view->fogNear || visibility < cgi.view->fogFar) {
    cgi.view->fogNear = visibility * .02f;
    cgi.view->fogFar = visibility;
    cgi.view->fogCeiling = ceiling;
    cgi.view->fogFalloff = falloff;
  }

  // each falls in its own gray, in the share it has of the whole
  const float total = Maxf(p->rain + p->snow + p->ash, .001f);
  Vec3 tint = Vec3_Scale(rainFog, p->rain / total);
  tint = Vec3_Fmaf(tint, p->snow / total, snowFog);
  tint = Vec3_Fmaf(tint, p->ash / total, ashFog);

  const Vec3 fog = Vec3_Scale(tint, Mixf(1.f, .75f, falling));

  cgi.view->fogColor = Vec3_Mix(cgi.view->fogColor, Vec3_Multiply(cgi.view->fogColor, fog), falling);
  cgi.view->fogHaze = Maxf(cgi.view->fogHaze, 30.f * falling);

  cgi.view->skyFog = Maxf(cgi.view->skyFog, .85f * overcast);
}

/**
 * @brief Follows the eye's velocity, which the drops stream past it at, from where it was in the last
 * frame, smoothed; a leap, as a respawn or a teleport, starts it afresh.
 */
static void Cg_UpdateEyeVelocity(void) {

  const Vec3 eye = cgi.view->origin;
  const uint32_t now = cgi.client->unclampedTime;

  if (module.lastTime && now > module.lastTime && now - module.lastTime < 250) {
    const float seconds = (now - module.lastTime) / 1000.f;
    const Vec3 velocity = Vec3_Scale(Vec3_Subtract(eye, module.lastEye), 1.f / seconds);

    if (Vec3_Length(velocity) < 300.f * cgameUnitsPerMetre) {
      module.eyeVelocity = Vec3_Mix(module.eyeVelocity, velocity, Minf(1.f, seconds * 12.f));
    } else {
      module.eyeVelocity = Vec3_Zero();
    }
  } else if (!module.lastTime || now - module.lastTime >= 250) {
    module.eyeVelocity = Vec3_Zero();
  }

  module.lastEye = eye;
  module.lastTime = now;
}

/**
 * @brief Places the moon for the time of day, and its disc in the sky, in its phase, pale by day and
 * bright by night, reddened and sunk at the horizon as the sun is; and finds how much it lights the
 * world, and the night sky, which an overcast hides it from.
 */
static void Cg_UpdateMoon(void) {

  CGameMoon *moon = &module.moon;

  moon->direction = Weather_MoonAt(&module.time, cgi.client->time);
  moon->elevation = Weather_SunElevation(moon->direction);
  moon->age = Weather_MoonAge(&module.time, cgi.client->time);
  moon->illumination = Weather_MoonIllumination(moon->age);
  moon->shines = moon->elevation > -1.5f;

  if (!moon->shines) {
    moon->light = 0.f;
    return;
  }

  const float clear = 1.f - Cg_Overcast();
  const float risen = Smoothstepf(-1.f, 12.f, moon->elevation);

  // its light grows faster than its lit share, as the real moon's does, so that a crescent lights
  // little, and only once the twilight has faded
  moon->light = module.darkness * risen * powf(moon->illumination, 1.5f) * Mixf(.15f, 1.f, clear * clear);

  const Vec3 transmission = Cg_Transmission(moon->elevation);
  moon->color = Vec3_Multiply(moonColor, transmission);
  const Vec3 disc = MakeVec3(powf(transmission.x, .5f), powf(transmission.y, .6f), powf(transmission.z, .8f));
  const float sunk = Clampf01((moon->elevation + 1.5f) / 2.f);

  cgi.view->moonDirection = moon->direction;
  cgi.view->moonColor = Vec3_Scale(disc, Mixf(CG_MOON_DISC_DAY, CG_MOON_DISC, module.darkness) * sunk * clear * clear);
  cgi.view->moonHalo = CG_MOON_HALO * module.darkness * powf(moon->illumination, 1.5f);
}

/**
 * @brief Places the sun for the time of day, and colors the view's ambient light, sky and fog by its
 * elevation, its light dimmed under an overcast, and darkening into the night, which the moon lights;
 * and blends a family of skies for it. Without a time of day, or a sun, the sky and the light are as
 * the map has them.
 */
static void Cg_UpdateSun(void) {

  CGameSun *sun = &module.sun;

  sun->shines = module.timed && module.hasSun;
  if (!sun->shines) {
    module.moon = (CGameMoon) { .shines = false };
    module.darkness = 0.f;
    return;
  }

  sun->direction = Weather_SunAt(&module.time, cgi.client->time);
  sun->elevation = Weather_SunElevation(sun->direction);

  sun->transmission = Cg_Transmission(sun->elevation);

  sun->light = Cg_SunLight(sun->elevation);

  const float daylight = sun->light;

  module.darkness = Smoothstepf(0.f, -12.f, sun->elevation);

  const bool layered = Cg_SkyIsFamily();

  Vec3 sky, glow, ambient, fog;
  Cg_Daylight(sun->elevation, layered, &sky, &glow, &ambient, &fog);

  if (layered) {
    Cg_BlendSky(sun);
  }

  Cg_UpdateMoon();

  // the moon lights the night: the sky a deep blue, and the ambient light, as much as it shines
  const float moonlight = module.moon.light;
  sky = Vec3_Multiply(sky, Vec3_Mix(Vec3_One(), moonlitSky, moonlight));

  // the light of the sky, which a family's tint leaves to its layers, but which lights what it alone
  // lights, as a cloud's underside
  Vec3 unused[3];
  Cg_Daylight(sun->elevation, false, &module.skyLight, &unused[0], &unused[1], &unused[2]);
  module.skyLight = Vec3_Multiply(module.skyLight, Vec3_Mix(Vec3_One(), moonlitSky, moonlight));
  ambient = Vec3_Multiply(ambient, Vec3_Mix(Vec3_One(), moonlitAmbient, moonlight));
  fog = Vec3_Multiply(fog, Vec3_Mix(Vec3_One(), moonlitSky, moonlight));

  // an overcast hides the sun, and spreads its light about the sky: by day, the warmth of a low sun
  // is lost in it, the sky's light rises, and the overcast lights the world from above, gray
  const float overcast = Cg_Overcast();
  const float clear = 1.f - overcast;

  const float gray = overcast * daylight;
  ambient = Vec3_Mix(ambient, Vec3_Scale(Vec3_One(), Vec3_Dot(ambient, luminance)), gray);
  fog = Vec3_Mix(fog, Vec3_Scale(Vec3_One(), Vec3_Dot(fog, luminance)), gray);

  const float spread = 1.f + overcast * Mixf(CG_OVERCAST_NIGHT, CG_OVERCAST_DAY, daylight);
  ambient = Vec3_Scale(ambient, spread);
  module.skyLight = Vec3_Scale(module.skyLight, spread);
  // the overcast's light falls from straight above, on level ground whole, where the sun's falls at
  // its height, the less the lower it is: so it is a share of what the sun would have given it, at
  // the height that Cg_LightDirection holds its light to, and through the air it comes through
  const float level = sinf(Radians(Maxf(sun->elevation, 1.f))) * Vec3_Dot(sun->transmission, luminance);
  module.overcastLight = CG_OVERCAST_LIGHT * gray * level;

  cgi.view->ambient = Vec3_Multiply(cgi.view->ambient, ambient);
  cgi.view->fogColor = Vec3_Multiply(cgi.view->fogColor, fog);

  cgi.view->skyTint = sky;
  cgi.view->sunGlow = glow;
  cgi.view->sunDirection = sun->direction;

  // the disc reddens less than the light, as the eye sees it, and sinks below the horizon
  const Vec3 disc = MakeVec3(powf(sun->transmission.x, .25f), powf(sun->transmission.y, .25f), powf(sun->transmission.z, .25f));
  const float sunk = Clampf01((sun->elevation + 1.5f) / 2.f);

  cgi.view->sunColor = Vec3_Scale(disc, CG_SUN_DISC * sunk);

  // and the disc, its glow and its light are hidden in it
  sun->light *= Mixf(.05f, 1.f, clear * clear);
  cgi.view->sunColor = Vec3_Scale(cgi.view->sunColor, clear * clear);
  cgi.view->sunGlow = Vec3_Scale(cgi.view->sunGlow, clear);
}

/**
 * @see cg_weather.h
 */
void Cg_UpdateWeather(void) {

  Cg_UpdatePrecipitation();

  Cg_UpdateSun();

  Cg_UpdateEyeVelocity();
}

/**
 * @return The direction, held to no lower than a degree above the horizon, from where light still
 * falls on the ground, rather than skimming it, or shining up through it.
 */
static Vec3 Cg_LightDirection(Vec3 dir) {

  const float lowest = sinf(Radians(1.f));
  if (dir.z < lowest) {
    const float horizontal = sqrtf(dir.x * dir.x + dir.y * dir.y) ?: 1.f;
    const float scale = sqrtf(1.f - lowest * lowest) / horizontal;
    dir = MakeVec3(dir.x * scale, dir.y * scale, lowest);
  }

  return dir;
}

/**
 * @see cg_weather.h
 */
CGameDaylight Cg_ClearDaylight(float hours) {

  WeatherSun time = WEATHER_SUN_DEFAULT;
  time.time = hours;
  time.rate = 0.f;

  const Vec3 toSun = Weather_SunAt(&time, 0);
  const float elevation = Weather_SunElevation(toSun);

  CGameDaylight daylight;

  Vec3 fog;
  Cg_Daylight(elevation, false, &daylight.sky, &daylight.glow, &daylight.ambient, &fog);

  daylight.intensity = Cg_SunLight(elevation);
  if (daylight.intensity > 0.f) {
    daylight.direction = Cg_LightDirection(toSun);
    daylight.color = Cg_Transmission(elevation);
    return daylight;
  }

  // a full moon stands across the sky from the sun, and lights the night as it does the world's
  const float moonlight = Smoothstepf(0.f, -6.f, elevation);

  daylight.direction = Cg_LightDirection(Vec3_Negate(toSun));
  daylight.color = moonColor;
  daylight.intensity = CG_MOON_LIGHT * moonlight;
  daylight.sky = Vec3_Multiply(daylight.sky, Vec3_Mix(Vec3_One(), moonlitSky, moonlight));
  daylight.ambient = Vec3_Multiply(daylight.ambient, Vec3_Mix(Vec3_One(), moonlitAmbient, moonlight));

  return daylight;
}

/**
 * @brief Turns the level's sun, the first of the view's directional lights, which its `light_sun`
 * adds, to where the time of day places it, colored and dimmed by the air its light comes through.
 * Once the sun has set, it is the moon's light, dim and cool, while the moon is up and lights the
 * world, and otherwise it is put out, and casts no shadows.
 */
static void Cg_TurnSun(void) {

  const CGameSun *sun = &module.sun;
  const CGameMoon *moon = &module.moon;

  if (!sun->shines || cgi.view->numDirectionalLights == 0) {
    return;
  }

  RenderLight *light = &cgi.view->directionalLights[0];

  if (sun->light > 0.f) {

    // the overcast's own light, from above, gray, and soft: it casts no shadow
    if (module.overcastLight > 0.f && cgi.view->numDirectionalLights < MAX_DIRECTIONAL_LIGHTS) {
      cgi.view->directionalLights[cgi.view->numDirectionalLights++] = (RenderLight) {
        .flags = R_LIGHT_DIRECTIONAL | R_LIGHT_NO_SHADOW,
        .direction = Vec3_Down(),
        .color = Vec3_Scale(Vec3_One(), Vec3_Dot(light->color, luminance)),
        .intensity = light->intensity * module.overcastLight,
      };
    }

    light->direction = Vec3_Negate(Cg_LightDirection(sun->direction));
    light->color = Vec3_Multiply(light->color, sun->transmission);
    light->intensity *= sun->light;
    return;
  }

  if (moon->light > .001f) {
    light->direction = Vec3_Negate(Cg_LightDirection(moon->direction));
    light->color = Vec3_Multiply(light->color, moon->color);
    light->intensity *= CG_MOON_LIGHT * moon->light;
    return;
  }

  memmove(light, light + 1, (cgi.view->numDirectionalLights - 1) * sizeof(*light));
  cgi.view->numDirectionalLights--;
}

/**
 * @brief Traces the column, to find the sky above it, and the first surface beneath the sky. From the
 * eye's height in it, the column is traced up, through any roof, to the sky; and then down from the
 * sky to the floor, or the water, which the precipitation falls on. A column that finds no sky above,
 * as beneath the world's roof, or within it, or nothing beneath, as outside the world, holds none,
 * and nothing falls in it.
 */
static void Cg_TraceSkyColumn(CGameSkyColumn *column, int32_t x, int32_t y, float width) {

  const Box3 bounds = cgi.Bsp()->models[0].bounds;
  const float top = bounds.maxs.z + 1.f, bottom = bounds.mins.z - 1.f;
  const float step = CG_SKY_MASK_STEP * cgameUnitsPerMetre;

  const float cx = (x + .5f) * width, cy = (y + .5f) * width;

  *column = (CGameSkyColumn) { .x = x, .y = y };

  float z = Clampf(cgi.view->origin.z, bottom, top);
  float sky = 0.f;
  bool open = false;

  for (int32_t i = 0; i < CG_SKY_MASK_ROOFS; i++) {
    const CollisionTrace tr = cgi.BoxTrace(MakeVec3(cx, cy, z), MakeVec3(cx, cy, top), Box3_Zero(), 0, CONTENTS_MASK_SOLID);

    if (tr.allSolid) {
      return;
    }

    // nothing above: an open world, unless the trace left a roof, or the world's hull, for its outside
    if (tr.fraction == 1.f) {
      if (tr.startSolid || i) {
        return;
      }
      sky = top;
      open = true;
      break;
    }

    if (tr.surface & SURF_SKY) {
      sky = tr.end.z;
      open = true;
      break;
    }

    // a roof: the sky may be above it, so look again from within it
    z = tr.end.z + step;
  }

  if (!open) {
    return;
  }

  // and nothing falls where there is nothing to fall on, as outside the world's hull
  const CollisionTrace tr = cgi.BoxTrace(MakeVec3(cx, cy, sky), MakeVec3(cx, cy, bottom), Box3_Zero(), 0,
                                         CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);
  if (tr.allSolid || tr.fraction == 1.f) {
    return;
  }

  column->sky = sky;
  column->floor = tr.end.z;
}

/**
 * @return The column of the mask that holds the point, if it is traced, or `NULL`.
 */
static const CGameSkyColumn *Cg_SkyColumn(const CGameSkyMask *mask, float x, float y) {

  const float width = mask->width * cgameUnitsPerMetre;
  const int32_t cx = (int32_t) floorf(x / width), cy = (int32_t) floorf(y / width);

  const CGameSkyColumn *column = &mask->columns[(cy & (CG_SKY_MASK_SIZE - 1)) * CG_SKY_MASK_SIZE + (cx & (CG_SKY_MASK_SIZE - 1))];

  return column->x == cx && column->y == cy ? column : NULL;
}

/**
 * @brief Traces the mask's columns about the eye that it does not hold yet, in rings, the nearest
 * first, as many as the budget allows.
 * @return What is left of the budget.
 */
static int32_t Cg_UpdateSkyMask(CGameSkyMask *mask, int32_t budget) {

  const float width = mask->width * cgameUnitsPerMetre;
  const int32_t ex = (int32_t) floorf(cgi.view->origin.x / width);
  const int32_t ey = (int32_t) floorf(cgi.view->origin.y / width);

  if (mask->complete && mask->eyeX == ex && mask->eyeY == ey) {
    return budget;
  }

  const int32_t reach = (int32_t) ceilf(mask->radius / mask->width) + 1;
  const int32_t reachSquared = reach * reach + reach;

  bool complete = true;

  for (int32_t r = 0; r <= reach && complete; r++) {
    const int32_t n = r ? 8 * r : 1;

    for (int32_t i = 0; i < n; i++) {

      // the ring's cells, along its bottom and top rows, and then up its sides
      int32_t dx, dy;
      if (!r) {
        dx = dy = 0;
      } else if (i < 2 * r + 1) {
        dx = i - r, dy = -r;
      } else if (i < 4 * r + 2) {
        dx = i - (2 * r + 1) - r, dy = r;
      } else {
        const int32_t j = i - (4 * r + 2);
        dx = j & 1 ? r : -r, dy = -r + 1 + j / 2;
      }

      if (dx * dx + dy * dy > reachSquared) {
        continue;
      }

      const int32_t x = ex + dx, y = ey + dy;
      CGameSkyColumn *column = &mask->columns[(y & (CG_SKY_MASK_SIZE - 1)) * CG_SKY_MASK_SIZE + (x & (CG_SKY_MASK_SIZE - 1))];

      if (column->x == x && column->y == y) {
        continue;
      }

      if (budget <= 0) {
        complete = false;
        break;
      }

      Cg_TraceSkyColumn(column, x, y, width);
      budget--;
    }
  }

  mask->complete = complete;
  mask->eyeX = ex;
  mask->eyeY = ey;

  return budget;
}

/**
 * @return True if the precipitation falls at the point, at the distance from the eye: if the sky is
 * open above it, and it is above the first surface beneath the sky.
 */
static bool Cg_SkyOpen(const Vec3 point, float distance) {

  const CGameSkyMask *mask = distance <= fineMask.radius * cgameUnitsPerMetre ? &fineMask : &coarseMask;

  const CGameSkyColumn *column = Cg_SkyColumn(mask, point.x, point.y);

  return column && point.z > column->floor && point.z < column->sky;
}

/**
 * @return How much of the sky is open about the eye, from 0, beneath a roof with none open near, to
 * 1, in the open: the share of the columns near it in which the precipitation falls down to about
 * its height, or half the share of those farther off, whichever is the more.
 */
static float Cg_SkyExposure(void) {

  const Vec3 eye = cgi.view->origin;
  const float metre = cgameUnitsPerMetre;

  const struct {
    const CGameSkyMask *mask;
    float radius, weight;
  } rings[] = {
    { &fineMask, 6.f, 1.f },
    { &coarseMask, 40.f, .5f },
  };

  float exposure = 0.f;

  for (size_t i = 0; i < lengthof(rings); i++) {
    const CGameSkyMask *mask = rings[i].mask;
    const float width = mask->width * metre;
    const int32_t reach = (int32_t) ceilf(rings[i].radius / mask->width);

    int32_t open = 0, traced = 0;
    for (int32_t dx = -reach; dx <= reach; dx++) {
      for (int32_t dy = -reach; dy <= reach; dy++) {
        if (dx * dx + dy * dy > reach * reach) {
          continue;
        }

        const CGameSkyColumn *column = Cg_SkyColumn(mask, eye.x + dx * width, eye.y + dy * width);
        if (!column) {
          continue;
        }

        traced++;
        if (column->sky > column->floor && column->floor < eye.z + 2.f * metre) {
          open++;
        }
      }
    }

    if (traced) {
      exposure = Maxf(exposure, rings[i].weight * open / (float) traced);
    }
  }

  return exposure;
}

/**
 * @brief Adds the rings that rain splashes where it lands about the eye, on the ground and on the
 * water, as many each frame as fall in it.
 */
static void Cg_AddSplashes(float intensity, const Vec3 color) {

  const float metre = cgameUnitsPerMetre;
  const float radius = CG_RAIN_SPLASH_RADIUS * metre;
  const float seconds = cgi.client->worldMsec / 1000.f;
  const Vec3 eye = cgi.view->origin;

  const float count = intensity * CG_RAIN_SPLASHES * (float) M_PI * CG_RAIN_SPLASH_RADIUS * CG_RAIN_SPLASH_RADIUS * seconds;

  int32_t n = (int32_t) count;
  if (Randomf() < count - n) {
    n++;
  }

  for (int32_t i = 0; i < n; i++) {

    float u, v;
    do {
      u = RandomRangef(-1.f, 1.f);
      v = RandomRangef(-1.f, 1.f);
    } while (u * u + v * v > 1.f);

    const float x = eye.x + u * radius, y = eye.y + v * radius;

    const CGameSkyColumn *column = Cg_SkyColumn(&fineMask, x, y);
    if (!column || column->sky <= column->floor || fabsf(column->floor - eye.z) > radius) {
      continue;
    }

    // where it lands, which the column's floor gives only at its middle
    const CollisionTrace tr = cgi.BoxTrace(MakeVec3(x, y, column->sky), MakeVec3(x, y, column->floor - metre),
                                           Box3_Zero(), 0, CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);
    if (tr.startSolid || tr.fraction == 1.f || tr.plane.normal.z < .7f) {
      continue;
    }

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.waterRing,
      .lifetime = 300,
      .origin = Vec3_Fmaf(tr.end, .02f * metre, tr.plane.normal),
      .size = .1f * metre,
      .sizeVelocity = .6f * metre,
      .rotation = RandomRadian(),
      .dir = tr.plane.normal,
      .color = color,
      .flags = SPRITE_SURFACE,
    });
  }
}

/**
 * @brief The longest step, in milliseconds of the client's time, over which the wind carries the
 * precipitation's grid: a longer one, as a level loads, or a demo seeks, carries it nowhere.
 */
#define CG_PRECIPITATION_DRIFT_STEP 250

/**
 * @brief Carries the precipitation's grid on the wind at the eye, from where it was the last frame.
 * @remarks The wind at the eye changes as the eye flies through the gusts and the eddies, and with its
 * height above the ground. The grid once stood at that wind times the level's time, so that each
 * change of it moved the grid by the change times the whole time: in a gust met at 50 m/s, some
 * minutes into a level, hundreds of metres a second, to and fro, so that the snow stood still before
 * the eye and then streamed past it again, in time with the gusts. It now moves at the wind's speed.
 */
static void Cg_DriftPrecipitation(void) {

  const uint32_t time = cgi.client->time;
  const int32_t step = (int32_t) (time - module.driftTime);

  module.wind = Cg_WindAt(cgi.view->origin);

  if (module.driftTime && abs(step) <= CG_PRECIPITATION_DRIFT_STEP) {
    module.drift[0] += module.wind.x * step * .001;
    module.drift[1] += module.wind.y * step * .001;
  }

  module.driftTime = time;
}

/**
 * @return A hash of the cell, from 0 to 1, for each of its seeds.
 */
static float Cg_CellHash(int32_t x, int32_t y, int32_t z, uint32_t seed) {

  uint32_t h = (uint32_t) x * 0x8da6b343u ^ (uint32_t) y * 0xd8163841u ^ (uint32_t) z * 0xcb1ab31fu ^ seed * 0x9e3779b9u;
  h ^= h >> 16;
  h *= 0x7feb352du;
  h ^= h >> 15;
  h *= 0x846ca68bu;
  h ^= h >> 16;

  return (h & 0xffffff) / (float) 0x1000000;
}

/**
 * @brief Adds a drop of rain or a flake of snow, at the point, moving at the velocity past the eye: a
 * streak along its motion, which faces the eye, and which is a dot where it hardly moves, the flake's
 * own, turned as it is. Too thin to see far off, it is widened there to a pixel or so, and dimmed as
 * much. A streak longer than the one it draws as it falls past a still eye spreads its light over its
 * length, and is dimmer.
 */
static void Cg_AddDrop(const Vec3 point, const Vec3 velocity, float width, float fall, const Vec3 color,
                       const RenderAtlasImage *dot, float rotation) {

  const Vec3 eye = cgi.view->origin;
  const Vec3 toEye = Vec3_Subtract(eye, point);
  const float distance = Vec3_Length(toEye);

  float speed;
  Vec3 up = Vec3_NormalizeLength(velocity, &speed);

  const float length = Maxf(width, speed * CG_PRECIPITATION_STREAK);
  const float still = Maxf(width, fall * CG_PRECIPITATION_STREAK);

  const float wide = Maxf(width, distance * .0012f);
  const Vec3 lit = Vec3_Scale(color, width / wide * sqrtf(still / length));

  // a dot, where it hardly moves past the eye, as a flake of snow does: a plain billboard
  if (length < 1.5f * wide) {
    cgi.AddSprite(cgi.view, &(RenderSprite) {
      .origin = point,
      .size = wide,
      .media = (RenderMedia *) dot,
      .rotation = rotation,
      .color = lit,
    });
    return;
  }

  Vec3 right = Vec3_Cross(up, toEye);
  if (Vec3_Length(right) < .0001f * distance) {
    right = cgi.view->right;
    up = cgi.view->up;
  } else {
    right = Vec3_Normalize(right);
  }

  const Vec3 forward = Vec3_Cross(up, right);
  const Vec3 euler = Vec3_EulerVectors(forward, right, up);

  cgi.AddSprite(cgi.view, &(RenderSprite) {
    .origin = Vec3_Fmaf(point, -.5f * CG_PRECIPITATION_STREAK, velocity),
    .width = wide,
    .height = length,
    .media = (RenderMedia *) cgameMedia.sprites.particle,
    .dir = forward,
    .rotation = Radians(euler.z),
    .color = lit,
  });
}

/**
 * @brief Adds a flake of ash at the point, turned by its tumble: a billboard of the ash sprite, which
 * darkens what is behind it, as soot does. Too small to see far off, it is widened there to a pixel or
 * so, and thinned as much.
 */
static void Cg_AddAsh(const Vec3 point, float width, float rotation, const Vec3 color) {

  const float distance = Vec3_Distance(cgi.view->origin, point);
  const float wide = Maxf(width, distance * .0012f);

  cgi.AddSprite(cgi.view, &(RenderSprite) {
    .origin = point,
    .size = wide,
    .media = (RenderMedia *) cgameMedia.sprites.ash,
    .rotation = rotation,
    .color = Vec3_Mix(Vec3_One(), color, width / wide),
    .flags = SPRITE_DARKEN,
  });
}

/**
 * @brief Adds the drops or flakes of one layer of a precipitation about the eye: those of the cells
 * within its radius, and beyond the layer within it, of the grid that falls at its speed and drifts
 * with the wind, each cell holding one with the chance of the intensity. Snow and ash sway as they
 * fall, and ash tumbles.
 */
static void Cg_AddPrecipitationLayer(const CGamePrecipitationKind *kind, int32_t index, float intensity, const Vec3 color) {

  const float metre = cgameUnitsPerMetre;

  const CGamePrecipitationLayer *layer = &kind->layers[index];
  const float radius = layer->radius * metre, cell = layer->cell * metre, width = layer->width * metre;
  const float inner = index ? kind->layers[index - 1].radius * metre : 0.f;
  const float speed = kind->speed * metre, sway = kind->sway * metre;
  const uint32_t seed = kind->seed + index * 16;

  const Vec3 eye = cgi.view->origin;
  const Vec3 wind = module.wind;
  const double seconds = cgi.client->time / 1000.0;
  const float ceiling = Cg_PrecipitationCeiling();

  // the grid falls with the drops, and drifts with the wind, so that each keeps to its cell
  const double offset[3] = { module.drift[0], module.drift[1], -speed * seconds };
  const double frame[3] = { eye.x - offset[0], eye.y - offset[1], eye.z - offset[2] };

  const int32_t reach = (int32_t) ceilf(radius / cell);
  const int32_t cx = (int32_t) floor(frame[0] / cell);
  const int32_t cy = (int32_t) floor(frame[1] / cell);
  const int32_t cz = (int32_t) floor(frame[2] / cell);

  const Vec3 fall = MakeVec3(wind.x, wind.y, -speed);

  for (int32_t x = cx - reach; x <= cx + reach; x++) {
    for (int32_t y = cy - reach; y <= cy + reach; y++) {
      for (int32_t z = cz - reach; z <= cz + reach; z++) {

        if (Cg_CellHash(x, y, z, seed) >= intensity) {
          continue;
        }

        // where the drop is in its cell, and so in the world, relative to the eye
        Vec3 point = MakeVec3(
          (float) ((x + Cg_CellHash(x, y, z, seed + 1)) * cell - frame[0]),
          (float) ((y + Cg_CellHash(x, y, z, seed + 2)) * cell - frame[1]),
          (float) ((z + Cg_CellHash(x, y, z, seed + 3)) * cell - frame[2])
        );

        Vec3 velocity = fall;
        float phase = 0.f;
        double t = 0.0;
        if (sway > 0.f) {
          phase = Cg_CellHash(x, y, z, seed + 4) * 2.f * (float) M_PI;

          // in double, and each angle taken within its own turn, so that the sway runs on smoothly,
          // where a clock wrapped at 1000 s jumped every flake by up to twice its sway
          t = seconds * 1.3 + phase;
          const float a = (float) fmod(t, 2.0 * M_PI), b = (float) fmod(t * .8, 2.0 * M_PI);
          point.x += sway * sinf(a);
          point.y += sway * cosf(b);
          velocity.x += 1.3f * sway * cosf(a);
          velocity.y -= 1.04f * sway * sinf(b);
        }

        const float distance = Vec3_Length(point);
        if (distance > radius || distance < Maxf(.8f * metre, inner - 2.f * metre)) {
          continue;
        }

        // nothing falls from above the height that it falls from, nor where the sky is not open above
        if (eye.z + point.z > ceiling || !Cg_SkyOpen(Vec3_Add(eye, point), distance)) {
          continue;
        }

        // faded in at the edge of the radius, and out close to the eye, where it would be a blur, or
        // into the layer within, which it overlaps by a couple of metres
        const float edge = Clampf01((radius - distance) / (.3f * radius));
        const float approach = Clampf01((distance - .8f * metre) / (1.5f * metre)) * Clampf01((distance - inner + 2.f * metre) / (4.f * metre));
        const float fade = edge * approach;

        if (kind == &ash) {
          const float rotation = phase + (float) fmod(t * (Cg_CellHash(x, y, z, seed + 5) - .5) * 4.0, 2.0 * M_PI);
          Cg_AddAsh(Vec3_Add(eye, point), width, rotation, Vec3_Mix(Vec3_One(), color, fade));
        } else {
          const RenderAtlasImage *dot = kind == &snow ? cgameMedia.sprites.snow : cgameMedia.sprites.particle;
          Cg_AddDrop(Vec3_Add(eye, point), Vec3_Subtract(velocity, module.eyeVelocity), width, speed, Vec3_Scale(color, fade), dot, phase);
        }
      }
    }
  }
}

/**
 * @brief Adds a precipitation about the eye, in each of its layers.
 */
static void Cg_AddPrecipitation(const CGamePrecipitationKind *kind, float intensity, const Vec3 color) {

  if (intensity <= 0.f) {
    return;
  }

  for (int32_t i = 0; i < (int32_t) lengthof(kind->layers); i++) {
    Cg_AddPrecipitationLayer(kind, i, intensity, color);
  }
}

/**
 * @brief Plays the sound of a precipitation about the eye, as loud as it falls, and the louder the
 * more of the sky is open about the eye: beneath a roof, it drums on it, quieter.
 */
static void Cg_AddPrecipitationSound(SoundSample *sample, float intensity, float exposure) {

  if (intensity <= 0.f || !sample) {
    return;
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .flags = S_PLAY_AMBIENT | S_PLAY_LOOP | S_PLAY_FRAME,
    .gain = Clampf(intensity, .05f, 1.f) * (.25f + .75f * exposure),
    .entity = Cg_Self()
  });
}

/**
 * @see cg_weather.h
 */
float Cg_RainAtEye(void) {
  return module.rainAtEye;
}

/**
 * @see cg_weather.h
 */
void Cg_AddWeather(void) {

  module.rainAtEye = 0.f;

  Cg_TurnSun();

  if (!cg_addWeather->value) {
    return;
  }

  const WeatherPrecipitation *p = &module.precipitation;
  if (Weather_Intensity(p) <= 0.f) {
    return;
  }

  // the sky over the air near the eye, the nearest first
  Cg_UpdateSkyMask(&coarseMask, Cg_UpdateSkyMask(&fineMask, CG_SKY_MASK_BUDGET));

  Cg_DriftPrecipitation();

  // lit as the fog is, which the daylight and the overcast tint
  const Vec3 light = cgi.view->fogColor;

  Cg_AddPrecipitation(&rain, p->rain, Vec3_Scale(light, .8f));
  Cg_AddPrecipitation(&snow, p->snow, Vec3_Scale(light, .9f));
  Cg_AddPrecipitation(&ash, p->ash, ashColor);

  if (p->rain > 0.f) {
    Cg_AddSplashes(p->rain, Vec3_Scale(light, .8f));
  }

  const float exposure = Cg_SkyExposure();

  if (cgi.view->origin.z < Cg_PrecipitationCeiling()) {
    module.rainAtEye = p->rain * exposure;
  }

  Cg_AddPrecipitationSound(cgameMedia.sounds.rain, p->rain, exposure);
  Cg_AddPrecipitationSound(cgameMedia.sounds.snow, p->snow, exposure);
  Cg_AddPrecipitationSound(cgameMedia.sounds.ash, p->ash, exposure);
}
