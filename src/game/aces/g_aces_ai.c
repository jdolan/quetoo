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
 * @brief The bot pilot: it hunts the enemy its flight is best to, flies as a wingman in a flight or
 * leads one, clears an enemy off a teammate's tail, keeps clear of the ground, the map's edge and its
 * teammates, and flies its aircraft by the stick and the levers, as a player does.
 */

/**
 * @see g_aces.h
 */
GameAiPilot gamePilots[MAX_CLIENTS];

/**
 * @brief How often, in milliseconds, a bot pilot decides; how far, in metres, it sees an aircraft,
 * short of the fog; how near, in metres, it fires at one; the height, in metres, above the ground it
 * keeps; how far ahead, in seconds of flight, it looks for the ground; how far, in metres, from the
 * middle of the map it flies before turning back; and the heights, in metres, it patrols between.
 */
#define G_AI_DECISION_MILLIS 100
#define G_AI_SIGHT 3000.f
#define G_AI_FIRE_RANGE 350.f
#define G_AI_FLOOR 150.f
#define G_AI_LOOK_AHEAD 4.f
#define G_AI_EDGE 6500.f
#define G_AI_PATROL_LOW 900.f
#define G_AI_PATROL_HIGH 1500.f

/**
 * @return True if the client flies an aircraft that a bot may hunt: alive, in the world.
 */
static bool G_Ai_IsFlying(const GameClient *cl) {
  return cl->inUse && cl->entity && cl->entity->inUse && !cl->entity->dead && cl->ps.pmState.type == PM_NORMAL;
}

/**
 * @return True if the bot sees the other aircraft: near enough, with nothing solid between them.
 */
static bool G_Ai_Sees(const GameClient *cl, const GameClient *other) {

  const Vec3 a = cl->entity->s.origin, b = other->entity->s.origin;
  if (Vec3_Distance(a, b) > G_AI_SIGHT) {
    return false;
  }

  return gi.Trace(a, b, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f;
}

/**
 * @brief How far, in metres, a bot looks for a flight to join, and how far from its leader it is
 * before it gives the flight up; how many fly in one, a leader and its wingmen; how long, in
 * milliseconds, a bot that has found no flight waits for others before it presses an attack alone; how
 * near, in metres, an enemy must be for it to fight before then, in its own defence; how many degrees
 * a leader turns from its heading at once while it leads wingmen, so that it never turns into the
 * inside one; how far, in metres, a wingman falls behind before its leader slows, and before it turns
 * back to gather them; how near, in metres, an enemy on a teammate's tail is to be cleared, and how far
 * off a bot goes to clear it; how far, in metres, it looks for a teammate to keep clear of, and how
 * hard it turns from one against its course; how far to its side, in metres, at the most, a wingman
 * aims from afar, and how near the target it stops; how much slower, as a share of its throttle, each wingman attacks
 * than the one before; how far, in degrees, a leader's course is from its heading when it is breaking
 * and its wingmen stand off, and by how much they widen their stations; and how high above its target, in metres, at the
 * most, it approaches from afar, to dive on it.
 */
#define G_AI_JOIN_RANGE 4500.f
#define G_AI_FLIGHT_BREAK 5500.f
#define G_AI_FLIGHT_SIZE 4
#define G_AI_FORM_MILLIS 45000
#define G_AI_SELF_DEFENCE 600.f
#define G_AI_LEADER_TURN 5.f
#define G_AI_STRAGGLER 600.f
#define G_AI_REGROUP 1500.f
#define G_AI_TAIL_RANGE 450.f
#define G_AI_RESCUE_RANGE 2000.f
#define G_AI_AVOID_RANGE 300.f
#define G_AI_AVOID_GAIN 3.f
#define G_AI_FAN 40.f
#define G_AI_STAGGER .05f
#define G_AI_BREAK 20.f
#define G_AI_BREAK_WIDEN 2.f
#define G_AI_FAN_RANGE 150.f
#define G_AI_APPROACH_HEIGHT 200.f

/**
 * @return The aircraft the client flies.
 */
static const PMoveAircraft *G_Ai_Aircraft(const GameClient *cl) {
  return Pm_Aircraft(gameAircraft[cl->ps.client].index);
}

/**
 * @return True if the client flies, and is off the ground.
 */
static bool G_Ai_IsAirborne(const GameClient *cl) {
  return G_Ai_IsFlying(cl) && !(cl->ps.pmState.flags & PMF_ON_GROUND);
}

/**
 * @return The way the client's aircraft points.
 */
static Vec3 G_Ai_Forward(const GameClient *cl) {

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);

  return forward;
}

/**
 * @brief Collects the clients of a flight's wingmen, in the order of their numbers.
 * @return How many there are, up to the size of a flight less its leader.
 */
static int32_t G_Ai_Wingmen(const GameClient *leader, const GameClient *wingmen[G_AI_FLIGHT_SIZE]) {

  int32_t count = 0;

  for (int32_t i = 0; i < sv_maxClients->integer && count < G_AI_FLIGHT_SIZE - 1; i++) {
    const GameClient *other = ge.clients[i];
    if (other->inUse && other->ai && gamePilots[other->ps.client].leader == leader && G_Ai_IsAirborne(other)) {
      wingmen[count++] = other;
    }
  }

  return count;
}

/**
 * @return The speed at which the flight cruises, with the aircraft of the leader, its wingmen and
 * `extra`, if any, or zero if they can not all fly together.
 */
static float G_Ai_FlightSpeed(const GameClient *leader, const PMoveAircraft *extra) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  const PMoveAircraft *lead = G_Ai_Aircraft(leader);
  float top = lead->maxSpeed, stall = lead->stallSpeed;

  for (int32_t i = 0; i < count; i++) {
    const PMoveAircraft *a = G_Ai_Aircraft(wingmen[i]);
    top = Minf(top, a->maxSpeed);
    stall = Maxf(stall, a->stallSpeed);
  }

  if (extra) {
    top = Minf(top, extra->maxSpeed);
    stall = Maxf(stall, extra->stallSpeed);
  }

  return Pm_FormationSpeed(top, stall);
}

/**
 * @return The wingspan, in metres, that a flight keeps its spacing by: its widest.
 */
static float G_Ai_FlightSpan(const GameClient *leader) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  float span = Pm_Wingspan(G_Ai_Aircraft(leader));
  for (int32_t i = 0; i < count; i++) {
    span = Maxf(span, Pm_Wingspan(G_Ai_Aircraft(wingmen[i])));
  }

  return span;
}

/**
 * @return The leader whose flight the bot should join, or NULL. It is the nearest teammate bot in the
 * air that leads or flies alone, has room, and flies at a speed the bot can keep. Two bots on their
 * own would each wait to join the other, so the lower numbered of them leads, and the higher joins it.
 */
static const GameClient *G_Ai_FindLeader(const GameClient *cl) {

  const GameClient *nearest = NULL;
  float distance = G_AI_JOIN_RANGE;

  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (other == cl || !other->inUse || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    if (gamePilots[other->ps.client].leader) {
      continue;
    }

    const GameClient *wingmen[G_AI_FLIGHT_SIZE];
    const int32_t count = G_Ai_Wingmen(other, wingmen);

    if (count >= G_AI_FLIGHT_SIZE - 1 || (count == 0 && other->ps.client > cl->ps.client)) {
      continue;
    }

    if (G_Ai_FlightSpeed(other, a) == 0.f) {
      continue;
    }

    const float d = Vec3_Distance(cl->entity->s.origin, other->entity->s.origin);
    if (d < distance) {
      distance = d;
      nearest = other;
    }
  }

  return nearest;
}

/**
 * @return True if the bot has a teammate bot in the air that it could fly with, near enough to join.
 */
static bool G_Ai_HasCompany(const GameClient *cl) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (other == cl || !other->inUse || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const PMoveAircraft *b = G_Ai_Aircraft(other);
    if (Pm_FormationSpeed(Minf(a->maxSpeed, b->maxSpeed), Maxf(a->stallSpeed, b->stallSpeed)) == 0.f) {
      continue;
    }

    if (Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) < G_AI_JOIN_RANGE) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Keeps the bot's flight: it holds its leader while the leader flies, near and not itself
 * following another, and otherwise looks for a flight to join, or leads its own.
 */
static void G_Ai_UpdateFlight(const GameClient *cl, GameAiPilot *p) {

  if (p->leader) {
    const GameClient *leader = p->leader;
    const bool kept = G_Ai_IsAirborne(leader) && !gamePilots[leader->ps.client].leader && G_OnSameTeam(cl, leader) &&
      Vec3_Distance(cl->entity->s.origin, leader->entity->s.origin) < G_AI_FLIGHT_BREAK;

    if (kept) {
      return;
    }

    p->leader = NULL;
    p->formation = (PMoveFormation) { 0 };
  }

  // a bot that leads wingmen does not give them up to another flight
  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  if (G_Ai_Wingmen(cl, wingmen) == 0) {
    p->leader = G_Ai_FindLeader(cl);
  }
}

/**
 * @return How welcome the enemy is as a target for the bot's flight: near, alone or outnumbered by the
 * flight, below it, and from behind, and the one it hunts already.
 */
static float G_Ai_TargetScore(const GameClient *cl, const GameAiPilot *p, const GameClient *enemy, int32_t strength) {

  const Vec3 origin = cl->entity->s.origin, point = enemy->entity->s.origin;
  const float distance = Vec3_Distance(origin, point);

  int32_t others = 0;
  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];
    if (other != enemy && other->inUse && !G_OnSameTeam(cl, other) && G_Ai_IsFlying(other) &&
        Vec3_Distance(point, other->entity->s.origin) < 700.f) {
      others++;
    }
  }

  float score = -distance / (500.f * p->aggression);

  // alone is best, and an enemy that the flight outnumbers is better than one that outnumbers it
  score += others == 0 ? 2.5f : Clampf(.8f * (strength - 1 - others), -2.4f, 1.6f);

  // diving from above, and from behind
  score += Clampf((origin.z - point.z) / 150.f, -1.5f, 1.5f);

  const Vec3 rear = Vec3_Normalize(Vec3_Subtract(origin, point));
  score -= 1.5f * Vec3_Dot(rear, G_Ai_Forward(enemy));

  if (p->target == enemy->entity) {
    score += 1.5f;
  }

  return score;
}

/**
 * @return The nearest enemy balloon, in the air, that the bot sees, or NULL: a target of opportunity,
 * which only a bot with no aircraft to hunt turns on.
 */
static const GameEntity *G_Ai_SelectBalloon(const GameClient *cl) {

  const GameEntity *best = NULL;
  float nearest = G_AI_SIGHT;

  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    const GameBalloon *b = &gameBalloons[i];
    if (!b->ent || !b->ent->inUse || b->ent->Think != G_Balloon_Think || !G_Balloon_IsFlying(b) ||
        (b->team && b->team == cl->persistent.team)) {
      continue;
    }

    const Vec3 a = cl->entity->s.origin, point = b->ent->s.origin;
    const float distance = Vec3_Distance(a, point);
    if (distance < nearest && gi.Trace(a, point, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f) {
      nearest = distance;
      best = b->ent;
    }
  }

  return best;
}

/**
 * @return The enemy aircraft the bot's flight is best to hunt that the bot sees, or NULL. With none,
 * an enemy balloon it sees.
 */
static const GameEntity *G_Ai_SelectTarget(const GameClient *cl, const GameAiPilot *p) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t strength = 1 + G_Ai_Wingmen(cl, wingmen);

  const GameEntity *best = NULL;
  float bestScore = -FLT_MAX;

  G_ForEachClient(other, {
    if (other == cl || !G_Ai_IsFlying(other) || G_OnSameTeam(cl, other) || !G_Ai_Sees(cl, other)) {
      continue;
    }
    const float score = G_Ai_TargetScore(cl, p, other, strength);
    if (score > bestScore) {
      bestScore = score;
      best = other->entity;
    }
  });

  return best ?: G_Ai_SelectBalloon(cl);
}

/**
 * @return The enemy that has a teammate in its sights, near enough to shoot it, that the bot is best
 * placed to clear: no other teammate bot is nearer to it. Or NULL.
 */
static const GameEntity *G_Ai_Rescue(const GameClient *cl) {

  const GameClient *pursuer = NULL;
  float closest = G_AI_TAIL_RANGE;

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *mate = ge.clients[i];
    if (mate == cl || !mate->inUse || !G_OnSameTeam(cl, mate) || !G_Ai_IsAirborne(mate)) {
      continue;
    }

    const Vec3 mateForward = G_Ai_Forward(mate);

    for (int32_t j = 0; j < sv_maxClients->integer; j++) {
      const GameClient *enemy = ge.clients[j];
      if (!enemy->inUse || G_OnSameTeam(cl, enemy) || !G_Ai_IsFlying(enemy)) {
        continue;
      }

      const Vec3 offset = Vec3_Subtract(enemy->entity->s.origin, mate->entity->s.origin);
      const float distance = Vec3_Length(offset);
      if (distance >= closest || distance < 1.f) {
        continue;
      }

      // behind the teammate, and pointed at it
      const Vec3 dir = Vec3_Scale(offset, 1.f / distance);
      if (Vec3_Dot(dir, mateForward) > -.5f || Vec3_Dot(G_Ai_Forward(enemy), Vec3_Negate(dir)) < .85f) {
        continue;
      }

      closest = distance;
      pursuer = enemy;
    }
  }

  if (!pursuer) {
    return NULL;
  }

  const float mine = Vec3_Distance(cl->entity->s.origin, pursuer->entity->s.origin);
  if (mine > G_AI_RESCUE_RANGE) {
    return NULL;
  }

  // the nearest teammate to it goes, and the others keep their stations
  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];
    if (other == cl || !other->inUse || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const float d = Vec3_Distance(other->entity->s.origin, pursuer->entity->s.origin);
    if (d < mine || (d == mine && other->ps.client < cl->ps.client)) {
      return NULL;
    }
  }

  return pursuer->entity;
}

/**
 * @return The enemy the bot attacks, or NULL. A teammate's pursuer comes first, and is cleared. A
 * wingman attacks what its leader does, or an enemy near it, as its nature bids, and a leader, or a bot
 * on its own, hunts what its flight is best to. A bot that has found no flight, and has company that it
 * waits for, fights only in its own defence until it has waited long enough.
 */
static const GameEntity *G_Ai_ChooseTarget(const GameClient *cl, GameAiPilot *p) {

  const GameEntity *rescue = G_Ai_Rescue(cl);
  if (rescue) {
    p->rescueUntil = gameLevel.time + 3000;
    return rescue;
  }

  if (p->rescueUntil > gameLevel.time && p->target && p->target->client && G_Ai_IsFlying(p->target->client)) {
    return p->target;
  }

  if (p->leader) {
    const GameEntity *shared = gamePilots[p->leader->ps.client].target;

    if (shared && shared->client && G_Ai_IsFlying(shared->client) &&
        Vec3_Distance(cl->entity->s.origin, shared->s.origin) < G_AI_SIGHT + 500.f) {

      // a bold wingman takes the enemy next to the leader's, which it sees, rather than the same one
      if (p->independence > .6f) {
        const GameEntity *next = NULL;
        float distance = 700.f;

        G_ForEachClient(other, {
          if (other->entity == shared || !G_Ai_IsFlying(other) || G_OnSameTeam(cl, other) || !G_Ai_Sees(cl, other)) {
            continue;
          }
          const float d = Vec3_Distance(shared->s.origin, other->entity->s.origin);
          if (d < distance) {
            distance = d;
            next = other->entity;
          }
        });

        if (next) {
          return next;
        }
      }

      return shared;
    }

    // with nothing to share, an enemy at its very elbow is its own to fight
    const GameEntity *own = G_Ai_SelectTarget(cl, p);
    if (own && Vec3_Distance(cl->entity->s.origin, own->s.origin) < G_AI_SELF_DEFENCE) {
      return own;
    }

    return NULL;
  }

  const GameEntity *target = G_Ai_SelectTarget(cl, p);
  if (!target) {
    return NULL;
  }

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const bool formed = G_Ai_Wingmen(cl, wingmen) > 0;

  if (formed || gameLevel.time - p->spawned > G_AI_FORM_MILLIS || !G_Ai_HasCompany(cl)) {
    return target;
  }

  return Vec3_Distance(cl->entity->s.origin, target->s.origin) < G_AI_SELF_DEFENCE ? target : NULL;
}

/**
 * @return How hard to turn away from the teammates the aircraft is near, as a vector of at most unit
 * length, for it to keep two wingspans clear of each.
 */
static Vec3 G_Ai_Avoid(const GameClient *cl) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);
  Vec3 avoid = Vec3_Zero();

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (other == cl || !other->inUse || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    if (Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) > G_AI_AVOID_RANGE) {
      continue;
    }

    const float keep = 3.f * Maxf(Pm_Wingspan(a), Pm_Wingspan(G_Ai_Aircraft(other)));
    avoid = Vec3_Add(avoid, Pm_Separation(cl->entity->s.origin, cl->ps.pmState.velocity,
                                          other->entity->s.origin, other->ps.pmState.velocity, keep));
  }

  return Vec3_Length(avoid) > 1.f ? Vec3_Normalize(avoid) : avoid;
}

/**
 * @return True if a teammate is in the bot's line of fire, near enough to be hit.
 */
static bool G_Ai_FriendInLine(const GameClient *cl, const Vec3 aim, float range) {

  for (int32_t i = 0; i < sv_maxClients->integer; i++) {
    const GameClient *other = ge.clients[i];

    if (other == cl || !other->inUse || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const Vec3 offset = Vec3_Subtract(other->entity->s.origin, cl->entity->s.origin);
    const float distance = Vec3_Length(offset);
    if (distance < range + 20.f && distance > 1.f && Vec3_Dot(Vec3_Scale(offset, 1.f / distance), aim) > cosf(atanf(8.f / distance))) {
      return true;
    }
  }

  return false;
}

/**
 * @return The bot's place among the wingmen of the leader's flight, from 1, or 1 if it is not in it.
 */
static int32_t G_Ai_Place(const GameClient *cl, const GameClient *leader) {

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(leader, wingmen);

  for (int32_t i = 0; i < count; i++) {
    if (wingmen[i] == cl) {
      return i + 1;
    }
  }

  return 1;
}

/**
 * @brief Flies the bot at its station off its leader, as the formation law bids: the slot is back and
 * to the side of the leader, by its place in the flight, in an echelon or a line abreast as it likes.
 */
static void G_Ai_Formation(const GameClient *cl, GameAiPilot *p, const PMoveAircraft *a) {

  const GameClient *leader = p->leader;
  const int32_t place = G_Ai_Place(cl, leader);

  const Vec3 velocity = leader->ps.pmState.velocity;
  const Vec3 nose = Vec3_Length(velocity) > 5.f ? velocity : G_Ai_Forward(leader);
  const Vec3 forward = Vec3_Normalize(MakeVec3(nose.x, nose.y, 0.f));
  const Vec3 right = Vec3_Cross(forward, Vec3_Up());

  const float span = G_Ai_FlightSpan(leader);

  // wingmen take the leader's right and left in turn, and each rank sits further out and back
  const float rank = (float) ((place + 1) / 2);
  const float side = (place & 1) ? 1.f : -1.f;

  // a leader that turns hard, for an enemy, the ground or the edge, is not turned into: they stand off
  const Vec3 leaderDirection = gamePilots[leader->ps.client].direction;
  const float widen = Vec3_Length(velocity) > 5.f &&
    Vec3_Dot(Vec3_Normalize(velocity), leaderDirection) < cosf(Radians(G_AI_BREAK)) ? G_AI_BREAK_WIDEN : 1.f;

  const float back = (p->abreast ? .8f : 2.5f) * span * p->spacing * rank * widen;
  const float lateral = 4.f * span * p->spacing * rank * side * widen;

  Vec3 slot = Vec3_Fmaf(leader->entity->s.origin, -back, forward);
  slot = Vec3_Fmaf(slot, lateral, right);

  Pm_FormationCourse(a, &cl->ps.pmState, slot, velocity, G_WindAt(cl->entity->s.origin), G_Ai_Avoid(cl), G_AI_DECISION_MILLIS / 1000.f,
                     &p->formation, &p->direction, &p->throttle);
}

/**
 * @brief Decides where the bot flies, how fast, and whether it fires: away from the ground first,
 * then back from the map's edge, then after the enemy its flight hunts, and otherwise in formation
 * with its leader, or on patrol with its wingmen, or by itself.
 */
static void G_Ai_Decide(GameClient *cl, GameAiPilot *p, const PMoveAircraft *a) {

  const Vec3 origin = cl->entity->s.origin;
  const Vec3 velocity = cl->ps.pmState.velocity;

  // what flies it is its airspeed, and what it makes good is its ground track
  const float speed = Vec3_Length(Vec3_Subtract(velocity, G_WindAt(origin)));

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);

  const Vec3 level = Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f));
  const float bestClimb = asinf(Clampf(a->climbRate / a->climbSpeed, 0.f, 1.f));

  p->fire = false;

  // on the ground, it flies off alone: it joins a flight in the air
  if (cl->ps.pmState.flags & PMF_ON_GROUND) {
    p->leader = NULL;
    p->target = G_Ai_SelectTarget(cl, p);
  } else {
    G_Ai_UpdateFlight(cl, p);
    p->target = G_Ai_ChooseTarget(cl, p);
  }

  // the ground beneath it, and ahead of it along its flight path
  const Vec3 below = Vec3_Fmaf(origin, -2.f * G_AI_FLOOR, Vec3_Up());
  const float height = gi.Trace(origin, below, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction * 2.f * G_AI_FLOOR;

  const Vec3 ahead = Vec3_Fmaf(origin, G_AI_LOOK_AHEAD, velocity);
  const bool closing = gi.Trace(origin, ahead, Box3_Expand(Box3_Zero(), 3.f), cl->entity, CONTENTS_MASK_SOLID).fraction < 1.f;

  if (height < G_AI_FLOOR || closing) {
    const float climb = speed > 1.3f * a->stallSpeed ? 2.f * bestClimb : .8f * bestClimb;
    p->direction = Vec3_Fmaf(Vec3_Scale(level, cosf(climb)), sinf(climb), Vec3_Up());

    // it keeps clear of its teammates as it pulls up, but never turns down toward the ground for one
    Vec3 avoid = G_Ai_Avoid(cl);
    avoid.z = Maxf(avoid.z, 0.f);
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, avoid));
    p->throttle = 1.f;
    return;
  }

  if (fabsf(origin.x) > G_AI_EDGE || fabsf(origin.y) > G_AI_EDGE) {
    p->direction = Vec3_Normalize(MakeVec3(-origin.x, -origin.y, 0.f));
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, G_Ai_Avoid(cl)));
    p->throttle = .9f;
    return;
  }

  if (p->target) {
    // an aircraft flies, and a balloon hangs, swaying a metre or two a second, which is as still
    const Vec3 targetVelocity = p->target->client ? p->target->client->ps.pmState.velocity : Vec3_Zero();
    const float distance = Vec3_Distance(origin, p->target->s.origin);
    const Vec3 lead = Pm_GunLead(origin, velocity, p->target->s.origin, targetVelocity);

    // too near, and closing, it breaks away to its side and up, rather than colliding
    const Vec3 toward = Vec3_Normalize(Vec3_Subtract(p->target->s.origin, origin));
    if (distance < 60.f && Vec3_Dot(Vec3_Subtract(velocity, targetVelocity), toward) > 0.f) {
      p->direction = Vec3_Normalize(Vec3_Fmaf(Vec3_Cross(toward, Vec3_Up()), .5f, Vec3_Up()));
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, G_Ai_Avoid(cl)));
      p->throttle = 1.f;
      return;
    }

    // from afar it comes in above the target, to dive on it, and flies down onto its lead as it nears
    p->direction = lead;

    const float lift = Clampf01((distance - 400.f) / 400.f) * Minf(G_AI_APPROACH_HEIGHT, .15f * distance);
    if (lift > 0.f && origin.z < p->target->s.origin.z + lift) {
      const Vec3 above = Vec3_Normalize(Vec3_Subtract(Vec3_Fmaf(p->target->s.origin, lift, Vec3_Up()), origin));
      const float share = Clampf01(lift / G_AI_APPROACH_HEIGHT);
      p->direction = Vec3_Normalize(Vec3_Mix(lead, above, share));
    }

    // it keeps out of a dive it can not pull out of above the ground
    if (height < 4.f * G_AI_FLOOR) {
      p->direction.z = Maxf(p->direction.z, -.4f);
    }
    p->throttle = 1.f;

    // a wingman arrives a little behind its leader, and each after the one before, and so is not on its
    // tail as it breaks
    if (p->leader) {
      p->throttle = 1.f - G_AI_STAGGER * G_Ai_Place(cl, p->leader);
    }

    // a wingman comes in to its side of the target, which spreads the flight across its tail, rather
    // than all of it on one point
    if (p->leader && distance > G_AI_FAN_RANGE) {
      const Vec3 across = Vec3_Normalize(Vec3_Cross(p->direction, Vec3_Up()));
      const float side = (G_Ai_Place(cl, p->leader) & 1) ? 1.f : -1.f;
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, side * Minf(G_AI_FAN, .1f * distance) / distance, across));
    }

    // and clear of its teammates, who fly the same enemy down
    const Vec3 avoid = G_Ai_Avoid(cl);
    if (Vec3_Length(avoid) > 0.f) {
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, avoid));
    }

    // it fires within range when its guns bear on the target's span, and no teammate is in the way
    const float range = G_AI_FIRE_RANGE * Mixf(.85f, 1.15f, Clampf01((p->aggression - .7f) / .6f));
    const float bearing = acosf(Clampf(Vec3_Dot(forward, lead), -1.f, 1.f));
    p->fire = distance < range && bearing < atanf(4.f / Maxf(distance, 1.f)) && !G_Ai_FriendInLine(cl, forward, distance);
    return;
  }

  if (p->leader) {
    G_Ai_Formation(cl, p, a);
    return;
  }

  const GameClient *wingmen[G_AI_FLIGHT_SIZE];
  const int32_t count = G_Ai_Wingmen(cl, wingmen);

  // a leader that has lost its wingmen turns back for them, as they fly back to it
  Vec3 gather = Vec3_Zero();
  float straggler = 0.f;

  for (int32_t i = 0; i < count; i++) {
    gather = Vec3_Add(gather, wingmen[i]->entity->s.origin);
    straggler = Maxf(straggler, Vec3_Distance(origin, wingmen[i]->entity->s.origin));
  }

  if (straggler > G_AI_REGROUP) {
    p->waypoint = Vec3_Scale(gather, 1.f / count);
  } else if (Vec3_Equal(p->waypoint, Vec3_Zero()) || Vec3_Distance(origin, p->waypoint) < 400.f) {
    p->waypoint = MakeVec3(RandomRangef(-G_AI_EDGE, G_AI_EDGE) * .85f, RandomRangef(-G_AI_EDGE, G_AI_EDGE) * .85f,
                           RandomRangef(G_AI_PATROL_LOW, G_AI_PATROL_HIGH));
  }

  Vec3 dir = Vec3_Normalize(Vec3_Subtract(p->waypoint, origin));
  dir.z = Clampf(dir.z, -sinf(Radians(20.f)), sinf(.8f * bestClimb));
  p->direction = Vec3_Normalize(dir);
  p->throttle = .85f;

  const Vec3 avoid = G_Ai_Avoid(cl);
  if (Vec3_Length(avoid) > 0.f) {
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, G_AI_AVOID_GAIN, avoid));
  }

  // a leader flies gently, at a speed that its wingmen can keep, which they can not if it turns hard
  // or runs from them
  if (count > 0 && speed > 10.f) {
    p->direction = Pm_LimitTurn(Vec3_Normalize(velocity), p->direction, G_AI_LEADER_TURN);

    float cruise = G_Ai_FlightSpeed(cl, NULL);
    if (cruise == 0.f) {
      cruise = .75f * a->maxSpeed;
    }
    if (straggler > G_AI_STRAGGLER) {
      cruise *= .92f;
    }

    p->throttle = Clampf(.7f + .06f * (cruise - speed), .2f, 1.f);
  } else if (count == 0 && G_Ai_HasCompany(cl)) {
    // alone, with others to wait for, it loiters
    p->throttle = .7f;
  }
}

/**
 * @see g_aces.h
 */
void G_Ai_PrepareCommand_Aces(GameClient *cl, PMoveCmd *cmd) {

  GameAiPilot *p = &gamePilots[cl->ps.client];

  if (cl->entity->dead) {
    p->flying = false;
    p->leader = NULL;
    p->target = NULL;
    p->formation = (PMoveFormation) { 0 };
    p->rescueUntil = 0;

    if (gameLevel.frameNum & 1) {
      cmd->buttons = BUTTON_ATTACK;
    }
    return;
  }

  if (cl->ps.pmState.type != PM_NORMAL) {
    return;
  }

  if (!p->flying) {
    p->flying = true;
    p->spawned = gameLevel.time;
    p->spacing = RandomRangef(.9f, 1.3f);
    p->aggression = RandomRangef(.7f, 1.3f);
    p->independence = RandomRangef(0.f, 1.f);
    p->abreast = RandomRangef(0.f, 1.f) < .3f;
  }

  const GameAircraftState *s = &gameAircraft[cl->ps.client];
  const PMoveAircraft *a = Pm_Aircraft(s->index);

  if (gameLevel.time >= p->nextDecision) {
    G_Ai_Decide(cl, p, a);
    p->nextDecision = gameLevel.time + G_AI_DECISION_MILLIS;
  }

  const float middle = .5f * (a->temperatureMin + a->temperatureMax);

  PMoveControls controls = {
    .throttle = p->throttle,
    .mixture = Pm_IdealMixture(a, cl->entity->s.origin.z),
    .radiator = Clampf(.5f + 2.f * (s->temperature - middle) / (a->temperatureMax - a->temperatureMin), 0.f, 1.f),
  };

  if (cl->ps.pmState.flags & PMF_ON_GROUND) {
    controls.throttle = 1.f;
  }

  // it flies by the air and navigates by the ground: toward a place it crabs into the wind, and at a
  // target it points its guns, whose bullets the wind does not carry, straight at the lead
  const Vec3 wind = G_WindAt(cl->entity->s.origin);
  Vec3 direction = p->direction;
  if (!p->target) {
    direction = Pm_CrabCourse(direction, wind, Vec3_Length(Vec3_Subtract(cl->ps.pmState.velocity, wind)));
  }

  Pm_FlyTowardInWind(a, &cl->ps.pmState, direction, wind, &controls);

  Pm_EncodeControls(&controls, cmd);

  if (cl->ps.pmState.flags & (PMF_STALLED | PMF_SPINNING)) {
    cmd->buttons |= BUTTON_AUTO_LEVEL;
  }

  if (p->fire) {
    cmd->buttons |= BUTTON_ATTACK;
  }
}
