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
 * @brief What harms an aircraft: another that it meets in the air, and the bullets, the blasts and
 * the fire that strike its parts, its pilot, its gunners, its engine, its control surfaces and its
 * airframe, which breaks up.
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
 * @brief How much of the airframe a point of a bullet's damage breaks, so that it takes some sixty
 * hits on the wings and the fuselage to break it up: fabric and wood took a great many holes.
 */
#define G_AIRFRAME_DAMAGE .0015f

/**
 * @brief Gives the client's aircraft its parts' boxes in the world: each box's centre, its axes, and
 * its half extents along them.
 */
static void G_AircraftBoxes(const GameClient *cl, const PMoveAircraft *a, Vec3 *centers, Vec3 axes[3], Vec3 *extents) {

  Vec3 forward, right, up;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, &right, &up);

  axes[0] = forward;
  axes[1] = Vec3_Negate(right);
  axes[2] = up;

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    const Vec3 c = Box3_Center(a->hitBoxes[i]);

    Vec3 center = Vec3_Fmaf(cl->ps.pmState.origin, c.x, axes[0]);
    center = Vec3_Fmaf(center, c.y, axes[1]);
    centers[i] = Vec3_Fmaf(center, c.z, axes[2]);

    extents[i] = Vec3_Scale(Box3_Size(a->hitBoxes[i]), .5f);
  }
}

/**
 * @return True if the oriented boxes overlap, by the separating axis test: they do unless some
 * axis of either, or some cross of an axis of each, separates their projections.
 */
static bool G_BoxesOverlap(const Vec3 ca, const Vec3 aa[3], const Vec3 ea, const Vec3 cb, const Vec3 ab[3], const Vec3 eb) {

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

  for (int32_t i = 0; i < count; i++) {
    const Vec3 l = tests[i];

    const float ra = ea.x * fabsf(Vec3_Dot(aa[0], l)) + ea.y * fabsf(Vec3_Dot(aa[1], l)) + ea.z * fabsf(Vec3_Dot(aa[2], l));
    const float rb = eb.x * fabsf(Vec3_Dot(ab[0], l)) + eb.y * fabsf(Vec3_Dot(ab[1], l)) + eb.z * fabsf(Vec3_Dot(ab[2], l));

    if (fabsf(Vec3_Dot(d, l)) > ra + rb) {
      return false;
    }
  }

  return true;
}

/**
 * @brief Two aircraft meet in the air: they tangle, with a burst of flame where they met, and fall
 * together, sharing what momentum they had, and both their pilots die, and both their engines are
 * stopped, for good. Their wrecks fall, their propellers winding down, until they strike the ground,
 * as any other.
 */
static void G_AircraftCollide(GameClient *a, GameClient *b) {

  const float ma = Pm_Aircraft(gameAircraft[a->ps.client].index)->mass;
  const float mb = Pm_Aircraft(gameAircraft[b->ps.client].index)->mass;

  const Vec3 momentum = Vec3_Add(Vec3_Scale(a->entity->velocity, ma), Vec3_Scale(b->entity->velocity, mb));
  const Vec3 shared = Vec3_Scale(momentum, 1.f / (ma + mb));

  G_AircraftCrash(Vec3_Mix(a->entity->s.origin, b->entity->s.origin, .5f), -1);

  GameClient *pilots[] = { a, b };
  for (size_t i = 0; i < lengthof(pilots); i++) {
    GameEntity *ent = pilots[i]->entity;
    ent->velocity = shared;

    if (!ent->dead) {
      G_StopEngine(pilots[i], &gameAircraft[pilots[i]->ps.client]);

      G_Damage(&(GameDamage) {
        .target = ent,
        .dir = Vec3_Down(),
        .point = ent->s.origin,
        .damage = INT16_MAX,
        .flags = DMG_NO_ARMOR | DMG_NO_GOD,
        .mod = MOD_FALLING,
      });
    }
  }
}

/**
 * @see g_aces.h
 */
void G_CollideAircraft(GameClient *cl) {

  const PMoveAircraft *a = Pm_Aircraft(gameAircraft[cl->ps.client].index);

  Vec3 centersA[MAX_AIRCRAFT_HIT_BOXES], axesA[3], extentsA[MAX_AIRCRAFT_HIT_BOXES];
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
      G_AircraftBoxes(cl, a, centersA, axesA, extentsA);
      boxed = true;
    }

    Vec3 centersB[MAX_AIRCRAFT_HIT_BOXES];
    Vec3 axesB[3];
    Vec3 extentsB[MAX_AIRCRAFT_HIT_BOXES];
    G_AircraftBoxes(other, b, centersB, axesB, extentsB);

    for (int32_t j = 0; j < a->numHitBoxes; j++) {
      for (int32_t k = 0; k < b->numHitBoxes; k++) {
        if (G_BoxesOverlap(centersA[j], axesA, extentsA[j], centersB[k], axesB, extentsB[k])) {
          G_AircraftCollide(cl, other);
          return;
        }
      }
    }
  });
}

/**
 * @see g_aces.h
 */
int32_t G_AircraftZones(const GameEntity *target, const Vec3 point, const Vec3 dir, PMoveZone *zones) {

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

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    const float fraction = Box3_RayFraction(localStart, localEnd, a->hitBoxes[i]);
    if (fraction >= 1.f) {
      continue;
    }

    if (a->hitZones[i] == PM_ZONE_AIRFRAME) {
      airframe = true;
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

  int32_t count = 0;
  for (int32_t i = 0; i < numParts; i++) {
    zones[count++] = parts[i];
    if (parts[i] == PM_ZONE_ENGINE) {
      break;
    }
  }

  if (!count && airframe) {
    zones[count++] = PM_ZONE_AIRFRAME;
  }

  return count;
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
void G_AircraftCrash(const Vec3 origin, int32_t entity) {

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_CRASH);
  gi.WritePosition(origin);
  gi.WriteShort(entity);
  gi.Multicast(origin, MULTICAST_PHS);
}

/**
 * @brief The structure of the airframe that an attack at the point strikes, from where it strikes it, in
 * the aircraft's space: aft of the tail's own parts, the tail; otherwise the wings on the side it is on,
 * and the fuselage's centre, which is on neither, a side by chance.
 * @return The index of the structure, in the order of `GameAircraftState::strain`.
 */
static int32_t G_AircraftStructure(const GameEntity *target, const Vec3 point) {

  const PMoveAircraft *a = Pm_Aircraft(gameAircraft[target->client->ps.client].index);

  Vec3 forward, right, up;
  Vec3_Vectors(target->s.angles, &forward, &right, &up);

  const Vec3 d = Vec3_Subtract(point, target->s.origin);
  const Vec3 local = MakeVec3(Vec3_Dot(d, forward), -Vec3_Dot(d, right), Vec3_Dot(d, up));

  // the tail begins where the boxes of its elevator and rudder do
  float tail = -FLT_MAX;
  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == PM_ZONE_ELEVATOR || a->hitZones[i] == PM_ZONE_RUDDER) {
      tail = Maxf(tail, a->hitBoxes[i].maxs.x);
    }
  }

  if (local.x < tail) {
    return 2;
  }

  if (fabsf(local.y) < .1f) {
    return Randomf() < .5f ? 0 : 1;
  }

  return local.y > 0.f ? 0 : 1;
}

/**
 * @brief Breaks the aircraft's airframe up where it was most strained: the structure fails and
 * separates, and the aircraft flies on without it, through the flight model, which it can not be
 * flown out of. Its surfaces go with it, and its pilot lives, with their own health, until what is
 * left strikes the ground.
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
  s->broken |= bits[structure];

  if (structure == 2) {
    s->elevator = s->rudder = 0.f;
  } else {
    s->ailerons = 0.f;
  }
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

  GameClient *cl = dmg->target->client;
  if (!cl || cl->ps.pmState.type != PM_NORMAL) {
    return;
  }

  dmg->knockback = 0;

  // the harm another does it, by bullets, fire or bombs, credits its death; a god takes none
  GameClient *attacker = dmg->attacker ? dmg->attacker->client : NULL;
  if (attacker && attacker != cl && !G_OnSameTeam(attacker, cl) && dmg->damage > 0 &&
      !((dmg->target->flags & FL_GOD_MODE) && !(dmg->flags & DMG_NO_GOD))) {
    gameAircraft[cl->ps.client].harm[attacker->ps.client] += dmg->damage;
  }

  if (!(dmg->flags & DMG_BULLET)) {
    return;
  }

  // a pilot's aircraft throws debris, not blood
  dmg->flags |= DMG_NO_BLOOD;

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  PMoveZone zones[MAX_AIRCRAFT_HIT_BOXES];
  const int32_t count = G_AircraftZones(dmg->target, dmg->point, dmg->dir, zones);
  if (!count) {
    dmg->damage = 0;
    return;
  }

  // a god's aircraft is struck, but takes no harm in any part, and does not catch fire
  const bool god = (dmg->target->flags & FL_GOD_MODE) && !(dmg->flags & DMG_NO_GOD);
  const float damage = god ? 0.f : dmg->damage;

  bool pilot = false;

  for (int32_t i = 0; i < count; i++) {
    switch (zones[i]) {
      case PM_ZONE_PILOT:
        pilot = true;
        break;
      case PM_ZONE_GUNNER:
      case PM_ZONE_GUNNER_1:
      case PM_ZONE_GUNNER_2:
        // a bullet through a gunner kills him in a few, and silences his gun
        s->gunners[zones[i] - PM_ZONE_GUNNER].health -= damage;
        break;
      case PM_ZONE_ENGINE:
        s->engine = Maxf(0.f, s->engine - damage * G_ENGINE_DAMAGE);
        if (!god && !s->fire && Randomf() < G_FIRE_CHANCE) {
          s->fire = true;
          s->arsonist = dmg->attacker;
        }
        break;
      case PM_ZONE_ELEVATOR:
        s->elevator = Maxf(0.f, s->elevator - damage * G_SURFACE_DAMAGE);
        break;
      case PM_ZONE_AILERONS:
        s->ailerons = Maxf(0.f, s->ailerons - damage * G_SURFACE_DAMAGE);
        break;
      case PM_ZONE_RUDDER:
        s->rudder = Maxf(0.f, s->rudder - damage * G_SURFACE_DAMAGE);
        break;
      case PM_ZONE_AIRFRAME:
        s->airframe = Maxf(0.f, s->airframe - damage * G_AIRFRAME_DAMAGE);
        if (!s->broken) {
          const int32_t structure = G_AircraftStructure(dmg->target, dmg->point);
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

  G_AircraftHit(dmg->inflictor, dmg->point, dmg->normal);

  // the pilot takes the bullet's damage if it passed through them; the parts took their own
  if (!pilot) {
    dmg->damage = 0;
  }
}
