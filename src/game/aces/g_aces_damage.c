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
 * @brief The damage model: what damages an aircraft and wounds its crew. That is another aircraft that it
 * meets in the air, and the bullets, the blasts and the fire that strike its parts, its pilot, its
 * gunners, its engine, its control surfaces and its airframe, which breaks up.
 */

/**
 * @brief The health that each point of a bullet's damage takes from the engine, and from a control
 * surface it strikes.
 */
#define G_ENGINE_DAMAGE .004f
#define G_SURFACE_DAMAGE .01f

/**
 * @brief The chance that a bullet striking the engine sets it alight.
 */
#define G_FIRE_CHANCE .08f

/**
 * @brief How much of the airframe a point of a bullet's damage breaks of a Sopwith Camel's, so that it takes some
 * sixty hits on the wings and the fuselage to break it up: fabric and wood took a great many holes. Each aircraft's
 * own `robustness` is how many times as many its airframe takes.
 */
#define G_AIRFRAME_DAMAGE .0015f

/**
 * @brief How far a round runs through an aircraft before it begins to lose its force, and how far it then runs for
 * each time it loses the half of it that is left: through the tanks, bays, frames and fabric of a fuselage that no
 * fighter has, so that a bomber's crew, shot from astern along its length, are struck by what is left of the round.
 */
#define G_BULLET_FREE_DEPTH 8.f
#define G_BULLET_LOSS_DEPTH 8.f

/**
 * @brief How long, in milliseconds, two aircraft that touched must have been apart to collide again:
 * their boxes overlap for some moments as they first meet, which are one collision.
 */
#define G_COLLISION_APART 500

/**
 * @brief How long, in milliseconds, after a collision kills a pilot they die: a few frames, so that
 * everyone is sent their aircraft coming apart, before it is their wreck, which is drawn already
 * without what it lost.
 */
#define G_COLLISION_DEATH 100

/**
 * @brief The share of two colliding aircraft's relative momentum that passes between them as what is
 * soft breaks and what struck it tears on through it; and the share of their closing speed that two
 * that rebound part at.
 */
#define G_COLLISION_TEAR .1f
#define G_COLLISION_REBOUND .3f

/**
 * @brief An aircraft's parts' boxes in the world: its client, its aircraft, each box's centre, the
 * axes that every box shares, and each box's half extents along them.
 */
typedef struct {
  GameClient *cl;
  const PMoveAircraft *aircraft;
  Vec3 centers[MAX_AIRCRAFT_HIT_BOXES];
  Vec3 axes[3];
  Vec3 extents[MAX_AIRCRAFT_HIT_BOXES];
} GameAircraftBoxes;

/**
 * @brief Where a collision meets an aircraft: its box that met the other's, the most telling of those
 * that did, by its rank; the part and the structure that it is; and the point, in the world, about
 * the middle of where the two boxes overlap.
 */
typedef struct {
  int32_t box, rank;
  PMoveCollisionPart part;
  int32_t structure;
  Vec3 point;
} GameContact;

/**
 * @brief When each pair of clients' aircraft were last found touching, by their numbers, the lesser
 * first, or 0 if they never were.
 */
static uint32_t touchTimes[MAX_CLIENTS][MAX_CLIENTS];

/**
 * @brief When each client's aircraft was last found touching each balloon, or 0 if it never was.
 */
static uint32_t balloonTouchTimes[MAX_CLIENTS][G_MAX_BALLOONS];

/**
 * @brief When each client's aircraft last struck a tree's trunk, or 0 if it never did.
 */
static uint32_t treeTouchTimes[MAX_CLIENTS];

/**
 * @brief When each client's aircraft was last in a tree, a trunk or a crown, or 0 if it never was: its crash is told of once for
 * each meeting, which ends when it has been clear of trees for `G_COLLISION_APART`, and not for each frame that it is in them.
 */
static uint32_t treeMeetTimes[MAX_CLIENTS];

/**
 * @brief Tells the clients near of an aircraft in a tree, by where and how fast.
 */
static void G_AircraftTreeEffect(const Vec3 point, float speed) {

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_TREE);
  gi.WritePosition(point);
  gi.WriteByte((int32_t) Minf(speed, 255.f));
  gi.Multicast(point, MULTICAST_PHS);
}

/**
 * @brief Remembers the damage that the attacker did the client's aircraft, which credits its death,
 * however it comes, to whoever did it the most: none of their own, nor of a teammate's, nor any done
 * a god.
 */
static void G_AircraftDamage(GameClient *cl, const GameClient *attacker, float damage, bool god) {

  if (damage > 0.f) {
    G_Ai_Profile_Event(cl->ps.client, "STRUCK", "attacker=%d damage=%.1f", attacker ? attacker->ps.client : -1, damage);
  }

  if (attacker && attacker != cl && !G_OnSameTeam(attacker, cl) && damage > 0.f && !god) {
    gameAircraft[cl->ps.client].damage[attacker->ps.client] += damage;

    // a hit is a gain, to a bot that is circling an enemy
    gamePilots[attacker->ps.client].hitTime = gameLevel.time;
  }
}

/**
 * @brief The structures, as `PMoveLostSurfaces`, fail and separate, and their surfaces with them: the
 * airframe has broken up, and the aircraft flies on without them, through the flight model, which it
 * can not be flown out of. Its pilot lives, with their own health, until what is left of it strikes
 * the ground. The client game sees them go, by its entity's data, and lets each fall as a piece.
 */
static void G_AircraftBreak(GameAircraftState *s, int32_t structures) {

  s->broken |= structures;
  s->airframe = 0.f;

  if (structures & PM_LOST_TAIL) {
    s->elevator = s->rudder = 0.f;
  }

  if (structures & (PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT)) {
    s->ailerons = 0.f;
  }
}

/**
 * @see g_aces.h
 */
void G_AircraftBreakWing(GameAircraftState *s, bool right) {
  G_AircraftBreak(s, right ? PM_LOST_WING_RIGHT : PM_LOST_WING_LEFT);
}

/**
 * @brief Gives the client's aircraft its parts' boxes in the world.
 */
static void G_AircraftBoxes(GameClient *cl, GameAircraftBoxes *b) {

  b->cl = cl;
  b->aircraft = Pm_Aircraft(gameAircraft[cl->ps.client].index);

  Vec3 forward, right, up;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, &right, &up);

  b->axes[0] = forward;
  b->axes[1] = Vec3_Negate(right);
  b->axes[2] = up;

  for (int32_t i = 0; i < b->aircraft->numHitBoxes; i++) {
    const Vec3 c = Box3_Center(b->aircraft->hitBoxes[i]);

    Vec3 center = Vec3_Fmaf(cl->ps.pmState.origin, c.x, b->axes[0]);
    center = Vec3_Fmaf(center, c.y, b->axes[1]);
    b->centers[i] = Vec3_Fmaf(center, c.z, b->axes[2]);

    b->extents[i] = Vec3_Scale(Box3_Size(b->aircraft->hitBoxes[i]), .5f);
  }
}

/**
 * @return The middle, in the world, of where the first aircraft's box overlaps the second's, along
 * each of the first's axes: exact for two aircraft turned alike, and within the first's box however
 * they are turned.
 */
static Vec3 G_AircraftOverlap(const GameAircraftBoxes *a, int32_t j, const GameAircraftBoxes *b, int32_t k) {

  const Vec3 d = Vec3_Subtract(b->centers[k], a->centers[j]);
  const Vec3 eb = b->extents[k];

  Vec3 middle = a->centers[j];
  for (int32_t i = 0; i < 3; i++) {
    const Vec3 axis = a->axes[i];

    const float center = Vec3_Dot(d, axis);
    const float reach = eb.x * fabsf(Vec3_Dot(b->axes[0], axis)) + eb.y * fabsf(Vec3_Dot(b->axes[1], axis)) + eb.z * fabsf(Vec3_Dot(b->axes[2], axis));

    const float low = Maxf(-a->extents[j].xyz[i], center - reach);
    const float high = Minf(a->extents[j].xyz[i], center + reach);

    middle = Vec3_Fmaf(middle, .5f * (low + high), axis);
  }

  return middle;
}

/**
 * @return The point, in the world, in the aircraft's own space.
 */
static Vec3 G_AircraftLocal(const GameAircraftBoxes *b, const Vec3 point) {

  const Vec3 d = Vec3_Subtract(point, b->cl->ps.pmState.origin);

  return MakeVec3(Vec3_Dot(d, b->axes[0]), Vec3_Dot(d, b->axes[1]), Vec3_Dot(d, b->axes[2]));
}

/**
 * @return True if the oriented boxes overlap, by the separating axis test: they do unless some
 * axis of either, or some cross of an axis of each, separates their projections. The normal receives
 * the axis that they overlap the least along, from the first toward the second, along which they
 * would soonest part.
 */
static bool G_BoxesOverlap(const Vec3 ca, const Vec3 aa[3], const Vec3 ea, const Vec3 cb, const Vec3 ab[3], const Vec3 eb, Vec3 *normal) {

  const Vec3 d = Vec3_Subtract(cb, ca);

  Vec3 tests[15];
  int32_t count = 0;

  for (int32_t i = 0; i < 3; i++) {
    tests[count++] = aa[i];
    tests[count++] = ab[i];
  }

  for (int32_t i = 0; i < 3; i++) {
    for (int32_t j = 0; j < 3; j++) {
      const Vec3 cross = Vec3_Cross(aa[i], ab[j]);
      if (Vec3_Length(cross) > .0001f) {
        tests[count++] = Vec3_Normalize(cross);
      }
    }
  }

  float least = FLT_MAX;

  for (int32_t i = 0; i < count; i++) {
    const Vec3 l = tests[i];

    const float ra = ea.x * fabsf(Vec3_Dot(aa[0], l)) + ea.y * fabsf(Vec3_Dot(aa[1], l)) + ea.z * fabsf(Vec3_Dot(aa[2], l));
    const float rb = eb.x * fabsf(Vec3_Dot(ab[0], l)) + eb.y * fabsf(Vec3_Dot(ab[1], l)) + eb.z * fabsf(Vec3_Dot(ab[2], l));

    const float distance = Vec3_Dot(d, l);
    const float overlap = ra + rb - fabsf(distance);

    if (overlap < 0.f) {
      return false;
    }

    if (overlap < least) {
      least = overlap;
      *normal = distance < 0.f ? Vec3_Negate(l) : l;
    }
  }

  return true;
}

/**
 * @return How telling a meeting in the zone is: a crewman's the most, then the engine's, then a
 * control surface's, and the airframe's, which encloses them all, the least.
 */
static int32_t G_ContactRank(PMoveZone zone) {

  switch (zone) {
    case PM_ZONE_PILOT:
    case PM_ZONE_GUNNER:
    case PM_ZONE_GUNNER_1:
    case PM_ZONE_GUNNER_2:
      return 3;
    case PM_ZONE_ENGINE:
      return 2;
    case PM_ZONE_ELEVATOR:
    case PM_ZONE_AILERONS:
    case PM_ZONE_RUDDER:
      return 1;
    case PM_ZONE_AIRFRAME:
    case PM_ZONE_GAS:
      break;
  }

  return 0;
}

/**
 * @return The name of the part that the contact met, for the developer.
 */
static const char *G_ContactName(const GameContact *c) {

  switch (c->part) {
    case PM_PART_NOSE:
      return "nose";
    case PM_PART_PILOT:
      return "cockpit";
    case PM_PART_GUNNER:
      return "gunner's cockpit";
    case PM_PART_FUSELAGE:
      return "fuselage";
    case PM_PART_WING:
      return c->structure == PM_LOST_WING_LEFT ? "left wing" : "right wing";
    case PM_PART_TAIL:
      return "tail";
    case PM_PART_HULL:
      return "hull";
  }

  return "?";
}

/**
 * @brief Writes what a collision costs the aircraft that it met in the contact, as
 * `PMoveCollisionLoss`, for the developer.
 */
static void G_CollisionLossNames(const GameContact *c, int32_t losses, char *names, size_t size) {

  const char *lossNames[] = { G_ContactName(c), "both wings", "propeller", "pilot", "gunner", "gas" };

  names[0] = '\0';

  for (size_t i = 0; i < lengthof(lossNames); i++) {
    if (losses & (1 << i)) {
      if (names[0]) {
        Str_Append(names, ", ", size);
      }
      Str_Append(names, lossNames[i], size);
    }
  }

  if (!names[0]) {
    Str_Copy(names, "nothing", size);
  }
}

/**
 * @brief Turns the two aircraft's velocities as they collide: tangled, they share their momentum;
 * tearing on through, a little of their relative momentum passes between them; and rebounding, they
 * part along the normal, from the first toward the second.
 */
static void G_CollisionImpulse(GameClient *a, GameClient *b, const Vec3 normal, PMoveCollisionContact contact) {

  const float ma = Pm_Aircraft(gameAircraft[a->ps.client].index)->mass;
  const float mb = Pm_Aircraft(gameAircraft[b->ps.client].index)->mass;
  const float reduced = ma * mb / (ma + mb);

  const Vec3 relative = Vec3_Subtract(a->entity->velocity, b->entity->velocity);

  Vec3 impulse = Vec3_Zero();

  switch (contact) {
    case PM_CONTACT_TANGLE:
      impulse = Vec3_Scale(relative, reduced);
      break;
    case PM_CONTACT_TEAR:
      impulse = Vec3_Scale(relative, G_COLLISION_TEAR * reduced);
      break;
    case PM_CONTACT_REBOUND:
      impulse = Vec3_Scale(normal, (1.f + G_COLLISION_REBOUND) * Maxf(0.f, Vec3_Dot(relative, normal)) * reduced);
      break;
  }

  a->entity->velocity = a->ps.pmState.velocity = Vec3_Fmaf(a->entity->velocity, -1.f / ma, impulse);
  b->entity->velocity = b->ps.pmState.velocity = Vec3_Fmaf(b->entity->velocity, 1.f / mb, impulse);
}

/**
 * @return What the aircraft loses, as `PMoveCollisionLoss`, met in its part by the other's at the speed:
 * nothing, if it is a god's, which a collision damages no more than a bullet does. Only the ground spares no
 * god (`G_ClientDidMove_Aces`).
 */
static int32_t G_CollisionLosses(const GameClient *cl, PMoveCollisionPart part, PMoveCollisionPart other, float speed) {
  return (cl->entity->flags & FL_GOD_MODE) ? 0 : Pm_CollisionLosses(part, other, speed);
}

/**
 * @brief Costs the aircraft what the collision does, as `PMoveCollisionLoss`, where it met the other, `with`.
 * It credits no one with its death, since who flew into whom can't be told: only a pilot who did the aircraft
 * damage before is credited, as for any crash, and its obituary tells of the collision, by `with`.
 */
static void G_CollisionLose(const GameAircraftBoxes *b, const GameContact *c, int32_t losses, const GameEntity *with) {

  if (!losses) {
    return;
  }

  GameClient *cl = b->cl;
  GameAircraftState *s = &gameAircraft[cl->ps.client];

  s->collision.with = with;
  s->collision.time = gameLevel.time;

  int32_t structures = 0;
  if (losses & PM_LOSE_STRUCTURE) {
    structures |= c->structure;
  }
  if (losses & PM_LOSE_WINGS) {
    structures |= PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT;
  }

  if (structures) {
    G_AircraftBreak(s, structures);
  }

  if (losses & PM_LOSE_ENGINE) {
    G_StopEngine(cl, s);
  }

  if (losses & PM_LOSE_GUNNER) {
    s->gunners[b->aircraft->hitZones[c->box] - PM_ZONE_GUNNER].health = 0.f;
  }

  // a hole in the hull lets out the gas of a section's worth
  if (losses & PM_LOSE_GAS) {
    G_AirshipTear(&s->hull);
  }

  if ((losses & PM_LOSE_PILOT) && !s->killTime) {
    s->killTime = gameLevel.time + G_COLLISION_DEATH;
  }

  // everyone is sent what broke away at once, not after the pilot's next command
  PMoveControls controls;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(cl->entity->s.data, &controls, &rpm, &lost);
  cl->entity->s.data = Pm_PackAircraftData(&controls, s->rpm, G_LostSurfaces(s));
}

/**
 * @brief Two aircraft meet, in the parts that the contacts tell, at the speed they close at, and each
 * pays for it as `Pm_CollisionLosses` tells: destroyed, they tangle, with a burst of flame where they
 * met, and fall together; otherwise each flies on, broken up or not, with debris where it was struck. A
 * god's aircraft loses nothing, and tears free of one it would have tangled with.
 */
static void G_AircraftCollide(const GameAircraftBoxes *a, const GameAircraftBoxes *b, const GameContact *ca,
                              const GameContact *cb, const Vec3 normal) {

  const float speed = Vec3_Distance(a->cl->entity->velocity, b->cl->entity->velocity);

  const int32_t lossA = G_CollisionLosses(a->cl, ca->part, cb->part, speed);
  const int32_t lossB = G_CollisionLosses(b->cl, cb->part, ca->part, speed);

  PMoveCollisionContact contact = Pm_CollisionContact(ca->part, cb->part, speed);
  if (contact == PM_CONTACT_TANGLE && ((a->cl->entity->flags | b->cl->entity->flags) & FL_GOD_MODE)) {
    contact = PM_CONTACT_TEAR;
  }

  char namesA[64], namesB[64];
  G_CollisionLossNames(ca, lossA, namesA, sizeof(namesA));
  G_CollisionLossNames(cb, lossB, namesB, sizeof(namesB));

  G_Debug("%s, struck in its %s, and %s, in its %s, closing at %.1f m/s: %s loses %s; %s loses %s\n",
          a->cl->persistent.netName, G_ContactName(ca), b->cl->persistent.netName, G_ContactName(cb), speed,
          a->cl->persistent.netName, namesA, b->cl->persistent.netName, namesB);

  // for the bot profile: who met whom, how fast, and how squarely, and whether either hunted the other
  const Vec3 va = a->cl->entity->velocity, vb = b->cl->entity->velocity;
  const float facing = Vec3_Length(va) > 1.f && Vec3_Length(vb) > 1.f ? Vec3_Dot(Vec3_Normalize(va), Vec3_Normalize(vb)) : 1.f;
  const bool hunted = (a->cl->ai && gamePilots[a->cl->ps.client].target == b->cl->entity) ||
                      (b->cl->ai && gamePilots[b->cl->ps.client].target == a->cl->entity);

  G_Ai_Profile_Event(a->cl->ps.client, "COLLIDE", "other=%d closing=%d facing=%.2f contact=%d lost=%d otherLost=%d same=%d bots=%d target=%d",
                     b->cl->ps.client, (int32_t) speed, facing, contact, lossA, lossB, G_OnSameTeam(a->cl, b->cl),
                     a->cl->ai && b->cl->ai, hunted);

  G_CollisionImpulse(a->cl, b->cl, normal, contact);

  G_CollisionLose(a, ca, lossA, b->cl->entity);
  G_CollisionLose(b, cb, lossB, a->cl->entity);

  if (contact == PM_CONTACT_TANGLE) {
    G_AircraftCrash(Vec3_Mix(ca->point, cb->point, .5f), Vec3_Mix(va, vb, .5f), -1);
  } else {
    if (lossA) {
      G_AircraftHit(NULL, ca->point, normal);
    }
    if (lossB) {
      G_AircraftHit(NULL, cb->point, Vec3_Negate(normal));
    }
  }
}

/**
 * @brief Collides the aircraft with the other's if their parts' boxes meet, and they have been apart
 * since they last did. Each is met in the most telling of its parts that meet, and a part of a
 * structure that has broken away already is not there to meet.
 */
static void G_AircraftCollideWith(const GameAircraftBoxes *a, GameClient *other) {

  GameAircraftBoxes b;
  G_AircraftBoxes(other, &b);

  const GameAircraftState *sa = &gameAircraft[a->cl->ps.client];
  const GameAircraftState *sb = &gameAircraft[other->ps.client];

  GameContact ca = { .rank = -1 }, cb = { .rank = -1 };
  Vec3 normal = Vec3_Zero();

  for (int32_t j = 0; j < a->aircraft->numHitBoxes; j++) {
    for (int32_t k = 0; k < b.aircraft->numHitBoxes; k++) {

      Vec3 n;
      if (!G_BoxesOverlap(a->centers[j], a->axes, a->extents[j], b.centers[k], b.axes, b.extents[k], &n)) {
        continue;
      }

      const Vec3 point = Vec3_Mix(G_AircraftOverlap(a, j, &b, k), G_AircraftOverlap(&b, k, a, j), .5f);

      GameContact pa = { .box = j, .rank = G_ContactRank(a->aircraft->hitZones[j]), .point = point };
      pa.part = Pm_CollisionPart(a->aircraft, j, G_AircraftLocal(a, point), &pa.structure);

      GameContact pb = { .box = k, .rank = G_ContactRank(b.aircraft->hitZones[k]), .point = point };
      pb.part = Pm_CollisionPart(b.aircraft, k, G_AircraftLocal(&b, point), &pb.structure);

      if ((pa.structure & sa->broken) || (pb.structure & sb->broken)) {
        continue;
      }

      if (pa.rank > ca.rank) {
        ca = pa;
        normal = n;
      }

      if (pb.rank > cb.rank) {
        cb = pb;
      }
    }
  }

  if (ca.rank < 0) {
    return;
  }

  uint32_t *touched = &touchTimes[Mini(a->cl->ps.client, other->ps.client)][Maxi(a->cl->ps.client, other->ps.client)];

  const uint32_t last = *touched;
  *touched = gameLevel.time;

  if (last && last <= gameLevel.time && gameLevel.time - last <= G_COLLISION_APART) {
    return;
  }

  G_AircraftCollide(a, &b, &ca, &cb, normal);
}

/**
 * @return The point of the oriented box nearest `point`.
 */
static Vec3 G_BoxNearest(const Vec3 center, const Vec3 axes[3], const Vec3 extents, const Vec3 point) {

  const Vec3 d = Vec3_Subtract(point, center);

  Vec3 nearest = center;
  for (int32_t i = 0; i < 3; i++) {
    const float e = extents.xyz[i];
    nearest = Vec3_Fmaf(nearest, Clampf(Vec3_Dot(d, axes[i]), -e, e), axes[i]);
  }

  return nearest;
}

/**
 * @brief Collides the aircraft with the balloon if any of its parts' boxes meets the balloon's, about
 * its envelope and its basket and turned with them, and they have been apart since they last did. The
 * aircraft pays as it would for meeting another's fuselage at its own speed, for the balloon scarcely
 * moves: the envelope and its rigging tear away the structure that struck them, or shatter the
 * propeller, or kill the pilot. The hydrogen fires, and the balloon's downing is the pilot's who flew
 * into it.
 */
static void G_AircraftCollideBalloon(const GameAircraftBoxes *a, GameBalloon *balloon) {

  const GameEntity *ent = balloon->ent;
  const GameAircraftState *s = &gameAircraft[a->cl->ps.client];

  // the balloon's box, on its own axes, which turn with it into the wind and sway with it: forward,
  // left and up
  Vec3 forward, right, up;
  Vec3_Vectors(ent->s.angles, &forward, &right, &up);
  const Vec3 axes[3] = { forward, Vec3_Negate(right), up };

  const Box3 box = MakeBox3(PM_BALLOON_MINS, PM_BALLOON_MAXS);
  const Vec3 middle = Box3_Center(box), extents = Vec3_Scale(Box3_Size(box), .5f);

  Vec3 center = ent->s.origin;
  for (int32_t i = 0; i < 3; i++) {
    center = Vec3_Fmaf(center, middle.xyz[i], axes[i]);
  }

  GameContact c = { .rank = -1 };
  Vec3 normal = Vec3_Zero();

  for (int32_t j = 0; j < a->aircraft->numHitBoxes; j++) {

    Vec3 n;
    if (!G_BoxesOverlap(a->centers[j], a->axes, a->extents[j], center, axes, extents, &n)) {
      continue;
    }

    // where the part meets the balloon: the nearest point of the balloon's box to the part's middle
    const Vec3 point = G_BoxNearest(center, axes, extents, a->centers[j]);

    GameContact p = { .box = j, .rank = G_ContactRank(a->aircraft->hitZones[j]), .point = point };
    p.part = Pm_CollisionPart(a->aircraft, j, G_AircraftLocal(a, point), &p.structure);

    if (p.structure & s->broken) {
      continue;
    }

    if (p.rank > c.rank) {
      c = p;
      normal = n;
    }
  }

  if (c.rank < 0) {
    return;
  }

  const int32_t index = (int32_t) (balloon - gameBalloons);

  uint32_t *touched = &balloonTouchTimes[a->cl->ps.client][index];

  const uint32_t last = *touched;
  *touched = gameLevel.time;

  if (last && last <= gameLevel.time && gameLevel.time - last <= G_COLLISION_APART) {
    return;
  }

  const float speed = Vec3_Length(a->cl->ps.pmState.velocity);
  const int32_t losses = G_CollisionLosses(a->cl, c.part, PM_PART_FUSELAGE, speed);

  G_Debug("%s, struck in its %s, flew into a balloon at %.1f m/s, and loses %d\n",
          a->cl->persistent.netName, G_ContactName(&c), speed, losses);

  G_Ai_Profile_Event(a->cl->ps.client, "COLLIDE", "balloon=%d closing=%d lost=%d", index, (int32_t) speed, losses);

  G_CollisionLose(a, &c, losses, balloon->ent);

  G_Balloon_Damage(balloon, &(GameDamage) {
    .target = balloon->ent,
    .inflictor = a->cl->entity,
    .attacker = a->cl->entity,
    .dir = Vec3_Negate(normal),
    .point = c.point,
    .normal = normal,
    .damage = INT16_MAX,
    .flags = DMG_NO_ARMOR | DMG_NO_GOD,
    .mod = MOD_FALLING,
  });
}

/**
 * @brief The trees that an aircraft meets in a frame: the most telling part that strikes a trunk, with
 * where, and the deepest that the crown has been entered, in metres, by any part of it.
 */
typedef struct {
  const GameAircraftBoxes *boxes;
  const GameAircraftState *state;
  GameContact trunk;
  Vec3 normal;
  float depth;
} GameTreeStrike;

/**
 * @brief The share of its airframe that an aircraft loses in a second, flying through a crown at 40 m/s, as it
 * tears through the leaves and boughs; and the share of its speed that it keeps in that second, which the
 * boughs take. The most of its airframe that the crown can take is as a mishap's: a bullet or a trunk is what
 * breaks it up.
 */
#define G_CROWN_AIRFRAME .3f
#define G_CROWN_DRAG .8f

/**
 * @brief Tests one tree against the aircraft's parts: its trunk, a post that a part overlaps or not, and its crown,
 * a ball that a part's box enters by so many metres.
 */
static void G_AircraftCollideTree(const VegetationTree *tree, void *data) {

  GameTreeStrike *strike = data;
  const GameAircraftBoxes *a = strike->boxes;

  const Vec3 position = a->cl->ps.pmState.origin;
  const float height = tree->height;

  if (position.z - a->aircraft->radius > tree->origin.z + height) {
    return;
  }

  const float crown = VEGETATION_CROWN_RADIUS * height;
  const float dx = position.x - tree->origin.x, dy = position.y - tree->origin.y;
  const float span = a->aircraft->radius + crown;
  if (dx * dx + dy * dy > span * span) {
    return;
  }

  static const Vec3 world[3] = { { .x = 1.f }, { .y = 1.f }, { .z = 1.f } };

  const float trunkRadius = Maxf(VEGETATION_TRUNK_RADIUS * height, .3f);
  const float trunkHalf = .5f * VEGETATION_TRUNK_TOP * height;
  const Vec3 trunkCenter = Vec3_Add(tree->origin, MakeVec3(0.f, 0.f, trunkHalf));
  const Vec3 trunkExtents = MakeVec3(trunkRadius, trunkRadius, trunkHalf);
  const Vec3 crownCenter = Vec3_Add(tree->origin, MakeVec3(0.f, 0.f, VEGETATION_CROWN_MIDDLE * height));

  for (int32_t j = 0; j < a->aircraft->numHitBoxes; j++) {

    // the trunk, which an aircraft's part meets or does not
    Vec3 n;
    if (G_BoxesOverlap(a->centers[j], a->axes, a->extents[j], trunkCenter, world, trunkExtents, &n)) {

      const Vec3 point = G_BoxNearest(trunkCenter, world, trunkExtents, a->centers[j]);

      GameContact p = { .box = j, .rank = G_ContactRank(a->aircraft->hitZones[j]), .point = point };
      p.part = Pm_CollisionPart(a->aircraft, j, G_AircraftLocal(a, point), &p.structure);

      if (!(p.structure & strike->state->broken) && p.rank > strike->trunk.rank) {
        strike->trunk = p;
        strike->normal = n;
      }
    }

    // the crown, by how far the part's nearest point is within its ball
    const Vec3 nearest = G_BoxNearest(a->centers[j], a->axes, a->extents[j], crownCenter);
    strike->depth = Maxf(strike->depth, crown - Vec3_Distance(nearest, crownCenter));
  }
}

/**
 * @brief Collides the aircraft with the level's trees, which bullets, bombs and vehicles pass through, if any of its
 * parts' boxes meets one. A trunk is struck as another aircraft's fuselage is, as a balloon is, by its speed: slowly it
 * does no more than shear off the part that met it, and fast, at the speed that two fighters crush each other at, it
 * wrecks the aircraft. A crown is soft: while any part is inside one the aircraft loses some of its airframe, for
 * the time that it is in, and some of its speed, and a crown does not break it up.
 */
static void G_AircraftCollideTrees(const GameAircraftBoxes *a) {

  GameClient *cl = a->cl;
  GameAircraftState *s = &gameAircraft[cl->ps.client];

  GameTreeStrike strike = { .boxes = a, .state = s, .trunk = { .rank = -1 } };

  G_NearTrees(cl->ps.pmState.origin, a->aircraft->radius, G_AircraftCollideTree, &strike);

  const float speed = Vec3_Length(cl->ps.pmState.velocity);

  // its crash is heard once for each meeting with the trees, a trunk's or a crown's, and not again until it has been clear of them
  if (strike.trunk.rank >= 0 || (strike.depth > 0.f && speed >= PM_COLLISION_TOUCH)) {

    uint32_t *met = &treeMeetTimes[cl->ps.client];

    const uint32_t before = *met;
    *met = gameLevel.time;

    if (!before || before > gameLevel.time || gameLevel.time - before > G_COLLISION_APART) {
      G_AircraftTreeEffect(strike.trunk.rank >= 0 ? strike.trunk.point : cl->ps.pmState.origin, speed);
    }
  }

  if (strike.trunk.rank >= 0) {

    uint32_t *touched = &treeTouchTimes[cl->ps.client];

    const uint32_t last = *touched;
    *touched = gameLevel.time;

    if (!last || last > gameLevel.time || gameLevel.time - last > G_COLLISION_APART) {

      const GameContact *c = &strike.trunk;
      const int32_t losses = G_CollisionLosses(cl, c->part, PM_PART_FUSELAGE, speed);

      G_Debug("%s, struck in its %s, flew into a tree's trunk at %.1f m/s, and loses %d\n",
              cl->persistent.netName, G_ContactName(c), speed, losses);

      G_Ai_Profile_Event(cl->ps.client, "COLLIDE", "tree=trunk closing=%d lost=%d pos=%d,%d,%d", (int32_t) speed, losses, (int32_t) c->point.x, (int32_t) c->point.y, (int32_t) c->point.z);

      if (losses) {
        G_CollisionLose(a, c, losses, ge.entities[0]);
        G_AircraftHit(NULL, c->point, strike.normal);

        // a part sheared off, or an aircraft wrecked, has lost much of what it flew at
        cl->entity->velocity = cl->ps.pmState.velocity = Vec3_Scale(cl->ps.pmState.velocity, .5f);
      }
    }
  }

  if (strike.depth > 0.f && speed >= PM_COLLISION_TOUCH) {

    const float dt = QUETOO_TICK_SECONDS;

    const float robustness = a->aircraft->robustness;
    const float loss = G_CROWN_AIRFRAME * Minf(speed, 80.f) / 40.f * dt / robustness;

    // it does not break the airframe up, which only a bullet, a crash or a trunk does
    if (s->airframe > G_MISHAP_AIRFRAME_FLOOR && loss > 0.f) {
      s->airframe = Maxf(G_MISHAP_AIRFRAME_FLOOR, s->airframe - loss);
      s->damageReport[G_DAMAGE_AIRFRAME] += loss / G_AIRFRAME_DAMAGE;
      s->damageReportTime = gameLevel.time;
    }

    cl->entity->velocity = cl->ps.pmState.velocity = Vec3_Scale(cl->ps.pmState.velocity, expf(-G_CROWN_DRAG * dt));

    G_Ai_Profile_Event(cl->ps.client, "COLLIDE", "tree=crown closing=%d depth=%.1f pos=%d,%d,%d", (int32_t) speed, strike.depth, (int32_t) cl->ps.pmState.origin.x, (int32_t) cl->ps.pmState.origin.y, (int32_t) cl->ps.pmState.origin.z);
  }
}

/**
 * @see g_aces.h
 */
void G_ForgetTouches(const GameClient *cl) {

  if (!cl) {
    memset(touchTimes, 0, sizeof(touchTimes));
    memset(balloonTouchTimes, 0, sizeof(balloonTouchTimes));
    memset(treeTouchTimes, 0, sizeof(treeTouchTimes));
    memset(treeMeetTimes, 0, sizeof(treeMeetTimes));
    return;
  }

  const int32_t client = cl->ps.client;

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    touchTimes[Mini(client, i)][Maxi(client, i)] = 0;
  }

  memset(balloonTouchTimes[client], 0, sizeof(balloonTouchTimes[client]));
  treeTouchTimes[client] = 0;
  treeMeetTimes[client] = 0;
}

/**
 * @see g_aces.h
 */
void G_CollideAircraft(GameClient *cl) {

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  // a pilot whom a collision killed dies, now that everyone has seen their aircraft come apart
  if (s->killTime && gameLevel.time >= s->killTime) {
    s->killTime = 0;

    G_Damage(&(GameDamage) {
      .target = cl->entity,
      .dir = Vec3_Down(),
      .point = cl->entity->s.origin,
      .damage = INT16_MAX,
      .flags = DMG_NO_ARMOR | DMG_NO_GOD,
      .mod = MOD_FALLING,
    });
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  GameAircraftBoxes boxes;
  bool boxed = false;

  // not G_IsFlying: an aircraft whose pilot is killed flies on, a wreck, and a wreck is struck; so the
  // dead are included, and only a client with no aircraft in the world, or no movement of one's own, is not
  G_ForEachClient(other, {
    if (other == cl || !other->entity || !other->entity->inUse || other->ps.pmState.type != PM_NORMAL) {
      continue;
    }

    if (other->ps.pmState.flags & PMF_CRASHED) {
      continue;
    }

    const PMoveAircraft *b = Pm_Aircraft(gameAircraft[other->ps.client].index);

    if (Vec3_Distance(cl->ps.pmState.origin, other->ps.pmState.origin) > a->radius + b->radius) {
      continue;
    }

    if (!boxed) {
      G_AircraftBoxes(cl, &boxes);
      boxed = true;
    }

    G_AircraftCollideWith(&boxes, other);
  });

  // and with the balloons, which hang at the end of their tethers, or rise on them
  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    GameBalloon *balloon = &gameBalloons[i];

    if (!G_Balloon_IsFlying(balloon)) {
      continue;
    }

    if (Vec3_Distance(cl->ps.pmState.origin, balloon->ent->s.origin) > a->radius + Box3_Radius(balloon->ent->bounds)) {
      continue;
    }

    if (!boxed) {
      G_AircraftBoxes(cl, &boxes);
      boxed = true;
    }

    G_AircraftCollideBalloon(&boxes, balloon);
  }

  // and with the trees, which stand on the ground and so are met only low: above the highest, no box is made
  if (cl->ps.pmState.origin.z - a->radius <= G_TreeTop()) {
    if (!boxed) {
      G_AircraftBoxes(cl, &boxes);
    }
    G_AircraftCollideTrees(&boxes);
  }
}

/**
 * @brief How long after a burst's last hit its damage is told of, in milliseconds.
 */
#define G_DAMAGE_REPORT_DELAY 500

/**
 * @see g_aces.h
 */
void G_ReportDamage(GameClient *cl, GameAircraftState *s) {

  if (!s->damageReportTime || gameLevel.time - s->damageReportTime < G_DAMAGE_REPORT_DELAY) {
    return;
  }

  static const char *parts[] = {
    [G_DAMAGE_ENGINE] = "engine",
    [G_DAMAGE_AIRFRAME] = "airframe",
  };

  for (int32_t i = 0; i < (int32_t) lengthof(s->damageReport); i++) {
    const int32_t damage = (int32_t) lroundf(s->damageReport[i]);
    if (damage > 0 && !cl->ai) {
      if (i == G_DAMAGE_PILOT) {
        gi.ClientPrint(cl, PRINT_MEDIUM, "You are wounded\n");
      } else {
        gi.ClientPrint(cl, PRINT_MEDIUM, "Your %s took %d damage\n", parts[i], damage);
      }
    }
    s->damageReport[i] = 0.f;
  }

  s->damageReportTime = 0;
}

/**
 * @brief Finds the parts that the line of an attack meets, in the order that it meets them, as `G_AircraftZones` does.
 * @param depths If not null, how far in metres the line ran inside the aircraft, from its first box to each part's.
 * @param airframePoint If not null, where the line first meets a box of the airframe, in the aircraft's space.
 */
static int32_t G_AircraftStrike(const GameEntity *target, const Vec3 point, const Vec3 dir, PMoveZone *zones, float *depths, Vec3 *airframePoint) {

  if (Vec3_Equal(dir, Vec3_Zero())) {
    return 0;
  }

  const PMoveAircraft *a = Pm_Aircraft(gameAircraft[target->client->ps.client].index);

  Vec3 forward, right, up;
  Vec3_Vectors(target->s.angles, &forward, &right, &up);

  // the line through the aircraft, from well before it to well beyond it, in its own space
  const float reach = 2.f * Box3_Radius(target->bounds) + 1.f;
  const Vec3 line = Vec3_Normalize(dir);

  const Vec3 start = Vec3_Subtract(Vec3_Fmaf(point, -reach, line), target->s.origin);
  const Vec3 end = Vec3_Subtract(Vec3_Fmaf(point, reach, line), target->s.origin);

  const Vec3 localStart = MakeVec3(Vec3_Dot(start, forward), -Vec3_Dot(start, right), Vec3_Dot(start, up));
  const Vec3 localEnd = MakeVec3(Vec3_Dot(end, forward), -Vec3_Dot(end, right), Vec3_Dot(end, up));

  float fractions[MAX_AIRCRAFT_HIT_BOXES];
  PMoveZone parts[MAX_AIRCRAFT_HIT_BOXES];
  int32_t numParts = 0;
  bool airframe = false;
  float first = 1.f, struck = 1.f;

  const int32_t broken = gameAircraft[target->client->ps.client].broken;

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    const float fraction = Box3_RayFraction(localStart, localEnd, a->hitBoxes[i]);
    if (fraction >= 1.f) {
      continue;
    }

    // a wing or a tail that has broken away is not there to hit, nor the surfaces it carried
    if (Pm_HitBoxGone(a, i, Vec3_Mix(localStart, localEnd, fraction), broken)) {
      continue;
    }

    first = Minf(first, fraction);

    if (a->hitZones[i] == PM_ZONE_AIRFRAME) {
      airframe = true;
      struck = Minf(struck, fraction);
      continue;
    }

    // in the order the line meets them
    int32_t j = numParts++;
    for (; j > 0 && fractions[j - 1] > fraction; j--) {
      fractions[j] = fractions[j - 1];
      parts[j] = parts[j - 1];
    }
    fractions[j] = fraction;
    parts[j] = a->hitZones[i];
  }

  if (airframePoint) {
    *airframePoint = Vec3_Mix(localStart, localEnd, struck);
  }

  const float length = Vec3_Distance(localStart, localEnd);

  int32_t count = 0;
  for (int32_t i = 0; i < numParts; i++) {
    if (depths) {
      depths[count] = (fractions[i] - first) * length;
    }
    zones[count++] = parts[i];
    if (parts[i] == PM_ZONE_ENGINE) {
      break;
    }
  }

  if (!count && airframe) {
    if (depths) {
      depths[count] = 0.f;
    }
    zones[count++] = PM_ZONE_AIRFRAME;
  }

  return count;
}

/**
 * @see g_aces.h
 */
int32_t G_AircraftZones(const GameEntity *target, const Vec3 point, const Vec3 dir, PMoveZone *zones) {
  return G_AircraftStrike(target, point, dir, zones, NULL, NULL);
}

/**
 * @see g_aces.h
 */
void G_AircraftHit(const GameEntity *bullet, const Vec3 point, const Vec3 normal) {

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_HIT);
  gi.WriteShort(bullet ? bullet->s.number : -1);
  gi.WritePosition(point);
  gi.WriteDir(normal);
  gi.Multicast(point, MULTICAST_PHS);
}

/**
 * @see g_aces.h
 */
void G_AircraftBlast(const GameEntity *ent, GameAircraftEffect effect) {

  const Vec3 middle = Box3_Center(ent->absBounds);
  const Vec3 half = Vec3_Scale(Box3_Size(ent->absBounds), .5f);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(effect);
  gi.WritePosition(middle);
  gi.WriteByte((int32_t) Clampf(half.x, 1.f, 255.f));
  gi.WriteByte((int32_t) Clampf(half.y, 1.f, 255.f));
  gi.Multicast(middle, MULTICAST_PHS);
}

/**
 * @see g_aces.h
 */
void G_AircraftCrash(const Vec3 origin, const Vec3 velocity, int32_t entity) {

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_CRASH);
  gi.WritePosition(origin);
  gi.WritePosition(velocity);
  gi.WriteShort(entity);
  gi.Multicast(origin, MULTICAST_PHS);
}

/**
 * @brief Breaks the aircraft's airframe up where it was most strained, as `G_AircraftBreak` does.
 * @param last The structure the last hit struck, which wins a tie.
 */
static void G_AircraftBreakUp(GameAircraftState *s, int32_t last) {

  int32_t structure = last;
  for (int32_t i = 0; i < G_NUM_STRUCTURES; i++) {
    if (s->strain[i] > s->strain[structure]) {
      structure = i;
    }
  }

  static const int32_t bits[G_NUM_STRUCTURES] = { PM_LOST_WING_LEFT, PM_LOST_WING_RIGHT, PM_LOST_TAIL };
  G_AircraftBreak(s, bits[structure]);
}

/**
 * @see g_aces.h
 */
void G_LocateDamage_Aces(GameDamage *dmg) {

  gamePrevious.LocateDamage(dmg);

  GameBalloon *balloon = G_Balloon(dmg->target);
  if (balloon) {
    G_Balloon_Damage(balloon, dmg);
    return;
  }

  GameGroundGun *artillery = G_GroundGun(dmg->target);
  if (artillery) {
    G_GroundGun_Damage(artillery, dmg);
    return;
  }

  GameParkedAircraft *parked = G_ParkedAircraft(dmg->target);
  if (parked) {
    G_ParkedAircraft_Damage(parked, dmg);
    return;
  }

  GameVehicle *vehicle = G_Vehicle(dmg->target);
  if (vehicle) {
    G_Vehicle_Damage(vehicle, dmg);
    return;
  }

  GameClient *cl = dmg->target->client;
  if (!cl || cl->ps.pmState.type != PM_NORMAL) {
    return;
  }

  // the blow, which, if it kills the pilot, their obituary tells of
  gameAircraft[cl->ps.client].blow = dmg->attacker;

  dmg->knockback = 0;

  const bool god = (dmg->target->flags & FL_GOD_MODE) && !(dmg->flags & DMG_NO_GOD);

  // the damage another does it, by bullets, fire or bombs, credits its death; a god takes none
  G_AircraftDamage(cl, dmg->attacker ? dmg->attacker->client : NULL, dmg->damage, god);

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  // fire, a blast or a fall wounds the pilot, and they are told of it
  if (!(dmg->flags & DMG_BULLET)) {
    if (!god && dmg->damage > 0) {
      s->damageReport[G_DAMAGE_PILOT] += dmg->damage;
      s->damageReportTime = gameLevel.time;
    }
    return;
  }

  // an airship's own gunners do it no damage: its box is some 200 m across, so their rounds meet it as they fly
  // away from it, and the line of one runs back through its gas
  if (dmg->attacker == dmg->target && Pm_Aircraft(s->index)->airship) {
    dmg->damage = 0;
    return;
  }

  // a pilot's aircraft throws debris, not blood
  dmg->flags |= DMG_NO_BLOOD;

  PMoveZone zones[MAX_AIRCRAFT_HIT_BOXES];
  float depths[MAX_AIRCRAFT_HIT_BOXES];
  Vec3 airframePoint = Vec3_Zero();
  const int32_t count = G_AircraftStrike(dmg->target, dmg->point, dmg->dir, zones, depths, &airframePoint);
  if (!count) {
    dmg->damage = 0;
    return;
  }

  // a god's aircraft is struck, but takes no damage in any part, and does not catch fire
  const float blow = god ? 0.f : dmg->damage;

  bool pilot = false;
  float pilotForce = 1.f;

  const PMoveAircraft *aircraft = Pm_Aircraft(s->index);
  const float engines = (float) Maxi(1, aircraft->numPropellers);
  const float robustness = aircraft->robustness;

  for (int32_t i = 0; i < count; i++) {

    // the round has lost some of its force by the time it has run so far through the aircraft
    const float force = depths[i] > G_BULLET_FREE_DEPTH ? exp2f(-(depths[i] - G_BULLET_FREE_DEPTH) / G_BULLET_LOSS_DEPTH) : 1.f;
    const float damage = blow * force;

    switch (zones[i]) {
      case PM_ZONE_PILOT:
        pilot = true;
        pilotForce = force;
        s->damageReport[G_DAMAGE_PILOT] += damage;
        break;
      case PM_ZONE_GUNNER:
      case PM_ZONE_GUNNER_1:
      case PM_ZONE_GUNNER_2:
        // a bullet through a gunner kills him in a few, and silences his gun
        s->gunners[zones[i] - PM_ZONE_GUNNER].health -= damage;
        break;
      case PM_ZONE_GAS:
        // a bullet through the hull lets gas out, and heats its section, which burns when it has had enough
        if (!god) {
          Vec3 forward, right, up;
          Vec3_Vectors(dmg->target->s.angles, &forward, &right, &up);

          const float x = Vec3_Dot(Vec3_Subtract(dmg->point, dmg->target->s.origin), forward);
          if (G_AirshipHit(&s->hull, G_AirshipSection(Pm_Aircraft(s->index), x), damage)) {
            s->arsonist = dmg->attacker;
          }
        }
        s->damageReport[G_DAMAGE_AIRFRAME] += damage;
        break;
      case PM_ZONE_ENGINE:
        // an aircraft's engines are one engine's health between them, each the share of a round that strikes it, and
        // a fire in one of several is a share of the chance; an airship's engines do not catch fire
        s->engine = Maxf(0.f, s->engine - damage * G_ENGINE_DAMAGE / (engines * robustness));
        s->damageReport[G_DAMAGE_ENGINE] += damage;
        if (!god && !s->fire && !Pm_Aircraft(s->index)->airship && Randomf() < G_FIRE_CHANCE / (engines * robustness)) {
          s->fire = true;
          s->arsonist = dmg->attacker;
        }
        break;
      case PM_ZONE_ELEVATOR:
        s->elevator = Maxf(0.f, s->elevator - damage * G_SURFACE_DAMAGE / robustness);
        break;
      case PM_ZONE_AILERONS:
        s->ailerons = Maxf(0.f, s->ailerons - damage * G_SURFACE_DAMAGE / robustness);
        break;
      case PM_ZONE_RUDDER:
        s->rudder = Maxf(0.f, s->rudder - damage * G_SURFACE_DAMAGE / robustness);
        break;
      case PM_ZONE_AIRFRAME:
        s->airframe = Maxf(0.f, s->airframe - damage * G_AIRFRAME_DAMAGE / robustness);
        s->damageReport[G_DAMAGE_AIRFRAME] += damage;
        if (!s->broken) {
          const int32_t structure = Pm_AirframeStructure(aircraft, airframePoint, Randomf() < .5f);
          s->strain[structure] += damage;

          // broken up, a structure separates, and the pilot flies on in what is left of it, in a
          // fall that no hand can stop
          if (s->airframe == 0.f && !god) {
            G_AircraftBreakUp(s, structure);
          }
        }
        break;
    }
  }

  if (blow > 0.f) {
    s->damageReportTime = gameLevel.time;
  }

  G_AircraftHit(dmg->inflictor, dmg->point, dmg->normal);

  // the pilot takes the bullet's damage if it passed through them; the parts took their own. An airship's crew is many,
  // and no bullet through one of them brings it down
  if (!pilot || Pm_Aircraft(s->index)->airship) {
    dmg->damage = 0;
  } else {
    // with a second pilot at the controls, the round's damage is shared out among them: each takes the controls
    // from the one before, so it takes as many more rounds to kill the last
    const int32_t pilots = Maxi(1, aircraft->pilots);
    dmg->damage = Maxi(1, (int32_t) ceilf(pilotForce * dmg->damage / pilots));
  }
}
