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

#include "g_aces.h"

/**
 * @file
 * @brief The level: its score limit and its objective limit, the realism settings that it and the
 * server allow, the wind that the game and the clients fly through, the clouds they see through, its
 * day, which places the sun by the compass, the entity classes of aces's own, and the end of each
 * frame. The rain, the snow and the ash, and the time of day, are every game's, in g_weather.c.
 */

/**
 * @brief The score that ends a match by default, which is twenty kills.
 */
#define G_SCORE_LIMIT 100

/**
 * @brief The score limit per level: "default" defers to the built-in limit, else the points.
 */
static Cvar *g_scoreLimit;

/**
 * @brief The objective limit per level: "default" defers to the level, else the objective points, 0
 * for none. And what the level asked for, from its map list entry or its worldspawn, which is its
 * scenario's where it sets one, to return to as the cvar goes back to "default".
 */
static Cvar *g_objectiveLimit;
static float objectiveLimitRequested;

/**
 * @brief A realism setting: an aid, or a situational aid, that the server allows its pilots, as its
 * `g_allow*` cvar decides. The level requests a value from its map list entry, else its worldspawn,
 * else the built-in, and keeps it as `requested`, so that the cvar can be resolved again as it
 * changes. `allowed` is the value in effect, and `bit` is what it sets in `CS_REALISM`.
 */
typedef struct {
  const char *name;
  const char *key;
  const char *title;
  GameRealism bit;
  const char *help;
  Cvar *cvar;
  float requested;
  bool allowed;
} GameRealismSetting;

static GameRealismSetting realismSettings[] = {
  {
    .name = "g_allowIcons", .key = "allow_icons", .title = "Icons", .bit = REALISM_ICONS, .allowed = true,
    .help = "Whether the pilots may have markers of the aerodromes and other places, with their distances, on their screens. \"default\" defers to the level, else 1.",
  },
  {
    .name = "g_allowAutoMixture", .key = "allow_auto_mixture", .title = "Automatic mixture", .bit = REALISM_AUTO_MIXTURE, .allowed = true,
    .help = "Whether the pilots' mixture levers may be held at their ideal until they move them. \"default\" defers to the level, else 1.",
  },
  {
    .name = "g_allowAutoRadiator", .key = "allow_auto_radiator", .title = "Automatic radiator", .bit = REALISM_AUTO_RADIATOR, .allowed = true,
    .help = "Whether the pilots' radiators may be held at their automatic setting until they move them. \"default\" defers to the level, else 1.",
  },
  {
    .name = "g_allowAutoLevel", .key = "allow_auto_level", .title = "Auto-level", .bit = REALISM_AUTO_LEVEL, .allowed = true,
    .help = "Whether the pilots may engage the auto-level, which rolls the wings level and holds the flight path level. \"default\" defers to the level, else 1.",
  },
  {
    .name = "g_allowChart", .key = "allow_chart", .title = "Chart", .bit = REALISM_CHART, .allowed = true,
    .help = "Whether the pilots may view the chart of the level in flight. The spawn menu shows it still. \"default\" defers to the level, else 1.",
  },
};

#define NUM_REALISM_SETTINGS (sizeof(realismSettings) / sizeof(realismSettings[0]))

enum { WIND_SPEED, WIND_ANGLE, WIND_GUST, WIND_TURBULENCE, NUM_WIND_SETTINGS };

static GameWeatherSetting windSettings[NUM_WIND_SETTINGS] = {
  [WIND_SPEED] = {
    .name = "g_windSpeed", .key = "wind_speed",
    .help = "The speed of the wind at the surface, in metres per second. \"default\" defers to the level, else calm.",
  },
  [WIND_ANGLE] = {
    .name = "g_windAngle", .key = "wind_angle",
    .help = "The angle that the wind blows toward, in degrees of yaw, as an entity's angle: 0 is east, 90 is north. \"default\" defers to the level, else 0.",
  },
  [WIND_GUST] = {
    .name = "g_windGust", .key = "wind_gust",
    .help = "The peak of the gusts about the wind's speed, in metres per second. \"default\" defers to the level, else none.",
  },
  [WIND_TURBULENCE] = {
    .name = "g_windTurbulence", .key = "wind_turbulence",
    .help = "The peak of the turbulence near the ground, in metres per second. \"default\" defers to the level, else none.",
  },
};

enum { CLOUDS_COVER, CLOUDS_BASE, CLOUDS_TOP, CLOUDS_SEED, CLOUDS_OVERCAST, NUM_CLOUD_SETTINGS };

static GameWeatherSetting cloudSettings[NUM_CLOUD_SETTINGS] = {
  [CLOUDS_COVER] = {
    .name = "g_clouds", .key = "clouds",
    .help = "The share of the level that cumulus clouds cover, from 0, none, to 1, all of it. \"default\" defers to the level, else 0.",
  },
  [CLOUDS_BASE] = {
    .name = "g_cloudBase", .key = "cloud_base", .builtin = WEATHER_CLOUD_BASE,
    .help = "The altitude of the clouds' bases, in metres. \"default\" defers to the level, else 1500.",
  },
  [CLOUDS_TOP] = {
    .name = "g_cloudTop", .key = "cloud_top", .builtin = WEATHER_CLOUD_TOP,
    .help = "The altitude of the highest of the clouds' tops, in metres. \"default\" defers to the level, else 2400.",
  },
  [CLOUDS_SEED] = {
    .name = "g_cloudSeed", .key = "cloud_seed",
    .help = "The seed of the clouds' field, from which every cloud's place and shape follows. \"default\" defers to the level, else 0.",
  },
  [CLOUDS_OVERCAST] = {
    .name = "g_overcast", .key = "overcast",
    .help = "How much of the sky an overcast covers above the clouds, which hides the sun and the moon whether or not it rains, from 0, none, to 1, all of it. \"default\" defers to the level, else 0.",
  },
};

/**
 * @brief The clouds in effect, which `CS_CLOUDS` publishes, and their field, which the bots see
 * through, as the clients do.
 */
static WeatherClouds clouds;
static WeatherCloudField cloudField;

/**
 * @see g_aces.h
 */
void G_InitLevelSettings(void) {

  g_scoreLimit = gi.AddCvar("g_scoreLimit", "default", CVAR_SERVER_INFO, "The score limit per level: \"default\" defers to the built-in limit, else 100.");
  g_scoreLimit->modified = false;

  g_objectiveLimit = gi.AddCvar("g_objectiveLimit", "default", CVAR_SERVER_INFO, "The objective limit per level, in objective points: \"default\" defers to the level, else none.");
  g_objectiveLimit->modified = false;

  g_aiSortie = gi.AddCvar("g_aiSortie", "0", CVAR_DEVELOPER, "How long, in seconds, a bot flies before it turns for home, for trials of take-offs and landings: each flies from half to one and a fifth times as long, by its client number, so that eight of them do not land together. 0 leaves it to its fuel and its fights.");

  g_vehicleLog = gi.AddCvar("g_vehicleLog", "0", CVAR_DEVELOPER, "How often, in milliseconds, each vehicle logs where it is and what it is doing, for src/tools/aces_lines.py, which drives a map's roads and rails. 0 logs none.");

  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    GameRealismSetting *setting = &realismSettings[i];

    setting->cvar = gi.AddCvar(setting->name, "default", 0, setting->help);
    setting->cvar->modified = false;
  }

  for (size_t i = 0; i < NUM_WIND_SETTINGS; i++) {
    G_InitWeatherSetting(&windSettings[i]);
  }

  for (size_t i = 0; i < NUM_CLOUD_SETTINGS; i++) {
    G_InitWeatherSetting(&cloudSettings[i]);
  }
}

/**
 * @see g_aces.h
 */
bool G_DefaultSun_Aces(WeatherSun *sun) {

  *sun = WEATHER_SUN_DEFAULT;

  return true;
}

/**
 * @brief Sets the wind that the game's moves fly through, and sends it to the clients, whose
 * prediction flies through the same.
 */
static void G_PublishWind(void) {

  const PMoveWind wind = {
    .speed = windSettings[WIND_SPEED].value,
    .angle = windSettings[WIND_ANGLE].value,
    .gust = windSettings[WIND_GUST].value,
    .turbulence = windSettings[WIND_TURBULENCE].value,
  };

  Pm_SetWind(&wind);

  gi.SetConfigString(CS_WIND, va("%g %g %g %g", wind.speed, wind.angle, wind.gust, wind.turbulence));
}

/**
 * @brief Builds the clouds' field over the world, which the bots see through, and sends the clouds,
 * and the wind's run that carries them, to the clients, which build the same: from the same string,
 * so that the game's field and theirs agree to the bit.
 */
static void G_PublishClouds(void) {

  const char *string = va(WEATHER_CLOUDS_FORMAT,
                          Clampf01(cloudSettings[CLOUDS_COVER].value),
                          cloudSettings[CLOUDS_BASE].value,
                          cloudSettings[CLOUDS_TOP].value,
                          (int32_t) cloudSettings[CLOUDS_SEED].value,
                          Clampf01(cloudSettings[CLOUDS_OVERCAST].value),
                          clouds.runX, clouds.runY, clouds.runTime);

  gi.SetConfigString(CS_CLOUDS, string);

  clouds = Weather_ParseClouds(gi.GetConfigString(CS_CLOUDS));

  Weather_BuildCloudField(&clouds, gi.Bsp()->models[0].bounds, &cloudField);
}

/**
 * @see g_aces.h
 */
bool G_WeatherClear(const Vec3 eye, const Vec3 point) {

  // the rain, the snow and the ash fall from the clouds' bases, if there are clouds, and hide nothing
  // above them
  const bool aloft = cloudField.numClouds && eye.z > clouds.base && point.z > clouds.base;
  if (!aloft && Vec3_Distance(eye, point) > Weather_Visibility(G_Precipitation())) {
    return false;
  }

  // the wind carries the clouds to where they are at the level's time, as every client sees them
  if (cloudField.time != gameLevel.time) {
    Weather_DriftCloudField(&cloudField, Pm_GetWind(), gameLevel.time);
  }

  return !Weather_CloudsHide(&cloudField, eye, point);
}

/**
 * @brief Carries the clouds to where the wind has them at the level's time, as every client sees them.
 */
static void G_DriftClouds(void) {

  if (cloudField.numClouds && cloudField.time != gameLevel.time) {
    Weather_DriftCloudField(&cloudField, Pm_GetWind(), gameLevel.time);
  }
}

/**
 * @see g_aces.h
 */
float G_CloudDensity(const Vec3 point) {

  if (!cloudField.numClouds) {
    return 0.f;
  }

  G_DriftClouds();

  return Weather_CloudDensity(&cloudField, point, 1.f);
}

/**
 * @see g_aces.h
 */
float G_CloudDepth(const Vec3 a, const Vec3 b) {

  if (!cloudField.numClouds) {
    return 0.f;
  }

  G_DriftClouds();

  return Weather_CloudDepth(&cloudField, a, b);
}

/**
 * @see g_aces.h
 */
bool G_CloudNear(const Vec3 point, float range, Vec3 *center) {

  if (!cloudField.numClouds) {
    return false;
  }

  G_DriftClouds();

  float nearest = range;
  bool found = false;

  const WeatherCloud *cloud = cloudField.cloud;
  for (int32_t i = 0; i < cloudField.numClouds; i++, cloud++) {

    if (cloud->opacity < .5f) {
      continue;
    }

    const Vec3 heart = Vec3_Add(Vec3_Add(cloud->center, cloud->drift), MakeVec3(0.f, 0.f, .4f * cloud->height));
    const float distance = Vec3_Distance(point, heart) - cloud->radius;

    if (distance < nearest) {
      nearest = distance;
      *center = heart;
      found = true;
    }
  }

  return found;
}

/**
 * @see g_aces.h
 */
float G_Light(void) {

  static uint32_t time = UINT32_MAX;
  static float light = 1.f;

  if (time != gameLevel.time) {
    time = gameLevel.time;

    const WeatherSun *sun = G_Sun();

    // the overcast that the precipitation falls from, or the clouds' own, which hides the moon
    // whether or not it rains
    const float overcast = Maxf(Weather_Overcast(G_Precipitation()), clouds.overcast);

    light = sun ? Weather_Light(sun, gameLevel.time, overcast) : 1.f;
  }

  return light;
}

/**
 * @return The realism bits of the settings that the server allows, for `CS_REALISM`.
 */
static int32_t G_RealismBits(void) {

  int32_t bits = 0;

  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    if (realismSettings[i].allowed) {
      bits |= realismSettings[i].bit;
    }
  }

  return bits;
}

/**
 * @see g_aces.h
 */
bool G_Allows(int32_t realism) {
  return (G_RealismBits() & realism) == realism;
}

/**
 * @brief Sends the realism that the server allows to the clients, which withhold what it does not.
 */
static void G_PublishRealism(void) {
  gi.SetConfigString(CS_REALISM, va("%d", G_RealismBits()));
}

/**
 * @see g_aces.h
 */
void G_FrameDidEnd_Aces(void) {

  gamePrevious.FrameDidEnd();

  // the time limit ended the match this frame: who won it
  if (gameLevel.intermission.time == gameLevel.time && gameLevel.timeLimit && gameLevel.time >= (uint32_t) gameLevel.timeLimit) {
    G_AnnounceTimeLimit();
  }

  if (gameLevel.intermission.time) {
    G_PostResults();
  }

  G_Ai_ProfilePasses();

  G_RunAerodromes();

  G_RunFlights();

  G_RunWakes();

  G_ForEachClient(cl, {
    G_RunGunners(cl);

    // a pilot's time aloft, which the scoreboard shows
    if (G_IsAirborne(cl)) {
      cl->persistent.flightTime += QUETOO_TICK_MILLIS;
    }
  });
}

/**
 * @see g_aces.h
 */
Vec3 G_WindAt(const Vec3 point) {

  const PMoveWind *wind = Pm_GetWind();
  if (wind->speed <= 0.f && wind->gust <= 0.f && wind->turbulence <= 0.f) {
    return Vec3_Zero();
  }

  const CollisionTrace tr = gi.Trace(point, Vec3_Fmaf(point, -PM_WIND_PROBE, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);

  return Pm_WindOverGround(point, &tr);
}

/**
 * @see g_aces.h
 */
bool G_CheckCvars_Aces(void) {

  if (g_scoreLimit->modified) {
    g_scoreLimit->modified = false;
    gameLevel.scoreLimit = G_LevelSetting(g_scoreLimit, G_SCORE_LIMIT, NULL);

    gi.BroadcastPrint(PRINT_HIGH, "Score limit has been changed to %d\n", gameLevel.scoreLimit);
  }

  if (g_objectiveLimit->modified) {
    g_objectiveLimit->modified = false;
    gameLevel.objectiveLimit = G_LevelSetting(g_objectiveLimit, objectiveLimitRequested, NULL);

    gi.BroadcastPrint(PRINT_HIGH, "Objective limit has been changed to %d\n", gameLevel.objectiveLimit);
  }

  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    GameRealismSetting *setting = &realismSettings[i];

    if (setting->cvar->modified) {
      setting->cvar->modified = false;

      const float value = G_LevelSetting(setting->cvar, setting->requested, NULL);
      setting->allowed = lroundf(Clampf(value, 0.f, 1.f)) != 0;

      gi.BroadcastPrint(PRINT_HIGH, "%s is now %s by the server\n", setting->title, setting->allowed ? "allowed" : "forbidden");
      G_PublishRealism();

      // an auto-level that a pilot has engaged is released; a bot's, which flies it out of a stall,
      // is not theirs to forbid
      if (setting->bit == REALISM_AUTO_LEVEL && !setting->allowed) {
        G_ForEachClient(cl, {
          if (!cl->ai && gameAircraft[cl->ps.client].autoLevel) {
            G_SetSwitches(cl, gameAircraft[cl->ps.client].magnetos, false);
            gi.ClientPrint(cl, PRINT_HIGH, "The server no longer allows the auto-level, so it is released\n");
          }
        });
      }
    }
  }

  bool windChanged = false;
  for (size_t i = 0; i < NUM_WIND_SETTINGS; i++) {
    windChanged |= G_CheckWeatherSetting(&windSettings[i]);
  }

  if (windChanged) {

    // the clouds are carried on from where the wind has carried them, and not from where the field was
    // built, as though the new wind had always blown
    const Vec3d run = Weather_CloudRun(&clouds, Pm_GetWind(), gameLevel.time);

    clouds.runX = run.x;
    clouds.runY = run.y;
    clouds.runTime = gameLevel.time;

    G_PublishWind();
    G_PublishClouds();

    gi.BroadcastPrint(PRINT_HIGH, "The wind is now %g m/s toward an angle of %g, gusting %g, turbulence %g\n",
                      windSettings[WIND_SPEED].value, windSettings[WIND_ANGLE].value,
                      windSettings[WIND_GUST].value, windSettings[WIND_TURBULENCE].value);
  }

  bool cloudsChanged = false;
  for (size_t i = 0; i < NUM_CLOUD_SETTINGS; i++) {
    cloudsChanged |= G_CheckWeatherSetting(&cloudSettings[i]);
  }

  if (cloudsChanged) {
    G_PublishClouds();

    gi.BroadcastPrint(PRINT_HIGH, "The clouds now cover %.0f%%, from %.0f m to %.0f m, under %.0f%% overcast\n",
                      clouds.cover * 100.f, clouds.base, clouds.top, clouds.overcast * 100.f);
  }

  return gamePrevious.CheckCvars();
}

/*QUAKED worldspawn (0 0 0) ?
 The worldspawn entity defines global conditions and behavior for the entire level. All brushes not belonging to an explicit entity implicitly belong to worldspawn. A unit is a metre. The map list's entry for the level takes precedence over the min_clients, ai, time_limit, objective_limit and music given here. A server setting other than "default" takes precedence over both, except for ai and music, which have no server setting.
 -------- KEYS --------
 message : The map title.
 games : Space-delimited games this map is made for, as the game module's game.lst names them: aces.
 sky : The sky environment map, sky/<sky> (default template); or, where there is none, the family of skies of that name, sky/<sky>_day, sky/<sky>_golden and sky/<sky>_night, which the time of day blends by the sun's elevation, turning the day's and the golden hour's to the sun.
 ambient : The ambient light level, as one scalar or as three to tint it (e.g. 0.14 0.11 0.12).
 fog_color : The fog's color, as three components from 0 to 1 (e.g. 0.72 0.76 0.82); unset, white.
 fog_near : The distance at which the fog begins; unset, 0.
 fog_far : The distance at which the fog hides everything; unset, no fog.
 fog_haze : The elevation, in degrees, to which the fog hazes the sky above the horizon, so that the fogged distance meets the sky in its color; unset, 8.
 fog_edge : The distance over which the land fades into the sky behind it as it nears the horizontal bounds of the world, so that the world's edge melts into the sky. Works with or without fog_far; unset or 0, there is no fading.
 fog_horizon : Two distances from the viewer: where the land begins to fade into the sky behind it, and where it is lost in it (e.g. 4096 8192), so that the world melts into the sky toward the horizon from anywhere in it, however large. Where it meets fog_edge, the stronger shows; unset, there is no horizon.
 lod_distance : The distance from which land whose material has `lod` is drawn with fewer triangles, and four times which with fewer still. By default, r_bspLodDistance.
 shadow_bounds : The rectangle of the world, min x, min y, max x, max y, that the sun's shadows reach to the horizon (e.g. -8112 -8112 8112 8112), for a world that is drawn far beyond the land that wants them, as coarse land to the horizon is. The farthest shadow cascade is fit to it, rather than to the whole world, so that its texels are spent on that land alone. Beyond it the shadows fade out, across a band a sixteenth as wide as it, and the land takes them only near the viewer, though what stands beyond it still shades the land within it. Unset, the shadows reach across the whole world.
 trace_epsilon : The distance, in units, that traces stop short of brushes; it must be greater than 0. Unset, TRACE_EPSILON, about 3 mm where a unit is an inch. A world built a unit to a metre, as aces's are, wants 0.01, so that a resting aircraft does not sink into the ground and pop back up as it moves.
 voxels : Set to 0 to skip the voxel grid when lighting: a map lit by the sun alone, such as a large outdoor map, has no use for it, and a dense grid across such a map would not fit the voxels lump. The renderer substitutes one voxel. Unset, voxels are built.
 block_size : The size, in units, above which the BSP tree is split in half on its longest axis; unset, BSP_BLOCK_SIZE.
 chart_bounds : The rectangle of the world that the level's chart, charts/<map>/chart.jpg, covers, as four numbers, min x, min y, max x, max y, in metres (e.g. -8112 -8112 8112 8112). The map's build writes it, with the chart: do not set it by hand. The client game places the chart, the aerodromes and the landmarks by it, and the bots keep to it. Unset, the level has no chart, and the world model's bounds stand in.
 min_clients : The number of clients, humans and AI, the game fills to; unset, 0.
 ai : The AI players, by name and separated by spaces, that join the level first. They always join, even beyond min_clients; any others that min_clients asks for are picked at random.
 aces : The named pilots of ai.lst, by name and separated by spaces, whom a match's aces are chosen from; a team that it names none of has no ace; unset, any named pilot of the team.
 airmen : The groups of ai.lst, separated by spaces, that a match's other AI players come from, as airmen-france airmen-germany; unset, any of their team.
 time_limit : The time limit in minutes; unset, 20.
 objective_limit : The objective points that end a match, when a team, or a pilot without teams, has scored them, as g_objectiveLimit; unset, none. A scenario that plays objectives sets it.
 single_life : Set to 1 for a practice match in which the player flies once, as a Sortie does: shot down, or landed, they see how they did, and may play it again; unset, 0. It has no effect on a server.
 mission_team : The team whose player flies the level's mission, by name, in a practice match of a single life; unset, the level is no mission.
 mission_livery : The livery of the player's aircraft in the mission, as the respawn menu has it chosen when they arrive, e.g. rfc; unset, the one that they wear of it, or its default where they fly another.
 mission_downs : The enemy aircraft that the mission's player must shoot down.
 mission_objective : The name of a func_objective that must be met: by the player's team, where a func_cap, an aerodrome or a flight counts toward it, else by the player alone.
 mission_home : Set to 1 if the mission's player must then land at a field of their team's; unset, 0.
 mission_escort : The name of a flight of the mission's team that must get home.
 mission_escort_home : How many of the escorted flight's aircraft must get home; unset, all of them.
 brief : The brief the respawn menu shows the pilot: what the level is for and how to win it, in a few lines. A scenario sets it to tell its objectives. Break the lines with a newline between the quotes; unset, none.
 allow_icons : Whether pilots may have markers of the places on their screens, as g_allowIcons; unset, 1.
 allow_auto_mixture : Whether pilots may hold a mixture lever at its ideal, as g_allowAutoMixture; unset, 1.
 allow_auto_radiator : Whether pilots may hold a radiator at its automatic setting, as g_allowAutoRadiator; unset, 1.
 allow_auto_level : Whether pilots may engage the auto-level, as g_allowAutoLevel; unset, 1.
 allow_chart : Whether pilots may view the chart of the level in flight, as g_allowChart; unset, 1.
 wind_speed : The speed of the wind at 10 m above the ground, in metres per second, which grows with height, as g_windSpeed; unset, calm.
 wind_angle : The angle the wind blows toward, in degrees of yaw as an entity's angle (0 is east, 90 is north), as g_windAngle; unset, 0.
 wind_gust : The peak of the gusts about the wind's speed, in metres per second, as g_windGust; unset, none.
 wind_turbulence : The peak of the turbulence near the ground, in metres per second, as g_windTurbulence; unset, none.
 time : The time of day, the local solar time as HH:MM in 24 hours, at which the sun is due south at 12:00, and the night falls after dusk, as g_time; unset, 12:00.
 season : The season, which sets the sun's path, and the ground, the trees, the roofs and the grass: spring, summer, autumn or winter, the middle of their months, as g_season; unset, summer.
 time_rate : The rate at which the day passes, as a multiple of the real day's, through the night and into the next day, and 0 to hold it, as g_timeRate; unset, 1.
 latitude : The latitude, in degrees north, at which the sun is placed; unset, 50, the Somme's.
 moon : The moon's phase: new, first (its first quarter), full or last (its last quarter), or its age in days since the new moon, as g_moon; unset, the phase of the season's day, by the lunar calendar of 1918. It is drawn in the sky in its phase, and lights the night through the light_sun, by its phase and its height.
 rain : How hard it rains over the whole level, from 0, not at all, through 1, a downpour, to 3, which hides the distance beyond 1.2 km at 1, as g_rain; unset, 0.
 snow : How hard it snows over the whole level, from 0, not at all, through 1, a blizzard, to 3, which hides the distance beyond 400 m at 1, as g_snow; unset, 0.
 ash : How thickly ash falls over the whole level, from 0, not at all, through 1, as from a burning city, to 3, which hides the distance beyond 600 m at 1, as g_ash; unset, 0.
 clouds : The share of the level that banks of cumulus cover, from 0, none, to 1, all of it, which pilots may hide in, as g_clouds; unset, 0.
 cloud_base : The altitude of the clouds' flat bases, in metres, as the altimeter reads it, as g_cloudBase; unset, 1500.
 cloud_top : The altitude of the highest of the clouds' tops, in metres, as g_cloudTop; unset, 2400.
 cloud_seed : The seed of the clouds' field, from which every cloud's place and shape follows, as g_cloudSeed; unset, 0.
 overcast : The share of the sky that a sheet of cloud covers, high above the cumulus, from 0, none, to 1, all of it, which hides the sun and the moon at every height, whether or not it rains, as g_overcast; unset, 0. A level whose sky is the overcast family sets 1.
 music : A comma-delimited list of music tracks, each music/<name>.ogg, so that aces's are aces/central/radetzky-march and so on; unset, four of each team's, from music/aces/entente and music/aces/central. A pilot hears only their own team's, a track whose name begins aces/entente/ or aces/central/, where the level has any of them.
 author : The creator of the map, and any other credits. Metadata only: the game does not read it.
 version : The version of the map, as major.minor.build. Metadata only: the game does not read it.
*/

/*QUAKED func_windsock (.8 .7 .5) (-4 -4 0) (4 4 7)
 Aces: a windsock on a wooden pole 6 m tall, which shows the wind at an aerodrome: a sock of canvas on an iron hoop, which turns downwind and fills with the wind at its own place and height, gusts and all. In calm air it hangs limp; it fills a segment at a time as the wind rises, and stands straight out at 15 knots, 7.7 m/s. The client game draws it, from the map's entities, and the game has no use for it. Like a misc_model, it does not collide. Stand it at the field's edge, clear of the hangars and the take-off run, where it is seen from the field.

 -------- Keys --------
 origin : The foot of its pole, on the ground.
 angle : The way the sock points in calm air, as a calm leaves it (default 0).
*/

/**
 * @see g_aces.h
 */
void G_InitMedia_Aces(void) {

  // what is left unset is index 0, the first sound registered, misc/chat below: common code that
  // plays a sound aces does not register must be kept from playing it, as G_ClientPainEffect_Aces
  // keeps the pain sounds
  memset(&gameMedia, 0, sizeof(gameMedia));

  // the items must still be indexed, as their pickups and precaches register their own media
  G_InitItems();

  gameMedia.sounds.chat = gi.SoundIndex("misc/chat");
  gameMedia.sounds.teleport = gi.SoundIndex("misc/teleport");
  gameMedia.sounds.waterIn = gi.SoundIndex("misc/water_in");
  gameMedia.sounds.waterOut = gi.SoundIndex("misc/water_out");
  gameMedia.sounds.roar = gi.SoundIndex("misc/recall");
}

/**
 * @see g_aces.h
 */
void G_ConfigureLevel_Aces(void) {

  gamePrevious.ConfigureLevel();

  G_LevelMusic();

  gameLevel.gravity = PM_GRAVITY;

  const char *source = "built-in";
  gameLevel.scoreLimit = G_LevelSetting(g_scoreLimit, G_SCORE_LIMIT, &source);

  // no level key sets it: it is the built-in limit, or g_scoreLimit's
  gi.Print("  scoreLimit: ^2%d^7 (%s)\n", gameLevel.scoreLimit, source);

  // the objective limit is the level's, its scenario's where it has one, else none
  gameLevel.objectiveLimit = G_LevelOption(ge.entities[0], g_objectiveLimit, "objective_limit", 0.f, &objectiveLimitRequested);

  gameLevel.singleLife = gameLevel.practice && gi.EntityValue(ge.entities[0]->def, "single_life")->integer;

  // the brief tells the pilot what the level is for, and how to win it: the worldspawn's, its scenario's where
  // it sets one, else none. The respawn menu shows it.
  const char *brief = gi.EntityValue(ge.entities[0]->def, "brief")->nullableString;
  gi.SetConfigString(CS_BRIEF, brief ?: "");

  // a match begun, or begun again, has no results, and has scored no objective yet
  G_ClearResults();

  for (int32_t i = 0; i < MAX_TEAMS; i++) {
    gameTeamList[i].objectives = 0;
  }

  // the world is entity zero, and the level's metadata is still loaded, as the level is configured
  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    GameRealismSetting *setting = &realismSettings[i];

    const float value = G_LevelOption(ge.entities[0], setting->cvar, setting->key, 1.f, &setting->requested);
    setting->allowed = lroundf(Clampf(value, 0.f, 1.f)) != 0;
  }

  G_PublishRealism();

  // the wind: calm unless the level, or the server, says otherwise
  for (size_t i = 0; i < NUM_WIND_SETTINGS; i++) {
    G_ConfigureWeatherSetting(&windSettings[i]);
  }

  G_PublishWind();

  // the clouds: none unless the level, or the server, says otherwise, which the wind carries from
  // where the field is built
  for (size_t i = 0; i < NUM_CLOUD_SETTINGS; i++) {
    G_ConfigureWeatherSetting(&cloudSettings[i]);
  }

  clouds = (WeatherClouds) { .runTime = gameLevel.time };

  G_PublishClouds();

  G_InitAerodromes();

  // the match's bots are drawn from the level's airmen and aces
  G_Ai_InitDraw();

  // the flights take off from the aerodromes, and fly their waypoints
  G_InitFlights();

  // a mission names a field, a flight and an objective
  G_InitMission();

  // the corners are named, now that the scenario's have been read as well as the map's, and the vehicles that drive
  // them set off
  G_InitRoads();
  G_InitVehicles();

  // after every member has spawned, so each one's objective is known
  G_InitObjectives();

  G_InitArtillery();

  // the trees that the client game draws
  G_InitVegetation();
}

/**
 * @see g_aces.h
 */
void G_LevelWillSpawn_Aces(void) {

  gamePrevious.LevelWillSpawn();

  G_LoadAircraft();

  memset(gameAerodromes, 0, sizeof(gameAerodromes));
  gameNumAerodromes = 0;

  memset(gameHangars, 0, sizeof(gameHangars));
  gameNumHangars = 0;

  memset(gameGroundGuns, 0, sizeof(gameGroundGuns));
  gameNumGroundGuns = 0;

  // and its wakes, which the air no longer holds
  G_ClearWakes();

  G_ClearSearchlights();

  memset(&gameScenario, 0, sizeof(gameScenario));

  // an aircraft's times are the last level's, and its wakes where it left them: a pilot's last shot would tell this
  // level's bots that they had fired since they spawned
  memset(gameAircraft, 0, sizeof(gameAircraft));

  // the bots' state names the last level's guns, sites and teammates: they begin this one anew
  memset(gamePilots, 0, sizeof(gamePilots));
  G_Ai_ClearLevel();

  // and the last level's balloons name its entities, which this level's may reuse as anything else
  memset(gameBalloons, 0, sizeof(gameBalloons));
  memset(gameParkedAircraft, 0, sizeof(gameParkedAircraft));
  memset(gameVehicles, 0, sizeof(gameVehicles));
  Pm_ClearVehicles();

  // and the corners that they drive between: the map's, which are not spawned, and the scenario's, which are
  G_ClearRoads();
  G_LoadRoads();

  // as do its combat air patrols
  memset(gameCaps, 0, sizeof(gameCaps));
  gameNumCaps = 0;

  // and its objectives, and the members that count toward them
  G_ResetObjectives();

  // and the contacts that its aircraft made with them, and with each other
  G_ForgetTouches(NULL);
}

/**
 * @brief The classes of entity that a team owns, as `_team1` or `_team2` ends their classname, or no
 * team, as neither does: each the Entente's, the Central Powers' or neither's, as the aerodromes are.
 */
static const struct {
  const char *classname;
  void (*Spawn)(GameEntity *ent, const GameTeam *team);
} teamClasses[] = {
  { "func_balloon", G_func_balloon },
  { "func_aircraft", G_func_aircraft },
  { "func_vehicle", G_func_vehicle },
  { "func_train", G_func_train_Aces },
  { "func_vessel", G_func_vessel },
  { "func_searchlight", G_func_searchlight },
  { "func_artillery", G_func_artillery },
  { "func_flak", G_func_flak },
  { "func_machine_gun_nest", G_func_machine_gun_nest },
};

/**
 * @brief Quetoo's movers, triggers and teleporters, which no aircraft can use: Aces's .fgd lists
 * none of them, and a map that has one has it dropped. Its func_wall Aces keeps, which a town's
 * terraces are, so that quemap cuts none of the ground against them.
 */
static const char *quetooClasses[] = {
  "func_bob", "func_button", "func_conveyor", "func_door", "func_door_rotating", "func_door_secret",
  "func_plat", "func_rotating", "func_timer", "func_water",
  "misc_fireball", "misc_portal", "misc_teleporter", "misc_teleporter_dest",
  "target_light", "target_string",
  "trigger_always", "trigger_exec", "trigger_hurt", "trigger_multiple", "trigger_once", "trigger_push",
  "trigger_relay", "trigger_teleporter",
};

/**
 * @brief Aces's entities that the client game alone makes, its grass, its trees and a town's terraces, which
 * the server has no part in, and frees as it spawns them.
 */
static const char *clientClasses[] = {
  "misc_grass", "misc_terraces", "misc_vegetation", "func_windsock",
};

/**
 * @see g_aces.h
 */
bool G_InitEntity_Aces(GameEntity *ent) {

  for (size_t i = 0; i < lengthof(clientClasses); i++) {
    if (!Str_Compare(ent->classname, clientClasses[i])) {
      G_FreeEntity(ent);
      return true;
    }
  }

  for (size_t i = 0; i < lengthof(quetooClasses); i++) {
    if (!Str_Compare(ent->classname, quetooClasses[i])) {
      G_Warn("%s is Quetoo's, not Aces's, and is dropped\n", etos(ent));
      G_FreeEntity(ent);
      return true;
    }
  }

  if (G_IsAerodrome(ent)) {
    G_func_aerodrome(ent);
    return true;
  }

  // resolved to its aerodrome as the level is configured, by G_InitAerodromes
  if (!Str_Compare(ent->classname, "info_aircraft_spawn")) {
    return true;
  }

  // a spawn point of Quetoo's own belongs to no aerodrome
  if (!Str_Compare(ent->classname, "info_player_deathmatch") || !Str_CompareN(ent->classname, "info_player_team", 16)) {
    G_Warn("%s is not an aircraft's spawn point, and is dropped: use info_aircraft_spawn\n", etos(ent));
    G_FreeEntity(ent);
    return true;
  }

  for (size_t i = 0; i < lengthof(teamClasses); i++) {
    const size_t length = Str_Length(teamClasses[i].classname);

    if (!Str_CompareN(ent->classname, teamClasses[i].classname, length) && (!ent->classname[length] || G_ClassTeam(ent->classname))) {
      teamClasses[i].Spawn(ent, G_ClassTeam(ent->classname));
      return true;
    }
  }

  if (!Str_Compare(ent->classname, "info_landmark")) {
    G_info_landmark(ent);
    return true;
  }

  // a corner of a route, read into the table and freed
  if (!Str_Compare(ent->classname, "path_corner")) {
    G_path_corner(ent);
    return true;
  }

  if (!Str_Compare(ent->classname, "func_cap")) {
    G_func_cap(ent);
    return true;
  }

  if (!Str_Compare(ent->classname, "func_objective")) {
    G_func_objective(ent);
    return true;
  }

  if (!Str_Compare(ent->classname, "info_waypoint")) {
    G_info_waypoint(ent);
    return true;
  }

  if (!Str_Compare(ent->classname, "info_flight")) {
    G_info_flight(ent);
    return true;
  }

  if (!Str_Compare(ent->classname, "func_hangar")) {
    G_func_hangar(ent);
    return true;
  }

  return gamePrevious.InitEntity(ent);
}
