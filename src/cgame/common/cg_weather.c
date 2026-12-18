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
    { .radius = 10.f, .cell = 1.5f, .width = .03f },
    { .radius = 30.f, .cell = 4.f, .width = .05f },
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
 * @brief The height, in metres, over which the overcast clears as the eye climbs above the height
 * that the precipitation falls from.
 */
#define CG_PRECIPITATION_ABOVE 150.f

static struct {
  /**
   * @brief The precipitation, `CS_PRECIPITATION`, and how overcast it makes the sky this frame.
   */
  WeatherPrecipitation precipitation;
  float overcast;

  /**
   * @brief The eye's velocity, smoothed, by which the drops stream past it, and where and when it was
   * last.
   */
  Vec3 eyeVelocity;
  Vec3 lastEye;
  uint32_t lastTime;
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

  Cg_ParsePrecipitation();

  module.overcast = 0.f;
  module.eyeVelocity = Vec3_Zero();
  module.lastTime = 0;
}

/**
 * @brief Thickens the fog to the visibility through the precipitation, which grays it, and veils the
 * sky with the overcast it falls from, which clears as the eye climbs above it.
 */
static void Cg_UpdatePrecipitation(void) {

  const WeatherPrecipitation *p = &module.precipitation;
  const float metre = cgameUnitsPerMetre;

  const float ceiling = Cg_PrecipitationCeiling();
  const float above = Clampf01((cgi.view->origin.z - ceiling) / (CG_PRECIPITATION_ABOVE * metre));

  module.overcast = Weather_Overcast(p) * (1.f - above);
  if (module.overcast <= 0.f) {
    return;
  }

  const float visibility = Weather_Visibility(p) * metre;

  // the map's fog, or the precipitation's, whichever is the thicker
  if (cgi.view->fogFar <= cgi.view->fogNear || visibility < cgi.view->fogFar) {
    cgi.view->fogNear = visibility * .02f;
    cgi.view->fogFar = visibility;
  }

  // each falls in its own gray, in the share it has of the whole
  const float total = Maxf(p->rain + p->snow + p->ash, .001f);
  Vec3 tint = Vec3_Scale(rainFog, p->rain / total);
  tint = Vec3_Fmaf(tint, p->snow / total, snowFog);
  tint = Vec3_Fmaf(tint, p->ash / total, ashFog);

  const Vec3 fog = Vec3_Scale(tint, Mixf(1.f, .75f, module.overcast));

  cgi.view->fogColor = Vec3_Mix(cgi.view->fogColor, Vec3_Multiply(cgi.view->fogColor, fog), module.overcast);
  cgi.view->fogHaze = Maxf(cgi.view->fogHaze, 30.f * module.overcast);

  cgi.view->skyFog = Maxf(cgi.view->skyFog, .85f * module.overcast);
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
 * @see cg_weather.h
 */
void Cg_UpdateWeather(void) {

  Cg_UpdatePrecipitation();

  Cg_UpdateEyeVelocity();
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
 * streak along its motion, which faces the eye, and which is a dot where it hardly moves. Too thin to
 * see far off, it is widened there to a pixel or so, and dimmed as much. A streak longer than the one
 * it draws as it falls past a still eye spreads its light over its length, and is dimmer.
 */
static void Cg_AddDrop(const Vec3 point, const Vec3 velocity, float width, float fall, const Vec3 color) {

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
      .media = (RenderMedia *) cgameMedia.sprites.particle,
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
  const Vec3 wind = Cg_WindAt(eye);
  const double seconds = cgi.client->time / 1000.0;
  const float ceiling = Cg_PrecipitationCeiling();

  // the grid falls with the drops, and drifts with the wind, so that each keeps to its cell
  const double offset[3] = { wind.x * seconds, wind.y * seconds, -speed * seconds };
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
        float phase = 0.f, t = 0.f;
        if (sway > 0.f) {
          phase = Cg_CellHash(x, y, z, seed + 4) * 2.f * (float) M_PI;
          t = (float) fmod(seconds, 1000.0) * 1.3f + phase;
          point.x += sway * sinf(t);
          point.y += sway * cosf(t * .8f);
          velocity.x += 1.3f * sway * cosf(t);
          velocity.y -= 1.04f * sway * sinf(t * .8f);
        }

        const float distance = Vec3_Length(point);
        if (distance > radius || distance < Maxf(.8f * metre, inner - 2.f * metre)) {
          continue;
        }

        // nothing falls from above the height that it falls from
        if (eye.z + point.z > ceiling) {
          continue;
        }

        // faded in at the edge of the radius, and out close to the eye, where it would be a blur, or
        // into the layer within, which it overlaps by a couple of metres
        const float edge = Clampf01((radius - distance) / (.3f * radius));
        const float approach = Clampf01((distance - .8f * metre) / (1.5f * metre)) * Clampf01((distance - inner + 2.f * metre) / (4.f * metre));
        const float fade = edge * approach;

        if (kind == &ash) {
          const float rotation = phase + t * (Cg_CellHash(x, y, z, seed + 5) - .5f) * 4.f;
          Cg_AddAsh(Vec3_Add(eye, point), width, rotation, Vec3_Mix(Vec3_One(), color, fade));
        } else {
          Cg_AddDrop(Vec3_Add(eye, point), Vec3_Subtract(velocity, module.eyeVelocity), width, speed, Vec3_Scale(color, fade));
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
 * @brief Plays the sound of a precipitation about the eye, as loud as it falls.
 */
static void Cg_AddPrecipitationSound(SoundSample *sample, float intensity) {

  if (intensity <= 0.f || !sample) {
    return;
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .flags = S_PLAY_AMBIENT | S_PLAY_LOOP | S_PLAY_FRAME,
    .gain = Clampf(intensity, .05f, 1.f),
    .entity = Cg_Self()
  });
}

/**
 * @see cg_weather.h
 */
void Cg_AddWeather(void) {

  if (!cg_addWeather->value) {
    return;
  }

  const WeatherPrecipitation *p = &module.precipitation;
  if (Weather_Intensity(p) <= 0.f) {
    return;
  }

  // lit as the fog is, which the daylight and the overcast tint
  const Vec3 light = cgi.view->fogColor;

  Cg_AddPrecipitation(&rain, p->rain, Vec3_Scale(light, .8f));
  Cg_AddPrecipitation(&snow, p->snow, Vec3_Scale(light, .9f));
  Cg_AddPrecipitation(&ash, p->ash, ashColor);

  Cg_AddPrecipitationSound(cgameMedia.sounds.rain, p->rain);
  Cg_AddPrecipitationSound(cgameMedia.sounds.snow, p->snow);
  Cg_AddPrecipitationSound(cgameMedia.sounds.ash, p->ash);
}
