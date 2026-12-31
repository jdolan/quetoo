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
 * @brief Ground vehicles, trains and vessels: placed by `func_vehicle`, `func_train` and `func_vessel`, each of a
 * type that `models/vehicles/<name>/vehicle.json` describes. A vehicle stands on the ground at each of its wheels, a
 * car of a train on the rail's, and a vessel on the water. A bullet that strikes it damages it, as does a blast that
 * bursts within its reach, and destroyed it burns where it stands, and is cleared away. A team's destroyed scores
 * for the enemy pilot who did it the most damage, and a civilian's scores for none.
 */

/**
 * @brief How long, in milliseconds, a wreck burns, and how long it lies where it stood before it is cleared away.
 */
#define G_VEHICLE_FIRE_MILLIS 30000
#define G_VEHICLE_WRECK_MILLIS 60000

/**
 * @brief How far, in metres, above and below the height that the road gives it the game looks for the ground beneath a
 * wheel, the first that finds it all round the vehicle's four. The road's corners carry the height of the ground that
 * they were laid on, but the level's is a few metres off it here and there, and a trace from a long way above would find a
 * roof or a tree's crown, and carry the vehicle up on it: it looks the least that it can. One that is put where its author
 * has it, which may be a little off the ground there, looks as high as it takes.
 */
static const struct {
  float up, down;
} reaches[] = {
  { 1.5f, 4.f },
  { 6.f, 16.f },
  { 24.f, 64.f },
};

#define G_VEHICLE_REACHES_DRIVING 2

/**
 * @brief The steepest, in degrees, that a vehicle is stood, nose up or down or rolled to a side: a steeper one is a
 * wheel on a roof, or the top of a tree's trunk, and there is no ground there.
 */
#define G_VEHICLE_MAX_PITCH 40.f

/**
 * @brief How a vehicle drives, in metres and seconds. How fast it speeds up and slows down, how tightly it rounds a
 * corner and how close it keeps to the one before it are its type's, which `vehicle.json` says, and its kind's if it
 * does not. How fast it turns on its wheels is the same for them all, and how long it takes to turn round where it must
 * is a few seconds, and more for a long one: a second and a half for each four metres of its length.
 */
#define G_VEHICLE_TURN_RATE 120.f
#define G_VEHICLE_TURN_MILLIS 3000
#define G_VEHICLE_TURN_MILLIS_PER_METRE 400

/**
 * @brief How a vessel bobs on the water as it makes way, in metres and degrees, and the periods of its heave, pitch and
 * roll, in seconds, which are not a multiple of one another. A vessel that is destroyed settles, over `G_VESSEL_SINK_MILLIS`,
 * by this part of its height, listing to one side by this many degrees.
 */
#define G_VESSEL_HEAVE .08f
#define G_VESSEL_PITCH .5f
#define G_VESSEL_ROLL 1.f
#define G_VESSEL_SINK_MILLIS 20000
#define G_VESSEL_SINK_DEPTH .55f
#define G_VESSEL_SINK_LIST 8.f

/**
 * @brief How many degrees of its heading a vehicle may turn before the box that it is hit by is made again: its box is
 * the union of its type's, turned to each yaw that rounds to the same step, so that a long one is not hit by shots
 * that pass beside it, and the box is only sent again when it is made again.
 */
#define G_VEHICLE_BOUNDS_STEP 15.f

/**
 * @brief How it keeps clear of the one before it: how far ahead it looks for one, at the least, and how long it waits
 * behind one that is not its own, in milliseconds, before it drives on regardless, as a jam of two that block one another
 * at a crossing must end. A wreck, or the vehicle that it follows, is waited behind until it is cleared away or drives on.
 */
#define G_VEHICLE_LOOK 40.f
#define G_VEHICLE_PATIENCE 15000

/**
 * @brief How fast, in metres a second for each metre of its gap too wide or too narrow, a car of a consist closes up on the
 * one that it is coupled to, or falls back from it.
 */
#define G_VEHICLE_COUPLING 0.5f

/**
 * @brief The most cars in a consist.
 */
#define G_MAX_CARS 16

/**
 * @brief How long, in milliseconds, a train stands at the end of its line before it goes back.
 */
#define G_TRAIN_WAIT_MILLIS 120000

/**
 * @see g_aces.h
 */
GameVehicle gameVehicles[PM_MAX_VEHICLES];

/**
 * @see g_aces.h
 */
GameVehicle *G_Vehicle(const GameEntity *ent) {
  return (GameVehicle *) G_Prop_Find((GameProp *) gameVehicles, sizeof(*gameVehicles), PM_MAX_VEHICLES, ent, G_Vehicle_Think);
}

/**
 * @return The files that a type's are read from.
 */
static PMoveFiles G_Vehicle_Files(void) {

  return (PMoveFiles) {
    .LoadFile = gi.LoadFile,
    .FreeFile = gi.FreeFile,
    .EnumerateFiles = gi.EnumerateFiles,
    .Warn = gi.Warn,
  };
}

/**
 * @brief Stands the vehicle on what is under it, and turns it to the angle. A vehicle on wheels or on a rail stands on
 * the ground under each of its four wheels, at the height of their mean, and pitches and rolls to meet them; a vessel
 * floats level on the water's surface.
 * @param up How far above its origin to look for the ground from, and `down` how far below it to.
 * @return False if there is nothing under it.
 */
static bool G_Vehicle_Settle_reach(GameEntity *ent, const PMoveVehicle *type, float yaw, float up, float down) {

  const bool water = type->kind == PM_VEHICLE_WATER;
  const int32_t mask = water ? CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID : CONTENTS_MASK_SOLID;

  const Vec3 origin = ent->s.origin;

  Vec3 forward, right, above;
  Vec3_Vectors(MakeVec3(0.f, yaw, 0.f), &forward, &right, &above);

  // its wheels, front left and right, and rear left and right: a vessel has one place, and is level
  const float ahead = type->wheelbase * .5f, abeam = type->track * .5f;
  const float x[4] = { ahead, ahead, -ahead, -ahead };
  const float y[4] = { abeam, -abeam, abeam, -abeam };

  Vec3 contacts[4];
  float sum = 0.f;

  for (int32_t i = 0; i < 4; i++) {
    const Vec3 point = Vec3_Fmaf(Vec3_Fmaf(origin, x[i], forward), -y[i], right);

    const CollisionTrace tr = gi.Trace(Vec3_Fmaf(point, up, above), Vec3_Fmaf(point, -down, above), Box3_Zero(), ent, mask);
    if (tr.fraction == 1.f || tr.startSolid) {
      return false;
    }

    // a vessel is on the water, and not on the ground beneath it
    if (water && !(tr.contents & CONTENTS_MASK_LIQUID)) {
      return false;
    }

    contacts[i] = tr.end;
    sum += tr.end.z;
  }

  if (water) {
    ent->s.origin.z = sum * .25f;
    ent->s.angles = MakeVec3(0.f, yaw, 0.f);
    return true;
  }

  const Vec3 front = Vec3_Scale(Vec3_Add(contacts[0], contacts[1]), .5f);
  const Vec3 rear = Vec3_Scale(Vec3_Add(contacts[2], contacts[3]), .5f);
  const Vec3 left = Vec3_Scale(Vec3_Add(contacts[0], contacts[2]), .5f);
  const Vec3 starboard = Vec3_Scale(Vec3_Add(contacts[1], contacts[3]), .5f);

  const Vec3 f = Vec3_Normalize(Vec3_Subtract(front, rear));

  // across, square to its length, and up from the two
  Vec3 r = Vec3_Subtract(starboard, left);
  r = Vec3_Normalize(Vec3_Fmaf(r, -Vec3_Dot(r, f), f));
  const Vec3 u = Vec3_Cross(r, f);

  const Vec3 angles = Vec3_EulerVectors(f, r, u);

  if (fabsf(angles.x) > G_VEHICLE_MAX_PITCH || fabsf(angles.z) > G_VEHICLE_MAX_PITCH) {
    return false;
  }

  ent->s.origin.z = sum * .25f;
  ent->s.angles = angles;

  return true;
}

/**
 * @brief Stands the vehicle on what is under it, as near as there is: the first reach in `reaches` that finds
 * the ground under every wheel.
 * @param spawning True for a vehicle that is put where its author has it, which may look as high as it takes.
 * @return False if there is nothing under it, within the longest.
 */
static bool G_Vehicle_Settle(GameEntity *ent, const PMoveVehicle *type, float yaw, bool spawning) {

  const int32_t numReaches = spawning ? (int32_t) lengthof(reaches) : G_VEHICLE_REACHES_DRIVING;

  for (int32_t i = 0; i < numReaches; i++) {
    if (G_Vehicle_Settle_reach(ent, type, yaw, reaches[i].up, reaches[i].down)) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Scores the destruction. The enemy pilot who did the most damage is credited, with its points, and every other
 * enemy pilot who damaged it with an assist's; if one of its own team destroyed it, with no enemy's hand in it, it
 * costs them what a team kill does. A civilian's scores nothing, and costs nothing: its destruction is told, and counts
 * toward the objective that it names, for the pilot who did it the most damage, or who did the last.
 */
static void G_Vehicle_Score(const GameVehicle *v, GameClient *blow) {

  const char *title = v->type->title;

  if (!v->team) {
    const int32_t credit = Pm_MostDamage(v->damage, MAX_CLIENTS);

    GameClient *cl = credit >= 0 ? ge.clients[credit] : blow;
    if (cl && cl->inUse) {
      gi.BroadcastPrint(PRINT_HIGH, "%s destroyed a civilian %s\n", cl->persistent.netName, title);
      G_Objective_Event(v->objective, cl->persistent.team, cl);
    }
    return;
  }

  G_Prop_Score((const GameProp *) v, blow, "destroyed", title, "");
}

/**
 * @brief Destroys the vehicle: it goes up, and burns where it stands. Its destruction is scored, once.
 */
static void G_Vehicle_Destroy(GameVehicle *v, GameClient *blow) {

  GameEntity *ent = v->ent;

  v->destroyed = true;
  v->time = gameLevel.time;

  // a wreck stops where it was, and those behind it stop, until it is cleared
  v->driving = v->turning = false;
  v->speed = 0.f;

  // it is no more to be shot at, nor to be scored again, and is as a wreck is
  ent->solid = SOLID_NOT;
  ent->takeDamage = false;
  ent->s.VEHICLE_SKIN = VEHICLE_SKIN_WRECK;
  ent->s.effects = EF_ENGINE_FIRE | EF_ENGINE_SMOKE;
  ent->nextThink = gameLevel.time + G_VEHICLE_FIRE_MILLIS;

  // a vessel settles in the water, and the box that holds it is sent no more
  if (v->type->kind == PM_VEHICLE_WATER) {
    v->floated = ent->s.origin;
    ent->nextThink = gameLevel.time + PM_VEHICLE_INTERVAL;
  }

  gi.LinkEntity(ent);

  G_AircraftBlast(ent, AE_VEHICLE_DESTROYED);

  G_Vehicle_Score(v, blow);
}

/**
 * @see g_aces.h
 */
void G_Vehicle_Damage(GameVehicle *v, GameDamage *dmg) {

  GameEntity *ent = v->ent;

  const int32_t damage = G_Prop_Damage((GameProp *) v, dmg, !v->destroyed);
  if (!damage) {
    return;
  }

  ent->health -= damage;

  if (ent->health <= 0) {
    G_Vehicle_Destroy(v, dmg->attacker ? dmg->attacker->client : NULL);
  } else if (ent->health * 2 < ent->maxHealth) {
    // under half its health, it smokes
    ent->s.effects |= EF_ENGINE_SMOKE;
  }
}

/**
 * @return The vector from one point to another, along the ground: level.
 */
static Vec3 G_Vehicle_Flat(const Vec3 from, const Vec3 to) {

  Vec3 d = Vec3_Subtract(to, from);
  d.z = 0.f;

  return d;
}

/**
 * @return True if the vehicle may drive to the point: it keeps to the ground that it began on, its team's, and turns
 * round at the front, as a team's vehicles did. Where the chart has no ground, it keeps to none.
 */
static bool G_Vehicle_Allowed(const GameVehicle *v, const Vec3 point) {

  if (v->ground < 0) {
    return true;
  }

  const int32_t ground = G_GroundTeam(point);

  return ground < 0 || ground == v->ground;
}

/**
 * @return The corner that the vehicle drives to after `at`, which it came to from `from`: one of those that `at` leads
 * to, but the one that it came by. None that is on the enemy's ground is taken. Where there is none else, at the end of
 * a road or at the front, it turns round and drives back to `from`. If it has come from none, and there is no way on, it
 * has reached the end of its road: -1.
 */
static int32_t G_Vehicle_Pick(GameVehicle *v, int32_t from, int32_t at) {

  const GameCorner *c = &gameCorners[at];

  int32_t onward[G_CORNER_LINKS], numOnward = 0;

  for (int32_t i = 0; i < c->numLinks; i++) {

    const int32_t to = c->links[i];
    if (to != from && G_Vehicle_Allowed(v, gameCorners[to].origin)) {
      onward[numOnward++] = to;
    }
  }

  if (numOnward) {

    int32_t pick = -1;

    // the vehicle that drives before it in its convoy went one way, and it goes that way, or a train would part
    if (numOnward > 1 && v->ahead != -1) {
      const GameVehicle *w = &gameVehicles[v->ahead];

      for (int32_t i = 0; i < w->numPicks && pick == -1; i++) {
        for (int32_t j = 0; j < numOnward && w->picks[i].at == at; j++) {
          if (onward[j] == w->picks[i].pick) {
            pick = onward[j];
          }
        }
      }
    }

    if (pick == -1) {
      pick = onward[Mini((int32_t) (Randomf() * numOnward), numOnward - 1)];
    }

    // and the choice is for those behind it to take, which it keeps for a few of its forks
    if (numOnward > 1) {
      if (v->numPicks == (int32_t) lengthof(v->picks)) {
        memmove(&v->picks[0], &v->picks[1], sizeof(v->picks[0]) * (lengthof(v->picks) - 1));
        v->numPicks--;
      }
      v->picks[v->numPicks].at = at;
      v->picks[v->numPicks].pick = pick;
      v->numPicks++;
    }

    return pick;
  }

  // a train cannot come about on its rails, nor a tow in its river, and the cars of one are not to: a train goes back once it
  // has stood at the end, `G_Train_Reverse`
  if (v->type->kind == PM_VEHICLE_RAIL || v->consist || v->head != -1) {
    return -1;
  }

  return from;
}

/**
 * @return The way that the road runs from the point to the corner, level and of length 1, or `fallback` where they are
 * one.
 */
static Vec3 G_Vehicle_Run(const Vec3 from, const Vec3 to, const Vec3 fallback) {

  const Vec3 d = G_Vehicle_Flat(from, to);
  const float length = Vec3_Length(d);

  return length > .001f ? Vec3_Scale(d, 1.f / length) : fallback;
}

/**
 * @return How far to the right of the corner the vehicle drives there, in metres: a quarter of the width that the corner
 * names for its road, or the vehicle's own lane, which is the default, where it names none. A vehicle with no lane, on a
 * rail or a river, drives on the corners.
 */
static float G_Vehicle_Lane(const GameVehicle *v, const GameCorner *corner) {
  return v->lane > 0.f && corner->width > 0.f ? corner->width * .25f : v->lane;
}

/**
 * @return The point on the line that the vehicle drives, `lane` metres to the right of the road's middle, by the corner
 * that the road makes from the way `in` to the way `out`: where the lines of the two legs meet, which is farther from the
 * middle than `lane` is, the sharper the corner, and no farther than twice. A road that ends, or a vehicle that turns
 * round at it, is the same way out as in.
 */
static Vec3 G_Vehicle_Line(const Vec3 corner, const Vec3 in, const Vec3 out, float lane) {

  const Vec3 right1 = MakeVec3(in.y, -in.x, 0.f), right2 = MakeVec3(out.y, -out.x, 0.f);

  Vec3 shift = Vec3_Scale(Vec3_Add(right1, right2), lane / Maxf(1.f + Vec3_Dot(right1, right2), .01f));
  if (Vec3_Length(shift) > 2.f * lane) {
    shift = Vec3_Scale(Vec3_Normalize(shift), 2.f * lane);
  }

  return Vec3_Add(corner, shift);
}

/**
 * @brief Lays out the leg that the vehicle has begun, from `a` to the corner `to`, by the line that it drives: its length
 * and its heading; the speed that it drives it at; and how it rounds the corner, which it does by a curve of the radius
 * that it turns by, a quadratic's, from the last metres of the leg to the first of the next, and slows for by how sharp
 * it is. It rounds none that it stops at, waits at or turns round at, but comes to rest there.
 */
static void G_Vehicle_Plan(GameVehicle *v) {

  const GameCorner *to = &gameCorners[v->to];

  v->fillet = v->turnRound = false;
  v->filletLength = v->legDistance = v->filletT = v->bendSpeed = 0.f;

  // a leg is as slow as the corners at its ends that have a speed say
  v->legSpeed = v->cruise;
  if (to->speed > 0.f) {
    v->legSpeed = Minf(v->legSpeed, to->speed);
  }
  if (v->from != -1 && gameCorners[v->from].speed > 0.f) {
    v->legSpeed = Minf(v->legSpeed, gameCorners[v->from].speed);
  }

  // the way that the road runs along this leg, which is the way that it faces if the road does not say, and the way on
  const Vec3 facing = MakeVec3(cosf(Radians(v->yaw)), sinf(Radians(v->yaw)), 0.f);
  const Vec3 in = G_Vehicle_Run(v->from != -1 ? gameCorners[v->from].origin : v->legStart, to->origin, facing);

  // it turns round at the corner where it has come back to the one it came from, and stops where there is no way on
  v->turnRound = v->then != -1 && v->then == v->from;

  const Vec3 out = v->then == -1 || v->turnRound ? in : G_Vehicle_Run(to->origin, gameCorners[v->then].origin, in);

  v->legEnd = G_Vehicle_Line(to->origin, in, out, G_Vehicle_Lane(v, to));
  v->legEnd.z = to->origin.z;

  const Vec3 ab = G_Vehicle_Flat(v->legStart, v->legEnd);
  v->legLength = Vec3_Length(ab);

  // a corner that is behind it, as the lines of two short legs may leave it, is none to drive to
  if (v->legLength > .001f && Vec3_Dot(ab, in) > 0.f) {
    v->dir = Vec3_Scale(ab, 1.f / v->legLength);
  } else {
    v->legLength = 0.f;
    v->dir = in;
  }

  if (v->then == -1 || to->wait || v->turnRound) {
    return;
  }

  const GameCorner *then = &gameCorners[v->then];

  const float lenBC = Vec3_Length(G_Vehicle_Flat(to->origin, then->origin));
  if (lenBC < .001f) {
    v->bendSpeed = v->legSpeed;
    return;
  }

  const float theta = acosf(Clampf(Vec3_Dot(in, out), -1.f, 1.f));

  // the corner is rounded within half of each leg, that it has room to round the next
  const float filletLength = Minf(v->type->radius * tanf(theta * .5f), Minf(v->legLength, lenBC) * .5f);

  v->bendSpeed = v->legSpeed * Clampf(1.f - theta / Radians(100.f), .3f, 1.f);

  if (filletLength > .1f) {
    v->filletLength = filletLength;
    v->filletPoints[0] = Vec3_Fmaf(v->legEnd, -filletLength, v->dir);
    v->filletPoints[1] = v->legEnd;
    v->filletPoints[2] = Vec3_Fmaf(v->legEnd, filletLength, out);
  } else {
    v->bendSpeed = v->legSpeed;
  }
}

/**
 * @return The car that the vehicle is coupled to, if it is a car of a consist, and the one before it has not been destroyed
 * or cleared away: it drives at that one's pace, and not by the road's bends, which that one has driven by.
 */
static const GameVehicle *G_Vehicle_Coupled(const GameVehicle *v) {

  if (v->head == -1 || v->ahead == -1) {
    return NULL;
  }

  const GameVehicle *w = &gameVehicles[v->ahead];
  return w->ent && w->ent->inUse && w->ent->Think == G_Vehicle_Think && !w->destroyed ? w : NULL;
}

/**
 * @brief The vehicle has reached the corner that it was driving to: it waits there if that corner makes it, turns round
 * there if it must, and otherwise begins its next leg from where the curve that rounded it ended.
 */
static void G_Vehicle_Arrive(GameVehicle *v) {

  const GameCorner *to = &gameCorners[v->to];
  const Vec3 here = v->fillet ? v->filletPoints[2] : v->legEnd;

  v->from = v->to;
  v->fillet = false;

  // a car that is coupled does not wait of its own accord: it follows the one before it, which has waited
  if (to->wait && !G_Vehicle_Coupled(v)) {
    v->waitUntil = gameLevel.time + to->wait;
  }

  // the end of its road, where a train stands a while before it goes back
  if (v->then == -1) {
    v->speed = 0.f;

    if (v->type->kind == PM_VEHICLE_RAIL && v->head == -1) {
      v->waitUntil = gameLevel.time + G_TRAIN_WAIT_MILLIS;
    } else {
      v->driving = false;
    }
    return;
  }

  // the way back is the line that it drives on the other side of the road, to its right as it faces the way that it came,
  // which it comes about to, over a few seconds, on the spot
  if (v->turnRound) {
    const GameCorner *back = &gameCorners[v->then];
    const Vec3 run = G_Vehicle_Run(to->origin, back->origin, MakeVec3(-v->dir.x, -v->dir.y, 0.f));

    v->turnTo = G_Vehicle_Line(to->origin, run, run, G_Vehicle_Lane(v, to));
    v->turnTo.z = to->origin.z;

    v->turning = true;
    v->turnStart = gameLevel.time;
    v->turnFrom = v->ent->s.origin;
    v->yawFrom = v->yaw;
    v->speed = 0.f;

    // it turns to the left, as a driver turns on a road that ends, to face the way that the road runs back
    const float yaw = Degrees(atan2f(run.y, run.x));
    v->yawDelta = fmodf(AngleMod(yaw - v->yaw) + 360.f, 360.f);
    return;
  }

  v->legStart = here;
  v->to = v->then;
  v->then = G_Vehicle_Pick(v, v->from, v->to);

  G_Vehicle_Plan(v);
}

/**
 * @brief Drives the vehicle on `ds` metres along its legs, round the corners that it reaches, and as far as the next
 * that it must wait or turn at.
 */
static void G_Vehicle_Advance(GameVehicle *v, float ds) {

  while (ds > 0.f && v->driving && !v->turning && gameLevel.time >= v->waitUntil) {

    if (!v->fillet) {

      // down the straight, to where it rounds the corner, or to it
      const float room = v->legLength - v->filletLength - v->legDistance;
      if (room > ds) {
        v->legDistance += ds;
        return;
      }

      v->legDistance = v->legLength - v->filletLength;
      ds -= Maxf(room, 0.f);

      if (v->filletLength > 0.f) {
        v->fillet = true;
        v->filletT = 0.f;
      } else {
        G_Vehicle_Arrive(v);
      }
      continue;
    }

    // round the curve, by its parameter: the metres a unit of it covers is its tangent's length
    const float u = v->filletT;
    const Vec3 tangent = Vec3_Add(Vec3_Scale(Vec3_Subtract(v->filletPoints[1], v->filletPoints[0]), 2.f * (1.f - u)),
                                  Vec3_Scale(Vec3_Subtract(v->filletPoints[2], v->filletPoints[1]), 2.f * u));
    const float metres = Maxf(Vec3_Length(tangent), .5f);

    if (u + ds / metres < 1.f) {
      v->filletT += ds / metres;
      return;
    }

    ds -= (1.f - u) * metres;
    v->filletT = 1.f;

    G_Vehicle_Arrive(v);
  }
}

/**
 * @return Where the vehicle is along its leg or its curve, and the way that it heads there.
 */
static Vec3 G_Vehicle_Position(const GameVehicle *v, Vec3 *heading) {

  if (!v->fillet) {
    *heading = v->dir;

    // along the leg, and up or down it as the road's corners are
    Vec3 point = Vec3_Fmaf(v->legStart, v->legDistance, v->dir);
    if (v->to != -1) {
      point.z = Mixf(v->legStart.z, gameCorners[v->to].origin.z, v->legLength > .001f ? Clampf(v->legDistance / v->legLength, 0.f, 1.f) : 1.f);
    }

    return point;
  }

  const float u = v->filletT;

  const Vec3 p0 = Vec3_Scale(v->filletPoints[0], (1.f - u) * (1.f - u));
  const Vec3 p1 = Vec3_Scale(v->filletPoints[1], 2.f * (1.f - u) * u);
  const Vec3 p2 = Vec3_Scale(v->filletPoints[2], u * u);

  const Vec3 tangent = Vec3_Add(Vec3_Scale(Vec3_Subtract(v->filletPoints[1], v->filletPoints[0]), 2.f * (1.f - u)),
                                Vec3_Scale(Vec3_Subtract(v->filletPoints[2], v->filletPoints[1]), 2.f * u));

  *heading = Vec3_Normalize(tangent);

  return Vec3_Add(Vec3_Add(p0, p1), p2);
}

/**
 * @brief Makes the box that the vehicle is hit by, if its heading has gone on to another step of
 * `G_VEHICLE_BOUNDS_STEP` degrees since it was made: the box of its type's, turned to each of the yaws that round to
 * the step, as one box for them all, so that the box is not made, nor sent, again for every degree that it turns.
 */
static void G_Vehicle_Bounds(GameVehicle *v, float yaw) {

  const float step = roundf(yaw / G_VEHICLE_BOUNDS_STEP) * G_VEHICLE_BOUNDS_STEP;
  if (v->boundsSet && step == v->boundsYaw) {
    return;
  }

  v->boundsSet = true;
  v->boundsYaw = step;

  Box3 bounds = Box3_Null();

  for (int32_t i = -3; i <= 3; i++) {
    const Vec3 angles = MakeVec3(0.f, step + G_VEHICLE_BOUNDS_STEP * i / 6.f, 0.f);
    bounds = Box3_Union(bounds, Mat4_TransformBounds(Mat4_FromRotationTranslationScale(angles, Vec3_Zero(), 1.f), v->type->bounds));
  }

  // a slope pitches it a little, and the box is not turned for that
  v->ent->bounds = Box3_Expand3(bounds, MakeVec3(.3f, .3f, 0.f));
}

/**
 * @brief Stands the vehicle at the point, facing the yaw, on the ground there: where the ground is found within reach of
 * the point's height, which the road gives it, and at that height, level, where it is not, as a vehicle that drives into
 * a tree's trunk does not climb it. A vessel that makes way bobs on the water.
 */
static void G_Vehicle_Place(GameVehicle *v, const Vec3 point, float yaw) {

  GameEntity *ent = v->ent;

  ent->s.origin = point;
  v->roadZ = point.z;

  if (!G_Vehicle_Settle(ent, v->type, yaw, false)) {
    ent->s.angles = MakeVec3(0.f, yaw, 0.f);
  }

  if (v->type->kind == PM_VEHICLE_WATER && v->speed > .05f) {
    const float t = (float) gameLevel.time * .001f + v->phase;

    ent->s.origin.z += G_VESSEL_HEAVE * sinf(t * 2.f * (float) M_PI / 6.f);
    ent->s.angles.x += G_VESSEL_PITCH * sinf(t * 2.f * (float) M_PI / 5.f + 1.f);
    ent->s.angles.z += G_VESSEL_ROLL * sinf(t * 2.f * (float) M_PI / 4.3f + 2.f);
  }

  G_Vehicle_Bounds(v, yaw);

  gi.LinkEntity(ent);
}

/**
 * @return True if the vehicle is a car of a consist that is cut off from its head: the head or a car between it and the head
 * has been destroyed, or cleared away since. A boxcar with no engine does not roll, and a barge with no tug does not drift.
 */
static bool G_Vehicle_Cut(const GameVehicle *v) {

  for (const GameVehicle *w = v; w->head != -1 && w->ahead != -1;) {

    const GameVehicle *before = &gameVehicles[w->ahead];
    if (!before->ent || !before->ent->inUse || before->ent->Think != G_Vehicle_Think || before->destroyed) {
      return true;
    }

    w = before;
  }

  return false;
}

/**
 * @return The speed that the vehicle may drive at, in metres a second, for what is before it: that from which it
 * could still stop short of the vehicle ahead, or a wreck, in the gap that is left between them. `wreck` says whether it is
 * a wreck that holds it, and `firm` whether what holds it is one that it is not to drive through, however long it waits:
 * a wreck, or the vehicle that it follows.
 */
static float G_Vehicle_Clearance(const GameVehicle *v, bool *wreck, bool *firm) {

  const Vec3 origin = v->ent->s.origin;
  const Vec3 forward = MakeVec3(cosf(Radians(v->yaw)), sinf(Radians(v->yaw)), 0.f);

  // it looks as far as it needs to stop in: a train at speed cannot stop short of what is forty metres ahead
  const float look = Maxf(G_VEHICLE_LOOK, v->cruise * v->cruise / (2.f * v->type->brake) + 10.f);

  float limit = FLT_MAX;
  *wreck = *firm = false;

  for (int32_t i = 0; i < PM_MAX_VEHICLES; i++) {

    const GameVehicle *w = &gameVehicles[i];
    if (w == v || !w->ent || !w->ent->inUse || w->ent->Think != G_Vehicle_Think) {
      continue;
    }

    // one that is parked is no one's way, but the one before it in its convoy is, where it has come to the end of its road,
    // and a car that was cut off from its engine is, where it stands
    if (!w->driving && !w->destroyed && !w->stranded && i != v->ahead) {
      continue;
    }

    const Vec3 rel = G_Vehicle_Flat(origin, w->ent->s.origin);
    const float ahead = Vec3_Dot(rel, forward);
    if (ahead <= 0.f || ahead > look) {
      continue;
    }

    // one in front, in its lane, and going its way, or the one that drives before it in its convoy, which it keeps to
    // round a bend; a wreck in its lane holds it whichever way that faced
    if (i != v->ahead) {
      const float across = fabsf(rel.x * forward.y - rel.y * forward.x);
      if (across > Minf(1.7f + .12f * ahead, 4.f)) {
        continue;
      }

      if (!w->destroyed && !w->stranded && cosf(Radians(w->yaw)) * forward.x + sinf(Radians(w->yaw)) * forward.y < .5f) {
        continue;
      }
    }

    const float gap = ahead - (v->type->length + w->type->length) * .5f - v->type->gap;
    float allowed = sqrtf((w->destroyed ? 0.f : w->speed * w->speed) + 2.f * v->type->brake * Maxf(gap, 0.f));

    // a car that is coupled drives at the pace of the one before it, closing up on it or falling back to its gap, which
    // it keeps after its own step, as the one before it takes its steps on its own tick
    if (w == G_Vehicle_Coupled(v)) {
      const float step = v->speed * PM_VEHICLE_INTERVAL * .001f;
      allowed = Minf(allowed, Maxf(w->speed + G_VEHICLE_COUPLING * (gap - step), 0.f));
    }

    if (allowed < limit) {
      limit = allowed;
      *wreck = w->destroyed;
      *firm = w->destroyed || w->stranded || i == v->ahead;
    }
  }

  return limit;
}

/**
 * @return How long, in milliseconds, the vehicle takes to turn round on the spot.
 */
static float G_Vehicle_TurnMillis(const GameVehicle *v) {
  return Maxf((float) G_VEHICLE_TURN_MILLIS, v->type->length * (float) G_VEHICLE_TURN_MILLIS_PER_METRE);
}

/**
 * @brief Turns the vehicle round where it must, on the spot: over a few seconds, it comes about and moves across the road
 * to the line that leads back, and drives on from there.
 */
static void G_Vehicle_Turn(GameVehicle *v) {

  const float k = Clampf((float) (gameLevel.time - v->turnStart) / G_Vehicle_TurnMillis(v), 0.f, 1.f);
  const float s = k * k * (3.f - 2.f * k);

  v->yaw = AngleMod(v->yawFrom + v->yawDelta * s);
  G_Vehicle_Place(v, Vec3_Mix(v->turnFrom, v->turnTo, s), v->yaw);

  if (k < 1.f) {
    return;
  }

  // it has come about, and is on the line that it turned to: it drives on from there, to the corner that it came from
  v->turning = false;
  v->speed = 0.f;
  v->legStart = v->turnTo;
  v->to = v->then;
  v->then = G_Vehicle_Pick(v, v->from, v->to);
  G_Vehicle_Plan(v);
}

/**
 * @brief Stands a train's locomotive or car `distance` metres from the corner `end`, where its line ends, along the way back
 * to the corner `to`, which it faces, and is to drive to.
 */
static void G_Train_Stand(GameVehicle *v, int32_t end, int32_t to, float distance) {

  v->from = end;
  v->to = to;
  v->numPicks = 0;
  v->then = G_Vehicle_Pick(v, end, to);
  v->legStart = gameCorners[end].origin;

  v->speed = 0.f;
  v->waitUntil = v->blockedSince = 0;
  v->stranded = false;

  // a car that was cut off thinks no more, until now
  if (!v->driving) {
    v->driving = true;
    v->moved = gameLevel.time;
    v->ent->nextThink = gameLevel.time + PM_VEHICLE_INTERVAL;
  }

  G_Vehicle_Plan(v);
  G_Vehicle_Advance(v, distance);

  Vec3 heading;
  const Vec3 point = G_Vehicle_Position(v, &heading);

  v->yaw = Degrees(atan2f(heading.y, heading.x));
  G_Vehicle_Place(v, point, v->yaw);
}

/**
 * @brief Sends the train that has stood its time at the end of its line back along it: its cars stay where they stand, each
 * now led by the one that was behind it, and its locomotive is put on at the other end of them. The cars that were cut off
 * from it on the way are put on again, behind the ones that it has, so that they do not stand in its way for the match.
 */
static void G_Train_Reverse(GameVehicle *head) {

  const int32_t end = head->from, slot = (int32_t) (head - gameVehicles);

  const int32_t back = G_Vehicle_Pick(head, -1, end);
  if (back == -1) {
    head->driving = false;
    return;
  }

  // the cars that it has left, from the one next to it
  GameVehicle *cars[G_MAX_CARS];
  int32_t numCars = 0;

  for (int32_t i = 0; i < PM_MAX_VEHICLES; i++) {

    GameVehicle *v = &gameVehicles[i];
    if (!G_Prop_IsInUse((const GameProp *) v, G_Vehicle_Think) || v->destroyed || v->head != slot) {
      continue;
    }

    int32_t j = numCars++;
    for (; j > 0 && cars[j - 1]->offset > v->offset; j--) {
      cars[j] = cars[j - 1];
    }
    cars[j] = v;
  }

  // how far each stands from the end of the line, where the locomotive is, which is where it is but for one that was cut off,
  // and how far the locomotive is to, past the last
  float distances[G_MAX_CARS], distance = 0.f;
  const GameVehicle *before = head;

  for (int32_t i = 0; i < numCars; i++) {
    if (cars[i]->stranded || G_Vehicle_Coupled(cars[i]) != before) {
      distance += (before->type->length + cars[i]->type->length) * .5f + cars[i]->type->gap;
    } else {
      distance += Vec3_Length(G_Vehicle_Flat(before->ent->s.origin, cars[i]->ent->s.origin));
    }
    distances[i] = distance;
    before = cars[i];
  }

  if (numCars) {
    distance += (before->type->length + head->type->length) * .5f + before->type->gap;
  }

  G_Train_Stand(head, end, back, distance);

  for (int32_t i = numCars - 1, ahead = slot; i >= 0; i--) {
    GameVehicle *v = cars[i];

    v->ahead = ahead;
    v->offset = distance - distances[i];
    G_Train_Stand(v, end, back, distances[i]);

    ahead = (int32_t) (v - gameVehicles);
  }
}

/**
 * @brief A driving vehicle's tick, every `PM_VEHICLE_INTERVAL`: it speeds up or slows down, as the leg, the corner ahead
 * and the traffic allow, drives on that far, and stands on the ground there.
 */
static void G_Vehicle_Drive(GameVehicle *v) {

  const float dt = Clampf((float) (gameLevel.time - v->moved) / 1000.f, 0.f, .25f);
  v->moved = gameLevel.time;

  if (v->turning) {
    G_Vehicle_Turn(v);
    return;
  }

  if (gameLevel.time < v->waitUntil) {
    v->speed = 0.f;
    return;
  }

  // a train that has stood its time at the end of its line, which is the corner that it came to and has no way on from, goes
  // back
  if (v->from == v->to && v->then == -1) {
    G_Train_Reverse(v);
    return;
  }

  // a car that is cut off from its head has nothing to pull it: it comes to a stand where it is, and stays there, unless its
  // train goes back for it
  const bool cut = G_Vehicle_Cut(v);

  // the corner ahead sets the speed that it must have by the time it is there, unless it is coupled to a car that has
  // driven it: that one has driven the speed of the leg and the bend, and it follows at its pace, which the coupling holds
  const bool coupled = G_Vehicle_Coupled(v) != NULL;

  float limit = coupled ? v->cruise : v->legSpeed;
  if (!cut && !coupled) {
    if (v->fillet) {
      limit = Minf(limit, v->bendSpeed);
    } else {
      const float room = Maxf(v->legLength - v->filletLength - v->legDistance, 0.f);
      limit = Minf(limit, sqrtf(v->bendSpeed * v->bendSpeed + 2.f * v->type->brake * room));
    }
  }

  // and what is before it, though a moving vehicle that has held it for long enough is driven through
  bool wreck, firm;
  float clear = G_Vehicle_Clearance(v, &wreck, &firm);

  if (clear < .3f && !firm) {
    if (!v->blockedSince) {
      v->blockedSince = gameLevel.time;
    }
    if (gameLevel.time - v->blockedSince > G_VEHICLE_PATIENCE) {
      clear = FLT_MAX;
    }
  } else if (clear >= .3f) {
    v->blockedSince = 0;
  }

  // it stops at once for a wreck that it has come up on, as for a wall, and not as it brakes for the traffic; and a car
  // that is cut off from its head stops at once too, with the cars before and behind it close, rather than run on into them
  const bool crash = (wreck || cut) && clear < limit;
  limit = cut ? 0.f : Minf(limit, clear);

  const float before = v->speed;
  v->speed = crash ? limit : Clampf(limit, before - v->type->brake * dt, before + v->type->accel * dt);

  G_Vehicle_Advance(v, (before + v->speed) * .5f * dt);

  if (!v->driving || v->turning) {
    return;
  }

  Vec3 heading;
  const Vec3 point = G_Vehicle_Position(v, &heading);

  // it follows the way it heads, as fast as its wheels turn it
  const float yaw = Degrees(atan2f(heading.y, heading.x));
  const float turn = G_VEHICLE_TURN_RATE * dt;
  v->yaw = AngleMod(v->yaw + Clampf(AngleDelta(v->yaw, yaw), -turn, turn));

  G_Vehicle_Place(v, point, v->yaw);

  // it has stopped: a target, and a wreck's kin to the traffic that comes up behind it
  if (cut && v->speed <= 0.f) {
    v->stranded = true;
    v->driving = false;
  }
}

/**
 * @see g_aces.h
 */
Cvar *g_vehicleLog;

/**
 * @brief Logs where the vehicle is and what it is doing, as `g_vehicleLog` asks: every that many milliseconds, and once more
 * where its road ends. The line is `VEHICLE <time> <entity> <type> <head> <x> <y> <z> <speed> <state> <from> <to> <dz>
 * <rz>`: `head` is the entity of the engine of a train, whose car this is, or -1; the state is `drive`; `wait` at a
 * corner that makes it, or of a train at the end of its line; `turn` at the end of a road; `front` where it turns round because the road goes on to ground
 * that is not its own; `held` for the traffic before it; `stopped` where nothing is said to hold it; or `end` at the end
 * of its road; `from` and `to` are the corners of its leg; `dz` is how far it stands above the ground that is within 60
 * metres of it, or below it where that is negative, or 999 where there is none; and `rz` is how far the road's own
 * height there is above where it stands, which is how far off the ground the road's corners are, where the ground was
 * found within reach of them.
 */
static void G_Vehicle_Log(GameVehicle *v) {

  if (g_vehicleLog->integer <= 0 || (v->driving && gameLevel.time - v->logged < (uint32_t) g_vehicleLog->integer)) {
    return;
  }

  v->logged = gameLevel.time;

  const GameEntity *ent = v->ent;

  const char *state = "drive";
  if (!v->driving) {
    state = "end";
  } else if (v->turning) {
    state = "turn";

    // it turns round at the front, where the road goes on to ground that is not its own, and not only where it ends
    if (v->from != -1) {
      const GameCorner *at = &gameCorners[v->from];
      for (int32_t i = 0; i < at->numLinks; i++) {
        if (!G_Vehicle_Allowed(v, gameCorners[at->links[i]].origin)) {
          state = "front";
        }
      }
    }
  } else if (gameLevel.time < v->waitUntil) {
    state = "wait";
  } else if (v->blockedSince) {
    state = "held";
  } else if (v->speed < .05f) {
    state = "stopped";
  }

  const Vec3 origin = ent->s.origin;
  const CollisionTrace tr = gi.Trace(Vec3_Fmaf(origin, 60.f, Vec3_Up()), Vec3_Fmaf(origin, -60.f, Vec3_Up()), Box3_Zero(), ent,
                                     CONTENTS_MASK_SOLID);
  const float dz = tr.fraction == 1.f ? 999.f : origin.z - tr.end.z;

  const int32_t head = v->head != -1 && gameVehicles[v->head].ent ? (int32_t) gameVehicles[v->head].ent->s.number : -1;

  gi.Print("VEHICLE %u %d %s %d %.1f %.1f %.1f %.2f %s %s %s %.1f %.1f\n", gameLevel.time, (int32_t) ent->s.number, v->type->name,
           head, origin.x, origin.y, origin.z, v->speed, state, v->from != -1 ? gameCorners[v->from].name : "-",
           v->to != -1 ? gameCorners[v->to].name : "-", dz, v->roadZ - origin.z);
}

/**
 * @see g_aces.h
 */
void G_Vehicle_Think(GameEntity *ent) {

  GameVehicle *v = G_Vehicle(ent);
  if (!v) {
    return;
  }

  if (!v->destroyed) {
    if (v->driving) {
      G_Vehicle_Drive(v);
      G_Vehicle_Log(v);

      if (v->driving) {
        ent->nextThink = gameLevel.time + PM_VEHICLE_INTERVAL;
      }
    }
    return;
  }

  // a vessel goes down by the head, listing, for a time, and then lies there
  if (v->type->kind == PM_VEHICLE_WATER && gameLevel.time - v->time < G_VESSEL_SINK_MILLIS) {

    const float k = (float) (gameLevel.time - v->time) / G_VESSEL_SINK_MILLIS;
    const float s = k * k * (3.f - 2.f * k);
    const float height = v->type->bounds.maxs.z - v->type->bounds.mins.z;

    ent->s.origin.z = v->floated.z - G_VESSEL_SINK_DEPTH * height * s;
    ent->s.angles.z = ((ent->s.number & 1) ? 1.f : -1.f) * G_VESSEL_SINK_LIST * s;
    ent->s.angles.x = G_VESSEL_SINK_LIST * .5f * s;
    gi.LinkEntity(ent);

    ent->nextThink = gameLevel.time + PM_VEHICLE_INTERVAL;
    return;
  }

  // the sinking is done: its flames are put out at their time
  if (v->type->kind == PM_VEHICLE_WATER && ent->nextThink <= gameLevel.time && (ent->s.effects & EF_ENGINE_FIRE) &&
      gameLevel.time - v->time < G_VEHICLE_FIRE_MILLIS) {
    ent->nextThink = v->time + G_VEHICLE_FIRE_MILLIS;
    return;
  }

  // its flames die, and it smoulders on until it is cleared away
  if (ent->s.effects & EF_ENGINE_FIRE) {
    ent->s.effects &= ~EF_ENGINE_FIRE;
    ent->nextThink = v->time + G_VEHICLE_WRECK_MILLIS;
    return;
  }

  G_FreeEntity(ent);
}

/**
 * @return The speed that the entity's `speed` key sets, in metres a second, or 0 if it sets none.
 */
static float G_Vehicle_Speed(const GameEntity *ent) {

  const Entity *speed = gi.EntityValue(ent->def, "speed");

  return (speed->parsed & ENTITY_FLOAT) && speed->value > 0.f ? speed->value : 0.f;
}

/**
 * @brief Loads the type that `name` names, which stands on what the entity's class does. The entity is freed if there is
 * none.
 * @return The type, or `NULL` if the entity was dropped.
 */
static const PMoveVehicle *G_Vehicle_Type(GameEntity *ent, PMoveVehicleKind kind, const char *name) {

  if (!*name) {
    G_Warn("%s @ %s has no vehicle: dropped\n", ent->classname, vtos(ent->s.origin));
    G_FreeEntity(ent);
    return NULL;
  }

  const PMoveFiles files = G_Vehicle_Files();

  const PMoveVehicle *type = Pm_LoadVehicle(name, &files);
  if (!type) {
    G_Warn("%s @ %s: no vehicle by the name %s: dropped\n", ent->classname, vtos(ent->s.origin), name);
    G_FreeEntity(ent);
    return NULL;
  }

  // a class is what its type stands on
  if (type->kind != kind) {
    static const char *stands[] = { "a road", "a rail", "the water" };
    G_Warn("%s @ %s is a %s, which stands on %s: dropped\n", ent->classname, vtos(ent->s.origin), type->title,
           stands[type->kind]);
    G_FreeEntity(ent);
    return NULL;
  }

  return type;
}

/**
 * @brief Makes a vehicle of the type, of the entity: one car of a consist, or the whole of a vehicle that is on its own. The
 * entity is freed if it is dropped.
 * @param first True for a vehicle that is on its own, or the first of a consist, which has the health and the points that
 * the entity's keys give it; the cars behind it share its keys, and have their types'.
 * @return The vehicle, or `NULL` if it was dropped.
 */
static GameVehicle *G_Vehicle_Make(GameEntity *ent, const GameTeam *team, const PMoveVehicle *type, bool first) {

  GameVehicle *v = (GameVehicle *) G_Prop_Slot((GameProp *) gameVehicles, sizeof(*gameVehicles), PM_MAX_VEHICLES, ent, G_Vehicle_Think);
  if (!v) {
    G_Warn("Too many vehicles: %s @ %s\n", ent->classname, vtos(ent->s.origin));
    G_FreeEntity(ent);
    return NULL;
  }

  const int32_t teamId = team ? team->id : TEAM_NONE;
  if (gameLevel.teams && !Pm_VehicleServes(type, teamId)) {
    G_Warn("%s @ %s is a %s, which %s did not use\n", ent->classname, vtos(ent->s.origin), type->title,
           team ? team->name : "a civilian");
  }

  const char *model = Pm_VehicleModel(type);
  if (!gi.FileExists(model)) {
    G_Warn("%s @ %s has no model, %s: dropped\n", ent->classname, vtos(ent->s.origin), model);
    G_FreeEntity(ent);
    return NULL;
  }

  memset(v, 0, sizeof(*v));
  v->ent = ent;
  v->team = team;
  v->type = type;
  v->points = first ? G_EntityPoints(ent, type->points) : type->points;

  Str_Copy(v->objective, gi.EntityValue(ent->def, "objective")->string, sizeof(v->objective));
  G_Objective_Ref(v->objective);

  // where it drives, and how fast, if it does: the corner that it drives to first, and its convoy
  Str_Copy(v->target, gi.EntityValue(ent->def, "target")->string, sizeof(v->target));
  Str_Copy(v->group, gi.EntityValue(ent->def, "group")->string, sizeof(v->group));

  const float speed = G_Vehicle_Speed(ent);
  v->cruise = speed > 0.f ? speed : type->speed;
  v->ahead = v->head = v->from = v->to = v->then = v->ground = -1;
  v->yaw = ent->s.angles.y;
  v->lane = type->kind == PM_VEHICLE_ROAD ? G_VEHICLE_LANE : 0.f;
  v->phase = (float) ent->s.number * 1.7f;

  if (!G_Vehicle_Settle(ent, type, ent->s.angles.y, true)) {
    G_Warn("%s @ %s has no %s, or none that is level, beneath it\n", ent->classname, vtos(ent->s.origin),
           type->kind == PM_VEHICLE_WATER ? "water" : "ground");
    ent->s.angles = MakeVec3(0.f, ent->s.angles.y, 0.f);
  }

  const Entity *health = gi.EntityValue(ent->def, "health");

  ent->s.model1 = gi.ModelIndex(model);
  ent->s.VEHICLE_SKIN = team ? (uint8_t) (team->id + 1) : VEHICLE_SKIN_CIVILIAN;

  ent->bounds = Mat4_TransformBounds(Mat4_FromRotationTranslationScale(ent->s.angles, Vec3_Zero(), 1.f), type->bounds);
  ent->solid = SOLID_DEAD;
  ent->moveType = MOVE_TYPE_NONE;
  ent->maxHealth = ent->health = first && (health->parsed & ENTITY_INTEGER) && health->integer > 0 ? health->integer : type->health;
  ent->takeDamage = true;
  ent->Think = G_Vehicle_Think;
  ent->nextThink = 0;

  gi.LinkEntity(ent);

  G_Debug("%s @ %s is a %s, entity %d\n", ent->classname, vtos(ent->s.origin), type->title, (int32_t) ent->s.number);

  return v;
}

/**
 * @brief Spawns a vehicle of the kind that its class stands for, of the type its `vehicle` key names, or the cars of
 * the train or the tow that its `consist` names, each an entity of its own: the first is this one, and the rest stand
 * behind it, their bumpers a gap apart, along the way that it faces, and each keeps its gap to the one before it as it drives.
 */
static void G_Vehicle_Spawn(GameEntity *ent, const GameTeam *team, PMoveVehicleKind kind) {

  char consist[256];
  Str_Copy(consist, gi.EntityValue(ent->def, "consist")->string, sizeof(consist));

  if (strlen(gi.EntityValue(ent->def, "consist")->string) >= sizeof(consist)) {
    G_Warn("%s @ %s: the consist is longer than %d characters, and is cut short\n", ent->classname, vtos(ent->s.origin),
           (int32_t) sizeof(consist) - 1);
  }

  const char *names[G_MAX_CARS];
  int32_t numNames = 0;

  char *save = NULL;
  char *word = Str_Tokenize(consist, " ", &save);
  for (; word && numNames < G_MAX_CARS; word = Str_Tokenize(NULL, " ", &save)) {
    names[numNames++] = word;
  }

  if (word) {
    G_Warn("%s @ %s: the consist has more than %d cars, and the rest are left off\n", ent->classname, vtos(ent->s.origin),
           G_MAX_CARS);
  }

  if (!numNames) {
    names[numNames++] = gi.EntityValue(ent->def, "vehicle")->string;
  }

  const PMoveVehicle *type = G_Vehicle_Type(ent, kind, names[0]);

  GameVehicle *head = type ? G_Vehicle_Make(ent, team, type, true) : NULL;
  if (!head || numNames == 1) {
    return;
  }

  head->consist = true;

  Vec3 forward;
  Vec3_Vectors(MakeVec3(0.f, ent->s.angles.y, 0.f), &forward, NULL, NULL);

  // each car stands behind the last, along the line that the first faces, a coupling or a towline apart
  const int32_t slot = (int32_t) (head - gameVehicles);
  GameVehicle *cars[G_MAX_CARS] = { head };
  int32_t numCars = 1;
  float offset = 0.f;

  for (int32_t i = 1; i < numNames; i++) {

    const GameVehicle *before = cars[numCars - 1];

    GameEntity *car = G_AllocEntity(ent->classname);
    car->def = ent->def;
    car->s.angles = ent->s.angles;
    car->s.origin = ent->s.origin;

    type = G_Vehicle_Type(car, kind, names[i]);
    if (!type) {
      continue;
    }

    const float gap = (before->type->length + type->length) * .5f + type->gap;
    car->s.origin = Vec3_Fmaf(ent->s.origin, -(offset + gap), forward);

    GameVehicle *v = G_Vehicle_Make(car, team, type, false);
    if (!v) {
      continue;
    }

    offset += gap;

    v->head = slot;
    v->ahead = (int32_t) (before - gameVehicles);
    v->offset = offset;
    cars[numCars++] = v;
  }

  // a train runs at the pace of its slowest car, and a tow of its slowest, unless the scenario says how fast
  if (!G_Vehicle_Speed(ent)) {
    float cruise = FLT_MAX;
    for (int32_t i = 0; i < numCars; i++) {
      cruise = Minf(cruise, cars[i]->cruise);
    }
    for (int32_t i = 0; i < numCars; i++) {
      cars[i]->cruise = cruise;
    }
  }
}

/**
 * @see g_aces.h
 */
void G_InitVehicles(void) {

  for (int32_t i = 0; i < PM_MAX_VEHICLES; i++) {

    GameVehicle *v = &gameVehicles[i];
    if (!G_Prop_IsInUse((const GameProp *) v, G_Vehicle_Think)) {
      continue;
    }

    GameEntity *ent = v->ent;

    // the one that drives before it in its convoy is the nearest before it in the table, of its group
    if (*v->group) {
      for (int32_t j = i - 1; j >= 0 && v->ahead == -1; j--) {
        if (gameVehicles[j].ent && gameVehicles[j].ent->inUse && !Str_Compare(gameVehicles[j].group, v->group)) {
          v->ahead = j;
        }
      }
    }

    if (!*v->target) {
      continue;
    }

    const int32_t first = G_Corner(v->target);
    if (first == -1) {
      G_Warn("%s @ %s drives to %s, which no corner is named: it is parked\n", ent->classname, vtos(ent->s.origin), v->target);
      continue;
    }

    if (gameCorners[first].kind != v->type->kind) {
      G_Warn("%s @ %s is a %s, which does not drive on the net of %s: it is parked\n", ent->classname, vtos(ent->s.origin),
             v->type->title, v->target);
      continue;
    }

    // a team's vehicle keeps to its team's ground, and a civilian to the ground that it began on
    v->ground = v->team ? v->team->id + 1 : G_GroundTeam(ent->s.origin);

    v->driving = true;
    // as it was set down it came from the corner that lies most behind it, if any does, and goes on from there
    v->legStart = ent->s.origin;
    v->to = first;
    v->from = -1;

    const GameCorner *c = &gameCorners[first];
    const Vec3 ahead = G_Vehicle_Flat(v->legStart, c->origin);
    float behind = 0.f;

    for (int32_t j = 0; j < c->numLinks; j++) {
      const float side = Vec3_Dot(ahead, G_Vehicle_Flat(c->origin, gameCorners[c->links[j]].origin));
      if (side < behind) {
        behind = side;
        v->from = c->links[j];
      }
    }

    v->then = G_Vehicle_Pick(v, v->from, first);
    G_Vehicle_Plan(v);

    // each on its own frame of four, so that each carries a quarter of them
    v->moved = gameLevel.time;
    ent->nextThink = gameLevel.time + PM_VEHICLE_INTERVAL + (i % 4) * (PM_VEHICLE_INTERVAL / 4);
  }
}

/*QUAKED func_vehicle (0 .5 .5) (-3 -1.2 0) (3 1.2 2.6)
 Aces: a vehicle on a road: a lorry, a staff car or a horse wagon, as scenery that makes the roads and the villages seem lived in, and a prize. Place it on the ground, and name its `vehicle`, the type of `models/vehicles/<name>/vehicle.json`: the game stands it on the ground under each of its wheels, and turns it to its angle. This one is a civilian's, and its destruction scores for no one, but it is told; func_vehicle_team1 is the Entente's and func_vehicle_team2 the Central Powers', each in its army's colour, with its team's marking on its roof, so that a pilot knows them from a civilian's at a glance. It is in no one's way: an aircraft taxis and flies through it. A bullet that strikes it damages it, as does a bomb that bursts within its blast, and when its health is gone it goes up, burns for half a minute, smoulders, and is cleared away after a minute. Under half its health it smokes. Destroying one of a team's scores for the enemy pilot who did it the most damage, its type's points or its own `points`, and an assist's for any other enemy pilot who damaged it, and costs a pilot who destroys their own team's what a team kill does, so far as g_friendlyFire lets their fire damage it. It may count toward an objective by its `objective` key.

 -------- Keys --------
 vehicle : The type, by the name of its directory, e.g. "lorry". It must be one that stands on a road. Required.
 angle : The way its front points, in degrees (default 0, east).
 health : How much damage it takes before it is destroyed (default its type's).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default its type's; a civilian's scores none).
 objective : The name of the func_objective that it counts toward, by its name: each destruction by an enemy pilot or team is progress toward the objective, which scores the objective's points. Unset, it counts toward none.
 target : The targetname of the path_corner that it drives to first: it drives the road that the corners make, on its right, a quarter of the corners' `width` from them (default two and a half metres), round every corner and slowing for the bends, stops at a corner that has a wait, and takes one of the roads at a fork, but never the one that it came by. Unset, it is parked. It keeps to its team's ground, as the chart's teams.dat has it, and comes about, to drive back, at the front and where its road ends; a civilian keeps to the ground that it began on. It waits behind a vehicle that is before it, and behind a wreck until it is cleared away.
 group : The name of its convoy: the vehicles of one group that drive one road, the first in the file at the head, each keeping its gap to the one before it, which it follows round a bend.
 speed : How fast it drives on its way, in metres a second (default its type's).
*/
void G_func_vehicle(GameEntity *ent, const GameTeam *team) {
  G_Vehicle_Spawn(ent, team, PM_VEHICLE_ROAD);
}

/*QUAKED func_train (0 .5 .5) (-4 -1.35 0) (4 1.35 3.4)
 Aces: a car or a locomotive of a train, which stands on a rail: a box wagon, in the type that its `vehicle` names. Place it on the rail, its origin on the rail's head midway between its axles: the game stands it on the ground under each of its wheels and turns it to its angle. This one is a civilian's, and its destruction scores for no one, but it is told; func_train_team1 is the Entente's and func_train_team2 the Central Powers'. It is as func_vehicle is in everything else: shot and bombed, destroyed, burning, scored and counted toward its `objective`. Quetoo's func_train, a platform that follows path_corners, is not Aces's, which has no use for one, and takes its name.

 -------- Keys --------
 vehicle : The type, by the name of its directory, e.g. "railcar". It must be one that stands on a rail. Required, unless `consist` names the types.
 angle : The way its front points, in degrees (default 0, east).
 health : How much damage it takes before it is destroyed (default its type's).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default its type's; a civilian's scores none).
 objective : The name of the func_objective that it counts toward, by its name. Unset, it counts toward none.
 consist : The types of a train's cars in order, separated by spaces, e.g. "locomotive railcar railcar": the first is this entity, which the others stand behind, a coupling's gap apart along the way that it faces, each an entity of its own, destroyed and scored apart, with this one's team, objective, target and speed. The cars start on a straight line behind the first, along its angle, and not along the rail, and come onto it as the train drives: place the first at least the train's length from the end of its rail, which is half its own length and the length and coupling gap of each car behind it, with straight rail behind it for that length. A train runs at the pace of its slowest car, and keeps its gap round a bend. Where its rail ends it stands for two minutes, and then goes back, its locomotive put on at the other end of its cars, and so back and forth for the match. When a car is destroyed the cars behind it are cut off from the locomotive: they stop at once, and stay where they stand, targets, as a boxcar with no engine does not roll; the cars before it drive on, another train that comes up behind waits, as it does for a wreck, and the locomotive has them on again when it next goes back. When the locomotive is destroyed, its cars stand for the match. A consist is sixteen cars or fewer, and no more than 255 characters: a longer one is cut short, with a warning in the log. "vehicle" is then not needed.
 target : The targetname of the path_corner that it drives to first, on the net of rails: it drives the chain, stops at a corner that has a wait, and takes one of the rails at a switch, but never the one that it came by. Unset, it stands.
 group : The name of its convoy, for cars that are not a consist's.
 speed : How fast it drives, in metres a second (default the slowest car's type's).
*/
void G_func_train_Aces(GameEntity *ent, const GameTeam *team) {
  G_Vehicle_Spawn(ent, team, PM_VEHICLE_RAIL);
}

/*QUAKED func_vessel (0 .5 .5) (-19 -2.5 -1.6) (19 2.5 3)
 Aces: a vessel on a river or a canal: a barge, a tug or a steamer, moored. Place it on the water, its origin on the waterline amidships, and name its `vehicle`: the game floats it on the water's surface, turned to its angle. This one is a civilian's, and its destruction scores for no one, but it is told; func_vessel_team1 is the Entente's and func_vessel_team2 the Central Powers'. It is as func_vehicle is in everything else: shot and bombed, destroyed, burning, scored and counted toward its `objective`, so that a convoy of barges on a river is a mission.

 -------- Keys --------
 vehicle : The type, by the name of its directory, e.g. "barge". It must be one that floats. Required, unless `consist` names the types.
 angle : The way its bow points, in degrees (default 0, east).
 health : How much damage it takes before it is destroyed (default its type's).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default its type's; a civilian's scores none).
 objective : The name of the func_objective that it counts toward, by its name. Unset, it counts toward none.
 consist : The types of a tow in order, separated by spaces, e.g. "tug barge barge": the first is this entity, and the others lie behind it along the way that it faces, a towline apart, each an entity of its own, destroyed and scored apart. The vessels start on a straight line behind the first, along its angle, and not along the river, and come onto it as the tow sails: place the first at least the tow's length from the end of its river, which is half its own length and the length and towline of each vessel behind it, with a straight reach behind it for that length. A tow sails at the pace of its slowest vessel, and never turns round. When a vessel is destroyed, those behind it are cut off from the tug: they stop at once, and stay where they lie for the match, as a barge with no tug does not drift. A consist is sixteen vessels or fewer, and no more than 255 characters: a longer one is cut short, with a warning in the log. "vehicle" is then not needed.
 target : The targetname of the path_corner that it sails to first, on the net of rivers: it follows the chain and takes one of the branches where the river forks, but never the one that it came by; a lone vessel turns round at a river's end, slowly. Unset, it is moored.
 group : The name of its convoy, for vessels that are not a consist's.
 speed : How fast it sails, in metres a second (default its type's). It bobs as it makes way, and goes down by the head, over twenty seconds, when it is destroyed.
*/
void G_func_vessel(GameEntity *ent, const GameTeam *team) {
  G_Vehicle_Spawn(ent, team, PM_VEHICLE_WATER);
}
