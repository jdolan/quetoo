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
#include "cg_aces_flare.h"
#include "cg_aces_turf.h"

/**
 * @file
 * @brief Drawing an aircraft and what it carries: its airframe, its crew, its control surfaces and its
 * wheels, its propellers, and the trails of its engines and the dust it raises, as it is seen; what a
 * crash scatters of it; and the flares and the bombs.
 */

/**
 * @brief Each aircraft's control surfaces' deflections as they are drawn, by entity, and the frame
 * they were last drawn in, so that a surface that was not drawn is not eased from where it was; and
 * the surfaces it had lost then, so that one it loses is seen to go.
 */
static struct {
  int32_t frameNum;
  float deflections[CG_NUM_DEFLECTIONS];
  int32_t lost;

  /**
   * @brief The structures that a crash has scattered from this entity, as `PMoveLostSurfaces`, with
   * CG_SCATTERED_PROPELLERS, and the spawn of the entity it scattered them from: a mask of another
   * spawn is of another entity that had its number.
   */
  int32_t scattered;
  uint8_t scatterSpawnId;
} surfaces[MAX_ENTITIES];

/**
 * @brief What a crash scatters of an aircraft besides its structures: its propellers and their hubs,
 * which are no bit of `PMoveLostSurfaces`, which the game sends. Its wheels stay on what is left of
 * it, on which the game lies its wreck.
 */
#define CG_SCATTERED_PROPELLERS (1 << 16)

/**
 * @brief How violent a crash, as `Cg_CrashScale` has it, tears off an aircraft's propellers.
 */
#define CG_SCATTER_PROPELLERS .5f

/**
 * @brief Wheels that leave the ground spin down over this many seconds, the time their speed takes to
 * fall to a third of what it was, and stop below CG_WHEEL_STOP metres per second of rolling speed.
 */
#define CG_WHEEL_COAST 3.f
#define CG_WHEEL_STOP .1f

/**
 * @brief Each aircraft's wheels' turn, in degrees, by entity and by part, as it was last drawn, and where
 * the aircraft was and the frame it was drawn in, so that the wheels turn by the distance it has rolled
 * since, and one that was not drawn is not turned by the distance it has moved since it was. Their
 * speed, in metres per second of ground rolled, is what they coast on in the air.
 */
typedef struct {
  int32_t frameNum;
  Vec3 origin;
  float speed;
  float degrees[CG_MAX_PARTS];
} CGameWheelRoll;

static CGameWheelRoll wheelRolls[MAX_ENTITIES];

/**
 * @brief How each aircraft rides over the turf, by entity, and the time it last rode, in milliseconds
 * of the client's unclamped clock, so that it rides once a frame, however often it is placed, and one
 * that has been out of view starts afresh.
 */
static CGameRide rides[MAX_ENTITIES];
static uint32_t rideTimes[MAX_ENTITIES];

/**
 * @brief How long, in milliseconds, an aircraft may go unplaced and still ride on from where it was;
 * and how far, in metres, it may move in a frame, beyond which it has come into the world anew.
 */
#define CG_RIDE_STALE 250
#define CG_RIDE_LEAP 20.f

/**
 * @brief How far, in metres, below an aircraft's wheels the ground is sought, within which they meet
 * the turf, more fully the nearer it is: a bounce lifts them from it, and flying off leaves it.
 */
#define CG_RIDE_REACH .3f

/**
 * @brief The most a propeller turns in a frame, in degrees. Any faster, its blades step so far
 * between frames that they strobe, or seem to turn slowly backward, as on film. So it turns no
 * faster than this, and a trail of fainter blades behind them shows its speed instead.
 *
 * A rotary engine turns with its propeller, and its nine cylinders look alike every 40 degrees, so it
 * seems to run backward past 20 degrees between the frames that are seen. This stays under half of
 * that, for a display that shows only every other frame drawn.
 */
#define CG_PROPELLER_STEP 7.f

/**
 * @brief The time, in seconds, whose turn a propeller's trail and its blur show, as a camera's
 * exposure would. They show how fast it turns, so they MUST NOT follow the frame's own time: its
 * blades would turn solid as the frame rate rose, and whenever the world is paused.
 */
#define CG_PROPELLER_EXPOSURE (1.f / 60.f)

/**
 * @brief The arc, in degrees, that a propeller's trail of fainter blades covers at speed, how many
 * blades it has, and how near the eye, in meters, another's aircraft shows its own.
 */
#define CG_PROPELLER_TRAIL 30.f
#define CG_PROPELLER_GHOSTS 6
#define CG_PROPELLER_TRAIL_RANGE 40.f

/**
 * @brief How much of a propeller's opacity its blades lose at speed, where they blur, so that its
 * pilot sees through them as through a real propeller's.
 */
#define CG_PROPELLER_BLUR .75f

/**
 * @brief Below this many rpm a propeller's blades are seen, standing or turning over slowly, and
 * cast their shadow; above it they blur, and a blur casts none.
 */
#define CG_PROPELLER_SHADOW_RPM 100.f

/**
 * @brief Each aircraft's propellers' turn, in degrees, by entity.
 */
static float propellerAngles[MAX_ENTITIES];

/**
 * @brief The interval, in milliseconds, at which a smoking or burning engine leaves its trail.
 */
#define CG_ENGINE_TRAIL_INTERVAL 40

/**
 * @brief How far behind the pilot's eye, in metres, our own exhaust begins, seen from the cockpit: it
 * streams away behind us, rather than from the engine in front, through the windscreen.
 */
#define CG_EXHAUST_BEHIND 2.f

/**
 * @brief A trail that an aircraft lays along its path: where the aircraft was as it laid its last
 * puff, and when its next is due where it is, should it hardly move; and its gust, how thick it
 * runs here, as its engine's firing and the air about it vary.
 */
typedef struct {
  Vec3 origin;
  uint32_t time;
  float gust;
} CGameTrail;

/**
 * @brief How a trail's gust wanders along it: at each puff, it drifts CG_TRAIL_GUST_RETURN of the way
 * back toward 1 and is jostled by as much as CG_TRAIL_GUST_STEP either way, within CG_TRAIL_GUST_LEAST
 * and CG_TRAIL_GUST_MOST. So a trail comes in clumps a few metres long, with thin stretches between
 * them, and is as thick as it was on the whole.
 */
#define CG_TRAIL_GUST_RETURN .05f
#define CG_TRAIL_GUST_STEP .2f
#define CG_TRAIL_GUST_LEAST .15f
#define CG_TRAIL_GUST_MOST 1.8f

/**
 * @brief The trails, by entity, of an aircraft's exhaust, its steam and its soot; and the time at
 * which its misfire and its dust are next due.
 */
static CGameTrail exhaustTrails[MAX_ENTITIES], steamTrails[MAX_ENTITIES], sootTrails[MAX_ENTITIES];
static uint32_t misfireTimes[MAX_ENTITIES], dustTimes[MAX_ENTITIES], hullFireTimes[MAX_ENTITIES];

/**
 * @brief A flare's light, in metres, by day and by night, when it lights the dark about it farther and
 * brighter. It burns in the colour of its pilot, never their team's, for a team has no colour of its own in
 * aces; else this red, a Very light's.
 */
#define CG_FLARE_RADIUS 60.f
#define CG_FLARE_NIGHT_RADIUS 150.f
#define CG_FLARE_HUE 8.f

/**
 * @brief A 20 lb bomb's length, in metres. Every other is `Pm_BombScale` times as long.
 */
#define CG_BOMB_LENGTH .6f

/**
 * @brief The model a falling bomb is drawn with, and its scale.
 */
static const RenderModel *bombModel;
static float bombScale;

/**
 * @brief How far, in metres, from the centre line an engine is, to be on a wing and not the fuselage.
 */
#define CG_WING_ENGINE 1.f

/**
 * @return The place in the world of a point in an aircraft's own frame, whose x is forward, y to its left and z up.
 * @param origin Where the aircraft is, and `forward`, `right` and `up` the way that it faces.
 */
static Vec3 Cg_PointInFrame(const Vec3 origin, const Vec3 forward, const Vec3 right, const Vec3 up, const Vec3 point) {
  return Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(origin, point.x, forward), -point.y, right), point.z, up);
}

/**
 * @return True if the propeller is on an engine out on a wing that is `lost`, which goes with it.
 * @param lost The `PMoveLostSurfaces` of the aircraft, with what a crash has scattered.
 */
static bool Cg_PropellerLost(const PMovePropeller *propeller, int32_t lost) {
  return (propeller->hub.y > CG_WING_ENGINE && (lost & PM_LOST_WING_LEFT)) ||
         (propeller->hub.y < -CG_WING_ENGINE && (lost & PM_LOST_WING_RIGHT));
}

static struct {
  CGameAddEntityHook AddEntity;
  CGameInterpolateEntityHook InterpolateEntity;
} previous;

/**
 * @see cg_aces.h
 */
void Cg_ClearEntities(void) {

  // the trails' times are the last level's clock, which starts again at 0, and their origins its
  // aircraft's, from which this level's lay theirs afresh
  memset(exhaustTrails, 0, sizeof(exhaustTrails));
  memset(steamTrails, 0, sizeof(steamTrails));
  memset(sootTrails, 0, sizeof(sootTrails));
  memset(misfireTimes, 0, sizeof(misfireTimes));
  memset(dustTimes, 0, sizeof(dustTimes));
  memset(hullFireTimes, 0, sizeof(hullFireTimes));

  // and the rest are the last level's entities', whose numbers this level's take
  memset(surfaces, 0, sizeof(surfaces));
  memset(wheelRolls, 0, sizeof(wheelRolls));
  memset(rides, 0, sizeof(rides));
  memset(rideTimes, 0, sizeof(rideTimes));
  memset(propellerAngles, 0, sizeof(propellerAngles));
}

/**
 * @see cg_aces.h
 */
void Cg_LoadBomb(void) {

  bombModel = cgi.LoadModel("models/projectiles/bomb/tris.obj");
  if (bombModel) {
    const Vec3 size = Box3_Size(bombModel->bounds);
    bombScale = CG_BOMB_LENGTH / Maxf(Maxf(size.x, size.y), Maxf(size.z, 1.f));
  } else {
    Cg_Warn("Failed to load the bomb\n");
  }
}

/**
 * @see cg_aces.h
 */
bool Cg_TrailDue(uint32_t *time, uint32_t interval) {

  if (*time > cgi.client->unclampedTime) {
    return false;
  }

  *time = cgi.client->unclampedTime + interval;
  return true;
}

/**
 * @see cg_aces.h
 */
uint32_t Cg_TrailInterval(uint32_t interval, float distance) {
  return distance < CG_EXHAUST_NEAR ? interval : distance < CG_EXHAUST_FAR ? 2 * interval : 3 * interval;
}

/**
 * @brief Lays a trail along the path its aircraft flew since its last puff: a puff every `spacing`
 * metres, anywhere within each; or, where it has hardly moved, one where it is every `interval`
 * milliseconds. A path longer than CG_TRAIL_PUFFS of them was not flown but jumped, as a respawn's,
 * or as an aircraft's seen anew: the trail is laid afresh from where its aircraft is. A trail that is
 * not laid this frame is held where its aircraft is, so that it leaves a gap, and is not laid back
 * along the path flown meanwhile when it is laid again.
 * @param origin Where its aircraft is.
 * @param offsets The offsets of the puffs due, from `origin`, room for CG_TRAIL_PUFFS of them.
 * @return How many puffs are due.
 */
static int32_t Cg_LayTrail(CGameTrail *trail, bool laid, const Vec3 origin, float spacing, uint32_t interval, Vec3 *offsets) {

  if (!laid) {
    trail->origin = origin;
    return 0;
  }

  const uint32_t now = cgi.client->unclampedTime;
  const float distance = Vec3_Distance(trail->origin, origin);

  if (distance >= spacing && distance <= spacing * CG_TRAIL_PUFFS) {

    const Vec3 dir = Vec3_Scale(Vec3_Subtract(origin, trail->origin), 1.f / distance);
    const int32_t puffs = (int32_t) (distance / spacing);

    for (int32_t i = 0; i < puffs; i++) {
      offsets[i] = Vec3_Subtract(Vec3_Fmaf(trail->origin, (i + Randomf()) * spacing, dir), origin);
    }

    trail->origin = Vec3_Fmaf(trail->origin, puffs * spacing, dir);
    trail->time = now + interval;
    return puffs;
  }

  if (distance > spacing * CG_TRAIL_PUFFS || trail->time <= now) {
    trail->origin = origin;
    trail->time = now + interval;
    offsets[0] = Vec3_Zero();
    return 1;
  }

  return 0;
}

/**
 * @brief Moves a trail's gust on to its next puff.
 * @return The density of the puff, as against the trail's on the whole.
 */
static float Cg_TrailGust(CGameTrail *trail) {

  const float gust = trail->gust ?: 1.f;
  const float step = RandomRangef(-CG_TRAIL_GUST_STEP, CG_TRAIL_GUST_STEP);

  trail->gust = Clampf(gust + (1.f - gust) * CG_TRAIL_GUST_RETURN + step, CG_TRAIL_GUST_LEAST, CG_TRAIL_GUST_MOST);
  return trail->gust;
}

/**
 * @brief The most ports that an engine's exhaust leaves its cowling from.
 */
#define CG_EXHAUST_PORTS 2

/**
 * @brief The ports at which the exhaust of the engine in `box` leaves its cowling, as its engine's
 * file says, each from the middle of its box, along the aircraft's axes as it is drawn: the bottom of
 * the box, or its right side, or either side.
 * @return How many there are.
 */
static int32_t Cg_ExhaustPorts(const PMoveAircraft *a, const Box3 box, const Vec3 right, const Vec3 up, Vec3 *ports) {

  const Vec3 c = Box3_Center(box);

  PMoveExhaust exhaust = a->engine == PM_ENGINE_INLINE ? PM_EXHAUST_RIGHT : PM_EXHAUST_BOTTOM;
  if (a->powerplant) {
    exhaust = a->powerplant->exhaust;
  }

  // the aircraft's y is to its left, as its right axis is not
  switch (exhaust) {
    case PM_EXHAUST_BOTTOM:
      ports[0] = Vec3_Scale(up, box.mins.z - c.z);
      return 1;
    case PM_EXHAUST_RIGHT:
      ports[0] = Vec3_Scale(right, c.y - box.mins.y);
      return 1;
    case PM_EXHAUST_SIDES:
      ports[0] = Vec3_Scale(right, c.y - box.mins.y);
      ports[1] = Vec3_Scale(right, c.y - box.maxs.y);
      return 2;
  }

  return 0;
}

/**
 * @see cg_aces.h
 */
Vec3 Cg_AircraftPoint(const ClientEntity *ent, const Vec3 point) {

  Vec3 origin = ent->origin, angles = ent->angles;

  if (ent == cgi.client->entity && Cg_IsAloft()) {
    origin = Cg_OwnOrigin();
    angles = Cg_OwnAttitude();
  }

  return Pm_BodyPoint(origin, angles, point);
}

/**
 * @brief Finds the ground under an aircraft's main wheels, if they are within CG_DUST_REACH metres of it,
 * which is where it raises dust, and where its wheels turn as it rolls.
 * @param ground Receives the point on the ground, under the wheels, if there is one.
 * @return True if the wheels are within reach of ground that is level enough to roll on.
 */
static bool Cg_WheelsGround(const ClientEntity *ent, const PMoveAircraft *a, Vec3 *ground) {

  const Vec3 wheels = Cg_AircraftPoint(ent, a->wheels);
  const CollisionTrace tr = cgi.Trace(wheels, Vec3_Fmaf(wheels, -CG_DUST_REACH, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);

  if (tr.fraction < 1.f && tr.plane.normal.z > .7f) {
    *ground = tr.end;
    return true;
  }

  return false;
}

/**
 * @return How fully the aircraft's wheels meet the turf, where the movement has it: from 1 with them on
 * the ground to 0 at CG_RIDE_REACH above it, or clear of anything level enough to roll on.
 */
static float Cg_RideContact(const ClientEntity *ent, const PMoveAircraft *a, const Vec3 origin, const Vec3 angles) {

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  const Vec3 wheels = Vec3_Fmaf(Vec3_Fmaf(origin, a->wheels.x, forward), a->wheels.z, up);
  const CollisionTrace tr = cgi.Trace(wheels, Vec3_Fmaf(wheels, -CG_RIDE_REACH, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);

  if (tr.fraction == 1.f || tr.plane.normal.z <= .7f) {
    return 0.f;
  }

  return 1.f - tr.fraction;
}

/**
 * @see cg_aces.h
 */
void Cg_RideAircraft(const ClientEntity *ent, const PMoveAircraft *a, Vec3 *origin, Vec3 *angles) {

  if (!ent || ent->current.number < 0 || ent->current.number >= MAX_ENTITIES) {
    return;
  }

  const int32_t number = ent->current.number;

  CGameRide *ride = &rides[number];

  const uint32_t time = cgi.client->unclampedTime;
  if (time != rideTimes[number]) {

    if (time - rideTimes[number] > CG_RIDE_STALE || Vec3_Distance(ride->origin, *origin) > CG_RIDE_LEAP) {
      Cg_RideReset(ride, a, *origin, angles->y);
    } else {
      const Vec3 velocity = Cg_EntityVelocity(ent);
      const float contact = Cg_RideShare(a, velocity) > 0.f ? Cg_RideContact(ent, a, *origin, *angles) : 0.f;

      Cg_RideUpdate(ride, a, *origin, angles->y, velocity, contact, cgi.client->worldMsec / 1000.f);
    }

    rideTimes[number] = time;
  }

  origin->z += ride->height.position;
  angles->x += ride->pitch.position;
  angles->z += ride->roll.position;
}

/**
 * @return The velocity of a piece that a crash, at the velocity and as violent as `k`, throws from
 * `point`: it carries on with a share of the aircraft's momentum, the share of that into the ground
 * rebounding, and is flung out from where the aircraft struck, at `from`, and up.
 */
static Vec3 Cg_ScatterVelocity(const Vec3 velocity, const Vec3 from, const Vec3 point, float k) {

  Vec3 v = Vec3_Scale(velocity, RandomRangef(.35f, .75f));
  if (v.z < 0.f) {
    v.z *= -RandomRangef(.15f, .4f);
  }

  Vec3 away = Vec3_Subtract(point, from);
  away.z = 0.f;
  if (Vec3_Length(away) < .1f) {
    away = MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), 0.f);
  }
  away = Vec3_Normalize(away);

  v = Vec3_Fmaf(v, RandomRangef(4.f, 10.f) * k, away);
  v.z += RandomRangef(4.f, 11.f) * k;

  return Vec3_Add(v, Vec3_RandomRange(-2.f * k, 2.f * k));
}

/**
 * @return The tumble of a piece that a crash as violent as `k` throws: about any axis, in radians per
 * second about the world's axes.
 */
static Vec3 Cg_ScatterSpin(float k) {
  return Vec3_Scale(Vec3_RandomDir(), RandomRangef(3.f, 10.f) * Maxf(k, .5f));
}

/**
 * @return The index of the aircraft that the entity is, if it is one parked on a field, as a `func_aircraft` is, or -1:
 * it is no client, it names an aircraft of the roster, and its model is that aircraft's.
 */
static int32_t Cg_ParkedAircraft(const ClientEntity *ent) {

  const EntityState *s = &ent->current;
  const int32_t index = (int32_t) s->PARKED_AIRCRAFT - 1;

  if ((s->effects & EF_CLIENT) || index < 0 || index >= Pm_NumAircraft() || !s->model1) {
    return -1;
  }

  const RenderModel *model = cgi.client->models[s->model1];
  return model && Str_HasPrefix(model->media.name, "models/aircraft/") ? index : -1;
}

/**
 * @see cg_aces.h
 */
int32_t Cg_ScatterAircraft(const ClientEntity *ent, const Vec3 origin, const Vec3 angles, const Vec3 velocity, bool wet) {

  // a parked aircraft is the aircraft that it says, in its default livery; a pilot's is the one their client info does
  const int32_t parked = Cg_ParkedAircraft(ent);
  const int32_t index = parked >= 0 ? parked : Cg_AircraftIndex(ent);
  if (index < 0 || !Cg_LoadAircraftModel(index)) {
    return 0;
  }

  const PMoveAircraft *a = Pm_Aircraft(index);
  const CGameParts *parts = Cg_AircraftParts(index);
  const RenderModel *const *models = Cg_PartModels(index);
  const CGameModelSkin *livery = parked >= 0 ? NULL : Cg_AircraftLivery(ent);
  const int32_t number = ent->current.number;

  PMoveControls controls;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(ent->current.data, &controls, &rpm, &lost);

  // what was scattered from another that had its number is not this one's
  if (surfaces[number].scatterSpawnId != ent->current.spawnId) {
    surfaces[number].scattered = 0;
  }

  int32_t scattered = surfaces[number].scattered;

  RenderEntity aircraft = {
    .id = ent,
    .model = Cg_AircraftModel(index),
    .origin = origin,
    .angles = angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
    .effects = ent->current.effects & ~EF_SELF,
  };

  const float deflections[CG_NUM_DEFLECTIONS] = { 0.f };
  const float k = Cg_CrashScale(Vec3_Length(velocity));

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  // its wings and its tail, some of them alight with its fuel, unless it came down in water
  for (int32_t i = 0; i < parts->numParts; i++) {
    const CGamePart *part = &parts->parts[i];
    const int32_t bit = Cg_StructureBit(part->structure);

    if (!bit || (lost & bit) || (scattered & bit) || !models[i]) {
      continue;
    }

    const Vec3 center = Cg_PointInFrame(origin, forward, right, up, part->pivot);
    const uint32_t burn = !wet && Randomf() < .3f + .4f * Minf(k, 1.f) ? (uint32_t) (RandomRangef(4000.f, 12000.f) * Maxf(k, .5f)) : 0;

    Cg_SeparatePiece(parts, models, i, &aircraft, livery, deflections, NULL, Cg_ScatterVelocity(velocity, origin, center, k),
                     Cg_ScatterSpin(k), burn);

    scattered |= bit;
  }

  // its propellers, torn from their shafts, and flung on, still turning
  if (k > CG_SCATTER_PROPELLERS && !(scattered & CG_SCATTERED_PROPELLERS)) {
    for (int32_t i = 0; i < a->numPropellers; i++) {
      const PMovePropeller *propeller = &a->propellers[i];

      if (!Cg_PropellerModel(index, i)) {
        continue;
      }

      if (Cg_PropellerLost(propeller, lost)) {
        continue;
      }

      RenderEntity thrown[2];
      for (int32_t j = 0; j < 2; j++) {
        thrown[j] = aircraft;
        thrown[j].model = j ? Cg_PropellerHubModel(index, i) : Cg_PropellerModel(index, i);
        thrown[j].origin = Cg_PointInFrame(origin, forward, right, up, propeller->hub);
        Cg_ApplyModelSkin(livery, &thrown[j]);
      }

      const Vec3 spin = Vec3_Add(Vec3_Scale(forward, propeller->spin * RandomRangef(8.f, 14.f)), Vec3_RandomRange(-3.f, 3.f));
      Cg_ThrowParts(thrown, thrown[1].model ? 2 : 1, origin, Cg_ScatterVelocity(velocity, origin, thrown[0].origin, k), spin, 0);
    }

    scattered |= CG_SCATTERED_PROPELLERS;
  }

  surfaces[number].scattered = scattered;
  surfaces[number].scatterSpawnId = ent->current.spawnId;

  return scattered;
}

/**
 * @see cg_aces.h
 */
void Cg_ScatteredFrom(const ClientEntity *ent, int32_t scattered) {

  surfaces[ent->current.number].scattered = scattered;
  surfaces[ent->current.number].scatterSpawnId = ent->current.spawnId;
}

/**
 * @brief Adds a puff of a flare's smoke: fine and grey, as a Very light's is, each turned, sized and shaded
 * its own, and soon gone, so that the trail is a thread that neither glows nor repeats.
 */
static void Cg_AddFlareSmoke(const Vec3 origin) {

  const float shade = RandomRangef(.7f, .82f);

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(origin, Vec3_RandomRange(-.05f, .05f)),
    .velocity = Vec3_RandomRange(-.1f, .1f),
    .acceleration.z = .2f,
    .friction = .5f,
    .lifetime = 1000 + Randomf() * 600,
    .size = RandomRangef(.12f, .2f),
    .sizeVelocity = RandomRangef(.25f, .4f),
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.4f, .4f),
    .color = MakeVec3(shade, shade, shade),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });
}

/**
 * @see cg_aces.h
 */
void Cg_AddGlow(const Vec3 origin, float size, const Vec3 color) {

  cgi.AddSprite(cgi.view, &(const RenderSprite) {
    .media = (RenderMedia *) cgameMedia.sprites.particle,
    .origin = origin,
    .size = size,
    .color = color,
  });
}

/**
 * @brief Presents a signal flare: a light, burning and sputtering, that trails grey smoke, in its pilot's own
 * color, or red. Not their team's: a team has no color of its own in aces.
 */
static void Cg_AddFlare(ClientEntity *ent) {

  float hue = ent->current.client < MAX_CLIENTS ? cgameState.clients[ent->current.client].hue : -1.f;
  const Vec3 color = Cg_EffectColor(&hue, CG_FLARE_HUE);

  const float brightness = Cg_FlareBrightness(cgi.client->unclampedTime, ent->current.number);

  // its bounds, by which the renderer finds what it lights, and without which it lights nothing
  const float radius = Mixf(CG_FLARE_RADIUS, CG_FLARE_NIGHT_RADIUS, Cg_Darkness()) * (.7f + .3f * brightness);

  cgi.AddLight(cgi.view, &(const RenderLight) {
    .origin = ent->origin,
    .radius = radius,
    .color = color,
    .intensity = Mixf(1.5f, 3.f, Cg_Darkness()) * brightness,
    .bounds = Box3_FromCenterRadius(ent->origin, radius),
  });

  // its head, a corona of its color about a hot core, near white, wider at night: each pulses on two
  // waves, jitters, and sputters, and lives one frame, lest the frames before it, overlapping, average
  // its sputter away
  const float t = MILLIS_TO_SECONDS(cgi.client->unclampedTime % 600000u) * 2.f * (float) M_PI;
  const float phase = ent->current.number * 1.3f;
  const float pulse = 1.f + .12f * sinf(t * 9.f + phase) + .08f * sinf(t * 23.f + 2.f * phase);

  const float corona = Mixf(1.6f, 2.6f, Cg_Darkness()) * pulse * RandomRangef(.92f, 1.08f) * (.7f + .3f * brightness);

  Cg_AddGlow(ent->origin, corona, Vec3_Scale(color, .8f * brightness));
  Cg_AddGlow(ent->origin, corona * RandomRangef(.25f, .35f), Vec3_Scale(Vec3_Mix(color, Vec3_One(), .7f), brightness));

  // its smoke, a puff every so many centimetres of the path it burned since the last, anywhere within each
  Vec3 *trail = &ent->trailOrigins[TRAIL_PRIMARY];

  Vec3 puffs[CG_FLARE_TRAIL_PUFFS];
  const int32_t count = Cg_FlareTrail(trail, ent->origin, puffs);

  if (count) {

    for (int32_t i = 0; i < count; i++) {
      Cg_AddFlareSmoke(puffs[i]);
    }

    ent->timestamp = cgi.client->unclampedTime + CG_FLARE_TRAIL_INTERVAL;

  } else if (ent->timestamp <= cgi.client->unclampedTime) {

    Cg_AddFlareSmoke(ent->origin);

    *trail = ent->origin;
    ent->timestamp = cgi.client->unclampedTime + CG_FLARE_TRAIL_INTERVAL;
  }
}

/**
 * @brief Presents a falling bomb, nose down along its fall.
 */
static void Cg_AddBomb(ClientEntity *ent) {

  if (!bombModel) {
    return;
  }

  const Vec3 velocity = Vec3_Subtract(ent->current.origin, ent->prev.origin);

  // its entity's data is its type
  const float scale = Pm_BombScale(Pm_Bomb((int32_t) ent->current.data));

  cgi.AddEntity(cgi.view, &(const RenderEntity) {
    .id = ent,
    .model = bombModel,
    .origin = ent->origin,
    .angles = Vec3_Equal(velocity, Vec3_Zero()) ? ent->angles : Vec3_Euler(Vec3_Normalize(velocity)),
    .scale = bombScale * scale,
    .lerp = 1.f,
    .color = Vec4_One(),
  });

  // it whistles as it falls: a 20 lb bomb higher than a shell, as it is smaller, and a larger one
  // lower, half an octave for each doubling of its length, as a shell's calibre lowers its own
  Cg_AddWhistle(ent, .3f - .5f * log2f(scale));
}

/**
 * @return True if the part is shed by the lost surfaces: its control is lost, or that of a part it is
 * nested in, and it is not fixed, as a warping wing is.
 */
static bool Cg_PartShed(const CGameParts *parts, int32_t i, int32_t lost) {

  static const int32_t drivers[CG_NUM_DEFLECTIONS] = {
    [CG_DEFLECTION_ELEVATOR] = PM_LOST_ELEVATOR,
    [CG_DEFLECTION_AILERON] = PM_LOST_AILERONS,
    [CG_DEFLECTION_RUDDER] = PM_LOST_RUDDER,
  };

  for (; i >= 0; i = parts->parts[i].parent) {
    const CGamePart *part = &parts->parts[i];
    if (!part->fixed && !part->wheels && !part->structure && (lost & drivers[part->driver])) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Turns an aircraft's wheels by the distance it has rolled along its heading since it was last
 * drawn, over the ground divided by their radius, and so backward as it rolls backward. In the air
 * they coast, spinning down from the speed they left the ground at over CG_WHEEL_COAST seconds, as
 * their bearings and the wind slow them. The distance is of the aircraft as it is drawn: our own is
 * smooth with prediction, and another's with the lerp, as no tick of 25 ms is. A move faster than
 * CG_DUST_SPEED_MAX is a respawn, not a roll.
 * @return The turn, in degrees, of each part that is the aircraft's wheels, or `NULL` if it has none.
 */
static const float *Cg_RollWheels(const ClientEntity *ent, const PMoveAircraft *a, const CGameParts *parts, const RenderEntity *aircraft) {

  int32_t numWheels = 0;
  for (int32_t i = 0; i < parts->numParts; i++) {
    numWheels += parts->parts[i].wheels;
  }

  if (!numWheels) {
    return NULL;
  }

  const int32_t frameNum = cgi.client->frame.frameNum;
  const float seconds = cgi.client->worldMsec / 1000.f;

  CGameWheelRoll *roll = &wheelRolls[ent->current.number];

  const Vec3 moved = Vec3_Subtract(aircraft->origin, roll->origin);
  const bool fresh = frameNum - roll->frameNum > 2;

  roll->frameNum = frameNum;
  roll->origin = aircraft->origin;

  if (fresh || Vec3_Length(moved) > CG_DUST_SPEED_MAX * Maxf(seconds, QUETOO_TICK_SECONDS)) {
    roll->speed = 0.f;
    return roll->degrees;
  }

  if (seconds <= 0.f) {
    return roll->degrees;
  }

  Vec3 forward;
  Vec3_Vectors(aircraft->angles, &forward, NULL, NULL);

  float distance = Vec3_Dot(moved, forward);

  // standing still, they stand; on the ground, they roll as it rolls; in the air, they coast down
  Vec3 ground;
  if (distance == 0.f) {
    roll->speed = 0.f;
  } else if (Cg_WheelsGround(ent, a, &ground)) {
    roll->speed = distance / seconds;
  } else {
    roll->speed *= expf(-seconds / CG_WHEEL_COAST);
    if (fabsf(roll->speed) < CG_WHEEL_STOP) {
      roll->speed = 0.f;
    }
    distance = roll->speed * seconds;
  }

  if (distance != 0.f) {
    for (int32_t i = 0; i < parts->numParts; i++) {
      if (parts->parts[i].wheels) {
        roll->degrees[i] = fmodf(roll->degrees[i] + Cg_WheelDegrees(&parts->parts[i], distance), 360.f);
      }
    }
  }

  return roll->degrees;
}

/**
 * @brief Draws an aircraft's control surfaces, each as an entity of its own, turned about its hinge
 * by the deflection its pilot flies. Our own aircraft's are those we flew in our last predicted move,
 * which no network delay or loss has touched; another's are in its entity's data, which arrives
 * 25 ms apart, and are mixed by the frame's lerp. Either way a surface moves toward what is flown
 * and does not jump to it, as a pilot's stick does not. Its wheels are drawn the same way, turned by
 * the distance it rolls.
 * @param aircraft The aircraft's entity, as it is drawn, whose pose and effects the parts take.
 * @param livery The aircraft's livery, which each part wears as the airframe does, or `NULL`.
 */
static void Cg_AddSurfaces(const ClientEntity *ent, int32_t index, const RenderEntity *aircraft, const CGameModelSkin *livery) {

  const CGameParts *parts = Cg_AircraftParts(index);
  if (!parts->numParts) {
    return;
  }

  const float *rolls = Cg_RollWheels(ent, Pm_Aircraft(index), parts, aircraft);

  PMoveControls previousControls, currentControls;
  float rpm;
  int32_t previousLost, lost;
  Pm_UnpackAircraftData(ent->prev.data, &previousControls, &rpm, &previousLost);
  Pm_UnpackAircraftData(ent->current.data, &currentControls, &rpm, &lost);

  PMoveControls flown;
  if (ent == cgi.client->entity && Cg_IsFlying() && Cg_UsePrediction()) {
    flown = Cg_FlownControls();
  } else {
    const float lerp = cgi.client->lerp;
    flown.elevator = Mixf(previousControls.elevator, currentControls.elevator, lerp);
    flown.aileron = Mixf(previousControls.aileron, currentControls.aileron, lerp);
    flown.rudder = Mixf(previousControls.rudder, currentControls.rudder, lerp);
  }

  // a lost control turns nothing: a fixed part it turned goes slack
  flown.elevator = (lost & PM_LOST_ELEVATOR) ? 0.f : flown.elevator;
  flown.aileron = (lost & PM_LOST_AILERONS) ? 0.f : flown.aileron;
  flown.rudder = (lost & PM_LOST_RUDDER) ? 0.f : flown.rudder;

  const float target[CG_NUM_DEFLECTIONS] = {
    [CG_DEFLECTION_ELEVATOR] = flown.elevator,
    [CG_DEFLECTION_AILERON] = flown.aileron,
    [CG_DEFLECTION_RUDDER] = flown.rudder,
  };

  // an entity not drawn last frame, or new to this client, starts where it is flown, and with the
  // surfaces it has lost already gone; one that loses a surface as it is drawn is seen to shed it
  float *drawn = surfaces[ent->current.number].deflections;
  const int32_t frameNum = cgi.client->frame.frameNum;
  const bool fresh = frameNum - surfaces[ent->current.number].frameNum > 2;

  const int32_t shed = fresh ? 0 : lost & ~surfaces[ent->current.number].lost;
  surfaces[ent->current.number].lost = lost;

  // a crash scatters a wreck's wings and tail once, wherever it skids to, and our own aircraft's as we
  // see it strike, until our wreck takes its place; another entity's are not
  const bool crashing = ent == cgi.client->entity && Cg_CrashPredicted();
  if (surfaces[ent->current.number].scattered && !crashing &&
      (!(ent->current.effects & EF_CORPSE) || ent->current.spawnId != surfaces[ent->current.number].scatterSpawnId)) {
    surfaces[ent->current.number].scattered = 0;
  }
  const int32_t apart = lost | surfaces[ent->current.number].scattered;

  if (fresh) {
    memcpy(drawn, target, sizeof(target));
  } else {
    const float seconds = cgi.client->worldMsec / 1000.f;
    for (int32_t i = 0; i < CG_NUM_DEFLECTIONS; i++) {
      drawn[i] = Cg_SmoothDeflection(drawn[i], target[i], seconds);
    }
  }
  surfaces[ent->current.number].frameNum = frameNum;

  const Vec3 velocity = Cg_EntityVelocity(ent);

  Vec3 forward, right, up;
  Vec3_Vectors(aircraft->angles, &forward, &right, &up);
  const Vec3 left = Vec3_Negate(right);

  // a structure that has just separated, with the surfaces and wheels nested in it, falls as a piece
  for (int32_t i = 0; i < parts->numParts; i++) {
    const int32_t bit = Cg_StructureBit(parts->parts[i].structure);
    if (bit && (shed & bit) && Cg_PartModels(index)[i]) {
      const CGamePart *structure = &parts->parts[i];

      // thrown clear of the aircraft: a wing out to its side and up, the tail back
      const Vec3 kick = structure->structure == CG_BREAK_TAIL
          ? MakeVec3(-RandomRangef(2.f, 5.f), RandomRangef(-2.f, 2.f), RandomRangef(0.f, 2.f))
          : MakeVec3(RandomRangef(-1.f, 1.f), (structure->structure == CG_BREAK_LEFT ? 1.f : -1.f) * RandomRangef(3.f, 7.f), RandomRangef(1.f, 4.f));

      // and tumbling about a random axis, mostly its own length, as a wing's lift and drag turn it
      const Vec3 thrown = Vec3_Add(velocity, Vec3_Add(Vec3_Add(Vec3_Scale(forward, kick.x), Vec3_Scale(left, kick.y)), Vec3_Scale(up, kick.z)));
      const Vec3 spin = Vec3_Add(Vec3_Scale(forward, RandomRangef(-6.f, 6.f)), Vec3_RandomRange(-3.f, 3.f));

      Cg_SeparatePiece(parts, Cg_PartModels(index), i, aircraft, livery, drawn, rolls, thrown, spin, 0);
    }
  }

  for (int32_t i = 0; i < parts->numParts; i++) {
    if (!Cg_PartModels(index)[i]) {
      continue;
    }

    // a structure that has separated, or has been scattered, takes what is nested in it
    const int32_t owner = Cg_PartOwner(parts, i);
    if (owner >= 0 && (apart & Cg_StructureBit(parts->parts[owner].structure))) {
      continue;
    }

    const bool gone = Cg_PartShed(parts, i, lost);
    if (gone && !Cg_PartShed(parts, i, shed)) {
      continue;
    }

    RenderEntity part = *aircraft;
    part.model = Cg_PartModels(index)[i];
    Cg_ApplyModelSkin(livery, &part);
    Cg_PartPose(parts, i, drawn, rolls, aircraft->origin, aircraft->angles, &part.origin, &part.angles);

    if (gone) {
      Cg_ShedPart(&part, velocity);
    } else {
      cgi.AddEntity(cgi.view, &part);
    }
  }
}

/**
 * @see cg_aces.h
 */
float Cg_ObjectDistance(void) {
  return Maxf(cg_objectDistance->value, 0.f) * cgameUnitsPerMetre;
}

/**
 * @see cg_aces.h
 */
bool Cg_BeyondShadows(const Vec3 origin) {
  return cg_shadowDistance->value > 0.f &&
         Vec3_Distance(cgi.view->origin, origin) > cg_shadowDistance->value * cgameUnitsPerMetre;
}

/**
 * @brief The flames and the smoke of a model that is blown up, which a hangar's ruin is, and a vehicle's wreck: while it
 * burns, flames over it, its light, and a column of black smoke that a pilot sees from kilometres, which marks a field
 * that is bombed out or a road that is raided; then, for a hangar, until its aerodrome is repaired, and for a wreck,
 * until it is cleared away, a thin grey smoke from the embers. They are as large as it is, up to a hangar's.
 */
static void Cg_Smoulder(ClientEntity *ent, bool burning) {

  if (!Cg_TrailDue(&ent->timestamp, burning ? 90 : 450)) {
    return;
  }

  const Vec3 center = Box3_Center(ent->absBounds);
  const Vec3 size = Box3_Size(ent->absBounds);
  const Vec3 floor = MakeVec3(center.x, center.y, ent->absBounds.mins.z + 1.f);

  // a hangar of 30 by 23 m is 1, and the bombers' of 45 by 52 m is 1.8; a lorry is a quarter, and a barge half; the smoke,
  // which a pilot looks for, is never less than three quarters
  const float k = Clampf(sqrtf(size.x * size.y) / 26.f, .25f, 2.f);
  const float smoke = Maxf(k, .75f);

  const Vec3 at = Vec3_Add(floor, MakeVec3(RandomRangef(-.4f, .4f) * size.x, RandomRangef(-.4f, .4f) * size.y, 0.f));

  if (burning) {
    Cg_AddLight(&(const CGameLight) {
      .origin = Vec3_Add(floor, MakeVec3(0.f, 0.f, 3.f)),
      .radius = .8f * Maxf(size.x, size.y),
      .color = MakeVec3(1.f, .55f, .25f),
      .intensity = 1.5f,
      .decay = 300,
    });

    for (int32_t i = 0; i < 3; i++) {
      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.flame,
        .origin = Vec3_Add(floor, MakeVec3(RandomRangef(-.4f, .4f) * size.x, RandomRangef(-.4f, .4f) * size.y, 1.f)),
        .velocity = MakeVec3(RandomRangef(-.8f, .8f), RandomRangef(-.8f, .8f), RandomRangef(3.f, 7.f)),
        .lifetime = RandomRangeu(600, 1200),
        .size = RandomRangef(4.f, 8.f) * k,
        .sizeVelocity = -4.f * k,
        .rotation = RandomRadian(),
        .color = ColorHSV(RandomRangef(15.f, 45.f), 1.f, 1.f).vec3,
      });
    }
  }

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(at, MakeVec3(0.f, 0.f, 2.f)),
    .velocity = MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), burning ? RandomRangef(6.f, 12.f) : RandomRangef(2.f, 4.f)),
    .size = burning ? RandomRangef(9.f, 14.f) * smoke : RandomRangef(3.f, 6.f) * smoke,
    .sizeVelocity = burning ? 3.f * smoke : 1.5f * Minf(k, 1.f),
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.2f, .2f),
    .lifetime = burning ? RandomRangeu(9000, 14000) : RandomRangeu(5000, 9000),
    .color = burning ? MakeVec3(.06f, .055f, .05f) : MakeVec3(.3f, .29f, .27f),
    .endColor = burning ? Vec3_One() : Vec3_Zero(),
    .lighting = burning ? 0.f : 1.f,
    .flags = burning ? SPRITE_DARKEN : 0,
  });
}

/**
 * @brief Adds an entity that is a model and nothing more, as a hangar and a vehicle are, as far as `cg_objectDistance`:
 * a vehicle in its team's skin. A hangar that is blown up burns and smokes, and a vehicle that is destroyed.
 * @return False if it is another kind of entity, which is not added.
 */
static bool Cg_AddObject(ClientEntity *ent) {

  const EntityState *s = &ent->current;
  const RenderModel *model = s->model1 ? cgi.client->models[s->model1] : NULL;

  if (!IS_MESH_MODEL(model) || (s->effects & ~(EF_ENGINE_FIRE | EF_ENGINE_SMOKE)) || s->trail) {
    return false;
  }

  RenderEntity e = {
    .id = ent,
    .model = model,
    .origin = ent->origin,
    .angles = ent->angles,
    .scale = 1.f,
    .bounds = ent->bounds,
    .absBounds = ent->absBounds,
    .lerp = 1.f,
    .color = Vec4_One(),
    .fadeDistance = Cg_ObjectDistance(),
  };

  // a vehicle wears its team's skin, or a wreck's; the civilian's is the model as it stands
  if (!Cg_AddVehicle(ent, &e)) {
    cgi.AddEntity(cgi.view, &e);
  }

  // its fire and its smoke are seen from farther off than it is
  if (s->effects & (EF_ENGINE_FIRE | EF_ENGINE_SMOKE)) {
    Cg_Smoulder(ent, s->effects & EF_ENGINE_FIRE);
  }

  return true;
}

/**
 * @brief How far, in metres, a burning parked aircraft's engines smoke and flame are seen from: as an aircraft's
 * engine's are.
 */
#define CG_PARKED_FIRE_RANGE 1500.f

/**
 * @brief Adds an aircraft parked on a field, as a `func_aircraft` is: the aircraft that it names, at rest, in the
 * livery it was modelled in, with its propellers where they stopped, and its control surfaces and wheels as they
 * stand. A destroyed one is charred, and has lost the wings and the tail that its crash threw, and its engines burn.
 * @return False if it is another kind of entity, which is not added.
 */
static bool Cg_AddParkedAircraft(ClientEntity *ent) {

  const int32_t index = Cg_ParkedAircraft(ent);
  if (index < 0) {
    return false;
  }

  const RenderModel *model = Cg_LoadAircraftModel(index);
  if (!model) {
    return false;
  }

  const PMoveAircraft *a = Pm_Aircraft(index);
  const bool burning = ent->current.effects & EF_ENGINE_FIRE;
  const float shade = burning ? .3f : 1.f;

  RenderEntity e = {
    .id = ent,
    .model = model,
    .origin = ent->origin,
    .angles = ent->angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = MakeVec4(shade, shade, shade, 1.f),
    .fadeDistance = Cg_ObjectDistance(),
  };

  // its surfaces and its propellers belong to it, as a flying aircraft's do
  e.parent = cgi.AddEntity(cgi.view, &e);

  if (e.parent) {
    Cg_AddSurfaces(ent, index, &e, NULL);
  }

  Vec3 forward, right, up;
  Vec3_Vectors(e.angles, &forward, &right, &up);

  // its propellers stand where they stopped, each aircraft's at an angle of its own, and are gone with a crash's
  const int32_t apart = surfaces[ent->current.number].scattered;
  const float stopped = (float) ((ent->current.number * 37) % 360);

  for (int32_t i = 0; i < a->numPropellers && e.parent && !(apart & CG_SCATTERED_PROPELLERS); i++) {
    const PMovePropeller *propeller = &a->propellers[i];

    // an engine on a wing that has gone goes with it
    if (Cg_PropellerLost(propeller, apart)) {
      continue;
    }

    RenderEntity p = e;
    p.origin = Cg_PointInFrame(e.origin, forward, right, up, propeller->hub);
    p.angles.z += propeller->spin * stopped;

    if (Cg_PropellerModel(index, i)) {
      p.model = Cg_PropellerModel(index, i);
      cgi.AddEntity(cgi.view, &p);
    }

    if (Cg_PropellerHubModel(index, i)) {
      p.model = Cg_PropellerHubModel(index, i);
      cgi.AddEntity(cgi.view, &p);
    }
  }

  // a burning one smokes and flames from its engines, as a wreck's do
  if (burning && Vec3_Distance(e.origin, cgi.view->origin) < CG_PARKED_FIRE_RANGE * cgameUnitsPerMetre &&
      Cg_TrailDue(&ent->timestamp, CG_ENGINE_TRAIL_INTERVAL)) {

    CGamePropwash propwash;
    Cg_InitPropwash(&propwash, a, e.origin, forward, right, up, 0.f, 0.f);

    for (int32_t i = 0; i < a->numHitBoxes; i++) {
      if (a->hitZones[i] != PM_ZONE_ENGINE) {
        continue;
      }

      const Vec3 engine = Cg_PointInFrame(e.origin, forward, right, up, Box3_Center(a->hitBoxes[i]));

      Cg_EngineTrail(ent, engine, &propwash);
    }
  }

  return true;
}

/**
 * @brief Presents a player as the aircraft they fly, at the angles it flies at, with its propeller
 * spinning. Our own is where the camera was placed from, so that the two never part, and is drawn
 * around the cockpit as well as from behind.
 */
static void Cg_AddEntity_Aces_parts(ClientEntity *ent) {

  if (ent->current.effects & EF_FLARE) {
    Cg_AddFlare(ent);
    return;
  }

  if (ent->current.effects & EF_BOMB) {
    Cg_AddBomb(ent);
    return;
  }

  if (!(ent->current.effects & EF_CLIENT)) {
    if (!Cg_AddParkedAircraft(ent) && !Cg_AddArtillery(ent) && !Cg_AddBalloon(ent) && !Cg_AddSearchlight(ent) &&
        !Cg_AddObject(ent)) {
      previous.AddEntity(ent);
    }
    return;
  }

  // a client in the world, or their wreck, is an aircraft; a spectator, whose own entity is sent to
  // them all the same, or the dead, who watch their wreck, are not drawn at all
  if (ent->current.model1 != MODEL_CLIENT) {
    return;
  }

  const int32_t index = Cg_AircraftIndex(ent);
  if (index < 0 || !Cg_AircraftModel(index)) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(index);
  const CGameModelSkin *livery = Cg_AircraftLivery(ent);

  // the propeller turns at the engine's speed, which its entity carries; the power the engine
  // makes we know only for our own
  PMoveControls controls;
  float rpm, power = 1.f;
  int32_t lost;
  Pm_UnpackAircraftData(ent->current.data, &controls, &rpm, &lost);

  RenderEntity e = {
    .id = ent,
    .model = Cg_AircraftModel(index),
    .origin = ent->origin,
    .angles = ent->angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = Vec4_One(),
    .effects = ent->current.effects,
  };

  if (ent == cgi.client->entity && Cg_IsAloft()) {
    e.origin = Cg_OwnOrigin();
    e.angles = Cg_OwnAttitude();

    rpm = cgi.client->frame.ps.stats[STAT_ENGINE_RPM];
    power = cgi.client->frame.ps.stats[STAT_ENGINE_POWER] / 1000.f;

    // from the cockpit, it is all around us
    if (Cg_ViewIsSelf()) {
      e.effects |= EF_SELF;
    }
  } else {
    Cg_RideAircraft(ent, a, &e.origin, &e.angles);
  }

  // an airship's hull chars as it burns
  if (a->airship) {
    const float char_ = Cg_AirshipChar(ent);
    e.color = MakeVec4(char_, char_, char_, 1.f);
  }

  Cg_ApplyModelSkin(livery, &e);

  // all that goes with it, its crew, its surfaces and its propellers, belongs to it as it is added, to be drawn as it is,
  // by the distance that the renderer gives it, and none of it is drawn without it
  e.parent = cgi.AddEntity(cgi.view, &e);

  // its pilot sits in it, as their client info dresses them, seen from anywhere but their own eyes,
  // and the rest of its crew, whom they see from the cockpit too
  if (e.parent) {
    Cg_AddCrew(cgi.view, index, &e, ent, livery);

    Cg_AddSurfaces(ent, index, &e, livery);
  }

  Vec3 forward, right, up;
  Vec3_Vectors(e.angles, &forward, &right, &up);

  // from the cockpit, our own exhaust, soot and steam begin behind us, where they stream away rather
  // than fog the windscreen, and are seen looking back; the damage smoke is left
  const bool own = e.effects & EF_SELF;
  const float distance = Vec3_Distance(e.origin, cgi.view->origin);
  const bool flying = ent == cgi.client->entity && Cg_IsFlying();

  // the game's word that the engine fires, which is the only one for another aircraft's, and which
  // our own pilot's blip switch and magnetos do not wait for
  const bool firing = (ent->current.effects & EF_ENGINE_STATE) != EF_ENGINE_OUT && (!flying || Cg_OwnIgnition(a));
  const bool running = firing && rpm > 0.f;

  // an airship's fire is its hull's, and not its engines'
  if (a->airship) {
    Cg_AirshipFire(ent, a, &hullFireTimes[ent->current.number], e.origin, forward, right, up);
  }

  const bool smoke = (ent->current.effects & (EF_ENGINE_SMOKE | (a->airship ? 0 : EF_ENGINE_FIRE))) &&
                     Cg_TrailDue(&ent->timestamp, CG_ENGINE_TRAIL_INTERVAL);

  // its mixture: our own as our levers set it, another's as the game tells it. A rich engine smokes
  // black, thicker the richer, and near either end of its mixture an engine misfires
  // (an airship's field is the sections of its hull that are alight, not a mixture)
  const float excess = !running || a->airship ? 0.f : flying ? Cg_OwnMixtureExcess(a) : ent->current.AIRCRAFT_MIXTURE;
  const float soot = Clampf01((excess - CG_SOOT_FROM) / (1.f - CG_SOOT_FROM));
  const float roughFrom = excess < 0.f ? CG_MISFIRE_LEAN_FROM : CG_MISFIRE_FROM;
  const float rough = Clampf01((fabsf(excess) - roughFrom) / (1.f - roughFrom));

  // its exhaust, its steam and its soot are laid along its path, as much farther apart as their
  // puffs are larger with distance
  const int32_t number = ent->current.number;
  const float spacing = CG_TRAIL_SPACING * Clampf(distance / CG_EXHAUST_NEAR, 1.f, CG_EXHAUST_MAX_SCALE);
  const uint32_t interval = Cg_TrailInterval(CG_EXHAUST_INTERVAL, distance);

  Vec3 exhausts[CG_TRAIL_PUFFS], steams[CG_TRAIL_PUFFS], soots[CG_TRAIL_PUFFS];

  const int32_t exhaust = Cg_LayTrail(&exhaustTrails[number], running && distance < CG_EXHAUST_RANGE,
                                      e.origin, spacing, interval, exhausts);
  const int32_t steam = Cg_LayTrail(&steamTrails[number], (ent->current.effects & EF_ENGINE_STATE) == EF_ENGINE_STEAM && distance < CG_ENGINE_TRAIL_RANGE,
                                    e.origin, spacing, interval, steams);
  const int32_t sooty = Cg_LayTrail(&sootTrails[number], soot > 0.f && distance < CG_ENGINE_TRAIL_RANGE,
                                    e.origin, spacing, interval, soots);

  // and each puff as thick as its trail runs where it is laid
  float exhaustGusts[CG_TRAIL_PUFFS], steamGusts[CG_TRAIL_PUFFS], sootGusts[CG_TRAIL_PUFFS];

  for (int32_t j = 0; j < exhaust; j++) {
    exhaustGusts[j] = Cg_TrailGust(&exhaustTrails[number]);
  }
  for (int32_t j = 0; j < steam; j++) {
    steamGusts[j] = Cg_TrailGust(&steamTrails[number]);
  }
  for (int32_t j = 0; j < sooty; j++) {
    sootGusts[j] = Cg_TrailGust(&sootTrails[number]);
  }

  const bool misfire = rough > 0.f &&
                       Cg_TrailDue(&misfireTimes[ent->current.number], (uint32_t) (Mixf(CG_MISFIRE_INTERVAL, CG_MISFIRE_INTERVAL_END, rough) * RandomRangef(.6f, 1.4f)));

  if (flying) {
    Cg_TellMisfire(a, running ? excess : 0.f);
  }

  // the wakes its propellers are leaving, which the server has not yet told of. A wreck leaves none, and its client
  // is its corpse's slot, which is another pilot's number
  if (!(ent->current.effects & EF_CORPSE)) {
    Cg_AddWakeHeads(ent->current.client, a, running, e.origin, forward, right, up);
  }

  // its trails and its dust twist in its propellers' slipstream, which spins as they turn
  const Vec3 moved = Cg_EntityVelocity(ent);

  CGamePropwash propwash;
  Cg_InitPropwash(&propwash, a, e.origin, forward, right, up, running ? rpm : 0.f, Vec3_Distance(moved, Cg_WindAt(e.origin)));

  // each engine smokes and burns from its own part, and the first sounds for them all
  bool sounded = false;
  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] != PM_ZONE_ENGINE) {
      continue;
    }

    const Vec3 engine = Cg_PointInFrame(e.origin, forward, right, up, Box3_Center(a->hitBoxes[i]));

    const float behind = Vec3_Dot(Vec3_Subtract(cgi.view->origin, engine), forward) - CG_EXHAUST_BEHIND;
    const Vec3 aft = own ? Vec3_Fmaf(engine, behind, forward) : engine;

    if (smoke) {
      Cg_EngineTrail(ent, engine, &propwash);
    }

    for (int32_t j = 0; j < steam; j++) {
      Cg_EngineSteam(Vec3_Add(aft, steams[j]), distance, CG_TRAIL_FAINT * steamGusts[j], &propwash);
    }

    if (flying && !sounded) {
      Cg_EngineSputter(ent, index, Vec3_Fmaf(engine, 2.f, forward), forward, distance);
      Cg_EngineKnock(ent, index, Vec3_Fmaf(engine, 2.f, forward), forward, distance);
    }

    if (misfire && !sounded) {
      Cg_EngineMisfire(ent, index, Vec3_Fmaf(engine, 2.f, forward), forward, excess, distance, &propwash);
    }

    // its exhaust and its soot leave its cowling where its exhaust does, off its propeller's axis,
    // which its slipstream turns them about
    Vec3 ports[CG_EXHAUST_PORTS];
    const int32_t numPorts = Cg_ExhaustPorts(a, a->hitBoxes[i], right, up, ports);

    for (int32_t p = 0; p < numPorts; p++) {
      const Vec3 port = Vec3_Add(aft, ports[p]);

      for (int32_t j = 0; j < exhaust; j++) {
        Cg_EngineExhaust(a, Vec3_Add(port, exhausts[j]), forward, rpm, distance, CG_TRAIL_FAINT * exhaustGusts[j], &propwash);
      }

      for (int32_t j = 0; j < sooty; j++) {
        Cg_EngineSoot(Vec3_Add(port, soots[j]), forward, soot, distance, CG_TRAIL_FAINT * sootGusts[j], &propwash);
      }
    }

    if (!sounded) {
      Cg_EngineSound(ent, index, engine, rpm, power, firing);
      sounded = true;
    }
  }

  // and the air that passes it, but ours, or whose we watch, which is heard about the eye
  if (ent != cgi.client->entity) {
    Cg_AircraftWindSound(ent, a, e.origin);
  }

  // on the ground, it raises dust as it rolls, and as its slipstream blows the turf; ours, seen from
  // the cockpit, rises behind us, as our exhaust does, rather than over the cockpit as we roll on
  if (distance < CG_EXHAUST_RANGE) {
    const float speed = hypotf(moved.x, moved.y);

    const float roll = speed < CG_DUST_SPEED_MAX ? Clampf01(speed / CG_DUST_SPEED) : 0.f;
    const float wash = running ? CG_DUST_WASH * powf(Clampf01(rpm / a->rpmMax), 3.f) : 0.f;

    if (Maxf(roll, wash) > CG_DUST_MIN && Cg_TrailDue(&dustTimes[ent->current.number], Cg_TrailInterval(CG_DUST_INTERVAL, distance))) {
      Vec3 ground;
      if (Cg_WheelsGround(ent, a, &ground)) {
        const Vec3 heading = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));

        if (own) {
          ground = Vec3_Fmaf(ground, Minf(0.f, Vec3_Dot(Vec3_Subtract(cgi.view->origin, ground), heading) - CG_EXHAUST_BEHIND), heading);
        }

        Cg_GroundDust(ground, heading, roll, wash, &propwash);
      }
    }
  }

  // the propellers turn no faster than they can be drawn without strobing, and trail their speed
  const float speed = rpm * 6.f;
  const float turn = speed * CG_PROPELLER_EXPOSURE;
  const float trail = Minf(turn, CG_PROPELLER_TRAIL);
  const float blur = CG_PROPELLER_BLUR * Smoothf(turn, CG_PROPELLER_STEP, 2.f * CG_PROPELLER_TRAIL);

  float *phase = &propellerAngles[ent->current.number];
  *phase = fmodf(*phase + Minf(speed * cgi.client->worldMsec / 1000.f, CG_PROPELLER_STEP), 360.f);

  const Vec3 origin = e.origin, angles = e.angles;
  const int32_t effects = e.effects;

  // what a crash scattered of it is gone: its propellers, or the wings that carried them
  const int32_t apart = lost | surfaces[ent->current.number].scattered;

  for (int32_t i = 0; i < a->numPropellers; i++) {
    const PMovePropeller *propeller = &a->propellers[i];

    if (!e.parent || !Cg_PropellerModel(index, i) || (apart & CG_SCATTERED_PROPELLERS)) {
      continue;
    }

    // an engine out on a wing that has gone goes with it
    if (Cg_PropellerLost(propeller, apart)) {
      continue;
    }

    e.model = Cg_PropellerModel(index, i);
    Cg_ApplyModelSkin(livery, &e);
    e.origin = Cg_PointInFrame(origin, forward, right, up, propeller->hub);

    // the blades, and then fainter blades behind them, when they turn fast enough to trail any. Our
    // own propeller trails, and those near the eye: the trail is six more entities and draws for each
    // propeller, which a sky full of aircraft cannot spare, and it is too faint to be seen from afar
    const bool trails = trail >= 1.f && (ent == cgi.client->entity || distance < CG_PROPELLER_TRAIL_RANGE);
    const int32_t ghosts = trails ? CG_PROPELLER_GHOSTS : 0;
    for (int32_t j = 0; j <= ghosts; j++) {
      e.angles = angles;
      e.angles.z += propeller->spin * (*phase - trail * j / CG_PROPELLER_GHOSTS);
      e.color.w = (1.f - blur) * (j ? .6f * (1.f - j / (CG_PROPELLER_GHOSTS + 1.f)) : 1.f);
      // only the blades themselves cast a shadow, and only while they turn slowly enough to be seen:
      // a blur's, or a ghost's, would be a solid blade sweeping the ground and the wings. The hub,
      // below, is always seen, and always casts its own
      const bool shadow = j == 0 && rpm < CG_PROPELLER_SHADOW_RPM;
      e.effects = effects | (e.color.w < 1.f ? EF_BLEND : 0) | (shadow ? 0 : EF_NO_SHADOW);

      cgi.AddEntity(cgi.view, &e);
    }

    if (Cg_PropellerHubModel(index, i)) {
      e.model = Cg_PropellerHubModel(index, i);
      Cg_ApplyModelSkin(livery, &e);
      e.angles = angles;
      e.angles.z += propeller->spin * *phase;
      e.color.w = 1.f;
      e.effects = effects;

      cgi.AddEntity(cgi.view, &e);
    }
  }
}

/**
 * @brief Places a vehicle where it is drawn, between the states that the game sends it, before anything reads where it is.
 */
static void Cg_InterpolateEntity_Aces(ClientEntity *ent) {

  previous.InterpolateEntity(ent);

  Cg_InterpolateVehicle(ent);
}

/**
 * @brief Adds the entity, and takes the shadows from all that it adds, parts and crew among it, if it is
 * far off, but never from our own aircraft or the one we follow. Its shadow goes all at once, by the
 * distance of the nearest of its bounds, and not of its origin: the land is an entity too, whose origin
 * is the middle of the map, and it is never far off.
 */
static void Cg_AddEntity_Aces(ClientEntity *ent) {

  const int32_t first = cgi.view->numEntities;

  Cg_AddEntity_Aces_parts(ent);

  if (ent != cgi.client->entity && Cg_BeyondShadows(Box3_ClampPoint(ent->absBounds, cgi.view->origin))) {
    for (int32_t i = first; i < cgi.view->numEntities; i++) {
      cgi.view->entities[i].effects |= EF_NO_SHADOW;
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_InstallEntities(void) {

  previous.AddEntity = Cg_AddEntity;
  Cg_AddEntity = Cg_AddEntity_Aces;

  previous.InterpolateEntity = Cg_InterpolateEntity;
  Cg_InterpolateEntity = Cg_InterpolateEntity_Aces;
}
