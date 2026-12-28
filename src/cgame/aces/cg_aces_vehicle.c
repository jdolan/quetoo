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
 * @brief The vehicles, the cars of trains and the vessels: a model in the skin of its team, or a civilian's, or a
 * wreck's, and the blast that destroys one.
 */

/**
 * @brief The skins of each type of vehicle that the level has, by its model's path: the Entente's, the Central Powers'
 * and a wreck's, at the index that the game gives an entity's `VEHICLE_SKIN`. The civilian's, which is 0, is the model as it stands,
 * and has none.
 */
static struct {
  char model[MAX_QPATH];
  CGameModelSkin skins[VEHICLE_SKIN_WRECK + 1];
} vehicleSkins[PM_MAX_VEHICLE_TYPES];

static int32_t numVehicleSkins;

/**
 * @see cg_aces.h
 */
void Cg_LoadVehicles(void) {

  static const char prefix[] = "models/vehicles/";
  static const char *names[] = { NULL, "team1", "team2", "wreck" };

  memset(vehicleSkins, 0, sizeof(vehicleSkins));
  numVehicleSkins = 0;

  for (int32_t i = 0; i < MAX_MODELS; i++) {

    const char *path = cgi.ConfigString(CS_MODELS + i);
    if (!Str_HasPrefix(path, prefix)) {
      continue;
    }

    if (numVehicleSkins == PM_MAX_VEHICLE_TYPES) {
      Cg_Warn("More than %d types of vehicle: %s is not skinned\n", PM_MAX_VEHICLE_TYPES, path);
      continue;
    }

    // the model is `models/vehicles/<name>/<name>.obj`, and its skins are beside it
    const char *directory = path + sizeof(prefix) - 1;
    const size_t length = strcspn(directory, "/");

    // a model's media name is its path without the extension, which is how the renderer names it
    StripExtension(path, vehicleSkins[numVehicleSkins].model, sizeof(vehicleSkins[0].model));

    for (int32_t j = 1; j < (int32_t) lengthof(names); j++) {
      const char *skin = va("%s%.*s/%s.skin", prefix, (int32_t) length, directory, names[j]);
      if (!Cg_LoadModelSkin(skin, &vehicleSkins[numVehicleSkins].skins[j])) {
        Cg_Warn("Failed to load the vehicle skin %s\n", skin);
      }
    }

    numVehicleSkins++;
  }
}

/**
 * @see cg_aces.h
 */
const CGameModelSkin *Cg_VehicleSkin(const RenderModel *model, int32_t skin) {

  if (skin <= VEHICLE_SKIN_CIVILIAN || skin > VEHICLE_SKIN_WRECK) {
    return NULL;
  }

  for (int32_t i = 0; i < numVehicleSkins; i++) {
    if (!strcmp(vehicleSkins[i].model, model->media.name)) {
      return &vehicleSkins[i].skins[skin];
    }
  }

  return NULL;
}

/**
 * @brief What the client keeps of each entity that is a vehicle, by its number: how it is drawn between its states, the model
 * that it had and the frame it was last drawn in, which tell a new vehicle in the slot, or one that has come back into
 * the frame, from one that has gone on.
 */
static struct {
  PMoveVehicleSmooth smooth;
  int32_t model, frameNum;
} vehicleDraws[MAX_ENTITIES];

/**
 * @brief How many frames a vehicle may be missing from the client's before it is a new one: a quarter of a second at
 * the game's tick rate, which a dropped packet or two do not make.
 */
#define CG_VEHICLE_ABSENT 10

/**
 * @see cg_aces.h
 */
bool Cg_VehicleDraw(const ClientEntity *ent, const RenderModel *model, Vec3 *origin, Vec3 *angles) {

  bool vehicle = false;
  for (int32_t i = 0; i < numVehicleSkins && !vehicle; i++) {
    vehicle = !strcmp(vehicleSkins[i].model, model->media.name);
  }

  const int32_t number = ent->current.number;
  if (!vehicle || number < 0 || number >= MAX_ENTITIES) {
    return false;
  }

  const int32_t frameNum = cgi.client->frame.frameNum;

  typeof(*vehicleDraws) *draw = &vehicleDraws[number];

  // a new entity in the slot, or the same come back into the frame, or a demo that has sought to another time
  const bool fresh = draw->model != ent->current.model1 || frameNum < draw->frameNum ||
                     frameNum - draw->frameNum > CG_VEHICLE_ABSENT;

  draw->model = ent->current.model1;
  draw->frameNum = frameNum;

  // a state is stamped with the server's time of the frame it came in, and drawn at the client's time, which runs
  // smoothly between the frames', so that the network's jitter is none of its glide
  Pm_VehicleSmooth(&draw->smooth, ent->current.origin, ent->current.angles, cgi.client->frame.time, cgi.client->time, fresh,
                   origin, angles);

  return true;
}

/**
 * @see cg_aces.h
 */
void Cg_VehicleDestroyed(const Vec3 middle, float halfX, float halfY) {

  // a staff car of 4 by 2 m is 1, a lorry 1.2, and a barge of 38 by 5 m is 3
  const float k = Clampf(sqrtf(halfX * halfY) / 1.8f, 1.f, 3.f);

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = middle,
    .sample = cgameMedia.sounds.explosion,
  });

  Cg_AddLight(&(const CGameLight) {
    .origin = middle,
    .radius = 40.f * k,
    .color = MakeVec3(1.f, .6f, .3f),
    .intensity = 3.f,
    .decay = 900,
  });

  // fireballs, over the whole of it
  for (int32_t i = 0; i < 2 + (int32_t) (3.f * k); i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.explosion,
      .origin = Vec3_Add(middle, MakeVec3(RandomRangef(-.8f, .8f) * halfX, RandomRangef(-.8f, .8f) * halfY, RandomRangef(0.f, 1.5f))),
      .velocity = MakeVec3(0.f, 0.f, RandomRangef(2.f, 6.f)),
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, RandomRangef(16.f, 28.f)),
      .size = RandomRangef(3.f, 5.f) * k,
      .sizeVelocity = RandomRangef(2.f, 4.f),
      .rotation = RandomRadian(),
      .color = MakeVec3(.5f, .3f, .16f),
    });
  }

  // its metal, thrown up and out
  for (int32_t i = 0; i < 12 + (int32_t) (14.f * k); i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.spark,
      .origin = middle,
      .velocity = Vec3_Add(MakeVec3(RandomRangef(-1.f, 1.f) * 9.f, RandomRangef(-1.f, 1.f) * 9.f, RandomRangef(6.f, 16.f)),
                           Vec3_RandomRange(-2.f, 2.f)),
      .acceleration.z = -PM_GRAVITY,
      .lifetime = RandomRangeu(500, 1400),
      .size = RandomRangef(.2f, .45f),
      .color = MakeVec3(1.f, .7f, .35f),
    });
  }

  // the black smoke of what burns, which a wreck goes on making
  for (int32_t i = 0; i < 5 + (int32_t) (4.f * k); i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(middle, MakeVec3(RandomRangef(-.6f, .6f) * halfX, RandomRangef(-.6f, .6f) * halfY, RandomRangef(0.f, 1.f))),
      .velocity = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), RandomRangef(5.f, 12.f)),
      .friction = 1.f,
      .size = RandomRangef(3.f, 6.f) * k,
      .sizeVelocity = 2.f * k,
      .sizeAcceleration = -.1f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.2f, .2f),
      .lifetime = RandomRangeu(6000, 11000),
      .color = MakeVec3(.05f, .045f, .04f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }
}
