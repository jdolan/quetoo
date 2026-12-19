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
 * @brief Kite balloons: placed by `misc_balloon`, they hang over the lines on their tethers, which
 * the winch at the foot of each hauls them up on. A bullet that strikes one damages it, and sets it
 * alight by chance, as a bomb's blast does for certain; there is no incendiary ammunition to model, but
 * a balloon of hydrogen needed little to burn. It burns from the top, drops its observer by parachute,
 * and falls, burning, onto the ground, where it crashes. Its downing scores for the pilot who did it the
 * most harm, and a replacement is hauled up, after a delay.
 */

/**
 * @brief How high, in metres, a balloon hangs above the ground at its origin. Its health is the
 * movement's, PM_BALLOON_HEALTH.
 */
#define G_BALLOON_HEIGHT 1000.f

/**
 * @brief The points a pilot scores for downing an enemy balloon: three fifths of what an aircraft,
 * which shoots back, is worth. A balloon of their own team costs them a kill's.
 */
#define G_BALLOON_POINTS 3

/**
 * @brief How long, in milliseconds, a balloon burns before it falls, still on its tether; how long
 * its wreck burns where it crashed; and how long after it crashes, not after it ignites, the winch
 * begins to haul up its replacement, which the movement's PM_BALLOON_HAUL_SPEED takes about three and a
 * half minutes to raise a kilometre.
 */
#define G_BALLOON_BURN_MILLIS 3000
#define G_BALLOON_WRECK_MILLIS 25000
#define G_BALLOON_RESPAWN_MILLIS 120000

/**
 * @brief The speed, in metres per second, an observer's parachute lowers him at, and how long, in
 * milliseconds, it flies before it is taken from the world, whatever it has met.
 */
#define G_BALLOON_CHUTE_SPEED 6.f
#define G_BALLOON_CHUTE_LIFE 300000

/**
 * @brief How long, in milliseconds, a balloon takes to burn black, for its model's colour.
 */
#define G_BALLOON_CHAR_MILLIS 12000

/**
 * @see g_aces.h
 */
GameBalloon gameBalloons[G_MAX_BALLOONS];

/**
 * @see g_aces.h
 */
GameBalloon *G_Balloon(const GameEntity *ent) {

  if (ent->Think != G_Balloon_Think) {
    return NULL;
  }

  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    if (gameBalloons[i].ent == ent) {
      return &gameBalloons[i];
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
bool G_Balloon_IsFlying(const GameBalloon *b) {
  return b->state == G_BALLOON_HANGING || b->state == G_BALLOON_RISING;
}

/**
 * @brief Hangs the balloon where it swings, about the point: a balloon on its way up sways as one at
 * its tether.
 */
static void G_Balloon_Sway(GameBalloon *b, const Vec3 point) {

  Vec3 angles;
  const Vec3 offset = Pm_BalloonSway(gameLevel.time, b->phase, &angles);

  b->ent->s.origin = Vec3_Add(point, offset);
  b->ent->s.angles = Vec3_Add(MakeVec3(0.f, b->heading, 0.f), angles);

  gi.LinkEntity(b->ent);
}

/**
 * @brief The observer floats down on his parachute, drifting on the wind, until he lands, and goes.
 */
static void G_Balloon_ChuteThink(GameEntity *ent) {

  const float dt = QUETOO_TICK_SECONDS;

  if (gameLevel.time - ent->timestamp > G_BALLOON_CHUTE_LIFE) {
    G_FreeEntity(ent);
    return;
  }

  const float t = (gameLevel.time - ent->timestamp) / 1000.f;

  // he swings beneath his canopy, and the wind takes him
  ent->s.angles.x = 4.f * sinf(t * 1.3f);
  ent->s.angles.z = 7.f * sinf(t * 1.1f + ent->s.number);

  ent->velocity.x = Mixf(ent->velocity.x, ent->CHUTE_DRIFT.x, Minf(1.f, dt * .2f));
  ent->velocity.y = Mixf(ent->velocity.y, ent->CHUTE_DRIFT.y, Minf(1.f, dt * .2f));
  ent->velocity.z = Mixf(ent->velocity.z, -G_BALLOON_CHUTE_SPEED, Minf(1.f, dt * 1.5f));

  const Vec3 end = Vec3_Fmaf(ent->s.origin, dt, ent->velocity);
  const CollisionTrace tr = gi.Trace(ent->s.origin, end, Box3_Zero(), ent, CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);

  if (tr.fraction < 1.f || tr.startSolid) {
    G_FreeEntity(ent);
    return;
  }

  ent->s.origin = end;
  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(ent);
}

/**
 * @brief The observer jumps from the basket as the balloon ignites. His parachute is an entity, drawn
 * as its model.
 */
static void G_Balloon_Jump(const GameBalloon *b) {

  const GameEntity *ent = b->ent;

  Vec3 up;
  Vec3_Vectors(ent->s.angles, NULL, NULL, &up);

  GameEntity *chute = G_AllocEntity("balloon_observer");

  chute->s.model1 = gi.ModelIndex("models/mapobjects/balloon/parachute.obj");
  chute->s.origin = Vec3_Fmaf(ent->s.origin, -10.f, up);
  chute->s.angles = MakeVec3(0.f, RandomRangef(0.f, 360.f), 0.f);
  chute->bounds = MakeBox3(MakeVec3(-3.6f, -3.6f, 0.f), MakeVec3(3.6f, 3.6f, 10.f));
  chute->solid = SOLID_NOT;
  chute->moveType = MOVE_TYPE_NONE;
  chute->timestamp = gameLevel.time;

  // he falls like a stone for a moment, as the canopy opens, and drifts off with the wind
  chute->velocity = MakeVec3(0.f, 0.f, -2.f);
  chute->CHUTE_DRIFT = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), 0.f);

  chute->Think = G_Balloon_ChuteThink;
  chute->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(chute);
}

/**
 * @brief Scores the balloon's downing. The pilot who did it the most harm is credited, with its points
 * if it was the enemy's, and every other enemy pilot who harmed it with an assist's. If it was their own
 * team's, it costs them what a team kill does.
 */
static void G_Balloon_Score(const GameBalloon *b) {

  const int32_t credit = Pm_BalloonCredit(b->harm, MAX_CLIENTS);
  if (credit < 0) {
    return;
  }

  GameClient *cl = ge.clients[credit];
  if (!cl->inUse) {
    return;
  }

  if (b->team && cl->persistent.team == b->team) {
    cl->persistent.frags--;
    G_ScorePoints(cl, -G_KILL_POINTS);
    gi.BroadcastPrint(PRINT_HIGH, "%s burned their own team's balloon\n", cl->persistent.netName);
    return;
  }

  G_ScorePoints(cl, G_BALLOON_POINTS);
  gi.BroadcastPrint(PRINT_HIGH, "%s burned an enemy balloon\n", cl->persistent.netName);

  G_ForEachClient(other, {
    if (other != cl && b->harm[other->ps.client] > 0.f && (!b->team || other->persistent.team != b->team)) {
      G_ScorePoints(other, G_ASSIST_POINTS);
      other->persistent.assists++;
    }
  });
}

/**
 * @brief Sets the balloon alight: its tether burns through, its observer jumps, and its downing is
 * scored, for it can not be saved.
 */
static void G_Balloon_Ignite(GameBalloon *b) {

  GameEntity *ent = b->ent;

  b->state = G_BALLOON_BURNING;
  b->time = gameLevel.time;

  ent->s.effects = EF_ENGINE_FIRE;
  ent->s.BALLOON_WINCH = Vec3_Zero();
  ent->solid = SOLID_NOT;
  ent->takeDamage = false;

  gi.LinkEntity(ent);

  G_Balloon_Score(b);
  G_Balloon_Jump(b);

  G_Ai_Profile_Event(-1, "BALLOON", "event=lost balloon=%d team=%d pos=%d,%d,%d", (int32_t) (b - gameBalloons),
                     b->team ? (int32_t) b->team->id : -1, (int32_t) ent->s.origin.x, (int32_t) ent->s.origin.y,
                     (int32_t) ent->s.origin.z);
}

/**
 * @see g_aces.h
 */
void G_Balloon_Damage(GameBalloon *b, GameDamage *dmg) {

  GameEntity *ent = b->ent;
  const GameClient *attacker = dmg->attacker ? dmg->attacker->client : NULL;

  const int32_t damage = dmg->damage;
  dmg->damage = 0;

  if (!G_Balloon_IsFlying(b)) {
    return;
  }

  if (attacker && damage > 0) {
    b->harm[attacker->ps.client] += damage;

    G_Ai_Profile_Event(attacker->ps.client, "BALLOON", "event=hurt balloon=%d team=%d pos=%d,%d,%d damage=%d",
                       (int32_t) (b - gameBalloons), b->team ? (int32_t) b->team->id : -1, (int32_t) ent->s.origin.x,
                       (int32_t) ent->s.origin.y, (int32_t) ent->s.origin.z, damage);
  }

  G_AircraftHit(dmg->inflictor, dmg->point, dmg->normal);

  // it burns when its health is gone, by bullets or a blast alike
  ent->health -= damage;

  if (ent->health <= 0) {
    G_Balloon_Ignite(b);
  }
}

/**
 * @brief The balloon strikes the ground: it stops where it struck, a burst of flame goes up, and the
 * wreck burns on, until the winch hauls up another.
 */
static void G_Balloon_Crash(GameBalloon *b) {

  GameEntity *ent = b->ent;

  const CollisionTrace tr = gi.Trace(ent->s.origin, Vec3_Fmaf(ent->s.origin, -60.f, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);
  const Vec3 point = tr.fraction < 1.f ? tr.end : ent->s.origin;

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_BALLOON_CRASH);
  gi.WritePosition(point);
  gi.Multicast(point, MULTICAST_PHS);

  b->state = G_BALLOON_WRECK;
  b->time = gameLevel.time;
  b->respawn = gameLevel.time + G_BALLOON_RESPAWN_MILLIS;

  // what is left is a fire on the ground, which has no model: its fabric is ash
  ent->s.model1 = 0;
  ent->s.origin = point;
  ent->s.angles = Vec3_Zero();
  ent->s.BALLOON_CHAR = 0;
  ent->velocity = Vec3_Zero();
  ent->bounds = Box3_Zero();

  gi.LinkEntity(ent);
}

/**
 * @brief A balloon falls, burning, as fast as gravity and the air allow, turning as it comes, until it
 * strikes something.
 */
static void G_Balloon_Fall(GameBalloon *b) {

  GameEntity *ent = b->ent;
  const float dt = QUETOO_TICK_SECONDS;

  b->fall = Pm_BalloonFall(b->fall, dt);

  // it settles nose down, as the fabric above it burns away, and turns
  ent->s.angles.x = Minf(ent->s.angles.x + 18.f * dt, 50.f);
  ent->s.angles.y = ClampEuler(ent->s.angles.y + 22.f * dt);
  ent->s.angles.z = ClampEuler(ent->s.angles.z + 30.f * dt);

  const Vec3 end = Vec3_Fmaf(ent->s.origin, dt, MakeVec3(ent->velocity.x, ent->velocity.y, -b->fall));
  const CollisionTrace tr = gi.Trace(ent->s.origin, end, Box3f(9.f, 9.f, 9.f), ent, CONTENTS_MASK_SOLID);

  ent->s.origin = tr.end;

  if (tr.fraction < 1.f || tr.startSolid) {
    G_Balloon_Crash(b);
  } else {
    gi.LinkEntity(ent);
  }
}

/**
 * @brief The winch hauls up a new balloon, whole and unburnt, from the ground.
 */
static void G_Balloon_Respawn(GameBalloon *b) {

  GameEntity *ent = b->ent;

  memset(b->harm, 0, sizeof(b->harm));

  b->state = G_BALLOON_RISING;
  b->time = gameLevel.time;
  b->fall = 0.f;

  ent->serverFlags &= ~SVF_NO_CLIENT;
  ent->s.model1 = b->model;
  ent->s.effects = 0;
  ent->s.BALLOON_CHAR = 0;
  ent->s.BALLOON_WINCH = b->ground;
  ent->bounds = MakeBox3(MakeVec3(-PM_BALLOON_HALF_WIDTH, -PM_BALLOON_HALF_WIDTH, -PM_BALLOON_BELOW),
                         MakeVec3(PM_BALLOON_HALF_WIDTH, PM_BALLOON_HALF_WIDTH, PM_BALLOON_ABOVE));
  ent->solid = SOLID_DEAD;
  ent->health = ent->maxHealth;
  ent->takeDamage = true;
  ent->velocity = Vec3_Zero();

  G_Balloon_Sway(b, Vec3_Fmaf(b->ground, PM_BALLOON_CLEARANCE, Vec3_Up()));
}

/**
 * @see g_aces.h
 */
void G_Balloon_Think(GameEntity *ent) {

  GameBalloon *b = G_Balloon(ent);
  if (!b) {
    return;
  }

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  const uint32_t elapsed = gameLevel.time - b->time;

  switch (b->state) {
    case G_BALLOON_HANGING:
      G_Balloon_Sway(b, b->rest);
      break;

    case G_BALLOON_RISING: {
      const float climb = b->rest.z - b->ground.z;
      Vec3 point = Vec3_Fmaf(b->ground, Pm_BalloonClimb(elapsed, climb), Vec3_Up());
      if (point.z >= b->rest.z) {
        point = b->rest;
        b->state = G_BALLOON_HANGING;
      }
      G_Balloon_Sway(b, point);
      break;
    }

    case G_BALLOON_BURNING:
      G_Balloon_Sway(b, b->rest);
      ent->s.BALLOON_CHAR = (uint8_t) Mini(255, elapsed * 255 / G_BALLOON_CHAR_MILLIS);

      if (elapsed > G_BALLOON_BURN_MILLIS) {
        b->state = G_BALLOON_FALLING;
        b->fall = 0.f;
        ent->velocity = MakeVec3(RandomRangef(-1.5f, 1.5f), RandomRangef(-1.5f, 1.5f), 0.f);
      }
      break;

    case G_BALLOON_FALLING:
      ent->s.BALLOON_CHAR = (uint8_t) Mini(255, (G_BALLOON_BURN_MILLIS + elapsed) * 255 / G_BALLOON_CHAR_MILLIS);
      G_Balloon_Fall(b);
      break;

    case G_BALLOON_WRECK:
      ent->s.BALLOON_CHAR = (uint8_t) (255 - Mini(255, elapsed * 255 / G_BALLOON_WRECK_MILLIS));
      if (elapsed > G_BALLOON_WRECK_MILLIS) {
        b->state = G_BALLOON_DOWN;
        ent->s.effects = 0;
        ent->serverFlags |= SVF_NO_CLIENT;
        gi.UnlinkEntity(ent);
      }
      break;

    case G_BALLOON_DOWN:
      if (gameLevel.time >= b->respawn) {
        G_Balloon_Respawn(b);
      }
      break;
  }
}

/*QUAKED misc_balloon (0 .5 .5) (-12 -12 -6) (12 12 5)
 Aces: a kite balloon, a Caquot type 28 m long, that hangs over the lines at the end of its tether, to be shot down in flames. Place it anywhere over the ground it is to hang above, with its origin higher than the highest terrain beneath it: the game finds the ground beneath it, and hangs the balloon above that. This one belongs to no team, wears no mark, and scores for any pilot who brings it down; misc_balloon_team1 is the Entente's, with the British roundel, and misc_balloon_team2 the Central Powers', with the Iron Cross. A bullet that strikes it damages it, and about twenty-five of them burn it, as a bomb does at once; it burns from the top, its observer jumps by parachute, and it falls, burning, and crashes in a great fire. Downing it scores for the pilot who did it the most harm, three points, and an assist's for any other enemy pilot who harmed it, and costs a pilot who burns their own team's what a team kill does. Two minutes after it crashes, its winch hauls up another, which takes about three and a half minutes to reach its height, and may be shot while it rises.

 -------- Keys --------
 height : How high, in metres, it hangs above the ground beneath its origin (default 1000).
 health : How much damage it takes before it burns (default 250; a bullet does 10, give or take a quarter).
 angle : The heading its nose points, which is into the wind (default 180).
*/
void G_misc_balloon(GameEntity *ent, const GameTeam *team) {

  // an entry of an earlier level, or of this entity's own, is not this balloon's
  GameBalloon *b = NULL;
  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    if (gameBalloons[i].ent == ent) {
      memset(&gameBalloons[i], 0, sizeof(gameBalloons[i]));
    }
  }
  for (int32_t i = 0; i < G_MAX_BALLOONS && !b; i++) {
    if (!gameBalloons[i].ent || !gameBalloons[i].ent->inUse || gameBalloons[i].ent->Think != G_Balloon_Think) {
      b = &gameBalloons[i];
    }
  }

  if (!b) {
    G_Warn("Too many balloons: %s @ %s\n", ent->classname, vtos(ent->s.origin));
    G_FreeEntity(ent);
    return;
  }

  memset(b, 0, sizeof(*b));
  b->ent = ent;

  b->team = team;

  const Entity *height = gi.EntityValue(ent->def, "height");
  const Entity *health = gi.EntityValue(ent->def, "health");
  const Entity *angle = gi.EntityValue(ent->def, "angle");

  // its winch is on the ground beneath it, and it hangs above that
  const Vec3 origin = ent->s.origin;
  const CollisionTrace tr = gi.Trace(origin, Vec3_Fmaf(origin, -8000.f, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);
  if (tr.fraction == 1.f || tr.startSolid) {
    G_Warn("%s @ %s has no ground beneath it\n", ent->classname, vtos(origin));
  }

  b->ground = tr.fraction < 1.f && !tr.startSolid ? tr.end : origin;
  b->rest = Vec3_Fmaf(b->ground, (height->parsed & ENTITY_FLOAT) && height->value > 0.f ? height->value : G_BALLOON_HEIGHT, Vec3_Up());
  b->heading = (angle->parsed & ENTITY_FLOAT) ? angle->value : 180.f;
  b->phase = RandomRangef(0.f, 600.f);
  b->model = gi.ModelIndex("models/mapobjects/balloon/balloon.obj");
  b->state = G_BALLOON_HANGING;

  // its livery is its team's
  ent->s.BALLOON_LIVERY = team == &gameTeamList[TEAM_RED] ? 1 : team == &gameTeamList[TEAM_BLUE] ? 2 : 0;

  ent->s.model1 = b->model;
  ent->s.BALLOON_WINCH = b->ground;
  ent->bounds = MakeBox3(MakeVec3(-PM_BALLOON_HALF_WIDTH, -PM_BALLOON_HALF_WIDTH, -PM_BALLOON_BELOW),
                         MakeVec3(PM_BALLOON_HALF_WIDTH, PM_BALLOON_HALF_WIDTH, PM_BALLOON_ABOVE));
  ent->solid = SOLID_DEAD;
  ent->moveType = MOVE_TYPE_NONE;
  ent->maxHealth = ent->health = (health->parsed & ENTITY_INTEGER) && health->integer > 0 ? health->integer : PM_BALLOON_HEALTH;
  ent->takeDamage = true;
  ent->Think = G_Balloon_Think;
  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  G_Balloon_Sway(b, b->rest);
}
