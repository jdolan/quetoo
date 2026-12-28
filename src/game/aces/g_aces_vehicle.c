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
 * @brief How far, in metres, above and below its origin the game looks for the ground beneath a wheel: the origin of
 * a vehicle is placed on the ground, and a wheel on a slope is a metre above or below it. A trace from higher up would
 * find a roof or a tree's crown, and carry the vehicle up on it.
 */
#define G_VEHICLE_REACH_UP 1.5f
#define G_VEHICLE_REACH_DOWN 4.f

/**
 * @brief The steepest, in degrees, that a vehicle is stood: a steeper one is a wheel on a roof or in a ditch.
 */
#define G_VEHICLE_MAX_PITCH 40.f

/**
 * @see g_aces.h
 */
GameVehicle gameVehicles[G_MAX_VEHICLES];

/**
 * @see g_aces.h
 */
GameVehicle *G_Vehicle(const GameEntity *ent) {

  if (ent->Think != G_Vehicle_Think) {
    return NULL;
  }

  for (int32_t i = 0; i < G_MAX_VEHICLES; i++) {
    if (gameVehicles[i].ent == ent) {
      return &gameVehicles[i];
    }
  }

  return NULL;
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
 * @return False if there is nothing under it.
 */
static bool G_Vehicle_Settle(GameEntity *ent, const PMoveVehicle *type, float yaw) {

  const bool water = type->kind == PM_VEHICLE_WATER;
  const int32_t mask = water ? CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID : CONTENTS_MASK_SOLID;

  const Vec3 origin = ent->s.origin;

  Vec3 forward, right, up;
  Vec3_Vectors(MakeVec3(0.f, yaw, 0.f), &forward, &right, &up);

  // its wheels, front left and right, and rear left and right: a vessel has one place, and is level
  const float ahead = type->wheelbase * .5f, abeam = type->track * .5f;
  const float x[4] = { ahead, ahead, -ahead, -ahead };
  const float y[4] = { abeam, -abeam, abeam, -abeam };

  Vec3 contacts[4];
  float sum = 0.f;

  for (int32_t i = 0; i < 4; i++) {
    const Vec3 point = Vec3_Fmaf(Vec3_Fmaf(origin, x[i], forward), -y[i], right);

    const CollisionTrace tr = gi.Trace(Vec3_Fmaf(point, G_VEHICLE_REACH_UP, up), Vec3_Fmaf(point, -G_VEHICLE_REACH_DOWN, up),
                                       Box3_Zero(), ent, mask);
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

  ent->s.origin.z = sum * .25f;
  ent->s.angles = MakeVec3(0.f, yaw, 0.f);

  if (water) {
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

  ent->s.angles = Vec3_EulerVectors(f, r, u);

  if (fabsf(ent->s.angles.x) > G_VEHICLE_MAX_PITCH) {
    G_Warn("%s @ %s stands at %.0f degrees\n", ent->classname, vtos(origin), ent->s.angles.x);
  }

  return true;
}

/**
 * @brief Tells the clients of a blast: the middle of the thing that went up, and its half extents east to west and north
 * to south.
 */
static void G_Vehicle_Blast(const GameEntity *ent) {

  const Vec3 middle = Box3_Center(ent->absBounds);
  const Vec3 half = Vec3_Scale(Box3_Size(ent->absBounds), .5f);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_VEHICLE_DESTROYED);
  gi.WritePosition(middle);
  gi.WriteByte((int32_t) Clampf(half.x, 1.f, 255.f));
  gi.WriteByte((int32_t) Clampf(half.y, 1.f, 255.f));
  gi.Multicast(middle, MULTICAST_PHS);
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

  bool own;
  GameClient *cl = G_ScoreDestruction(v->damage, v->team, v->points, blow, &own);
  if (!cl) {
    return;
  }

  if (own) {
    gi.BroadcastPrint(PRINT_HIGH, "%s destroyed their own team's %s\n", cl->persistent.netName, title);
  } else {
    gi.BroadcastPrint(PRINT_HIGH, "%s destroyed an enemy %s\n", cl->persistent.netName, title);

    G_Objective_Event(v->objective, cl->persistent.team, cl);
  }
}

/**
 * @brief Destroys the vehicle: it goes up, and burns where it stands. Its destruction is scored, once.
 */
static void G_Vehicle_Destroy(GameVehicle *v, GameClient *blow) {

  GameEntity *ent = v->ent;

  v->destroyed = true;
  v->time = gameLevel.time;

  // it is no more to be shot at, nor to be scored again, and is as a wreck is
  ent->solid = SOLID_NOT;
  ent->takeDamage = false;
  ent->s.VEHICLE_SKIN = VEHICLE_SKIN_WRECK;
  ent->s.effects = EF_ENGINE_FIRE | EF_ENGINE_SMOKE;
  ent->nextThink = gameLevel.time + G_VEHICLE_FIRE_MILLIS;

  gi.LinkEntity(ent);

  G_Vehicle_Blast(ent);

  G_Vehicle_Score(v, blow);
}

/**
 * @see g_aces.h
 */
void G_Vehicle_Damage(GameVehicle *v, GameDamage *dmg) {

  GameEntity *ent = v->ent;
  GameClient *attacker = dmg->attacker ? dmg->attacker->client : NULL;

  int32_t damage = dmg->damage;
  dmg->damage = 0;

  if (v->destroyed) {
    return;
  }

  // its own team's damage it as `g_friendlyFire` allows, as they do a gun or an aircraft of it
  damage = (int32_t) ceilf(damage * G_FriendlyFire(v->team, G_AttackerTeam(dmg->attacker)));
  if (damage <= 0) {
    return;
  }

  if (attacker) {
    v->damage[attacker->ps.client] += damage;
  }

  ent->health -= damage;

  if (ent->health <= 0) {
    G_Vehicle_Destroy(v, attacker);
  } else if (ent->health * 2 < ent->maxHealth) {
    // under half its health, it smokes
    ent->s.effects |= EF_ENGINE_SMOKE;
  }
}

/**
 * @see g_aces.h
 */
void G_Vehicle_Think(GameEntity *ent) {

  const GameVehicle *v = G_Vehicle(ent);
  if (!v || !v->destroyed) {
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
 * @brief Spawns a vehicle of the kind that its class stands for, of the type its `vehicle` key names.
 */
static void G_Vehicle_Spawn(GameEntity *ent, const GameTeam *team, PMoveVehicleKind kind) {

  // an entry of an earlier level, or of this entity's own, is not this vehicle's
  GameVehicle *v = NULL;
  for (int32_t i = 0; i < G_MAX_VEHICLES; i++) {
    if (gameVehicles[i].ent == ent) {
      memset(&gameVehicles[i], 0, sizeof(gameVehicles[i]));
    }
  }
  for (int32_t i = 0; i < G_MAX_VEHICLES && !v; i++) {
    const GameVehicle *q = &gameVehicles[i];
    if (!q->ent || !q->ent->inUse || q->ent->Think != G_Vehicle_Think) {
      v = &gameVehicles[i];
    }
  }

  if (!v) {
    G_Warn("Too many vehicles: %s @ %s\n", ent->classname, vtos(ent->s.origin));
    G_FreeEntity(ent);
    return;
  }

  const char *name = gi.EntityValue(ent->def, "vehicle")->string;
  if (!*name) {
    G_Warn("%s @ %s has no vehicle: dropped\n", ent->classname, vtos(ent->s.origin));
    G_FreeEntity(ent);
    return;
  }

  const PMoveFiles files = G_Vehicle_Files();

  const PMoveVehicle *type = Pm_LoadVehicle(name, &files);
  if (!type) {
    G_Warn("%s @ %s: no vehicle by the name %s: dropped\n", ent->classname, vtos(ent->s.origin), name);
    G_FreeEntity(ent);
    return;
  }

  // a class is what its type stands on
  if (type->kind != kind) {
    static const char *stands[] = { "a road", "a rail", "the water" };
    G_Warn("%s @ %s is a %s, which stands on %s: dropped\n", ent->classname, vtos(ent->s.origin), type->title,
           stands[type->kind]);
    G_FreeEntity(ent);
    return;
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
    return;
  }

  memset(v, 0, sizeof(*v));
  v->ent = ent;
  v->team = team;
  v->type = type;
  v->points = G_EntityPoints(ent, type->points);

  Str_Copy(v->objective, gi.EntityValue(ent->def, "objective")->string, sizeof(v->objective));
  G_Objective_Ref(v->objective);

  if (!G_Vehicle_Settle(ent, type, ent->s.angles.y)) {
    G_Warn("%s @ %s has no %s beneath it\n", ent->classname, vtos(ent->s.origin), type->kind == PM_VEHICLE_WATER ? "water" : "ground");
    ent->s.angles = MakeVec3(0.f, ent->s.angles.y, 0.f);
  }

  const Entity *health = gi.EntityValue(ent->def, "health");

  ent->s.model1 = gi.ModelIndex(model);
  ent->s.VEHICLE_SKIN = team ? (uint8_t) (team->id + 1) : VEHICLE_SKIN_CIVILIAN;

  ent->bounds = Mat4_TransformBounds(Mat4_FromRotationTranslationScale(ent->s.angles, Vec3_Zero(), 1.f), type->bounds);
  ent->solid = SOLID_DEAD;
  ent->moveType = MOVE_TYPE_NONE;
  ent->maxHealth = ent->health = (health->parsed & ENTITY_INTEGER) && health->integer > 0 ? health->integer : type->health;
  ent->takeDamage = true;
  ent->Think = G_Vehicle_Think;
  ent->nextThink = 0;

  gi.LinkEntity(ent);

  G_Debug("%s @ %s is a %s, entity %d\n", ent->classname, vtos(ent->s.origin), type->title, (int32_t) ent->s.number);
}

/*QUAKED func_vehicle (0 .5 .5) (-3 -1.2 0) (3 1.2 2.6)
 Aces: a vehicle on a road: a lorry, a staff car or a horse wagon, as scenery that makes the roads and the villages seem lived in, and a prize. Place it on the ground, and name its `vehicle`, the type of `models/vehicles/<name>/vehicle.json`: the game stands it on the ground under each of its wheels, and turns it to its angle. This one is a civilian's, and its destruction scores for no one, but it is told; func_vehicle_team1 is the Entente's and func_vehicle_team2 the Central Powers', each in its army's colour, with its team's marking on its roof, so that a pilot knows them from a civilian's at a glance. It is in no one's way: an aircraft taxis and flies through it. A bullet that strikes it damages it, as does a bomb that bursts within its blast, and when its health is gone it goes up, burns for half a minute, smoulders, and is cleared away after a minute. Under half its health it smokes. Destroying one of a team's scores for the enemy pilot who did it the most damage, its type's points or its own `points`, and an assist's for any other enemy pilot who damaged it, and costs a pilot who destroys their own team's what a team kill does, so far as g_friendlyFire lets their fire damage it. It may count toward an objective by its `objective` key.

 -------- Keys --------
 vehicle : The type, by the name of its directory, e.g. "lorry". It must be one that stands on a road. Required.
 angle : The way its front points, in degrees (default 0, east).
 health : How much damage it takes before it is destroyed (default its type's).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default its type's; a civilian's scores none).
 objective : The name of the func_objective that it counts toward, by its name: each destruction by an enemy pilot or team is progress toward the objective, which scores the objective's points. Unset, it counts toward none.
*/
void G_func_vehicle(GameEntity *ent, const GameTeam *team) {
  G_Vehicle_Spawn(ent, team, PM_VEHICLE_ROAD);
}

/*QUAKED func_train (0 .5 .5) (-4 -1.35 0) (4 1.35 3.4)
 Aces: a car or a locomotive of a train, which stands on a rail: a box wagon, in the type that its `vehicle` names. Place it on the rail, its origin on the rail's head midway between its axles: the game stands it on the ground under each of its wheels and turns it to its angle. This one is a civilian's, and its destruction scores for no one, but it is told; func_train_team1 is the Entente's and func_train_team2 the Central Powers'. It is as func_vehicle is in everything else: shot and bombed, destroyed, burning, scored and counted toward its `objective`. Quetoo's func_train, a platform that follows path_corners, is not Aces's, which has no use for one, and takes its name.

 -------- Keys --------
 vehicle : The type, by the name of its directory, e.g. "railcar". It must be one that stands on a rail. Required.
 angle : The way its front points, in degrees (default 0, east).
 health : How much damage it takes before it is destroyed (default its type's).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default its type's; a civilian's scores none).
 objective : The name of the func_objective that it counts toward, by its name. Unset, it counts toward none.
*/
void G_func_train_Aces(GameEntity *ent, const GameTeam *team) {
  G_Vehicle_Spawn(ent, team, PM_VEHICLE_RAIL);
}

/*QUAKED func_vessel (0 .5 .5) (-19 -2.5 -1.6) (19 2.5 3)
 Aces: a vessel on a river or a canal: a barge, a tug or a steamer, moored. Place it on the water, its origin on the waterline amidships, and name its `vehicle`: the game floats it on the water's surface, turned to its angle. This one is a civilian's, and its destruction scores for no one, but it is told; func_vessel_team1 is the Entente's and func_vessel_team2 the Central Powers'. It is as func_vehicle is in everything else: shot and bombed, destroyed, burning, scored and counted toward its `objective`, so that a convoy of barges on a river is a mission.

 -------- Keys --------
 vehicle : The type, by the name of its directory, e.g. "barge". It must be one that floats. Required.
 angle : The way its bow points, in degrees (default 0, east).
 health : How much damage it takes before it is destroyed (default its type's).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default its type's; a civilian's scores none).
 objective : The name of the func_objective that it counts toward, by its name. Unset, it counts toward none.
*/
void G_func_vessel(GameEntity *ent, const GameTeam *team) {
  G_Vehicle_Spawn(ent, team, PM_VEHICLE_WATER);
}
