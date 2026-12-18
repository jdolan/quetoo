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
 * @brief The level: its score limit, the realism settings that it and the server allow, the wind that
 * the game and the clients fly through, the precipitation and the clouds they see through, the time
 * of day that places the sun, the entity classes of aces's own, and the end of each frame.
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
    .help = "Whether the pilots may view the chart of the level, in flight and behind the spawn menu, which without it shows only where they may spawn. \"default\" defers to the level, else 1.",
  },
};

#define NUM_REALISM_SETTINGS (sizeof(realismSettings) / sizeof(realismSettings[0]))

/**
 * @brief A setting of the level's weather: its wind, its precipitation or its clouds. The level
 * requests a value from its map list entry, else its worldspawn, else the built-in, and keeps it as
 * `requested`, so that the cvar can be resolved again as it changes; see `G_PublishWind`,
 * `G_PublishPrecipitation` and `G_PublishClouds`.
 */
typedef struct {
  const char *name;
  const char *key;
  const char *help;
  float builtin;
  Cvar *cvar;
  float requested;
  float value;
} GameWeatherSetting;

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

enum { PRECIPITATION_RAIN, PRECIPITATION_SNOW, NUM_PRECIPITATION_SETTINGS };

static GameWeatherSetting precipitationSettings[NUM_PRECIPITATION_SETTINGS] = {
  [PRECIPITATION_RAIN] = {
    .name = "g_rain", .key = "rain",
    .help = "How hard it rains, from 0, not at all, to 1, a downpour. \"default\" defers to the level, else 0.",
  },
  [PRECIPITATION_SNOW] = {
    .name = "g_snow", .key = "snow",
    .help = "How hard it snows, from 0, not at all, to 1, a blizzard. \"default\" defers to the level, else 0.",
  },
};

/**
 * @brief The precipitation in effect, which `CS_PRECIPITATION` publishes.
 */
static WeatherPrecipitation precipitation;

enum { CLOUDS_COVER, CLOUDS_BASE, CLOUDS_TOP, CLOUDS_SEED, NUM_CLOUD_SETTINGS };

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
};

/**
 * @brief The clouds in effect, which `CS_CLOUDS` publishes, and their field, which the bots see
 * through, as the clients do.
 */
static WeatherClouds clouds;
static WeatherCloudField cloudField;

/**
 * @brief The time of day: `g_time`, the local solar time, as `"HH:MM"`; `g_season`, which chooses the
 * day of the year; and `g_timeRate`, the rate at which the day passes. Each defers to the level as
 * "default": to its map list entry's `time`, `season` and `time_rate`, else to its worldspawn's,
 * which a scenario sets as it is overlaid on it, else to noon, in summer, passing as the real day does.
 */
static Cvar *g_time;
static Cvar *g_season;
static Cvar *g_timeRate;

/**
 * @brief The time of day that the level requested, against which the cvars are resolved again
 * as they change, and the time of day in effect, which `CS_SUN` publishes.
 */
static WeatherSun requestedSun, sun;

/**
 * @see g_aces.h
 */
void G_InitLevelSettings(void) {

  g_scoreLimit = gi.AddCvar("g_scoreLimit", "default", CVAR_SERVER_INFO, "The score limit per level: \"default\" defers to the built-in limit, else 100.");
  g_scoreLimit->modified = false;

  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    GameRealismSetting *setting = &realismSettings[i];

    setting->cvar = gi.AddCvar(setting->name, "default", CVAR_SERVER_INFO, setting->help);
    setting->cvar->modified = false;
  }

  for (size_t i = 0; i < NUM_WIND_SETTINGS; i++) {
    GameWeatherSetting *setting = &windSettings[i];

    setting->cvar = gi.AddCvar(setting->name, "default", CVAR_SERVER_INFO, setting->help);
    setting->cvar->modified = false;
  }

  for (size_t i = 0; i < NUM_PRECIPITATION_SETTINGS; i++) {
    GameWeatherSetting *setting = &precipitationSettings[i];

    setting->cvar = gi.AddCvar(setting->name, "default", CVAR_SERVER_INFO, setting->help);
    setting->cvar->modified = false;
  }

  for (size_t i = 0; i < NUM_CLOUD_SETTINGS; i++) {
    GameWeatherSetting *setting = &cloudSettings[i];

    setting->cvar = gi.AddCvar(setting->name, "default", CVAR_SERVER_INFO, setting->help);
    setting->cvar->modified = false;
  }

  g_time = gi.AddCvar("g_time", "default", CVAR_SERVER_INFO, "The time of day, the local solar time as HH:MM, at which the sun is due south at 12:00. \"default\" defers to the level, else 12:00. A time before dawn is dawn, and one after dusk is dusk.");
  g_time->modified = false;

  g_season = gi.AddCvar("g_season", "default", CVAR_SERVER_INFO, "The season, which sets the sun's path, and from the next level the ground, the trees, the roofs and the grass: spring, summer, autumn or winter. \"default\" defers to the level, else summer.");
  g_season->modified = false;

  g_timeRate = gi.AddCvar("g_timeRate", "default", CVAR_SERVER_INFO, "The rate at which the day passes, as a multiple of the real day's: 0 holds the time of day, and past dusk the next day dawns. \"default\" defers to the level, else 1.");
  g_timeRate->modified = false;
}

/**
 * @return The time of day, in hours: `g_time`'s, unless it is "default", else the level's.
 */
static float G_ResolveTime(const char **source) {

  if (*g_time->string && Str_Compare(g_time->string, "default")) {
    float hours;
    if (Weather_ParseTime(g_time->string, &hours)) {
      *source = g_time->name;
      return hours;
    }

    G_Warn("g_time \"%s\" is neither \"default\" nor a time of day, HH:MM\n", g_time->string);
  }

  return requestedSun.time;
}

/**
 * @return The day of the year of the season: `g_season`'s, unless it is "default", else the
 * level's.
 */
static int32_t G_ResolveSeason(const char **source) {

  if (*g_season->string && Str_Compare(g_season->string, "default")) {
    int32_t day;
    if (Weather_ParseSeason(g_season->string, &day)) {
      *source = g_season->name;
      return day;
    }

    G_Warn("g_season \"%s\" is neither \"default\" nor spring, summer, autumn or winter\n", g_season->string);
  }

  return requestedSun.day;
}

/**
 * @return The time of day as `HH:MM`, in a static buffer.
 */
static const char *G_TimeString(float hours) {

  const int32_t minutes = (int32_t) lroundf(hours * 60.f);

  return va("%02d:%02d", (minutes / 60) % 24, minutes % 60);
}

/**
 * @brief Sends the time of day to the clients, from which they place the sun for as long as it holds.
 */
static void G_PublishSun(void) {
  gi.SetConfigString(CS_SUN, va(WEATHER_SUN_FORMAT, sun.time, sun.rate, sun.day, sun.latitude, sun.epoch));
}

/**
 * @return The level's value of the key, as a string: its map list entry's, else its worldspawn's,
 * which is its scenario's where that sets one, or `NULL` for neither, and where it came from.
 */
static const char *G_LevelString(const char *key, const char **source) {

  const Entity *entry = G_MapListEntryValue(key);
  if (entry && entry->nullableString && *entry->nullableString) {
    *source = "map list";
    return entry->nullableString;
  }

  const char *value = gi.EntityValue(gi.Worldspawn(), key)->nullableString;
  if (value && *value) {
    *source = "worldspawn";
    return value;
  }

  return NULL;
}

/**
 * @brief Resolves the time of day that the level requests: its map list entry's, else its
 * worldspawn's, `time`, `season`, `time_rate` and `latitude`, else noon, in summer, at the Somme,
 * passing as the real day does; and then the cvars over it. Its time is the time now, as the level is
 * configured.
 */
static void G_ConfigureSun(const GameEntity *worldspawn) {

  requestedSun = WEATHER_SUN_DEFAULT;

  const char *timeSource = "built-in", *seasonSource = "built-in";
  const char *source;

  const char *time = G_LevelString("time", &source);
  if (time) {
    if (Weather_ParseTime(time, &requestedSun.time)) {
      timeSource = source;
    } else {
      G_Warn("The %s's time \"%s\" is not a time of day, HH:MM\n", source, time);
    }
  }

  const char *season = G_LevelString("season", &source);
  if (season) {
    if (Weather_ParseSeason(season, &requestedSun.day)) {
      seasonSource = source;
    } else {
      G_Warn("The %s's season \"%s\" is not spring, summer, autumn or winter\n", source, season);
    }
  }

  const char *latitude = G_LevelString("latitude", &source);
  if (latitude) {
    requestedSun.latitude = Clampf(strtof(latitude, NULL), -80.f, 80.f);
  }

  sun = requestedSun;
  sun.time = G_ResolveTime(&timeSource);
  sun.day = G_ResolveSeason(&seasonSource);
  sun.rate = G_LevelOption(worldspawn, g_timeRate, "time_rate", 1.f, &requestedSun.rate);
  sun.epoch = gameLevel.time;

  gi.Print("  time: ^2%s^7 (%s)\n", G_TimeString(Weather_TimeOfDay(&sun, gameLevel.time)), timeSource);
  gi.Print("  season: ^2%s^7 (%s)\n", Weather_SeasonName(sun.day), seasonSource);

  G_PublishSun();
}

/**
 * @brief Resolves the time of day again as its cvars change, from the time it is now: a new time of
 * day takes effect at once, and a new season or rate from now on.
 */
static void G_CheckSun(void) {

  if (!g_time->modified && !g_season->modified && !g_timeRate->modified) {
    return;
  }

  const char *source = NULL;

  sun.time = g_time->modified ? G_ResolveTime(&source) : Weather_TimeOfDay(&sun, gameLevel.time);
  sun.day = G_ResolveSeason(&source);
  sun.rate = G_LevelSetting(g_timeRate, requestedSun.rate, NULL);
  sun.epoch = gameLevel.time;

  g_time->modified = g_season->modified = g_timeRate->modified = false;

  G_PublishSun();

  gi.BroadcastPrint(PRINT_HIGH, "The time is now %s, in %s, the day passing at %g times its real pace\n",
                    G_TimeString(Weather_TimeOfDay(&sun, gameLevel.time)), Weather_SeasonName(sun.day), sun.rate);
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
 * @brief Sets the precipitation that the bots see through, and sends it to the clients, which draw it
 * and see through it alike.
 */
static void G_PublishPrecipitation(void) {

  precipitation = (WeatherPrecipitation) {
    .rain = Clampf01(precipitationSettings[PRECIPITATION_RAIN].value),
    .snow = Clampf01(precipitationSettings[PRECIPITATION_SNOW].value),
  };

  gi.SetConfigString(CS_PRECIPITATION, va(WEATHER_PRECIPITATION_FORMAT, precipitation.rain, precipitation.snow));
}

/**
 * @brief Builds the clouds' field over the world, which the bots see through, and sends the clouds
 * to the clients, which build the same.
 */
static void G_PublishClouds(void) {

  clouds = (WeatherClouds) {
    .cover = Clampf01(cloudSettings[CLOUDS_COVER].value),
    .base = cloudSettings[CLOUDS_BASE].value,
    .top = cloudSettings[CLOUDS_TOP].value,
    .seed = (int32_t) cloudSettings[CLOUDS_SEED].value,
  };

  Weather_BuildCloudField(&clouds, gi.Bsp()->models[0].bounds, &cloudField);

  gi.SetConfigString(CS_CLOUDS, va(WEATHER_CLOUDS_FORMAT, clouds.cover, clouds.base, clouds.top, clouds.seed));
}

/**
 * @see g_aces.h
 */
bool G_WeatherClear(const Vec3 eye, const Vec3 point) {

  // the rain and the snow fall from the clouds' bases, if there are clouds, and hide nothing above
  const bool aloft = cloudField.numClouds && eye.z > clouds.base && point.z > clouds.base;
  if (!aloft && Vec3_Distance(eye, point) > Weather_Visibility(&precipitation)) {
    return false;
  }

  return !Weather_CloudsHide(&cloudField, eye, point);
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

  G_ForEachClient(cl, {
    G_RunGunners(cl);

    // a pilot's time aloft, which the scoreboard shows: flying, and off the ground
    if (!cl->persistent.spectator && cl->ps.pmState.type == PM_NORMAL && !(cl->ps.pmState.flags & PMF_ON_GROUND)) {
      cl->persistent.flightTime += QUETOO_TICK_MILLIS;
    }
  });

  for (int32_t t = 0; t < MAX_TEAMS; t++) {
    const GameSpawnPoints *points = &gameTeamList[t].spawnPoints;

    for (size_t i = 0; i < points->count; i++) {
      GameEntity *spot = points->spots[i];

      if (spot->s.trail) {
        spot->s.trail = 0;
        spot->s.color = (Color32) { .rgba = 0 };
        spot->serverFlags = SVF_NO_CLIENT;

        gi.UnlinkEntity(spot);
      }
    }
  }
}

/**
 * @see g_aces.h
 */
Vec3 G_WindAt(const Vec3 point) {

  const PMoveWind *wind = Pm_GetWind();
  if (wind->speed <= 0.f && wind->gust <= 0.f && wind->turbulence <= 0.f) {
    return Vec3_Zero();
  }

  const CollisionTrace tr = gi.Trace(point, Vec3_Fmaf(point, -300.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);

  return Pm_WindAt(point, tr.startSolid ? 0.f : tr.fraction * 300.f);
}

/**
 * @see g_aces.h
 */
bool G_CheckCvars_Aces(void) {

  // an aircraft on the field or in the air is as open to fire as any other: there is no spawn
  // protection, which suits a Quetoo arena, where a player may be shot a moment after spawning
  if (g_spawnProtection->modified) {
    g_spawnProtection->modified = false;

    if (g_spawnProtection->value) {
      gi.SetCvarValue(g_spawnProtection->name, 0.f);
      gi.Print("Aces has no spawn protection: g_spawnProtection stays 0\n");
    }
  }

  if (g_scoreLimit->modified) {
    g_scoreLimit->modified = false;
    gameLevel.scoreLimit = G_LevelSetting(g_scoreLimit, G_SCORE_LIMIT, NULL);

    gi.BroadcastPrint(PRINT_HIGH, "Score limit has been changed to %d\n", gameLevel.scoreLimit);
  }

  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    GameRealismSetting *setting = &realismSettings[i];

    if (setting->cvar->modified) {
      setting->cvar->modified = false;

      const float value = G_LevelSetting(setting->cvar, setting->requested, NULL);
      setting->allowed = lroundf(Clampf(value, 0.f, 1.f)) != 0;

      gi.BroadcastPrint(PRINT_HIGH, "%s is now %s by the server\n", setting->title, setting->allowed ? "allowed" : "forbidden");
      G_PublishRealism();
    }
  }

  bool windChanged = false;
  for (size_t i = 0; i < NUM_WIND_SETTINGS; i++) {
    GameWeatherSetting *setting = &windSettings[i];

    if (setting->cvar->modified) {
      setting->cvar->modified = false;

      setting->value = G_LevelSetting(setting->cvar, setting->requested, NULL);
      windChanged = true;
    }
  }

  if (windChanged) {
    G_PublishWind();

    gi.BroadcastPrint(PRINT_HIGH, "The wind is now %g m/s toward an angle of %g, gusting %g, turbulence %g\n",
                      windSettings[WIND_SPEED].value, windSettings[WIND_ANGLE].value,
                      windSettings[WIND_GUST].value, windSettings[WIND_TURBULENCE].value);
  }

  bool precipitationChanged = false;
  for (size_t i = 0; i < NUM_PRECIPITATION_SETTINGS; i++) {
    GameWeatherSetting *setting = &precipitationSettings[i];

    if (setting->cvar->modified) {
      setting->cvar->modified = false;

      setting->value = G_LevelSetting(setting->cvar, setting->requested, NULL);
      precipitationChanged = true;
    }
  }

  if (precipitationChanged) {
    G_PublishPrecipitation();

    gi.BroadcastPrint(PRINT_HIGH, "It now rains at %g and snows at %g, seen through to %.0f m\n",
                      precipitation.rain, precipitation.snow, Weather_Visibility(&precipitation));
  }

  bool cloudsChanged = false;
  for (size_t i = 0; i < NUM_CLOUD_SETTINGS; i++) {
    GameWeatherSetting *setting = &cloudSettings[i];

    if (setting->cvar->modified) {
      setting->cvar->modified = false;

      setting->value = G_LevelSetting(setting->cvar, setting->requested, NULL);
      cloudsChanged = true;
    }
  }

  if (cloudsChanged) {
    G_PublishClouds();

    gi.BroadcastPrint(PRINT_HIGH, "The clouds now cover %.0f%%, from %.0f m to %.0f m\n",
                      clouds.cover * 100.f, clouds.base, clouds.top);
  }

  G_CheckSun();

  return gamePrevious.CheckCvars();
}

/**
 * @see g_aces.h
 */
bool G_CheckWinner_Aces(void) {

  if (!gameLevel.scoreLimit) {
    return false;
  }

  if (gameLevel.teams) {
    for (int32_t i = 0; i < gameLevel.numTeams; i++) {
      if (gameTeamList[i].frags >= gameLevel.scoreLimit) {
        gi.BroadcastPrint(PRINT_HIGH, "Score limit hit: the %s win\n", gameTeamList[i].name);
        return true;
      }
    }
  } else {
    G_ForEachClient(cl, {
      if (cl->persistent.score >= gameLevel.scoreLimit) {
        gi.BroadcastPrint(PRINT_HIGH, "Score limit hit: %s wins\n", cl->persistent.netName);
        return true;
      }
    });
  }

  return false;
}

/*QUAKED misc_windsock (.8 .7 .5) (-4 -4 0) (4 4 7)
 Aces: a windsock on a wooden pole 6 m tall, which shows the wind at an aerodrome: a sock of canvas on an iron hoop, which turns downwind and fills with the wind at its own place and height, gusts and all. In calm air it hangs limp; it fills a segment at a time as the wind rises, and stands straight out at 15 knots, 7.7 m/s. The client game draws it, from the map's entities, and the game has no use for it. Like a misc_model, it does not collide. Stand it at the field's edge, clear of the hangars and the take-off run, where it is seen from the field.

 -------- Keys --------
 origin : The foot of its pole, on the ground.
 angle : The way the sock points in calm air, as a calm leaves it (default 0).
*/
static void G_misc_windsock(GameEntity *ent) {
  G_FreeEntity(ent);
}

/**
 * @see g_aces.h
 */
void G_InitMedia_Aces(void) {

  memset(&gameMedia, 0, sizeof(gameMedia));

  // the items must still be indexed, as their pickups and precaches register their own media
  G_InitItems();

  gameMedia.sounds.chat = gi.SoundIndex("misc/chat");
  gameMedia.sounds.teleport = gi.SoundIndex("misc/teleport");
  gameMedia.sounds.waterIn = gi.SoundIndex("misc/water_in");
  gameMedia.sounds.waterOut = gi.SoundIndex("misc/water_out");
  gameMedia.sounds.roar = gi.SoundIndex("misc/ominous_bwah");
}

/**
 * @see g_aces.h
 */
void G_ConfigureLevel_Aces(void) {

  gamePrevious.ConfigureLevel();

  gameLevel.gravity = PM_GRAVITY;

  // there is no spawn protection; see G_CheckCvars_Aces
  if (g_spawnProtection->value) {
    gi.SetCvarValue(g_spawnProtection->name, 0.f);
  }

  const char *source = "built-in";
  gameLevel.scoreLimit = G_LevelSetting(g_scoreLimit, G_SCORE_LIMIT, &source);

  // no level key sets it: it is the built-in limit, or g_scoreLimit's
  gi.Print("  scoreLimit: ^2%d^7 (%s)\n", gameLevel.scoreLimit, source);

  // the world is entity zero, and the level's metadata is still loaded, as the level is configured
  for (size_t i = 0; i < NUM_REALISM_SETTINGS; i++) {
    GameRealismSetting *setting = &realismSettings[i];

    const float value = G_LevelOption(ge.entities[0], setting->cvar, setting->key, 1.f, &setting->requested);
    setting->allowed = lroundf(Clampf(value, 0.f, 1.f)) != 0;
  }

  G_PublishRealism();

  // the wind: calm unless the level, or the server, says otherwise
  for (size_t i = 0; i < NUM_WIND_SETTINGS; i++) {
    GameWeatherSetting *setting = &windSettings[i];

    setting->value = G_LevelOption(ge.entities[0], setting->cvar, setting->key, 0.f, &setting->requested);
  }

  G_PublishWind();

  // the precipitation: none unless the level, or the server, says otherwise
  for (size_t i = 0; i < NUM_PRECIPITATION_SETTINGS; i++) {
    GameWeatherSetting *setting = &precipitationSettings[i];

    setting->value = G_LevelOption(ge.entities[0], setting->cvar, setting->key, 0.f, &setting->requested);
  }

  G_PublishPrecipitation();

  // the clouds: none unless the level, or the server, says otherwise
  for (size_t i = 0; i < NUM_CLOUD_SETTINGS; i++) {
    GameWeatherSetting *setting = &cloudSettings[i];

    setting->value = G_LevelOption(ge.entities[0], setting->cvar, setting->key, setting->builtin, &setting->requested);
  }

  G_PublishClouds();

  G_ConfigureSun(ge.entities[0]);

  G_InitAerodromes();
}

/**
 * @see g_aces.h
 */
void G_LevelWillSpawn_Aces(void) {

  gamePrevious.LevelWillSpawn();

  G_LoadAircraft();

  memset(gameAerodromes, 0, sizeof(gameAerodromes));
  gameNumAerodromes = 0;
}

/**
 * @see g_aces.h
 */
bool G_InitEntity_Aces(GameEntity *ent) {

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

  if (!Str_CompareN(ent->classname, "misc_balloon", 12) && (!ent->classname[12] || G_ClassTeam(ent->classname))) {
    G_misc_balloon(ent, G_ClassTeam(ent->classname));
    return true;
  }

  if (!Str_Compare(ent->classname, "info_landmark")) {
    G_info_landmark(ent);
    return true;
  }

  if (!Str_Compare(ent->classname, "misc_windsock")) {
    G_misc_windsock(ent);
    return true;
  }

  return gamePrevious.InitEntity(ent);
}
