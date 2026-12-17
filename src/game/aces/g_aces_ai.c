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
 * @brief How many fly in a flight: a leader and its wingmen. It sizes the arrays that hold them, and so
 * is not one of the doctrine's numbers.
 */
#define G_AI_FLIGHT_SIZE 4

/**
 * @brief The numbers a bot pilot decides by: the distances, angles and timings of its doctrine. Metres
 * unless a field says otherwise.
 */
typedef struct {
  /**
   * @brief How often, in milliseconds, a bot decides.
   */
  int32_t decisionMillis;

  /**
   * @brief How far a bot sees another aircraft, short of the fog.
   */
  float sight;

  /**
   * @brief How near a bot fires at an aircraft, before its aggression widens or narrows it.
   */
  float fireRange;

  /**
   * @brief The height above the ground that a bot keeps, below which it pulls up.
   */
  float clearance;

  /**
   * @brief How far ahead, in seconds of flight, a bot looks for the ground.
   */
  float lookAhead;

  /**
   * @brief The lowest height that a bot on patrol flies to.
   */
  float patrolLow;

  /**
   * @brief The highest height that a bot on patrol flies to.
   */
  float patrolHigh;

  /**
   * @brief How far from the middle of the level's extent, as a share of its half, a bot picks a patrol waypoint, so that it turns before the edge.
   */
  float waypointMargin;

  /**
   * @brief How near a bot comes to its waypoint before it picks another.
   */
  float waypointReach;

  /**
   * @brief How far a bot looks for a flight to join.
   */
  float joinRange;

  /**
   * @brief How far from its leader a wingman is before it gives the flight up.
   */
  float flightBreak;

  /**
   * @brief How long, in milliseconds, a bot that has found no flight waits for others before it presses an attack alone.
   */
  int32_t formMillis;

  /**
   * @brief How near an enemy must be for a bot waiting to form a flight to fight it, in its own defence.
   */
  float selfDefence;

  /**
   * @brief How many degrees a leader turns from its heading at once while it leads wingmen, so that it never turns into the inside one.
   */
  float leaderTurn;

  /**
   * @brief How far a wingman falls behind before its leader slows.
   */
  float straggler;

  /**
   * @brief How far a wingman falls behind before its leader turns back to gather them.
   */
  float regroup;

  /**
   * @brief How near an enemy on a teammate's tail is to be cleared.
   */
  float tailRange;

  /**
   * @brief How far off a bot goes to clear an enemy from a teammate's tail.
   */
  float rescueRange;

  /**
   * @brief How far a bot looks for a teammate to keep clear of.
   */
  float avoidRange;

  /**
   * @brief How hard a bot turns from a teammate, against its course.
   */
  float avoidGain;

  /**
   * @brief How far to its side, at the most, a wingman aims from afar.
   */
  float fan;

  /**
   * @brief How near the target a wingman stops fanning out to its side.
   */
  float fanRange;

  /**
   * @brief How much slower, as a share of its throttle, each wingman attacks than the one before.
   */
  float stagger;

  /**
   * @brief How far, in degrees, a leader's course is from its heading when it is breaking, and its wingmen stand off.
   */
  float breakAngle;

  /**
   * @brief By how much wingmen widen their stations when their leader breaks.
   */
  float breakWiden;

  /**
   * @brief How high above its target, at the most, a bot approaches from afar, to dive on it.
   */
  float approachHeight;

  /**
   * @brief How near a bot passing an enemy must be to break away, rather than collide.
   */
  float breakOffRange;

  /**
   * @brief How near to an enemy another enemy is for the two to count as flying together, which makes either a harder target.
   */
  float clusterRange;
} GameAiDoctrine;

static const GameAiDoctrine doctrine = {
  .decisionMillis = 100,
  .sight = 3000.f,
  .fireRange = 350.f,
  .clearance = 150.f,
  .lookAhead = 4.f,
  .patrolLow = 900.f,
  .patrolHigh = 1500.f,
  .waypointMargin = .85f,
  .waypointReach = 400.f,
  .joinRange = 4500.f,
  .flightBreak = 5500.f,
  .formMillis = 45000,
  .selfDefence = 600.f,
  .leaderTurn = 5.f,
  .straggler = 600.f,
  .regroup = 1500.f,
  .tailRange = 450.f,
  .rescueRange = 2000.f,
  .avoidRange = 300.f,
  .avoidGain = 3.f,
  .fan = 40.f,
  .fanRange = 150.f,
  .stagger = .05f,
  .breakAngle = 20.f,
  .breakWiden = 2.f,
  .approachHeight = 200.f,
  .breakOffRange = 60.f,
  .clusterRange = 700.f,
};

/**
 * @return The rectangle that a bot keeps to, in the level's x and y: the chart bounds that the level's
 * worldspawn carries, if its build wrote them, which are the extent its author means to be flown; or
 * else the world model's bounds, which a level without a chart is bounded by, sky and all. A level with
 * neither is taken to be 13 km square about the origin. It is read once for each level.
 */
static Box3 G_Ai_Edge(void) {

  static char level[MAX_QPATH];
  static Box3 edge;

  if (!*level || Str_Compare(level, gameLevel.name)) {
    Str_Copy(level, gameLevel.name, sizeof(level));

    float b[4];
    const char *chart = gi.EntityValue(gi.Worldspawn(), "chart_bounds")->string;

    if (chart && sscanf(chart, "%f %f %f %f", &b[0], &b[1], &b[2], &b[3]) == 4 && b[2] > b[0] && b[3] > b[1]) {
      edge = MakeBox3(MakeVec3(b[0], b[1], 0.f), MakeVec3(b[2], b[3], 0.f));
    } else {
      const CollisionBsp *bsp = gi.Bsp();
      const Box3 world = bsp && bsp->numModels ? bsp->models[0].bounds : Box3_Null();

      if (world.maxs.x > world.mins.x && world.maxs.y > world.mins.y) {
        edge = world;
      } else {
        edge = MakeBox3(MakeVec3(-6500.f, -6500.f, 0.f), MakeVec3(6500.f, 6500.f, 0.f));
      }
    }
  }

  return edge;
}

/**
 * @return True if the bot sees the other aircraft: near enough, with nothing solid between them.
 */
static bool G_Ai_Sees(const GameClient *cl, const GameClient *other) {

  const Vec3 a = cl->entity->s.origin, b = other->entity->s.origin;
  if (Vec3_Distance(a, b) > doctrine.sight) {
    return false;
  }

  return gi.Trace(a, b, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f;
}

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
  return G_IsFlying(cl) && !(cl->ps.pmState.flags & PMF_ON_GROUND);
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

  G_ForEachClient(other, {
    if (count < G_AI_FLIGHT_SIZE - 1 && other->ai && gamePilots[other->ps.client].leader == leader && G_Ai_IsAirborne(other)) {
      wingmen[count++] = other;
    }
  });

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
  float distance = doctrine.joinRange;

  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  G_ForEachClient(other, {
    if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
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
  });

  return nearest;
}

/**
 * @return True if the bot has a teammate bot in the air that it could fly with, near enough to join.
 */
static bool G_Ai_HasCompany(const GameClient *cl) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);

  G_ForEachClient(other, {
    if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const PMoveAircraft *b = G_Ai_Aircraft(other);
    if (Pm_FormationSpeed(Minf(a->maxSpeed, b->maxSpeed), Maxf(a->stallSpeed, b->stallSpeed)) == 0.f) {
      continue;
    }

    if (Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) < doctrine.joinRange) {
      return true;
    }
  });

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
      Vec3_Distance(cl->entity->s.origin, leader->entity->s.origin) < doctrine.flightBreak;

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
  G_ForEachClient(other, {
    if (other != enemy && !G_OnSameTeam(cl, other) && G_IsFlying(other) &&
        Vec3_Distance(point, other->entity->s.origin) < doctrine.clusterRange) {
      others++;
    }
  });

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
  float nearest = doctrine.sight;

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
    if (other == cl || !G_IsFlying(other) || G_OnSameTeam(cl, other) || !G_Ai_Sees(cl, other)) {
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
  float closest = doctrine.tailRange;

  G_ForEachClient(mate, {
    if (mate == cl || !G_OnSameTeam(cl, mate) || !G_Ai_IsAirborne(mate)) {
      continue;
    }

    const Vec3 mateForward = G_Ai_Forward(mate);

    G_ForEachClient(enemy, {
      if (G_OnSameTeam(cl, enemy) || !G_IsFlying(enemy)) {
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
    });
  });

  if (!pursuer) {
    return NULL;
  }

  const float mine = Vec3_Distance(cl->entity->s.origin, pursuer->entity->s.origin);
  if (mine > doctrine.rescueRange) {
    return NULL;
  }

  // the nearest teammate to it goes, and the others keep their stations
  G_ForEachClient(other, {
    if (other == cl || !other->ai || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const float d = Vec3_Distance(other->entity->s.origin, pursuer->entity->s.origin);
    if (d < mine || (d == mine && other->ps.client < cl->ps.client)) {
      return NULL;
    }
  });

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

  if (p->rescueUntil > gameLevel.time && p->target && p->target->client && G_IsFlying(p->target->client)) {
    return p->target;
  }

  if (p->leader) {
    const GameEntity *shared = gamePilots[p->leader->ps.client].target;

    if (shared && shared->client && G_IsFlying(shared->client) &&
        Vec3_Distance(cl->entity->s.origin, shared->s.origin) < doctrine.sight + 500.f) {

      // a bold wingman takes the enemy next to the leader's, which it sees, rather than the same one
      if (p->independence > .6f) {
        const GameEntity *next = NULL;
        float distance = doctrine.clusterRange;

        G_ForEachClient(other, {
          if (other->entity == shared || !G_IsFlying(other) || G_OnSameTeam(cl, other) || !G_Ai_Sees(cl, other)) {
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
    if (own && Vec3_Distance(cl->entity->s.origin, own->s.origin) < doctrine.selfDefence) {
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

  if (formed || gameLevel.time - p->spawned > doctrine.formMillis || !G_Ai_HasCompany(cl)) {
    return target;
  }

  return Vec3_Distance(cl->entity->s.origin, target->s.origin) < doctrine.selfDefence ? target : NULL;
}

/**
 * @return How hard to turn away from the teammates the aircraft is near, as a vector of at most unit
 * length, for it to keep two wingspans clear of each.
 */
static Vec3 G_Ai_Avoid(const GameClient *cl) {

  const PMoveAircraft *a = G_Ai_Aircraft(cl);
  Vec3 avoid = Vec3_Zero();

  G_ForEachClient(other, {
    if (other == cl || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    if (Vec3_Distance(cl->entity->s.origin, other->entity->s.origin) > doctrine.avoidRange) {
      continue;
    }

    const float keep = 3.f * Maxf(Pm_Wingspan(a), Pm_Wingspan(G_Ai_Aircraft(other)));
    avoid = Vec3_Add(avoid, Pm_Separation(cl->entity->s.origin, cl->ps.pmState.velocity,
                                          other->entity->s.origin, other->ps.pmState.velocity, keep));
  });

  return Vec3_Length(avoid) > 1.f ? Vec3_Normalize(avoid) : avoid;
}

/**
 * @return True if a teammate is in the bot's line of fire, near enough to be hit.
 */
static bool G_Ai_FriendInLine(const GameClient *cl, const Vec3 aim, float range) {

  G_ForEachClient(other, {
    if (other == cl || !G_OnSameTeam(cl, other) || !G_Ai_IsAirborne(other)) {
      continue;
    }

    const Vec3 offset = Vec3_Subtract(other->entity->s.origin, cl->entity->s.origin);
    const float distance = Vec3_Length(offset);
    if (distance < range + 20.f && distance > 1.f && Vec3_Dot(Vec3_Scale(offset, 1.f / distance), aim) > cosf(atanf(8.f / distance))) {
      return true;
    }
  });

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
    Vec3_Dot(Vec3_Normalize(velocity), leaderDirection) < cosf(Radians(doctrine.breakAngle)) ? doctrine.breakWiden : 1.f;

  const float back = (p->abreast ? .8f : 2.5f) * span * p->spacing * rank * widen;
  const float lateral = 4.f * span * p->spacing * rank * side * widen;

  Vec3 slot = Vec3_Fmaf(leader->entity->s.origin, -back, forward);
  slot = Vec3_Fmaf(slot, lateral, right);

  Pm_FormationCourse(a, &cl->ps.pmState, slot, velocity, G_WindAt(cl->entity->s.origin), G_Ai_Avoid(cl), doctrine.decisionMillis / 1000.f,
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
  const Vec3 below = Vec3_Fmaf(origin, -2.f * doctrine.clearance, Vec3_Up());
  const float height = gi.Trace(origin, below, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction * 2.f * doctrine.clearance;

  const Vec3 ahead = Vec3_Fmaf(origin, doctrine.lookAhead, velocity);
  const bool closing = gi.Trace(origin, ahead, Box3_Expand(Box3_Zero(), 3.f), cl->entity, CONTENTS_MASK_SOLID).fraction < 1.f;

  if (height < doctrine.clearance || closing) {
    const float climb = speed > 1.3f * a->stallSpeed ? 2.f * bestClimb : .8f * bestClimb;
    p->direction = Vec3_Fmaf(Vec3_Scale(level, cosf(climb)), sinf(climb), Vec3_Up());

    // it keeps clear of its teammates as it pulls up, but never turns down toward the ground for one
    Vec3 avoid = G_Ai_Avoid(cl);
    avoid.z = Maxf(avoid.z, 0.f);
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, avoid));
    p->throttle = 1.f;
    return;
  }

  const Box3 edge = G_Ai_Edge();
  const Vec3 middle = Vec3_Scale(Vec3_Add(edge.mins, edge.maxs), .5f);

  if (origin.x < edge.mins.x || origin.x > edge.maxs.x || origin.y < edge.mins.y || origin.y > edge.maxs.y) {
    p->direction = Vec3_Normalize(MakeVec3(middle.x - origin.x, middle.y - origin.y, 0.f));
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, G_Ai_Avoid(cl)));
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
    if (distance < doctrine.breakOffRange && Vec3_Dot(Vec3_Subtract(velocity, targetVelocity), toward) > 0.f) {
      p->direction = Vec3_Normalize(Vec3_Fmaf(Vec3_Cross(toward, Vec3_Up()), .5f, Vec3_Up()));
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, G_Ai_Avoid(cl)));
      p->throttle = 1.f;
      return;
    }

    // from afar it comes in above the target, to dive on it, and flies down onto its lead as it nears
    p->direction = lead;

    const float lift = Clampf01((distance - 400.f) / 400.f) * Minf(doctrine.approachHeight, .15f * distance);
    if (lift > 0.f && origin.z < p->target->s.origin.z + lift) {
      const Vec3 above = Vec3_Normalize(Vec3_Subtract(Vec3_Fmaf(p->target->s.origin, lift, Vec3_Up()), origin));
      const float share = Clampf01(lift / doctrine.approachHeight);
      p->direction = Vec3_Normalize(Vec3_Mix(lead, above, share));
    }

    // it keeps out of a dive it can not pull out of above the ground
    if (height < 4.f * doctrine.clearance) {
      p->direction.z = Maxf(p->direction.z, -.4f);
    }
    p->throttle = 1.f;

    // a wingman arrives a little behind its leader, and each after the one before, and so is not on its
    // tail as it breaks
    if (p->leader) {
      p->throttle = 1.f - doctrine.stagger * G_Ai_Place(cl, p->leader);
    }

    // a wingman comes in to its side of the target, which spreads the flight across its tail, rather
    // than all of it on one point
    if (p->leader && distance > doctrine.fanRange) {
      const Vec3 across = Vec3_Normalize(Vec3_Cross(p->direction, Vec3_Up()));
      const float side = (G_Ai_Place(cl, p->leader) & 1) ? 1.f : -1.f;
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, side * Minf(doctrine.fan, .1f * distance) / distance, across));
    }

    // and clear of its teammates, who fly the same enemy down
    const Vec3 avoid = G_Ai_Avoid(cl);
    if (Vec3_Length(avoid) > 0.f) {
      p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, avoid));
    }

    // it fires within range when its guns bear on the target's span, and no teammate is in the way
    const float range = doctrine.fireRange * Mixf(.85f, 1.15f, Clampf01((p->aggression - .7f) / .6f));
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

  if (straggler > doctrine.regroup) {
    p->waypoint = Vec3_Scale(gather, 1.f / count);
  } else if (Vec3_Equal(p->waypoint, Vec3_Zero()) || Vec3_Distance(origin, p->waypoint) < doctrine.waypointReach) {
    const Vec3 reach = Vec3_Scale(Vec3_Subtract(edge.maxs, edge.mins), .5f * doctrine.waypointMargin);
    p->waypoint = MakeVec3(RandomRangef(middle.x - reach.x, middle.x + reach.x),
                           RandomRangef(middle.y - reach.y, middle.y + reach.y),
                           RandomRangef(doctrine.patrolLow, doctrine.patrolHigh));
  }

  Vec3 dir = Vec3_Normalize(Vec3_Subtract(p->waypoint, origin));
  dir.z = Clampf(dir.z, -sinf(Radians(20.f)), sinf(.8f * bestClimb));
  p->direction = Vec3_Normalize(dir);
  p->throttle = .85f;

  const Vec3 avoid = G_Ai_Avoid(cl);
  if (Vec3_Length(avoid) > 0.f) {
    p->direction = Vec3_Normalize(Vec3_Fmaf(p->direction, doctrine.avoidGain, avoid));
  }

  // a leader flies gently, at a speed that its wingmen can keep, which they can not if it turns hard
  // or runs from them
  if (count > 0 && speed > 10.f) {
    p->direction = Pm_LimitTurn(Vec3_Normalize(velocity), p->direction, doctrine.leaderTurn);

    float cruise = G_Ai_FlightSpeed(cl, NULL);
    if (cruise == 0.f) {
      cruise = .75f * a->maxSpeed;
    }
    if (straggler > doctrine.straggler) {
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
    p->nextDecision = gameLevel.time + doctrine.decisionMillis;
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
