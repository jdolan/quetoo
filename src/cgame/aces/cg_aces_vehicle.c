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
 * wreck's, whose wheels turn as it rolls and raise dust, and the blast that destroys one.
 */

/**
 * @brief What the client game keeps of each type of vehicle that the level has, by the path of its model: the type, its skins,
 * which are those of the teams that used it, its variants' and a wreck's, at the index that the game gives an entity's
 * `VEHICLE_SKIN`, the hull that it is drawn with where its wheels are seen to turn, and its wheels, each an axle's, and the sound
 * that it makes as it runs, if it makes one. The civilian's skin, which is 0, is the model as it stands, and has none.
 */
typedef struct {
  char model[MAX_QPATH];
  const PMoveVehicle *type;
  bool has[VEHICLE_SKIN_WRECK + 1];
  CGameModelSkin skins[VEHICLE_SKIN_WRECK + 1];
  CGameModelSkin variants[PM_MAX_VEHICLE_VARIANTS];
  const RenderModel *hull;
  CGameParts parts;
  const RenderModel *partModels[CG_MAX_PARTS];
  SoundSample *sample;
} CGameVehicleType;

static CGameVehicleType vehicleTypes[PM_MAX_VEHICLE_TYPES];

static int32_t numVehicleTypes;

/**
 * @brief The entry of `vehicleTypes` of each model, plus one, by its index in the level's models, so that 0 is a model that
 * is not a vehicle's, which is what every model is before the level's vehicles are loaded: an entity is known for one by its
 * `model1` and no name is compared.
 */
static uint8_t vehicleModels[MAX_MODELS];

_Static_assert(PM_MAX_VEHICLE_TYPES < UINT8_MAX, "vehicleModels holds a type and one");

/**
 * @return The type of vehicle that the model is the model of, or `NULL` if it is not a vehicle's.
 * @param model The model's index, the entity's `model1`.
 */
static const CGameVehicleType *Cg_VehicleType(int32_t model) {

  if (model < 0 || model >= MAX_MODELS || !vehicleModels[model]) {
    return NULL;
  }

  return &vehicleTypes[vehicleModels[model] - 1];
}

/**
 * @see cg_aces.h
 */
int32_t Cg_VehicleKind(int32_t model) {

  const CGameVehicleType *type = Cg_VehicleType(model);

  return type ? (int32_t) type->type->kind : -1;
}

/**
 * @brief The vehicles heard this frame, loudest first, which Cg_AddVehicleSounds plays: a lorry's idle is a channel, and a
 * convoy would take them all.
 */
#define CG_VEHICLE_SOUNDS 8

typedef struct {
  const ClientEntity *ent;
  SoundSample *sample;
  Vec3 origin, velocity;
  float gain;
} CGameVehicleSound;

static CGameVehicleSound vehicleSounds[CG_VEHICLE_SOUNDS];

static int32_t numVehicleSounds;

static void Cg_ForgetVehicleDraws(void);

/**
 * @brief Reads the wheels of a type from its `vehicle.json`, and the hull that is drawn with them, and loads their models.
 */
static void Cg_LoadVehicleWheels(int32_t i, const char *name, const PMoveFiles *files) {

  PMoveReader reader = { 0 };
  Dictionary *root = Pm_ReadFile(&reader, files, va("models/vehicles/%s/vehicle.json", name));

  char hull[MAX_QPATH] = "";
  if (root) {
    Pm_ReadString(&reader, root, NULL, "hull", hull, sizeof(hull), false);
  }

  CGameVehicleType *type = &vehicleTypes[i];

  if (Cg_LoadPartModels(&reader, root, va("models/vehicles/%s", name), &type->parts, type->partModels) &&
      (!type->parts.numParts || *hull)) {

    type->hull = *hull ? cgi.LoadModel(va("models/vehicles/%s/%s", name, hull)) : NULL;
    if (*hull && !type->hull) {
      Cg_Warn("Failed to load the hull of %s\n", name);
    }
  } else {
    Cg_Warn("%s\n", *reader.error ? reader.error : va("models/vehicles/%s/vehicle.json: parts without a hull", name));
    type->hull = NULL;
  }

  release(root);

  // wheels that are drawn without their hull would be drawn twice, or the hull's holes unfilled
  if (!type->hull) {
    memset(&type->parts, 0, sizeof(type->parts));
    memset(type->partModels, 0, sizeof(type->partModels));
  }
}

/**
 * @see cg_aces.h
 */
void Cg_LoadVehicles(void) {

  static const char prefix[] = "models/vehicles/";
  static const char *names[] = { NULL, "team1", "team2", "wreck" };

  memset(vehicleTypes, 0, sizeof(vehicleTypes));
  memset(vehicleModels, 0, sizeof(vehicleModels));
  numVehicleTypes = 0;
  numVehicleSounds = 0;

  Cg_ForgetVehicleDraws();

  const PMoveFiles files = Cg_PMoveFiles();

  Pm_ClearVehicles();

  for (int32_t i = 0; i < MAX_MODELS; i++) {

    const char *path = cgi.ConfigString(CS_MODELS + i);
    if (!Str_HasPrefix(path, prefix)) {
      continue;
    }

    if (numVehicleTypes == PM_MAX_VEHICLE_TYPES) {
      Cg_Warn("More than %d types of vehicle: %s is not skinned\n", PM_MAX_VEHICLE_TYPES, path);
      continue;
    }

    // the model is `models/vehicles/<name>/<name>.obj`, and its skins are beside it
    const char *directory = path + sizeof(prefix) - 1;
    const size_t length = strcspn(directory, "/");

    char name[MAX_QPATH];
    Str_Copy(name, directory, length + 1 < sizeof(name) ? length + 1 : sizeof(name));

    const PMoveVehicle *type = Pm_LoadVehicle(name, &files);
    if (!type) {
      continue;
    }

    const int32_t t = numVehicleTypes;

    // a model's media name is its path without the extension, which is how the renderer names it
    StripExtension(path, vehicleTypes[t].model, sizeof(vehicleTypes[0].model));
    vehicleTypes[t].type = type;
    vehicleModels[i] = (uint8_t) (t + 1);

    // the skins of the teams that used it, and a wreck's, and no more
    for (int32_t j = 1; j < (int32_t) lengthof(names); j++) {
      if (!Pm_VehicleHasSkin(type, j)) {
        continue;
      }
      const char *skin = va("%s%s/%s.skin", prefix, name, names[j]);
      if (Cg_LoadModelSkin(skin, &vehicleTypes[t].skins[j])) {
        vehicleTypes[t].has[j] = true;
      } else {
        Cg_Warn("Failed to load the vehicle skin %s\n", skin);
      }
    }

    // and the other bodies that it comes in
    for (int32_t j = 0; j < type->variants; j++) {
      const char *skin = va("%s%s/variant%d.skin", prefix, name, j + 1);
      if (!Cg_LoadModelSkin(skin, &vehicleTypes[t].variants[j])) {
        Cg_Warn("Failed to load the vehicle skin %s\n", skin);
      }
    }

    Cg_LoadVehicleWheels(t, name, &files);

    if (*type->sound) {
      vehicleTypes[t].sample = cgi.LoadSample(type->sound, ASSET_CONTEXT_SOUNDS);
    }

    numVehicleTypes++;
  }
}

/**
 * @return The body that the vehicle of the entity wears, of those that its type comes in: 0 for its team's own, as it was
 * made, or from 1 a variant, by a hash of the entity's number, which every client draws alike, so that the cars of a train are
 * of a few colours and no pattern. A wreck is burnt black in all.
 */
static int32_t Cg_VehicleVariant(const CGameVehicleType *type, int32_t skin, int32_t number) {

  const int32_t count = type->type->variants;
  if (!count || skin == VEHICLE_SKIN_WRECK) {
    return 0;
  }

  return (int32_t) ((((uint32_t) number * 2654435761u) >> 16) % (uint32_t) (count + 1));
}

/**
 * @return The skin that a vehicle of the type wears, which the game tells an entity by its `VEHICLE_SKIN`: the Entente's, the
 * Central Powers' or a wreck's, or one of the other bodies that its type comes in, which the entity's number chooses, in place
 * of the Entente's, the Central Powers' or the civilian's; or `NULL` for the civilian's, which is the model as it stands.
 */
static const CGameModelSkin *Cg_VehicleSkin(const CGameVehicleType *type, int32_t skin, int32_t number) {

  const int32_t variant = Cg_VehicleVariant(type, skin, number);
  if (variant) {
    return &type->variants[variant - 1];
  }

  if (skin <= VEHICLE_SKIN_CIVILIAN || skin > VEHICLE_SKIN_WRECK || !type->has[skin]) {
    return NULL;
  }

  return &type->skins[skin];
}

/**
 * @brief What the client keeps of each entity that is a vehicle, by its number: how it is drawn between its states, the model
 * that it had and the frame it was last drawn in, which tell a new vehicle in the slot, or one that has come back into
 * the frame, from one that has gone on; and how it rolls: where it was drawn, how fast it was going, and the turn of each of its
 * wheels, in degrees, by part, and when it last raised dust, or laid its wake; and whether it has been seen to move, which is how
 * one that is running is known from one that is parked: a convoy that waits at a corner goes on running.
 */
typedef struct {
  PMoveVehicleSmooth smooth;
  int32_t model, frameNum;
  uint32_t time, dustTime, wakeTime;
  Vec3 origin;
  float speed;
  bool running;
  float degrees[CG_MAX_PARTS];
} CGameVehicleDraw;

static CGameVehicleDraw vehicleDraws[MAX_ENTITIES];

/**
 * @brief Forgets how each vehicle of the last level was drawn: the next level's entities take the same numbers, and the
 * times that its dust was due were of the last level's clock.
 */
static void Cg_ForgetVehicleDraws(void) {
  memset(vehicleDraws, 0, sizeof(vehicleDraws));
}

/**
 * @brief How many frames a vehicle may be missing from the client's before it is a new one: a quarter of a second at
 * the game's tick rate, which a dropped packet or two do not make.
 */
#define CG_VEHICLE_ABSENT 10

/**
 * @brief How long, in seconds, the speed that a vehicle's dust is made by takes to catch up with how fast it is drawn to move:
 * it is the distance that it moved in a frame, and a frame is not always as long as the one before.
 */
#define CG_VEHICLE_SPEED_TIME .25f

/**
 * @brief How fast, in metres a second, a vehicle is drawn to move for it to be running: a lorry that has been seen to drive has
 * its engine on, and keeps it on where it stops at a corner.
 */
#define CG_VEHICLE_RUN_SPEED .5f

/**
 * @see cg_aces.h
 */
void Cg_InterpolateVehicle(ClientEntity *ent) {

  const int32_t model = ent->current.model1;
  const int32_t number = ent->current.number;

  const CGameVehicleType *type = Cg_VehicleType(model);
  if (!type || number < 0 || number >= MAX_ENTITIES) {
    return;
  }

  const int32_t frameNum = cgi.client->frame.frameNum;

  CGameVehicleDraw *draw = &vehicleDraws[number];

  // a new entity in the slot, or the same come back into the frame, or a demo that has sought to another time
  const bool fresh = draw->model != model || frameNum < draw->frameNum || frameNum - draw->frameNum > CG_VEHICLE_ABSENT;

  draw->model = model;
  draw->frameNum = frameNum;

  if (fresh) {
    draw->running = false;
  }

  // a state is stamped with the server's time of the frame it came in, and drawn at the client's time, which runs
  // smoothly between the frames', so that the network's jitter is none of its glide
  Vec3 origin, angles;
  Pm_VehicleSmooth(&draw->smooth, ent->current.origin, ent->current.angles, cgi.client->frame.time, cgi.client->time, fresh,
                   &origin, &angles);

  // its wheels turn by the distance that it is drawn to have moved along its heading, so that they neither slip nor step at the
  // rate that its states come; a move of more than it drives in a frame is a jump, which is no roll
  const float seconds = cgi.client->worldMsec / 1000.f;
  const Vec3 moved = Vec3_Subtract(origin, draw->origin);

  if (fresh || Vec3_Length(moved) > PM_VEHICLE_SNAP) {
    draw->speed = 0.f;
    memset(draw->degrees, 0, sizeof(draw->degrees));
  } else if (seconds > 0.f && cgi.client->unclampedTime != draw->time) {

    Vec3 forward;
    Vec3_Vectors(angles, &forward, NULL, NULL);

    const float distance = Vec3_Dot(moved, forward);

    for (int32_t i = 0; i < type->parts.numParts; i++) {
      if (type->parts.parts[i].wheels) {
        draw->degrees[i] = fmodf(draw->degrees[i] + Cg_WheelDegrees(&type->parts.parts[i], distance), 360.f);
      }
    }

    draw->speed = Mixf(draw->speed, fabsf(distance) / seconds, 1.f - expf(-seconds / CG_VEHICLE_SPEED_TIME));

    draw->running |= draw->speed > CG_VEHICLE_RUN_SPEED;
  }

  draw->origin = origin;
  draw->time = cgi.client->unclampedTime;

  // what is drawn, and what is aimed at, culled by and followed, is there; the box that traces use is the game's, and
  // is moved with it, as the scene's culling reads it
  ent->absBounds = Box3_Translate(ent->absBounds, Vec3_Subtract(origin, ent->current.origin));
  ent->origin = origin;
  ent->angles = angles;
}

/**
 * @brief The dust that a vehicle on a road raises: puffs from beneath its rear wheels, which stay where they are left as it
 * drives on, so that they trail it, thickest at CG_VEHICLE_DUST_SPEED metres a second, and none below CG_VEHICLE_DUST_MIN of
 * that. They come every CG_VEHICLE_DUST_INTERVAL milliseconds near, and wider with distance as an aircraft's do, as far
 * as its exhaust is seen. Neither a vehicle that is stopped nor a wreck raises any, nor does one on a road that rain or snow
 * has wet.
 */
#define CG_VEHICLE_DUST_SPEED 8.f
#define CG_VEHICLE_DUST_MIN .1f
#define CG_VEHICLE_DUST_INTERVAL 90

/**
 * @brief The opacity of the dust at its thickest, less than an aircraft's, which is `CG_DUST_OPACITY`: a road
 * shows it more than turf does. Its color, blending and light are `CG_DUST_COLOR`'s.
 */
#define CG_VEHICLE_DUST_OPACITY .3f

/**
 * @brief Beyond this far, in metres, from the view, a wheel is a few pixels across: the vehicle is drawn whole, with its wheels
 * where they stand, as 40 vehicles of four to six wheels each would be some 200 more things to draw and to shadow.
 */
#define CG_VEHICLE_WHEELS_RANGE 150.f

/**
 * @brief Raises the dust of a vehicle's wheels, if it is due.
 */
static void Cg_VehicleDust(const ClientEntity *ent, const CGameVehicleType *type, const RenderEntity *e, float distance) {

  const CGameVehicleDraw *draw = &vehicleDraws[ent->current.number];

  const float thickness = Clampf01(draw->speed / CG_VEHICLE_DUST_SPEED);

  if (type->type->kind != PM_VEHICLE_ROAD || ent->current.VEHICLE_SKIN == VEHICLE_SKIN_WRECK ||
      thickness <= CG_VEHICLE_DUST_MIN || distance > CG_EXHAUST_RANGE * cgameUnitsPerMetre) {
    return;
  }

  if (Cg_GroundWet()) {
    return;
  }

  uint32_t *due = &vehicleDraws[ent->current.number].dustTime;
  if (!Cg_TrailDue(due, Cg_TrailInterval(CG_VEHICLE_DUST_INTERVAL, distance / cgameUnitsPerMetre))) {
    return;
  }

  Vec3 forward, right;
  Vec3_Vectors(e->angles, &forward, &right, NULL);

  // from beneath its rear axle, which is the ground, a wheel's width either way
  const Vec3 heading = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));
  Vec3 origin = Vec3_Fmaf(e->origin, -.5f * type->type->wheelbase, forward);
  origin = Vec3_Fmaf(origin, RandomRangef(-.5f, .5f) * type->type->track, right);
  origin = Vec3_Add(Vec3_Fmaf(origin, .3f, Vec3_Up()), Vec3_RandomRange(-.15f, .15f));

  // a puff that rises and spreads as it hangs, thicker the faster it was raised, and drifts on the wind
  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.puffCloud,
    .origin = origin,
    .velocity = Vec3_Add(Vec3_Scale(heading, -.15f * draw->speed), MakeVec3(RandomRangef(-.4f, .4f), RandomRangef(-.4f, .4f), RandomRangef(.3f, .6f) + .12f * draw->speed)),
    .friction = 1.f,
    .lifetime = CG_DUST_LIFETIME + (uint32_t) (Randomf() * 800.f + 400.f * thickness),
    .size = RandomRangef(1.2f, 1.9f) * (.6f + .4f * thickness),
    .sizeVelocity = 1.2f + 1.6f * thickness,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.3f, .3f),
    .color = CG_DUST_COLOR,
    .endColor = CG_DUST_COLOR,
    .lighting = 1.f,
    .opacity = CG_VEHICLE_DUST_OPACITY * (.4f + .6f * thickness),
    .flags = SPRITE_BLEND | SPRITE_SURFACE,
  });
}

/**
 * @brief The wake of a vessel under way, thickest at CG_VESSEL_WAKE_SPEED metres a second, and none below CG_VESSEL_WAKE_MIN of that:
 * a bow wave, which throws its spray out to each side and rings the stem with foam; the arms of the wake, foam laid on the
 * surface beside the stem that spreads out sideways as the vessel goes on, so that it is left in a V, at the angle that
 * a ship's always makes, 19.5 degrees to its track; and the turbulent water astern, which widens as it ages, and the white
 * water of the screws at its head. The foam lies on the surface, and so is not softened where it meets it, as a sprite is that
 * meets what it stands in. It is laid every CG_VESSEL_WAKE_INTERVAL milliseconds near, and wider with distance,
 * within CG_VESSEL_WAKE_RANGE metres: a pilot sees it from the air more than the ship, and sees where a vessel has been.
 */
#define CG_VESSEL_WAKE_SPEED 8.f
#define CG_VESSEL_WAKE_MIN .1f
#define CG_VESSEL_WAKE_INTERVAL 140
#define CG_VESSEL_WAKE_RANGE 1200.f
#define CG_VESSEL_WAKE_ANGLE .355f

/**
 * @brief How opaque the foam of a wake is where it is laid, from 0 to 1. All of it is blended, as the arms are: foam that is added
 * to the river grows brighter than the ship where it overlaps, and the bloom takes it for a glow, and does so more at dusk.
 */
#define CG_VESSEL_FOAM_OPACITY .22f

/**
 * @brief The same for the ring of foam at the stem, which is fainter, as the bow is the part of a vessel that the eye is on.
 */
#define CG_VESSEL_STEM_OPACITY .12f

/**
 * @brief How long the foam at the bow takes to come in from nothing, in milliseconds. A sprite is born at the stem, where nothing
 * hides it: at its full opacity it would appear there, whole, at every pulse, and the eye takes it for popping in. It comes in by
 * its opacity, over this, and so is seen to rise from the water.
 */
#define CG_VESSEL_FOAM_FADE_IN 500.f

/**
 * @brief Raises a sprite's opacity from nothing to the one it was added with over CG_VESSEL_FOAM_FADE_IN milliseconds, on a smooth
 * curve, and from then on leaves it to the sprite's own fade, as it was.
 */
static void Cg_VesselFoam_Think(CGameSprite *s, float life, float delta) {

  const float opacity = *(const float *) s->data;
  const float rise = Clampf01(life * s->lifetime / CG_VESSEL_FOAM_FADE_IN);

  // the sprite goes on to fade by its life, toward its end opacity, from what this has raised it to
  s->opacity = opacity * rise * rise * (3.f - 2.f * rise);

  if (rise >= 1.f) {
    s->opacity = opacity;
    s->Think = NULL;
  }
}

/**
 * @brief Brings a sprite of the wake in from nothing.
 * @param s The sprite just added, or NULL, if there was no room for it.
 */
static void Cg_VesselFoam(CGameSprite *s) {

  if (s) {
    float *opacity = cgi.Malloc(sizeof(float), MEM_TAG_CGAME);
    *opacity = s->opacity;

    s->data = opacity;
    s->Think = Cg_VesselFoam_Think;
  }
}

static void Cg_VesselWake(const ClientEntity *ent, const CGameVehicleType *type, const RenderEntity *e, float distance) {

  const CGameVehicleDraw *draw = &vehicleDraws[ent->current.number];

  const float thickness = Clampf01(draw->speed / CG_VESSEL_WAKE_SPEED);

  if (type->type->kind != PM_VEHICLE_WATER || ent->current.VEHICLE_SKIN == VEHICLE_SKIN_WRECK ||
      thickness <= CG_VESSEL_WAKE_MIN || distance > CG_VESSEL_WAKE_RANGE * cgameUnitsPerMetre) {
    return;
  }

  uint32_t *due = &vehicleDraws[ent->current.number].wakeTime;
  const uint32_t interval = Cg_TrailInterval(CG_VESSEL_WAKE_INTERVAL, distance / cgameUnitsPerMetre);
  if (!Cg_TrailDue(due, interval)) {
    return;
  }

  // where they come farther apart, the foam is as much larger, so that it runs together, and is not seen in patches
  const float spread = (float) interval / CG_VESSEL_WAKE_INTERVAL;

  Vec3 forward;
  Vec3_Vectors(e->angles, &forward, NULL, NULL);

  const Vec3 heading = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));
  const Vec3 side = MakeVec3(heading.y, -heading.x, 0.f);

  const float length = type->type->bounds.maxs.x - type->type->bounds.mins.x;
  const float beam = type->type->bounds.maxs.y - type->type->bounds.mins.y;
  const float speed = draw->speed;

  const Vec3 spray = CG_SPRAY_COLOR;
  const Vec3 surface = Vec3_Add(e->origin, MakeVec3(0.f, 0.f, .1f));
  const Vec3 stem = Vec3_Fmaf(surface, .46f * length, heading);
  const Vec3 arm = Vec3_Fmaf(surface, .34f * length, heading);
  const Vec3 stern = Vec3_Fmaf(surface, -.48f * length, heading);

  for (int32_t i = 0; i < 2; i++) {
    const float s = i ? 1.f : -1.f;

    // the bow wave: spray off the stem, out to the side and back, which falls again
    Cg_VesselFoam(Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.puffCloud,
      .origin = Vec3_Add(Vec3_Fmaf(stem, s * .3f * beam, side), MakeVec3(0.f, 0.f, .4f)),
      .velocity = Vec3_Fmaf(Vec3_Scale(heading, .5f * speed), s * (1.2f + .22f * speed) * RandomRangef(.6f, 1.f), side),
      .acceleration.z = -.5f * PM_GRAVITY,
      .friction = 1.f,
      .size = RandomRangef(.07f, .12f) * beam * (.5f + .5f * thickness),
      .sizeVelocity = .2f * beam / 9.f + .35f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.8f, .8f),
      .lifetime = RandomRangeu(700, 1100),
      .color = spray,
      .endColor = spray,
      .lighting = 1.f,
      .opacity = .15f + .2f * thickness,
      .flags = SPRITE_BLEND,
    }));

    // the arm of the wake: foam on the surface, which goes out to the side as the vessel goes on, at its angle, and begins a little aft
    // of the stem, under the hull's flare
    Cg_VesselFoam(Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.puffCloud,
      .origin = Vec3_Fmaf(arm, s * .4f * beam, side),
      .dir = Vec3_Up(),
      .velocity = Vec3_Scale(side, s * CG_VESSEL_WAKE_ANGLE * speed),
      .size = RandomRangef(.28f, .42f) * beam * spread,
      .sizeVelocity = .05f * speed,
      .rotation = RandomRadian(),
      .lifetime = RandomRangeu(9000, 13000),
      .color = spray,
      .endColor = spray,
      .lighting = 1.f,
      .opacity = .26f * thickness,
      .endOpacity = 0.f,
      .flags = SPRITE_BLEND | SPRITE_SURFACE,
    }));
  }

  // the stem's own foam, ringed, on every other
  if (RandomRangef(0.f, 1.f) < .5f) {
    Cg_VesselFoam(Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.waterRing,
      .origin = stem,
      .dir = Vec3_Up(),
      .size = .4f * beam * spread,
      .sizeVelocity = .18f * speed,
      .rotation = RandomRadian(),
      .lifetime = 1800,
      .color = spray,
      .endColor = spray,
      .lighting = 1.f,
      .opacity = CG_VESSEL_STEM_OPACITY * thickness,
      .flags = SPRITE_BLEND | SPRITE_SURFACE,
    }));
  }

  // the turbulent water astern, which widens as it ages
  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.waterCircle,
    .origin = Vec3_Fmaf(stern, RandomRangef(-.25f, .25f) * beam, side),
    .dir = Vec3_Up(),
    .velocity = Vec3_Scale(side, RandomRangef(-.03f, .03f) * speed),
    .size = RandomRangef(.7f, 1.1f) * beam * spread,
    .sizeVelocity = .1f * speed,
    .rotation = RandomRadian(),
    .lifetime = RandomRangeu(12000, 17000),
    .color = spray,
    .endColor = spray,
    .lighting = 1.f,
    .opacity = CG_VESSEL_FOAM_OPACITY * thickness,
    .flags = SPRITE_BLEND | SPRITE_SURFACE,
  });

  // the white water of the screws, at its head
  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.puffCloud,
    .origin = Vec3_Add(Vec3_Fmaf(stern, RandomRangef(-.2f, .2f) * beam, side), MakeVec3(0.f, 0.f, .3f)),
    .velocity = Vec3_Add(Vec3_Scale(heading, -.15f * speed), MakeVec3(RandomRangef(-.4f, .4f), RandomRangef(-.4f, .4f), RandomRangef(.6f, 1.4f))),
    .friction = 1.f,
    .size = RandomRangef(.2f, .32f) * beam * (.5f + .5f * thickness),
    .sizeVelocity = .6f,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.6f, .6f),
    .lifetime = RandomRangeu(900, 1500),
    .color = spray,
    .endColor = spray,
    .lighting = 1.f,
    .opacity = .2f + .3f * thickness,
    .flags = SPRITE_BLEND,
  });
}

/**
 * @brief The least gain that is worth a channel, from 0 to 1.
 */
#define CG_VEHICLE_SOUND_MIN .02f

/**
 * @brief Offers a vehicle's sound for this frame, if it is running and in earshot: only the loudest `CG_VEHICLE_SOUNDS` are
 * played. A wreck makes none, nor a vehicle that was never seen to move, nor one of a type that has no sound.
 */
static void Cg_VehicleSound(const ClientEntity *ent, const CGameVehicleType *type, const RenderEntity *e, float distance) {

  const CGameVehicleDraw *draw = &vehicleDraws[ent->current.number];

  if (!draw->running || ent->current.VEHICLE_SKIN == VEHICLE_SKIN_WRECK || !type->sample || !type->sample->buffer) {
    return;
  }

  const float gain = Pm_VehicleSoundGain(type->type, distance / cgameUnitsPerMetre);
  if (gain < CG_VEHICLE_SOUND_MIN) {
    return;
  }

  // the loudest of them are kept, in order, and the quietest of a full list is let go
  int32_t i = numVehicleSounds;
  if (i == CG_VEHICLE_SOUNDS) {
    if (gain <= vehicleSounds[--i].gain) {
      return;
    }
  } else {
    numVehicleSounds++;
  }

  for (; i > 0 && vehicleSounds[i - 1].gain < gain; i--) {
    vehicleSounds[i] = vehicleSounds[i - 1];
  }

  Vec3 forward;
  Vec3_Vectors(e->angles, &forward, NULL, NULL);

  // from above its box, so that nothing of its own, nor the ground that it stands on, stands between it and the listener
  vehicleSounds[i] = (CGameVehicleSound) {
    .ent = ent,
    .sample = type->sample,
    .origin = Vec3_Fmaf(e->origin, type->type->bounds.maxs.z + 1.f, Vec3_Up()),
    .velocity = Vec3_Scale(forward, draw->speed),
    .gain = gain,
  };
}

/**
 * @see cg_aces.h
 */
void Cg_AddVehicleSounds(void) {

  for (int32_t i = 0; i < numVehicleSounds; i++) {

    // it is the vehicle's own channel, by its entity, which an ambient sound that the user may cull is, and which starts
    // where it is in the loop, so that two of one sound beside each other are not in step
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = vehicleSounds[i].sample,
      .origin = vehicleSounds[i].origin,
      .velocity = vehicleSounds[i].velocity,
      .flags = S_PLAY_AMBIENT | S_PLAY_LOOP | S_PLAY_FRAME,
      .gain = vehicleSounds[i].gain,
      .data = (void *) vehicleSounds[i].ent,
    });
  }

  numVehicleSounds = 0;
}

/**
 * @brief The headlight of a vehicle that has an engine, which is lit after dark, as the sun sets: from when it is
 * `CG_HEADLIGHT_DUSK` dark to `CG_HEADLIGHT_NIGHT`, which `Cg_Darkness` measures. It is a point light, without shadows, that
 * stands `CG_HEADLIGHT_AHEAD` metres in front of the vehicle and `CG_HEADLIGHT_HEIGHT` above its origin, a `CG_HEADLIGHT_REACH`
 * metres' radius, and lights the road, the rails or the water before it. One that reaches
 * nothing within `r_lightingDistance` of the view is not added: past it the renderer lights vertices alone, and the ground's
 * are too far apart to show it but as a flicker.
 */
#define CG_HEADLIGHT_DUSK .1f
#define CG_HEADLIGHT_NIGHT .5f
#define CG_HEADLIGHT_AHEAD 3.f
#define CG_HEADLIGHT_HEIGHT 1.2f
#define CG_HEADLIGHT_REACH 24.f
#define CG_HEADLIGHT_INTENSITY 1.5f

static const Vec3 headlightColor = { { 1.f, .88f, .65f } };

/**
 * @brief Lights a vehicle's headlight, if it is dark.
 */
static void Cg_VehicleHeadlight(const ClientEntity *ent, const CGameVehicleType *type, const RenderEntity *e, float distance) {

  // a car of a train, and a horse wagon, have no engine, and no light
  if (!*type->type->sound || ent->current.VEHICLE_SKIN == VEHICLE_SKIN_WRECK) {
    return;
  }

  const float on = Smoothstepf(CG_HEADLIGHT_DUSK, CG_HEADLIGHT_NIGHT, Cg_Darkness());
  if (on <= 0.f) {
    return;
  }

  Vec3 forward, up;
  Vec3_Vectors(e->angles, &forward, NULL, &up);

  const float ahead = type->type->bounds.maxs.x + CG_HEADLIGHT_AHEAD;
  const float radius = CG_HEADLIGHT_REACH * cgameUnitsPerMetre;

  if (distance - ahead * cgameUnitsPerMetre - radius > cgi.GetCvarValue("r_lightingDistance") + LIGHTING_LOD_BLEND_DIST) {
    return;
  }

  const Vec3 origin = Vec3_Fmaf(Vec3_Fmaf(e->origin, ahead * cgameUnitsPerMetre, forward), CG_HEADLIGHT_HEIGHT * cgameUnitsPerMetre, up);

  // as an entity's `EF_LIGHT` is added, which would stand on the ground at its middle and not before it
  Cg_AddLight(&(const CGameLight) {
    .origin = origin,
    .radius = radius,
    .color = headlightColor,
    .intensity = CG_HEADLIGHT_INTENSITY * on,
    .source = (void *) ent,
    .flags = R_LIGHT_NO_SHADOW,
  });
}

/**
 * @see cg_aces.h
 */
bool Cg_AddVehicle(const ClientEntity *ent, RenderEntity *e) {

  const EntityState *s = &ent->current;

  const CGameVehicleType *type = Cg_VehicleType(s->model1);
  if (!type) {
    return false;
  }

  const CGameModelSkin *skin = Cg_VehicleSkin(type, s->VEHICLE_SKIN, s->number);

  // near, it is its hull and its wheels, which turn; afar, it is whole
  const float distance = Vec3_Distance(e->origin, cgi.view->origin);
  const bool wheels = type->hull && type->parts.numParts && distance < CG_VEHICLE_WHEELS_RANGE * cgameUnitsPerMetre;

  RenderEntity body = *e;
  if (wheels) {
    body.model = type->hull;
  }

  Cg_ApplyModelSkin(skin, &body);
  cgi.AddEntity(cgi.view, &body);

  if (wheels) {
    const float still[CG_NUM_DEFLECTIONS] = { 0 };

    for (int32_t i = 0; i < type->parts.numParts; i++) {
      if (!type->partModels[i]) {
        continue;
      }

      RenderEntity part = *e;
      part.model = type->partModels[i];
      Cg_ApplyModelSkin(skin, &part);
      Cg_PartPose(&type->parts, i, still, vehicleDraws[s->number].degrees, e->origin, e->angles, &part.origin, &part.angles);

      cgi.AddEntity(cgi.view, &part);
    }
  }

  Cg_VehicleDust(ent, type, e, distance);
  Cg_VesselWake(ent, type, e, distance);
  Cg_VehicleSound(ent, type, e, distance);
  Cg_VehicleHeadlight(ent, type, e, distance);

  return true;
}

/**
 * @see cg_aces.h
 */
void Cg_VehicleDestroyed(const Vec3 middle, float halfX, float halfY) {

  // a staff car of 4 by 2 m is 1, a lorry 1.2, and a barge of 38 by 5 m is 3
  const float k = Clampf(sqrtf(halfX * halfY) / 1.8f, 1.f, 3.f);

  Cg_BlastFlash(middle, 40.f * k, 900);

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
