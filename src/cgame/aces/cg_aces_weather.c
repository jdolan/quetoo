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
#include "cg_aces_goggles.h"
#include "cg_aces_ambience.h"

/**
 * @file
 * @brief Aces's sky as the client sees it: the glare of the sun, and the clouds. The time of day,
 * which places the sun by aces's compass and colors its light and the sky, and the rain, the snow and
 * the ash, are every game's, in cg_weather.c; a pilot who looks into the sun is dazzled, and with
 * clouds, the rain, the snow and the ash fall from their bases, and above them the sky is clear. The
 * season that the level loads in dresses it.
 *
 * The clouds are the field that the server's clouds build, the same as the game's: each a cluster of
 * puffs, drawn as soft, partly transparent sprites of several kinds that cover what is behind them,
 * lit by the sun on top and shaded beneath, and sorted from the farthest. A pilot in one sees a gray
 * mist, a hundred-odd metres into it, and is hidden; at its edge, a thinning veil over all beyond.
 */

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
 * @brief How much more of the moon's light the clouds catch than the land shows: vapor is white, and
 * the land dark, so that by a bright moon the clouds' tops shine silver over a dim land.
 */
#define CG_CLOUD_MOONLIGHT 1.9f

/**
 * @brief The most variants of a puff's sprite, `sprites/cumulus/cumulus_<n>`, of which each puff is
 * drawn with one, by the hash of its index, so that a cloud's puffs, one over another, are never
 * alike: as many as the directory holds, up to this.
 */
#define CG_CLOUD_PUFF_VARIANTS 64

/**
 * @brief The size of a puff's sprite, as a multiple of its radius: its texture's vapor fills the
 * middle of the square that holds it, and frays out toward its edge.
 */
#define CG_CLOUD_PUFF_SIZE 2.6f

/**
 * @brief The opacity of a puff's sprite, at its densest: a puff is partly transparent, and a cloud is
 * opaque only where several lie one behind another, as through its heart.
 */
#define CG_CLOUD_PUFF_OPACITY .8f

/**
 * @brief The distance, in metres, at which the fog within a cloud hides everything: within a cumulus,
 * one sees some tens of metres clearly, and a hundred dimly.
 */
#define CG_CLOUD_WHITEOUT 150.f

/**
 * @brief The multiple of a puff's radius to which its vapor veils the view about it, and within which
 * its sprite fades out, for the veil to take it: close to a puff, its sprite would fill the view, and
 * many of them, one over another, would cost a frame to draw. The veil thickens from nothing at this
 * reach to all of it at three fifths of it, the sprite thinning as it does, so that the eye passes
 * into and out of a cloud through a soft edge.
 */
#define CG_CLOUD_REACH 1.6f

/**
 * @brief The texels on a side of the map of the clouds' shadows: some 17 m each over a level 16 km
 * across, as cappy is, and the reach of its clouds beyond it.
 */
#define CG_CLOUD_SHADOW_SIZE 1024

/**
 * @brief How far, in metres, the clouds' shadows may slip before their map is drawn anew: as the
 * clouds drift, with which the renderer carries the map, but for those that fade and wrap about the
 * field's edges, or as the light turns, which casts them along another line.
 */
#define CG_CLOUD_SHADOW_SLIP 50.f

/**
 * @brief How far, in metres, the clouds' shadows may slip before none are cast until their map is
 * drawn anew: as where the level's time jumps, or the time of day, and clouds that the field has
 * wrapped about since might be seen in the map where they were.
 */
#define CG_CLOUD_SHADOW_SLIP_MAX 200.f

/**
 * @brief The elevations, in degrees, of the light between which the clouds' shadows come in: below
 * the lower, the shadows of clouds a kilometre and more aloft fall leagues off, beyond the world, and
 * a map that held them would be long to draw.
 */
#define CG_CLOUD_SHADOW_ELEVATION_MIN 2.f
#define CG_CLOUD_SHADOW_ELEVATION_MAX 4.f

/**
 * @brief The clouds' field, which `CS_CLOUDS` builds over the world, the same as the game's.
 */
static WeatherCloudField cloudField;

/**
 * @brief The work of drawing the clouds' shadows: idle, drawing, or drawn, and not yet taken.
 */
typedef enum {
  CG_CLOUD_SHADOWS_IDLE,
  CG_CLOUD_SHADOWS_DRAWING,
  CG_CLOUD_SHADOWS_DRAWN,
} CGameCloudShadowsState;

/**
 * @brief A map of the clouds' shadows, and what it was drawn of: the clouds' drift then, the
 * direction toward the light, the map's bounds, the heights of the clouds' bases and tops, the
 * generation of the clouds, and which of the texels hold it.
 */
typedef struct {
  Vec3d drift;
  Vec3 dir;
  Box3 bounds;
  float base, top;
  uint32_t generation;
  int32_t texels;
} CGameCloudShadowMap;

/**
 * @brief The clouds' shadows, which a worker draws from a copy of the field, as the wind had carried
 * it, along the light; and which the view is given, carried on with the clouds since, until the
 * worker has drawn them anew.
 */
static struct {
  /**
   * @brief The work's state, which the worker sets once it has drawn, and the client game otherwise.
   */
  SDL_AtomicInt state;

  /**
   * @brief The generation of the clouds, which changes when they are other clouds, whose shadows the
   * last map is not; and whether it is stale, as when the wind changes, which carries the clouds on
   * from where they are, but may fade others at the field's edges.
   */
  uint32_t generation;
  bool stale;

  /**
   * @brief The field that the worker draws, and the map that it draws, and the map that the view is
   * given, and its revision, which changes as it does.
   */
  WeatherCloudField field;
  CGameCloudShadowMap drawing;
  CGameCloudShadowMap drawn;
  uint32_t revision;

  /**
   * @brief The depth of the clouds, through which the worker draws, and the two maps' texels: the
   * one that the view is given, and the one that the worker draws.
   */
  float depth[CG_CLOUD_SHADOW_SIZE * CG_CLOUD_SHADOW_SIZE];
  uint8_t texels[2][CG_CLOUD_SHADOW_SIZE * CG_CLOUD_SHADOW_SIZE];
} cloudShadows = {
  .drawn = { .texels = -1 },
};

static struct {
  /**
   * @brief The season the level loaded in, whose textures it shows until the next, though the sun's
   * path follows the season as the server changes it; or `NULL` before any level.
   */
  const char *season;

  /**
   * @brief The clouds, `CS_CLOUDS`, the sprites of their puffs, and the density of the cloud at the
   * eye this frame.
   */
  WeatherClouds clouds;
  RenderAtlasImage *puffs[CG_CLOUD_PUFF_VARIANTS];
  int32_t numPuffs;
  float cloudDensity;

  /**
   * @brief The renderer's cvars that thin its fog, or bring it or the horizon nearer or push them
   * farther, by which it hides the clouds that the view leaves out; and that scales the clouds'
   * shadows, which are not drawn while it is 0.
   */
  Cvar *fog, *fogNear, *fogFar, *horizonDistance;
  Cvar *cloudShadows;
} module;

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
 * @brief Marks the clouds' shadows to be drawn anew, the clouds having been parsed anew: with none
 * cast meanwhile, if they are other clouds; but where only the wind has changed, which carries them
 * on from where they are, the last map is carried on with them.
 */
static void Cg_CloudShadowsChanged(const WeatherClouds *before, const Box3 bounds) {

  const WeatherClouds *after = &cloudField.clouds;

  if (before->cover != after->cover || before->base != after->base || before->top != after->top ||
      before->seed != after->seed || !Box3_Equal(bounds, cloudField.bounds)) {
    cloudShadows.generation++;
  }

  cloudShadows.stale = true;
}

/**
 * @see cg_aces.h
 */
void Cg_ParseClouds(void) {

  const WeatherClouds before = cloudField.clouds;
  const Box3 bounds = cloudField.bounds;

  module.clouds = Weather_ParseClouds(cgi.ConfigString(CS_CLOUDS));

  const CollisionBsp *bsp = cgi.Bsp();
  if (bsp && bsp->numModels) {
    Weather_BuildCloudField(&module.clouds, bsp->models[0].bounds, &cloudField);
  } else {
    cloudField.numClouds = cloudField.numPuffs = 0;
  }

  Cg_CloudShadowsChanged(&before, bounds);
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
float Cg_SkyOvercast_Aces(void) {
  return module.clouds.overcast;
}

/**
 * @see cg_aces.h
 */
bool Cg_GroundWet(void) {

  const WeatherPrecipitation *precipitation = Cg_Precipitation();

  return precipitation->rain > CG_GROUND_WET || precipitation->snow > CG_GROUND_WET;
}

/**
 * @brief The names of the variants of a puff's sprite that the directory holds, gathered to be sorted.
 */
typedef struct {
  char names[CG_CLOUD_PUFF_VARIANTS][MAX_QPATH];
  int32_t count;
} CGameCloudSprites;

/**
 * @brief `FsEnumerator` for `Cg_LoadCloudSprites`, which gathers each variant's name, once, though
 * more than one search path may hold it.
 */
static void Cg_LoadCloudSprites_enumerate(const char *path, void *data) {

  CGameCloudSprites *sprites = data;

  char name[MAX_QPATH];
  StripExtension(path, name, sizeof(name));

  for (int32_t i = 0; i < sprites->count; i++) {
    if (!Str_Compare(sprites->names[i], name)) {
      return;
    }
  }

  if (sprites->count < CG_CLOUD_PUFF_VARIANTS) {
    Str_Copy(sprites->names[sprites->count++], name, sizeof(sprites->names[0]));
  }
}

/**
 * @brief `qsort` comparator for `Cg_LoadCloudSprites`, by name.
 */
static int32_t Cg_LoadCloudSprites_comparator(const void *a, const void *b) {
  return Str_Compare((const char *) a, (const char *) b);
}

/**
 * @see cg_aces.h
 */
void Cg_LoadCloudSprites(RenderAtlas *atlas) {

  static CGameCloudSprites sprites;
  sprites.count = 0;

  cgi.EnumerateFiles("sprites/cumulus/cumulus_*", Cg_LoadCloudSprites_enumerate, &sprites);

  qsort(sprites.names, sprites.count, sizeof(sprites.names[0]), Cg_LoadCloudSprites_comparator);

  for (int32_t i = 0; i < sprites.count; i++) {
    module.puffs[i] = cgi.LoadAtlasImage(atlas, sprites.names[i], IMG_SPRITE);
  }

  module.numPuffs = sprites.count;
}

/**
 * @see cg_aces.h
 */
void Cg_LoadSky(void) {

  Cg_ParseClouds();

  module.fog = cgi.GetCvar("r_fog");
  module.fogNear = cgi.GetCvar("r_fogNear");
  module.fogFar = cgi.GetCvar("r_fogFar");
  module.horizonDistance = cgi.GetCvar("r_horizonDistance");
  module.cloudShadows = cgi.GetCvar("r_cloudShadows");
}

/**
 * @brief The light of the sky beneath the clouds, and of the sun above them, or of the moon once the
 * sun has set, and the direction toward it, which an overcast dims. The night's sky lights them dimly.
 */
static void Cg_CloudLights(Vec3 *sky, Vec3 *sun, Vec3 *dir) {

  *sky = Vec3_Scale(Vec3_Multiply(cloudSkyLight, Cg_SkyLight()), 1.f - .3f * Cg_Overcast());

  const CGameSun *s = Cg_Sun();
  const CGameMoon *m = Cg_Moon();

  if (!s->shines) {
    *sun = Vec3_Scale(Vec3_One(), .6f);
    *dir = Vec3_Up();
  } else if (s->light > 0.f || m->light <= 0.f) {
    *sun = Vec3_Scale(s->transmission, .95f * s->light);
    *dir = s->direction;
  } else {
    *sun = Vec3_Scale(m->color, .95f * CG_CLOUD_MOONLIGHT * CG_MOON_LIGHT * m->light);
    *dir = m->direction;
  }
}

/**
 * @return The light that falls on vapor at the height given, as a share of its cloud's, and facing
 * the sun as much as given, from 0, away, to 1, toward it: the light of a cloud's top is the sun's,
 * and of its base the sky's.
 */
static Vec3 Cg_CloudLight(float height, float facing, const Vec3 sky, const Vec3 sun) {

  const float lit = Clampf01(.3f + .7f * facing) * (.3f + .7f * height);

  return Vec3_Add(Vec3_Scale(sky, .7f + .3f * height), Vec3_Scale(sun, .7f * lit));
}

/**
 * @return The cloud about the point, whose vapor may reach it: the one whose heart it is nearest, of
 * those whose bounds, widened by their vapor's reach, hold it; or `NULL` if none does.
 */
static const WeatherCloud *Cg_CloudAbout(const Vec3 point) {

  const WeatherCloud *about = NULL;
  float nearest = FLT_MAX;

  const WeatherCloud *cloud = cloudField.cloud;
  for (int32_t i = 0; i < cloudField.numClouds; i++, cloud++) {

    if (cloud->opacity <= 0.f) {
      continue;
    }

    const Box3 drifted = Box3_Translate(cloud->bounds, cloud->drift);
    if (!Box3_ContainsPoint(Box3_Expand(drifted, (CG_CLOUD_REACH - 1.f) * cloud->radius), point)) {
      continue;
    }

    const float distance = Vec3_DistanceSquared(Box3_Center(drifted), point);
    if (distance < nearest) {
      nearest = distance;
      about = cloud;
    }
  }

  return about;
}

/**
 * @brief Veils the view within a cloud, and at its edge, in the light of its vapor: gray, lit by the
 * sun above it and the sky beneath it as the cloud is at the eye's height in it, and dimmer for the
 * vapor between. Deep within, a hundred-odd metres are seen, and nothing of the sky; at the edge,
 * all that is seen beyond the vapor about the eye, the land as the sky, is veiled alike, as much as
 * the vapor is thick, so that the eye comes out of a cloud through a thinning mist.
 */
static void Cg_UpdateCloudFog(void) {

  const Vec3 eye = cgi.view->origin;

  module.cloudDensity = Weather_CloudDensity(&cloudField, eye, CG_CLOUD_REACH);
  if (module.cloudDensity <= 0.f) {
    return;
  }

  const float density = module.cloudDensity;

  const WeatherCloud *cloud = Cg_CloudAbout(eye);
  const float height = cloud ? Clampf01((eye.z - module.clouds.base) / Maxf(cloud->height, 1.f)) : .5f;

  Vec3 sky, sun, dir;
  Cg_CloudLights(&sky, &sun, &dir);

  // lit all round, as the cloud's vapor about it is at that height, and grayer for the light having
  // scattered through it, which mixes the sky's blue and the sun's gold
  Vec3 vapor = Vec3_Scale(Cg_CloudLight(height, .5f, sky, sun), .85f);
  vapor = Vec3_Mix(Vec3_Scale(Vec3_One(), (vapor.x + vapor.y + vapor.z) / 3.f), vapor, .5f);

  if (cgi.view->fogFar > cgi.view->fogNear) {

    // a fog without, of rain or of haze, hides the distance already: the cloud's closes it in on the
    // eye geometrically as it goes in, so that it narrows evenly, and hazes the sky as it does. The
    // rain lies beneath the clouds, but the vapor is about the eye, and veils every line of sight,
    // above the rain as within it, as much as it is thick
    cgi.view->fogFar = expf(Mixf(logf(cgi.view->fogFar), logf(CG_CLOUD_WHITEOUT), density));
    cgi.view->fogNear = Mixf(Minf(cgi.view->fogNear, cgi.view->fogFar * .5f), 0.f, density);
    cgi.view->fogColor = Vec3_Mix(cgi.view->fogColor, vapor, density);
    cgi.view->fogHaze = Maxf(cgi.view->fogHaze, 90.f * density);
    cgi.view->fogAbove = Maxf(cgi.view->fogAbove, density);
  } else {

    // in clear air, the vapor about the eye veils what is beyond it, near and far, as it veils the
    // sky: were the far land hidden while the sky showed through, it would stand out against the sky
    cgi.view->fogNear = 0.f;
    cgi.view->fogFar = CG_CLOUD_WHITEOUT;
    cgi.view->fogOpacity = density;
    cgi.view->fogColor = vapor;
    cgi.view->fogAbove = 1.f;
  }

  cgi.view->skyFog = Maxf(cgi.view->skyFog, density);
}

/**
 * @return How much of their shadows the clouds cast, from 0 to 1, and the direction toward the light
 * that casts them: the sun's, or the moon's once it has set, as the world is lit by. By night with
 * no moon, there is none; an overcast hides all but a twentieth of the light, whose shadows fade
 * out as it closes; and a light so low that the shadows fall beyond the world casts none.
 */
static float Cg_CloudShadowLight(Vec3 *dir) {

  if (!cloudField.numClouds || !module.cloudShadows || module.cloudShadows->value <= 0.f) {
    return 0.f;
  }

  const CGameSun *sun = Cg_Sun();
  const CGameMoon *moon = Cg_Moon();

  if (!sun->shines) {
    return 0.f;
  }

  float elevation;
  if (sun->light > 0.f) {
    *dir = sun->direction;
    elevation = sun->elevation;
  } else if (moon->light > .001f) {
    *dir = moon->direction;
    elevation = moon->elevation;
  } else {
    return 0.f;
  }

  const float clear = Clampf01((1.f - Cg_Overcast()) * 10.f);

  const float risen = Clampf01((elevation - CG_CLOUD_SHADOW_ELEVATION_MIN) /
                               (CG_CLOUD_SHADOW_ELEVATION_MAX - CG_CLOUD_SHADOW_ELEVATION_MIN));

  return clear * risen * risen * (3.f - 2.f * risen);
}

/**
 * @return How far, in metres, the shadows in the map would slip from the clouds' as they are: as the
 * clouds have drifted since it was drawn, which the map is carried with, but for their fading and
 * wrapping about the field's edges; or as the light has turned, which casts their shadows across the
 * world's floor along another line.
 */
static float Cg_CloudShadowSlip(const CGameCloudShadowMap *map, const Vec3d drift, const Vec3 dir) {

  const float drifted = (float) sqrt((drift.x - map->drift.x) * (drift.x - map->drift.x) +
                                     (drift.y - map->drift.y) * (drift.y - map->drift.y));

  const Vec2 k = MakeVec2(dir.x / dir.z, dir.y / dir.z);
  const Vec2 k0 = MakeVec2(map->dir.x / map->dir.z, map->dir.y / map->dir.z);

  const float turned = Vec2_Distance(k, k0) * (map->base - cloudField.bounds.mins.z);

  return Maxf(drifted, turned);
}

/**
 * @brief `ThreadFunction` for `Cg_DrawCloudShadows`, which draws the map of the clouds' shadows from
 * the copy of the field, and says that it has.
 */
static ident Cg_DrawCloudShadows_work(Thread *thread) {

  const CGameCloudShadowMap *map = &cloudShadows.drawing;

  Weather_CloudShadowMap(&cloudShadows.field, map->dir, map->bounds, CG_CLOUD_SHADOW_SIZE,
                         cloudShadows.depth, cloudShadows.texels[map->texels]);

  SDL_SetAtomicInt(&cloudShadows.state, CG_CLOUD_SHADOWS_DRAWN);

  return NULL;
}

/**
 * @brief Draws the clouds' shadows anew, on a worker, from a copy of the field as the wind has
 * carried it, into the texels that the view is not given, so that a frame never waits on it.
 */
static void Cg_DrawCloudShadows(const Vec3d drift, const Vec3 dir) {

  memcpy(&cloudShadows.field, &cloudField, sizeof(cloudField));

  cloudShadows.drawing = (CGameCloudShadowMap) {
    .drift = drift,
    .dir = dir,
    .bounds = Weather_CloudExtents(&cloudField),
    .base = cloudField.clouds.base,
    .top = cloudField.clouds.top,
    .generation = cloudShadows.generation,
    .texels = cloudShadows.drawn.texels == 0 ? 1 : 0,
  };

  cloudShadows.stale = false;

  SDL_SetAtomicInt(&cloudShadows.state, CG_CLOUD_SHADOWS_DRAWING);

  $(cgi.threadPool, detach, Cg_DrawCloudShadows_work, NULL);
}

/**
 * @see cg_aces.h
 */
void Cg_WaitCloudShadows(void) {

  // the worker draws with this module's code, which must not be unloaded under it
  while (SDL_GetAtomicInt(&cloudShadows.state) == CG_CLOUD_SHADOWS_DRAWING) {
    SDL_Delay(1);
  }
}

/**
 * @brief Gives the view the clouds' shadows, carried on with the clouds since their map was drawn,
 * and draws them anew, once they would slip from the clouds', on a worker: the map that it has drawn
 * is taken in a later frame.
 */
static void Cg_UpdateCloudShadows(void) {

  if (SDL_GetAtomicInt(&cloudShadows.state) == CG_CLOUD_SHADOWS_DRAWN) {

    // unless the clouds are others than those it was drawn of
    if (cloudShadows.drawing.generation == cloudShadows.generation) {
      cloudShadows.drawn = cloudShadows.drawing;
      cloudShadows.revision++;
    }

    SDL_SetAtomicInt(&cloudShadows.state, CG_CLOUD_SHADOWS_IDLE);
  }

  Vec3 dir;
  const float strength = Cg_CloudShadowLight(&dir);
  if (strength <= 0.f) {
    return;
  }

  // as far as the wind has carried every cloud, the same as Weather_DriftCloudField carried them
  const Vec3d drift = Weather_CloudDrift(&cloudField, Pm_GetWind(), cgi.client->time);

  // the map holds the clouds' shadows, unless they are other clouds, carried on with them since
  const CGameCloudShadowMap *map = &cloudShadows.drawn;

  float slip = FLT_MAX;
  if (map->texels >= 0 && map->generation == cloudShadows.generation) {
    slip = Cg_CloudShadowSlip(map, drift, dir);
  }

  if (SDL_GetAtomicInt(&cloudShadows.state) == CG_CLOUD_SHADOWS_IDLE) {
    if (cloudShadows.stale || slip > CG_CLOUD_SHADOW_SLIP) {
      Cg_DrawCloudShadows(drift, dir);
    }
  }

  if (slip > CG_CLOUD_SHADOW_SLIP_MAX) {
    return;
  }

  cgi.view->cloudShadows = (RenderCloudShadows) {
    .texels = cloudShadows.texels[map->texels],
    .size = CG_CLOUD_SHADOW_SIZE,
    .revision = cloudShadows.revision,
    .mins = MakeVec2(map->bounds.mins.x, map->bounds.mins.y),
    .maxs = MakeVec2(map->bounds.maxs.x, map->bounds.maxs.y),
    .base = map->base,
    .top = map->top,
    .direction = map->dir,
    .offset = MakeVec2((float) (drift.x - map->drift.x), (float) (drift.y - map->drift.y)),
    .strength = strength,
  };
}

/**
 * @see cg_aces.h
 */
void Cg_UpdateSky(void) {

  // the wind carries the clouds to where they are at the client's time, which is the server's frames'
  Weather_DriftCloudField(&cloudField, Pm_GetWind(), cgi.client->time);

  Cg_UpdateCloudFog();

  Cg_UpdateCloudShadows();
}

/**
 * @return How much of the sun the eye sees, from 0 to 1: none if the world or an aircraft is in the
 * way, or if it has set. Land so far off that it is lost in the sky toward the horizon hides it no
 * more than it is seen.
 */
static float Cg_SunVisibility(void) {

  const CGameSun *sun = Cg_Sun();

  if (sun->elevation <= -R_SUN_RADIUS) {
    return 0.f;
  }

  const Vec3 eye = cgi.view->origin;
  const Vec3 end = Vec3_Fmaf(eye, MAX_WORLD_DIST, sun->direction);

  // its glare goes out as its disc sets behind the level, and is full a degree above it
  float visibility = Clampf01((sun->elevation + R_SUN_RADIUS) / (1.f + R_SUN_RADIUS));

  // the clouds dim it, as far as their vapor is thick between, to a twentieth where it hides the land
  const float depth = Weather_CloudDepth(&cloudField, eye, Vec3_Fmaf(eye, 16000.f, sun->direction));
  visibility *= Weather_CloudTransmission(depth);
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

  const Vec3 direction = Cg_Sun()->direction;
  const float facing = Vec3_Dot(cgi.view->forward, direction);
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
  const Vec3 origin = Vec3_Fmaf(cgi.view->origin, CG_SUN_GLARE_DISTANCE, direction);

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
 * @return The light that falls on a puff, from the sky beneath and about it, and from the sun, or the
 * moon, toward `dir`, on its sunward side and its top: the light of a cloud's top is the sun's, and of
 * its base the sky's.
 */
static Vec3 Cg_PuffLight(const WeatherCloud *cloud, const Vec4 *puff, const Vec3 sky, const Vec3 sun, const Vec3 dir) {

  const float height = Clampf01((puff->z - module.clouds.base) / Maxf(cloud->height, 1.f));

  const Vec3 middle = MakeVec3(cloud->center.x, cloud->center.y, cloud->center.z + .4f * cloud->height);
  const Vec3 outward = Vec3_Normalize(Vec3_Subtract(puff->xyz, middle));

  const float facing = .5f + .5f * Vec3_Dot(outward, dir);

  return Cg_CloudLight(height, facing, sky, sun);
}

/**
 * @return The hash of the puff's index, which leans its sprite a little either way, its texture being
 * lit from above and upright, in its low bits, and chooses its variant in its high.
 */
static uint32_t Cg_PuffHash(int32_t index) {

  uint32_t h = (uint32_t) index * 0x9e3779b9u;
  h ^= h >> 15;
  h *= 0x2c1b3c6du;
  h ^= h >> 12;

  return h;
}

/**
 * @return The distance, in metres, beyond which the view sees no cloud, as the renderer fades the
 * sprites: the horizon's far distance, as its cvar may bring it nearer or push it farther. And in
 * `fog`, the fog's far distance, where it hides all beyond it, as its cvars may move it, which
 * hides a cloud only as far as the line of sight to it runs through the fog. Each is `FLT_MAX`
 * where nothing hides them, as where the fog is thinned. A cloud left out nearer than these would
 * vanish while it is seen.
 */
static float Cg_CloudHorizon(float *fog) {

  *fog = FLT_MAX;

  if (!module.fog || module.fog->value < 1.f) {
    return FLT_MAX;
  }

  float horizon = FLT_MAX;

  Vec2 fade = cgi.view->fogHorizon;
  if (fade.y > fade.x && module.horizonDistance->value >= 0.f) {
    fade = Vec2_Scale(fade, module.horizonDistance->value / fade.y);
  }
  if (fade.y > fade.x) {
    horizon = fade.y;
  }

  const float fogNear = module.fogNear->value < 0.f ? cgi.view->fogNear : module.fogNear->value;
  const float fogFar = module.fogFar->value < 0.f ? cgi.view->fogFar : module.fogFar->value;
  const bool opaque = cgi.view->fogOpacity <= 0.f || cgi.view->fogOpacity >= 1.f;

  if (cgi.view->fogFar > cgi.view->fogNear && fogFar > fogNear && opaque) {
    *fog = fogFar;
  }

  return horizon;
}

/**
 * @return The share of the line of sight from the eye's height to the height that runs through the
 * fog, as the renderer reckons it (fogLayer): all of it for a fog at every height; and for one that
 * lies whole beneath its ceiling and thins above it, the mean of its density along the line, and
 * the share of it that lies at every height.
 */
static float Cg_FogLayer(float eye, float z) {

  const float ceiling = cgi.view->fogCeiling;
  if (ceiling == 0.f) {
    return 1.f;
  }

  const float falloff = Maxf(cgi.view->fogFalloff, 1.f);
  const float low = Minf(eye, z), high = Maxf(eye, z);

  float mean;
  if (high - low > 1.f) {
    const float beneath = Minf(high, ceiling) - Minf(low, ceiling);
    const float above = falloff * (expf(-Maxf(low - ceiling, 0.f) / falloff) - expf(-Maxf(high - ceiling, 0.f) / falloff));
    mean = (beneath + above) / (high - low);
  } else {
    mean = expf(-Maxf(.5f * (low + high) - ceiling, 0.f) / falloff);
  }

  return Mixf(mean, 1.f, Clampf01(cgi.view->fogAbove));
}

/**
 * @brief Adds the clouds that the view may see, each puff a sprite that covers what is behind it,
 * facing the eye, upright to the world, leaning a little of its own, and of one of the variants. A
 * cloud beyond the horizon or the fog, or outside the cone of the view, is left out: each cloud's
 * bounding sphere holds its puffs' sprites, which reach nine tenths of it at most. A puff the eye
 * comes close to fades, for the veil of its vapor to take it.
 * @remarks Drawing every cloud, as every frame of the turning view must, costs as much again on the
 * CPU in a sky full of them, for sprites that the GPU then clips away: under a full deck, 8,200
 * sprites to the 2,800 in the view.
 */
static void Cg_AddClouds(void) {

  if (!cloudField.numClouds || !module.numPuffs) {
    return;
  }

  const Vec3 eye = cgi.view->origin;
  const Vec3 forward = cgi.view->forward;

  float fog;
  const float horizon = Cg_CloudHorizon(&fog);

  // the cone of the view, whose fov holds its half angles, widened to its corners
  const float tanX = tanf(Radians(cgi.view->fov.x)), tanY = tanf(Radians(cgi.view->fov.y));
  const float cone = atanf(sqrtf(tanX * tanX + tanY * tanY));

  Vec3 sky, sun, dir;
  Cg_CloudLights(&sky, &sun, &dir);

  const WeatherCloud *cloud = cloudField.cloud;
  for (int32_t i = 0; i < cloudField.numClouds; i++, cloud++) {

    if (cloud->opacity <= 0.f) {
      continue;
    }

    const Vec3 center = Vec3_Add(Box3_Center(cloud->bounds), cloud->drift);
    const float radius = Box3_Radius(cloud->bounds);

    float distance;
    const Vec3 dir = Vec3_NormalizeLength(Vec3_Subtract(center, eye), &distance);
    if (distance - radius > horizon) {
      continue;
    }

    // the fog hides it as far as the line of sight to it runs through the fog: reckoned to its top,
    // of which the fog beneath the clouds hides the least
    if ((distance - radius) * Cg_FogLayer(eye.z, center.z + radius) > fog) {
      continue;
    }

    if (distance > radius) {
      const float angle = acosf(Clampf(Vec3_Dot(dir, forward), -1.f, 1.f));
      if (angle - asinf(radius / distance) > cone) {
        continue;
      }
    }

    const Vec4 *puff = cloudField.puffs + cloud->firstPuff;
    for (int32_t j = 0; j < cloud->numPuffs; j++, puff++) {

      const Vec3 origin = Vec3_Add(puff->xyz, cloud->drift);

      float d;
      const Vec3 toEye = Vec3_NormalizeLength(Vec3_Subtract(eye, origin), &d);

      // close to a puff, its sprite would fill the view, and within it be a flat card about the eye:
      // its vapor's veil is the puff there; and beyond the horizon, or the fog, it is lost
      const float fade = Clampf01((d - .9f * puff->w) / ((CG_CLOUD_REACH - .9f) * puff->w));
      if (fade <= 0.f || d - puff->w > horizon) {
        continue;
      }

      const uint32_t hash = Cg_PuffHash(cloud->firstPuff + j);

      // facing the eye, upright to the world, unless it is directly above or beneath
      Vec3 up = Vec3_Subtract(Vec3_Up(), Vec3_Scale(toEye, toEye.z));
      if (Vec3_Length(up) < .05f) {
        up = Vec3_Subtract(MakeVec3(1.f, 0.f, 0.f), Vec3_Scale(toEye, toEye.x));
      }
      up = Vec3_Normalize(up);

      const Vec3 right = Vec3_Cross(toEye, up);
      const Vec3 euler = Vec3_EulerVectors(toEye, right, up);

      cgi.AddSprite(cgi.view, &(RenderSprite) {
        .origin = origin,
        .size = CG_CLOUD_PUFF_SIZE * puff->w,
        .media = (RenderMedia *) module.puffs[(hash >> 16) % module.numPuffs],
        .dir = toEye,
        .rotation = Radians(euler.z + 24.f * ((hash & 0xffff) / 65536.f - .5f)),
        .color = Cg_PuffLight(cloud, puff, sky, sun, dir),
        .flags = SPRITE_BLEND,
        .opacity = CG_CLOUD_PUFF_OPACITY * cloud->opacity * fade,
      });
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AddSky(void) {

  if (Cg_Sun()->shines) {
    Cg_AddSunGlare();
  }

  Cg_AddClouds();
}

/**
 * @brief How many sprites of raindrops there are, `sprites/rain/drop_<n>`, which aces-data's `goggles_rain.py`
 * paints: each a clear drop, its head at the right and its trail thinning to the left.
 */
#define CG_RAINDROP_IMAGES 6

/**
 * @brief How many raindrops can be on the goggles at once: more than a downpour lands in the time that the
 * wind takes to run one off where the aircraft is slowest.
 */
#define CG_RAINDROPS 256

/**
 * @brief The least and the most of the screen's width that a raindrop's sprite spans, most of them small; and
 * how opaque it is as it lands, which its sprite, all but clear, makes less of.
 */
#define CG_RAINDROP_SMALL .018f
#define CG_RAINDROP_LARGE .055f
#define CG_RAINDROP_OPACITY .95f

/**
 * @brief How many times as bright as the air about it a raindrop is where it is bright: it is a lens, and gathers
 * the sky.
 */
#define CG_RAINDROP_BRIGHT 1.6f

/**
 * @brief The least and the most that the wind runs a raindrop out from the middle of the goggles, in the
 * screen's half heights, by the time that it is gone; and the least of `Cg_RainWipe`, the slowest one's time,
 * that it takes to run one off.
 */
#define CG_RAINDROP_RUN_LEAST .05f
#define CG_RAINDROP_RUN_MOST .22f
#define CG_RAINDROP_WIPE_LEAST .45f

/**
 * @brief How far in front of the eye a raindrop is drawn, in the view's near distances: just beyond the
 * near plane, nearer than anything in the cockpit.
 */
#define CG_RAINDROP_NEAR 1.25f

/**
 * @brief A raindrop on the goggles: where it struck them, in the screen's half heights from its middle, so
 * that its run is the same however wide the screen is; how far the wind runs it out before it is gone; and
 * its width, as a share of the screen's.
 */
typedef struct {
  Vec2 place;
  float run;
  float width;
} CGameRaindrop;

/**
 * @brief The rain on the goggles: the raindrops' sprites, the raindrops, the next of them to land, and the
 * seconds until it does.
 */
static struct {
  RenderAtlasImage *images[CG_RAINDROP_IMAGES];
  CGameRaindrop drops[CG_RAINDROPS];
  size_t next;
  float due;
} raindrops;

/**
 * @brief Holds a raindrop where it struck the goggles, in front of the eye however the pilot looks, rolls or
 * zooms, as the wind runs it out from their middle. The chase camera has no goggles: there, it is freed, by
 * a size below zero, before it is drawn.
 */
static void Cg_Raindrop_Think(CGameSprite *s, float life, float delta) {

  if (!Cg_ViewIsSelf()) {
    s->size = -1.f;
    return;
  }

  const CGameRaindrop *drop = s->data;
  const RenderView *view = cgi.view;

  const float depth = (view->nearDistance ?: NEAR_DIST) * CG_RAINDROP_NEAR;

  // the view's half width and half height, at a distance of one
  const float w = tanf(Radians(view->fov.x)), h = tanf(Radians(view->fov.y));

  // it clings where it lands, and runs the faster the longer the wind has had hold of it
  const float out = atan2f(drop->place.y, drop->place.x);
  const float run = drop->run * life * life;

  const float x = (drop->place.x + cosf(out) * run) * h / w;
  const float y = drop->place.y + sinf(out) * run;

  Vec3 origin = Vec3_Fmaf(view->origin, depth, view->forward);
  origin = Vec3_Fmaf(origin, x * w * depth, view->right);
  s->origin = Vec3_Fmaf(origin, y * h * depth, view->up);

  s->size = drop->width * 2.f * w * depth;

  // its roll takes the place of the view's: its head is turned out from the middle, its trail behind
  s->rotation = Radians(view->angles.z) - out;
}

/**
 * @see cg_aces.h
 */
void Cg_LoadRaindrops(RenderAtlas *atlas) {
  char name[MAX_QPATH];

  for (size_t i = 0; i < lengthof(raindrops.images); i++) {
    Str_Format(name, sizeof(name), "sprites/rain/drop_%zd", i);
    raindrops.images[i] = cgi.LoadAtlasImage(atlas, name, IMG_SPRITE);
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AddRaindrops(void) {

  const PlayerState *ps = &cgi.client->frame.ps;
  const bool flying = ps->pmState.type == PM_NORMAL && !ps->stats[STAT_SPECTATOR];

  const float rate = Cg_ViewIsSelf() && flying ? Cg_RainShower(Cg_RainAtEye(), Cg_Airspeed()) : 0.f;
  if (rate <= 0.f) {
    raindrops.due = 0.f;
    return;
  }

  const float aspect = tanf(Radians(cgi.view->fov.x)) / tanf(Radians(cgi.view->fov.y));
  const uint32_t wipe = Cg_RainWipe(Cg_Airspeed());

  raindrops.due -= MILLIS_TO_SECONDS(cgi.client->worldMsec);

  // lit as the rain that falls about it is
  const Vec3 color = Vec3_Scale(cgi.view->fogColor, CG_RAINDROP_BRIGHT);

  while (raindrops.due <= 0.f) {
    CGameRaindrop *drop = &raindrops.drops[raindrops.next++ % lengthof(raindrops.drops)];

    drop->place = MakeVec2(RandomRangef(-aspect, aspect), RandomRangef(-1.f, 1.f));
    drop->run = Mixf(CG_RAINDROP_RUN_LEAST, CG_RAINDROP_RUN_MOST, Randomf());
    drop->width = Mixf(CG_RAINDROP_SMALL, CG_RAINDROP_LARGE, Randomf() * Randomf());

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = raindrops.images[RandomRangeu(0, lengthof(raindrops.images))],
      .lifetime = (uint32_t) (wipe * Mixf(CG_RAINDROP_WIPE_LEAST, 1.f, Randomf())),
      .color = color,
      .endColor = color,
      .opacity = CG_RAINDROP_OPACITY,
      .flags = SPRITE_BLEND | SPRITE_SURFACE | SPRITE_DATA_NO_FREE,
      .Think = Cg_Raindrop_Think,
      .data = drop,
    });

    raindrops.due += Mixf(.5f, 1.5f, Randomf()) / rate;
  }
}

/**
 * @see cg_aces.h
 */
float Cg_AmbientGain_Aces(const struct CGameEntity *self) {

  float gain = 1.f;

  const Entity *seasons = cgi.EntityValue(self->def, "seasons");
  if (seasons->parsed & ENTITY_STRING) {
    gain *= Cg_AmbientSeasonShare(seasons->string, Cg_Season());
  }

  // the engine, and the rush of the air, drown the ambience of the ground
  const PlayerState *ps = &cgi.client->frame.ps;
  gain *= Cg_AmbientEngineShare(ps->stats[STAT_ENGINE_POWER] / 1000.f, Cg_Airspeed());

  return gain;
}
