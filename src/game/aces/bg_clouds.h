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

#pragma once

#include "bg_weather.h"
#include "bg_flight.h"

/**
 * @file
 * @brief Aces's clouds: banks of cumulus that the server decides for a level, and that the game and
 * every client build alike, as a deterministic function of a handful of numbers in `CS_CLOUDS` and of
 * the world's bounds.
 * @details The world is aces's: a unit is a metre, +x is east, +y is north and +z is up.
 */

/**
 * @brief The cloud banks, which the server publishes in `CS_CLOUDS`: cumulus, whose flat bases are at
 * one altitude and whose tops reach no higher than another, over a share of the level. The field of
 * clouds follows from them, the same on the server and every client.
 */
typedef struct {

  /**
   * @brief The share of the level's ground that the clouds cover, from 0, none, to 1, all of it.
   */
  float cover;

  /**
   * @brief The altitudes, in metres, of the clouds' bases, and of the highest of their tops.
   */
  float base, top;

  /**
   * @brief The seed of the field, from which every cloud's place and shape follows.
   */
  int32_t seed;
} WeatherClouds;

/**
 * @brief The format of `CS_CLOUDS`: the cover, the base, the top and the seed.
 */
#define WEATHER_CLOUDS_FORMAT "%g %g %g %d"

/**
 * @brief The altitudes, in metres, of the clouds' bases and tops, unless the level says otherwise.
 */
#define WEATHER_CLOUD_BASE 1500.f
#define WEATHER_CLOUD_TOP 2400.f

/**
 * @brief The most clouds and puffs in a field.
 */
#define WEATHER_MAX_CLOUDS 512
#define WEATHER_MAX_PUFFS 8192

/**
 * @brief The distance, in metres, through the cores of the clouds' puffs beyond which nothing is
 * seen: within a cumulus, one sees some tens of metres clearly, and a hundred dimly, as the client
 * draws it, its fog hiding nine tenths at this depth; and from without, a line this deep in a puff's
 * core passes near its heart, where its sprite is all but opaque.
 */
#define WEATHER_CLOUD_OPAQUE 120.f

/**
 * @brief The distance, in metres, from an edge of the field that the wind carries a cloud across,
 * over which the cloud fades out as it nears the edge: it is gone when the field wraps it about to
 * the other, where it fades in again.
 */
#define WEATHER_CLOUD_WRAP_MARGIN 1200.f

/**
 * @brief A cloud: a cluster of puffs, each a sphere of vapor, about its centre, its base flat on the
 * field's base, and the bounds of them all, where the field was built.
 */
typedef struct {
  Vec3 center;
  float radius;
  float height;
  Box3 bounds;
  int32_t firstPuff;
  int32_t numPuffs;

  /**
   * @brief The offset, in metres, by which the wind has carried the cloud and its puffs from where
   * the field was built, wrapped about the field's bounds, and its opacity, from 0 to 1, which fades
   * near the edges that the wind carries it across: `Weather_DriftCloudField` sets them.
   */
  Vec3 drift;
  float opacity;
} WeatherCloud;

/**
 * @brief A field of clouds: each cloud, and the puffs of each, as spheres, their centres and radii,
 * and the time, in milliseconds of the level, at which the wind has carried them where they are.
 */
typedef struct {
  WeatherClouds clouds;
  Box3 bounds;
  WeatherCloud cloud[WEATHER_MAX_CLOUDS];
  int32_t numClouds;
  Vec4 puffs[WEATHER_MAX_PUFFS];
  int32_t numPuffs;
  uint32_t time;
} WeatherCloudField;

/**
 * @return The clouds that `CS_CLOUDS` holds, none where it holds nothing.
 */
WeatherClouds Weather_ParseClouds(const char *string);

/**
 * @brief Builds the field of the clouds over the bounds, the world's: a deterministic function of the
 * clouds and the bounds, from its own generator, with no random state, so that the server and every
 * client build the same field.
 */
void Weather_BuildCloudField(const WeatherClouds *clouds, const Box3 bounds, WeatherCloudField *field);

/**
 * @brief Carries the field's clouds on the wind to where they are at the time, in milliseconds of the
 * level: each from where the field was built, on the mean wind at its height for that long, without
 * its gusts or its eddies, which would only jitter it, wrapped about the field's horizontal bounds,
 * and faded near the edges that the wind carries it across, so that a cloud blown off one edge comes
 * in again at the other unseen. Its puffs move with it.
 * @details A deterministic function of the field, the wind and the time: the game carries its field
 * to the level's time, and the client game to the client's, which is the time of the server's frames,
 * so that a player and the bots see every cloud in the same place, in a demo, and at any time scale.
 */
void Weather_DriftCloudField(WeatherCloudField *field, const PMoveWind *wind, uint32_t time);

/**
 * @return The distance, in metres, that the segment runs through the cores of the field's puffs,
 * where the wind has carried them, each as opaque as its cloud.
 */
float Weather_CloudDepth(const WeatherCloudField *field, const Vec3 a, const Vec3 b);

/**
 * @return True if the clouds hide one end of the segment from the other: if it runs through more
 * than `WEATHER_CLOUD_OPAQUE` of them.
 */
bool Weather_CloudsHide(const WeatherCloudField *field, const Vec3 a, const Vec3 b);

/**
 * @return The density of the clouds at the point, from 0, clear air, to 1, deep within a puff, whose
 * vapor thins out to `reach` times its radius: 1 for the puff itself, and more for the haze about it;
 * where the wind has carried them, each as opaque as its cloud.
 */
float Weather_CloudDensity(const WeatherCloudField *field, const Vec3 point, float reach);
