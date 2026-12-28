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
 * @brief What an aircraft fires, and carries to fire: its guns and their bullets, the gunners at its
 * flexible guns, its flare pistol and its bombs.
 */

/**
 * @brief The flare pistol: its flares' speed, their drag, per metre, which lets one fall at no
 * more than 20 m/s, how long each burns, its interval, and the flares.
 */
#define G_FLARE_SPEED 40.f
#define G_FLARE_DRAG .025f
#define G_FLARE_LIFE 8000
#define G_FLARE_INTERVAL 1000
#define G_FLARES 6

/**
 * @brief The bombs: the damage and the blast radius of a 20 lb Cooper, the first type, from which every
 * other's damage grows with its mass and its radius with `Pm_BombScale`, and the interval between them.
 * The loads an aircraft carries are its own, `bombLoads`; how they fall is `PM_BOMB_DRAG`'s.
 */
#define G_BOMB_DAMAGE 200
#define G_BOMB_RADIUS 30.f
#define G_BOMB_INTERVAL 500

/**
 * @brief The time, in milliseconds, between the bombs of a stick, which falls a few metres apart.
 */
#define G_BOMB_STICK_INTERVAL 150

/**
 * @brief The skill of the gunners in a player's aircraft, who have no bot's own. A bot pilot's
 * gunners have the bot's.
 */
#define G_GUNNER_SKILL .35f

/**
 * @brief How long, in milliseconds, a gunner rests between bursts, at his worst and his best.
 */
#define G_GUNNER_REST_SLOW 1800.f
#define G_GUNNER_REST_FAST 700.f

/**
 * @brief How far, as a share, a machine gun's crew misjudge their target's speed in a burst, at the most.
 */
#define G_BURST_MISJUDGE .25f

/**
 * @brief The half width, in metres, of a teammate's aircraft that a machine gun's crew will not fire through.
 */
#define G_BURST_FRIEND_WIDTH 10.f

/**
 * @return The point, in the client's aircraft's space, in the world.
 */
static Vec3 G_AircraftPoint(const GameClient *cl, const Vec3 point) {
  return Pm_BodyPoint(cl->entity->s.origin, cl->angles, point);
}

/**
 * @return True if the bullet, moving from start to end, strikes something, which the trace then
 * describes. A bullet passes through an aircraft's box where it strikes no part of the aircraft.
 */
static bool G_BulletStrikes(const GameEntity *bullet, Vec3 start, const Vec3 end, CollisionTrace *trace) {

  const Vec3 dir = Vec3_Normalize(Vec3_Subtract(end, start));
  const GameEntity *skip = bullet->owner;

  for (int32_t i = 0; i < 4; i++) {
    *trace = gi.Trace(start, end, Box3_Zero(), skip, CONTENTS_MASK_CLIP_PROJECTILE);

    if (trace->fraction == 1.f) {
      return false;
    }

    const GameEntity *ent = trace->ent;
    PMoveZone zones[MAX_AIRCRAFT_HIT_BOXES];
    if (ent->client && ent->client->ps.pmState.type == PM_NORMAL && !G_AircraftZones(ent, trace->end, dir, zones)) {
      start = trace->end;
      skip = ent;
      continue;
    }

    return true;
  }

  return false;
}

/**
 * @brief A bullet striking the world: the earth it throws, unless it struck the sky or under water,
 * and the end of its tracer, which the client game knows by the bullet's number.
 */
static void G_BulletImpact(const GameEntity *bullet, const CollisionTrace *trace) {

  const bool earth = !(trace->surface & SURF_SKY) && !(gi.PointContents(trace->end) & CONTENTS_MASK_LIQUID);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_IMPACT);
  gi.WriteShort(bullet->s.number);
  gi.WritePosition(trace->end);
  gi.WriteDir(trace->plane.normal);
  gi.WriteByte(earth);
  gi.Multicast(trace->end, MULTICAST_PHS);
}

/**
 * @brief A bullet entering water, which it goes on through, once: a ring and a few droplets.
 */
static void G_BulletSplash(GameEntity *bullet, const Vec3 start, const Vec3 end) {

  if (bullet->count || !(gi.PointContents(end) & CONTENTS_MASK_LIQUID)) {
    return;
  }

  bullet->count = 1;

  const CollisionTrace tr = gi.Trace(start, end, Box3_Zero(), NULL, CONTENTS_MASK_LIQUID);
  if (tr.fraction == 1.f || tr.startSolid) {
    return;
  }

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_SPLASH);
  gi.WritePosition(tr.end);
  gi.Multicast(tr.end, MULTICAST_PHS);
}

/**
 * @brief Moves a bullet through the frame, and strikes what it meets, or is spent. What it strikes,
 * and where it enters water, the clients are told, as the game alone traces it: they fly each
 * bullet's tracer, but do not trace it.
 */
static void G_BulletThink(GameEntity *ent) {

  Vec3 origin = ent->s.origin, velocity = ent->velocity;
  Pm_ProjectileMove(&origin, &velocity, PM_BULLET_DRAG, QUETOO_TICK_SECONDS);

  CollisionTrace trace;
  const bool strikes = G_BulletStrikes(ent, ent->s.origin, origin, &trace);

  G_BulletSplash(ent, ent->s.origin, strikes ? trace.end : origin);

  if (strikes) {

    // an aircraft's hit is told by its damage, as only that knows the part it struck, and a balloon's, and an
    // aircraft parked on a field's
    if (!((const GameEntity *) trace.ent)->client && !G_Balloon(trace.ent) && !G_ParkedAircraft(trace.ent)) {
      G_BulletImpact(ent, &trace);
    }

    // a gun on the ground spares its own team's aircraft, as g_friendlyFire allows, as their pilots do
    const float share = G_Antiaircraft_FriendlyFire(ent->owner, trace.ent);

    G_Damage(&(GameDamage) {
      .target = trace.ent,
      .inflictor = ent,
      .attacker = ent->owner,
      .dir = Vec3_Normalize(velocity),
      .point = trace.end,
      .normal = trace.plane.normal,
      .damage = (int32_t) lroundf(ent->damage * share),
      .flags = DMG_BULLET,
      .mod = MOD_MACHINEGUN,
    });

    G_FreeEntity(ent);
    return;
  }

  if (gameLevel.time - ent->timestamp > PM_BULLET_LIFE) {
    G_FreeEntity(ent);
    return;
  }

  ent->s.origin = origin;
  ent->velocity = velocity;
  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/**
 * @see g_aces.h
 */
GameEntity *G_SpawnBullet(GameEntity *owner, const Vec3 muzzle, const Vec3 velocity, int32_t damage) {

  GameEntity *bullet = G_AllocEntity(__func__);

  bullet->owner = owner;
  bullet->damage = (int16_t) Clampf(damage, 0, INT16_MAX);
  bullet->s.origin = muzzle;
  bullet->velocity = velocity;
  bullet->serverFlags = SVF_NO_CLIENT;
  bullet->Think = G_BulletThink;
  bullet->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  return bullet;
}

/**
 * @brief Fires a bullet from the gun's muzzle along the direction, within the guns' spread, at the
 * aircraft's speed and the bullet's own. It flies, falling and slowing, as the client game draws it,
 * which is told of it once, as it is fired. It is told which gun fired, not where, because it draws
 * the flash and the tracer from the gun on the aircraft as it draws it, which is ahead of where the
 * game fired it by the time it hears. The guns are numbered from the aircraft's fixed guns, then
 * from `MAX_AIRCRAFT_GUNS`, its mounts: its gunners' guns. A bullet is its pilot's, whoever fires it,
 * and credits the pilot with what it strikes.
 */
static void G_FireBullet(GameClient *cl, int32_t gun, const Vec3 muzzle, const Vec3 dir) {

  const PMoveAircraft *a = Pm_Aircraft(gameAircraft[cl->ps.client].index);
  const PMoveGun *g = gun < MAX_AIRCRAFT_GUNS ? a->gunTypes[gun] : a->mounts[gun - MAX_AIRCRAFT_GUNS].gunType;
  assert(g);

  const Vec3 spread = G_TurnedDir(dir, RandomRangef(-g->spread, g->spread), RandomRangef(-g->spread, g->spread));

  GameEntity *bullet = G_SpawnBullet(cl->entity, muzzle, Vec3_Fmaf(cl->ps.pmState.velocity, PM_BULLET_SPEED, spread), g->damage);

  gameAircraft[cl->ps.client].fireTime = gameLevel.time;

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_GUNFIRE);
  gi.WriteShort(cl->entity->s.number);
  gi.WriteByte(gun);
  gi.WriteShort(bullet->s.number);
  gi.WritePosition(bullet->velocity);
  gi.Multicast(muzzle, MULTICAST_PHS);
}

/**
 * @brief Fires the aircraft's guns on the trigger, each from its own muzzle, toward the point ahead
 * where they converge or along the angle it is mounted at, as long as the bullets last. They fire
 * together, as fast as the slowest of them, whose interval is returned with the rounds fired.
 */
static int32_t G_FireTrigger(GameClient *cl, int32_t trigger, uint32_t *interval) {

  const PMoveAircraft *a = Pm_Aircraft(gameAircraft[cl->ps.client].index);

  Vec3 forward, right, up;
  Vec3_Vectors(cl->angles, &forward, &right, &up);

  *interval = 0;
  int32_t fired = 0;

  for (int32_t i = 0; i < a->numGuns && cl->inventory[AMMO_BULLETS] > fired; i++) {
    if (a->gunTriggers[i] != trigger) {
      continue;
    }

    const Vec3 muzzle = G_AircraftPoint(cl, a->guns[i]);

    G_FireBullet(cl, i, muzzle, Pm_GunDirection(a, i, forward, right, up));
    if (a->gunTypes[i]->interval > *interval) {
      *interval = a->gunTypes[i]->interval;
    }
    fired++;
  }

  return fired;
}

/**
 * @brief Fires the aircraft's second guns while the pilot holds their trigger, `BUTTON_ATTACK2`, at
 * their own rate, from the bullets that the first guns share.
 */
static void G_FireSecondGuns(GameClient *cl) {

  if (!((cl->buttons | cl->latchedButtons) & BUTTON_ATTACK2)) {
    return;
  }

  cl->latchedButtons &= ~BUTTON_ATTACK2;

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  // a small epsilon for low server frame rates, as the first guns have
  if (s->secondGunTime > gameLevel.time + 1) {
    return;
  }

  uint32_t interval;
  const int32_t fired = G_FireTrigger(cl, 2, &interval);
  if (fired == 0) {
    return;
  }

  s->secondGunTime = gameLevel.time + interval;

  cl->spawnProtectionTime = 0;
  cl->inventory[AMMO_BULLETS] -= fired;

  G_ClientShotStats(cl);
}

/**
 * @see g_aces.h
 */
void G_FireGuns(GameClient *cl) {

  if (G_FireWeapon(cl)) {
    uint32_t interval;
    const int32_t fired = G_FireTrigger(cl, 1, &interval);

    G_WeaponFired(cl, interval, fired);
  }

  G_FireSecondGuns(cl);
}

/**
 * @see g_aces.h
 */
Vec3 G_TurnedDir(const Vec3 dir, float right, float up) {

  Vec3 toRight, upward;
  Vec3_Vectors(Vec3_Euler(dir), NULL, &toRight, &upward);

  return Vec3_Normalize(Vec3_Fmaf(Vec3_Fmaf(dir, right, toRight), up, upward));
}

/**
 * @see g_aces.h
 */
void G_Burst_Begin(GameBurst *burst, int32_t rounds, float skill) {

  const float spread = Pm_GunnerSpread(skill);

  burst->rounds = rounds;
  burst->errorRight = RandomRangef(-spread, spread);
  burst->errorUp = RandomRangef(-spread, spread);
  burst->leadScale = 1.f + RandomRangef(-G_BURST_MISJUDGE, G_BURST_MISJUDGE);
}

/**
 * @see g_aces.h
 */
void G_Burst_Watch(GameBurst *burst, const Vec3 velocity, float seconds) {
  burst->seen = Vec3_Mix(burst->seen, velocity, G_BURST_EYE * seconds);
}

/**
 * @see g_aces.h
 */
Vec3 G_Burst_Lead(const GameBurst *burst, const Vec3 muzzle, const Vec3 velocity, const Vec3 target) {
  return Vec3_Normalize(Pm_GunLead(muzzle, velocity, target, Vec3_Scale(burst->seen, burst->leadScale)));
}

/**
 * @see g_aces.h
 */
void G_Burst_Fired(GameBurst *burst) {
  burst->rounds--;
  burst->leadScale = 1.f + (burst->leadScale - 1.f) * G_BURST_WALK;
}

/**
 * @see g_aces.h
 */
bool G_FriendInLine(const GameTeam *team, const GameClient *shooter, const Vec3 muzzle, const Vec3 dir, float range) {

  if (!gameLevel.teams || !team) {
    return false;
  }

  G_ForEachClient(cl, {
    if (cl == shooter || !G_IsFlying(cl) || cl->persistent.team != team) {
      continue;
    }

    // along the line and across it: the line passes the aircraft's middle within its width
    const Vec3 offset = Vec3_Subtract(cl->entity->s.origin, muzzle);
    const float along = Vec3_Dot(offset, dir);

    if (along > 0.f && along < range + G_BURST_FRIEND_WIDTH &&
        Vec3_Length(Vec3_Fmaf(offset, -along, dir)) < G_BURST_FRIEND_WIDTH + .05f * along) {
      return true;
    }
  });

  return false;
}

/**
 * @return True if the aircraft is one the gunners may engage: another's, flying and alive.
 */
static bool G_GunnerThreat(const GameClient *cl, const GameClient *other) {
  return other != cl && G_IsFlying(other) && !G_OnSameTeam(cl, other);
}

/**
 * @return True if the balloon is one the gunners may engage: in the air, and not of their own team, as
 * the pilots choose theirs.
 */
static bool G_GunnerBalloon(const GameClient *cl, const GameBalloon *b) {
  return G_Balloon_IsFlying(b) && !(b->team && b->team == cl->persistent.team);
}

/**
 * @return True if the gunner may go on engaging the target, an aircraft or a balloon, with where it is
 * and how it moves.
 */
static bool G_GunnerTarget(const GameClient *cl, const GameEntity *target, Vec3 *origin, Vec3 *velocity) {

  if (target->client) {
    if (!G_GunnerThreat(cl, target->client)) {
      return false;
    }

    *velocity = target->client->ps.pmState.velocity;
  } else {
    const GameBalloon *b = G_Balloon(target);
    if (!b || !G_GunnerBalloon(cl, b)) {
      return false;
    }

    // a balloon sways and rises too slowly to lead
    *velocity = Vec3_Zero();
  }

  *origin = target->s.origin;
  return true;
}

/**
 * @return The nearest of the targets, each at its position in the aircraft's space, that the mount's
 * gun bears on, in range, and that the gunner can see, or NULL. One he can not see, he looks past for
 * another.
 */
static const GameEntity *G_GunnerChoose(const GameClient *cl, const PMoveAircraft *a, int32_t mount, const Vec3 muzzle,
                                        const GameEntity **targets, Vec3 *positions, int32_t count) {

  while (count) {
    const int32_t best = Pm_GunnerChoose(a, mount, positions, count, PM_GUNNER_RANGE);
    if (best < 0) {
      break;
    }

    if (gi.Trace(muzzle, targets[best]->s.origin, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID).fraction == 1.f) {
      return targets[best];
    }

    targets[best] = targets[count - 1];
    positions[best] = positions[count - 1];
    count--;
  }

  return NULL;
}

/**
 * @brief The enemy aircraft that a crew's gunners may engage, and their positions in its aircraft's space.
 */
typedef struct {
  const GameEntity *targets[MAX_CLIENTS + G_MAX_BALLOONS];
  Vec3 positions[MAX_CLIENTS + G_MAX_BALLOONS];
  int32_t count;
} GameGunnerTargets;

/**
 * @brief Adds an aircraft or a balloon to those that the client's gunners may engage.
 */
static void G_AddGunnerTarget(const GameClient *cl, GameGunnerTargets *t, const GameEntity *ent) {
  t->targets[t->count] = ent;
  t->positions[t->count++] = Pm_BodyDir(cl->angles, Vec3_Subtract(ent->s.origin, cl->entity->s.origin));
}

/**
 * @return The way, in degrees left of the nose, that the gunner faces to look along the direction, in the
 * world, from his muzzle.
 */
static float G_GunnerFace(const GameClient *cl, const PMoveAircraft *a, int32_t mount, const Vec3 dir) {
  return Pm_GunnerFace(a, mount, Pm_Bearing(Pm_BodyDir(cl->angles, dir)));
}

/**
 * @brief Turns the gunner through the frame, at `PM_GUNNER_TURN`, to face the aircraft or balloon he
 * engages, or else the enemy he watches as it closes (`Pm_GunnerWatch`), or else the nose. The client game
 * turns him as he is drawn by the same rules, for nothing is sent of him.
 */
static void G_GunnerTurn(const GameClient *cl, const PMoveAircraft *a, int32_t mount, GameGunner *g, const Vec3 muzzle,
                         const GameGunnerTargets *enemies) {

  float face = 0.f;

  Vec3 origin, motion;
  if (g->target && G_GunnerTarget(cl, g->target, &origin, &motion)) {
    face = G_GunnerFace(cl, a, mount, Vec3_Subtract(origin, muzzle));
  } else {
    const int32_t watched = Pm_GunnerWatch(a, mount, enemies->positions, enemies->count);
    if (watched != -1) {
      face = Pm_GunnerFace(a, mount, Pm_Bearing(Vec3_Subtract(enemies->positions[watched], a->mounts[mount].gun)));
    }
  }

  g->yaw = Pm_GunnerTurn(g->yaw, face, QUETOO_TICK_SECONDS);
}

/**
 * @brief Ends the gunner's burst, and rests him.
 */
static void G_GunnerRest(GameGunner *g, float skill) {
  g->burst.rounds = 0;
  g->restTime = gameLevel.time + (uint32_t) Mixf(G_GUNNER_REST_SLOW, G_GUNNER_REST_FAST, skill);
}

/**
 * @brief Works one gunner, by his first mount: he picks the nearest enemy aircraft that his gun bears on, in range, and
 * in the clear, or with none, the nearest such enemy balloon in the air, takes a moment to react to
 * it, and fires a burst at where it will be, with an error that his skill sets, then rests; and changes
 * his drum when it is spent, until he has no more. He turns all the while (`G_GunnerTurn`), and fires
 * only the way he faces: he opens fire once he has reacted and faces his target, and holds each round
 * that he does not face his aim for. Where he holds fire, a teammate in the line, or the target out of
 * his arcs or out of the fight, his burst ends.
 */
static void G_RunGunner(GameClient *cl, GameAircraftState *s, int32_t gunner, float skill, const GameGunnerTargets *enemies) {

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  GameGunner *g = &s->gunners[gunner];

  if (g->health <= 0.f) {
    return;
  }

  int32_t mount = g->mount;
  Vec3 muzzle = G_AircraftPoint(cl, a->mounts[mount].gun);

  G_GunnerTurn(cl, a, mount, g, muzzle, enemies);

  if (g->rounds <= 0 || gameLevel.time < g->reloadTime) {
    return;
  }

  Vec3 origin, motion;

  // in a burst, he follows the aircraft or balloon he began it on
  if (g->burst.rounds > 0) {

    bool fire = g->target && G_GunnerTarget(cl, g->target, &origin, &motion);
    Vec3 dir = Vec3_Zero();

    if (fire) {
      const float distance = Vec3_Distance(muzzle, origin);

      G_Burst_Watch(&g->burst, motion, QUETOO_TICK_SECONDS);
      dir = G_Burst_Lead(&g->burst, muzzle, cl->ps.pmState.velocity, origin);
      dir = G_TurnedDir(dir, g->burst.errorRight, g->burst.errorUp);

      fire = distance < G_BURST_FOLLOW * PM_GUNNER_RANGE && distance > PM_GUNNER_RANGE_MIN &&
             Pm_MountBears(a, mount, Pm_BodyDir(cl->angles, dir)) &&
             !G_FriendInLine(cl->persistent.team, cl, muzzle, dir, distance);
    }

    if (!fire) {
      g->target = NULL;
      G_GunnerRest(g, skill);
      return;
    }

    // he fires only the way he faces, and holds each round until he does
    if (gameLevel.time >= g->nextFire && Pm_GunnerIsFacing(g->yaw, G_GunnerFace(cl, a, mount, dir))) {
      G_FireBullet(cl, MAX_AIRCRAFT_GUNS + mount, muzzle, dir);
      G_Burst_Fired(&g->burst);

      const PMoveGun *gun = a->mounts[mount].gunType;

      g->nextFire = gameLevel.time + gun->interval;
      g->rounds--;

      if (g->rounds <= 0) {
        g->rounds = Mini(gun->drum, g->spare);
        g->spare -= g->rounds;
        g->reloadTime = gameLevel.time + gun->reload;
        g->burst.rounds = 0;

        if (g->rounds <= 0) {
          g->target = NULL;
          G_Debug("%s's gunner %d is out of rounds\n", cl->persistent.netName, gunner);
        }
      }

      if (g->burst.rounds <= 0) {
        G_GunnerRest(g, skill);
      }
    }
    return;
  }

  if (gameLevel.time < g->restTime) {
    return;
  }

  // the nearest enemy aircraft that a gun of his bears on, the first of them that does, or with none, the nearest
  // such enemy balloon
  const GameEntity *target = NULL;

  for (int32_t balloons = 0; balloons < 2 && !target; balloons++) {
    GameGunnerTargets all = *enemies;

    if (balloons) {
      all.count = 0;

      for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
        if (G_GunnerBalloon(cl, &gameBalloons[i])) {
          G_AddGunnerTarget(cl, &all, gameBalloons[i].ent);
        }
      }
    }

    for (int32_t i = gunner; i < a->numMounts && !target; i++) {
      if (Pm_MountGunner(a, i) == gunner) {
        GameGunnerTargets t = all;
        const Vec3 at = G_AircraftPoint(cl, a->mounts[i].gun);

        target = G_GunnerChoose(cl, a, i, at, t.targets, t.positions, t.count);
        if (target) {
          mount = g->mount = i;
          muzzle = at;
        }
      }
    }
  }

  if (!target || !G_GunnerTarget(cl, target, &origin, &motion)) {
    g->target = NULL;
    return;
  }

  // a new target takes him a moment to react to
  if (g->target != target) {
    g->target = target;
    g->aimTime = gameLevel.time + Pm_GunnerReaction(skill);
    g->burst.seen = motion;
  }

  // he opens fire once he has reacted, and faces it
  if (gameLevel.time < g->aimTime ||
      !Pm_GunnerIsFacing(g->yaw, G_GunnerFace(cl, a, mount, Vec3_Subtract(origin, muzzle)))) {
    return;
  }

  G_Burst_Begin(&g->burst, RandomRangei(PM_GUNNER_BURST_MIN, PM_GUNNER_BURST_MAX + 1), skill);
  g->nextFire = gameLevel.time;
}

/**
 * @see g_aces.h
 */
void G_RunGunners(GameClient *cl) {

  if (!G_IsAirborne(cl)) {
    return;
  }

  GameAircraftState *s = &gameAircraft[cl->ps.client];

  // an airframe that has broken up is a wreck in all but name
  if (s->broken) {
    return;
  }

  if (g_aiNoTarget->integer) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(s->index);
  const float skill = cl->ai ? Clampf01(cl->ai->personality.skill) : G_GUNNER_SKILL;

  if (!a->numMounts) {
    return;
  }

  GameGunnerTargets enemies = { .count = 0 };
  G_ForEachClient(other, {
    if (G_GunnerThreat(cl, other)) {
      G_AddGunnerTarget(cl, &enemies, other->entity);
    }
  });

  for (int32_t i = 0; i < a->numMounts; i++) {
    if (Pm_MountGunner(a, i) == i) {
      G_RunGunner(cl, s, i, skill, &enemies);
    }
  }
}

/**
 * @return True if the projectile, moved through the frame, falling and slowed by its drag,
 * strikes something, which the trace then describes. It is moved to where it strikes, or to where
 * it flies.
 */
static bool G_ProjectileMove(GameEntity *ent, float drag, CollisionTrace *trace) {

  Vec3 origin = ent->s.origin, velocity = ent->velocity;
  Pm_ProjectileMoveInAir(&origin, &velocity, drag, QUETOO_TICK_SECONDS, G_WindAt(origin));

  *trace = gi.Trace(ent->s.origin, origin, ent->bounds, ent, ent->clipMask);

  ent->s.origin = trace->end;
  ent->velocity = velocity;

  gi.LinkEntity(ent);

  return trace->fraction < 1.f;
}

/**
 * @return The top of the aircraft's pilot, in its space, from which the flare pistol is fired.
 */
static Vec3 G_AircraftPilot(const PMoveAircraft *a) {

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == PM_ZONE_PILOT) {
      const Vec3 center = Box3_Center(a->hitBoxes[i]);
      return MakeVec3(center.x, center.y, a->hitBoxes[i].maxs.z);
    }
  }

  return Vec3_Zero();
}

/**
 * @brief A flare arcs, and comes to rest where it lands, until it burns out.
 */
static void G_FlareThink(GameEntity *ent) {

  if (gameLevel.time - ent->timestamp > G_FLARE_LIFE) {
    G_FreeEntity(ent);
    return;
  }

  CollisionTrace trace;
  if (!Vec3_Equal(ent->velocity, Vec3_Zero()) && G_ProjectileMove(ent, G_FLARE_DRAG, &trace)) {
    ent->velocity = Vec3_Zero();
  }

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/**
 * @see g_aces.h
 */
void G_FireFlarePistol(GameClient *cl, GameAircraftState *s, const PMoveCmd *cmd) {

  if (!(cl->latchedButtons & BUTTON_ATTACK4)) {
    return;
  }

  cl->latchedButtons &= ~BUTTON_ATTACK4;

  if (s->flareTime > gameLevel.time || cl->inventory[AMMO_FLARES] < 1) {
    return;
  }

  const PMoveAircraft *a = Pm_Aircraft(s->index);

  Vec3 aim = Vec3_Normalize(cmd->muzzle);
  if (Vec3_Equal(aim, Vec3_Zero())) {
    Vec3 forward, up;
    Vec3_Vectors(cl->angles, &forward, NULL, &up);
    aim = Vec3_Normalize(Vec3_Fmaf(Vec3_Scale(forward, .6f), .8f, up));
  }

  GameEntity *flare = G_AllocEntity(__func__);

  flare->owner = cl->entity;
  flare->s.client = cl->entity->s.client;
  flare->s.origin = G_AircraftPoint(cl, Vec3_Add(G_AircraftPilot(a), MakeVec3(0.f, 0.f, .3f)));
  flare->velocity = Vec3_Fmaf(cl->ps.pmState.velocity, G_FLARE_SPEED, aim);
  flare->bounds = Box3f(.2f, .2f, .2f);
  flare->clipMask = CONTENTS_MASK_SOLID;
  flare->s.effects = EF_FLARE;
  flare->Think = G_FlareThink;
  flare->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(flare);

  cl->inventory[AMMO_FLARES]--;
  s->flareTime = gameLevel.time + G_FLARE_INTERVAL;
}

/**
 * @brief Bursts the bomb where it is, on what it struck, with the damage of its mass and the blast of its
 * scale. Its entity's `data` is its type's index.
 */
static void G_BombExplode(GameEntity *ent, const CollisionTrace *trace) {

  const PMoveBomb *bomb = Pm_Bomb((int32_t) ent->s.data);

  const int32_t damage = (int32_t) lroundf(G_BOMB_DAMAGE * bomb->mass / Pm_Bomb(0)->mass);
  const float radius = G_BOMB_RADIUS * Pm_BombScale(bomb);

  G_RadiusDamage(ent, ent->owner, NULL, damage, 0, radius, MOD_EXPLOSIVE);

  // the artillery's own boxes would hide them from the generic blast
  G_GroundGun_Blast(ent, ent->owner, damage, radius);

  // and the fields, which it closes, bombed enough
  G_Aerodrome_Blast(ent, ent->owner, damage, radius);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_BURST);
  gi.WritePosition(ent->s.origin);
  gi.WriteByte((int32_t) ent->s.data);
  gi.WriteByte(G_ThrowsEarth(trace));
  gi.Multicast(ent->s.origin, MULTICAST_PHS);

  G_FreeEntity(ent);
}

/**
 * @brief A bomb falls, and bursts on whatever it strikes but the aircraft that dropped it.
 */
static void G_BombThink(GameEntity *ent) {

  CollisionTrace trace;
  if (G_ProjectileMove(ent, PM_BOMB_DRAG, &trace)) {
    G_BombExplode(ent, &trace);
    return;
  }

  if (gameLevel.time - ent->timestamp > PM_BOMB_LIFE) {
    G_FreeEntity(ent);
    return;
  }

  ent->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;
}

/**
 * @return The bombs that a press of the release drops, as a stick: the pilot's `salvo`, 1, 2, 4 or 8. A
 * bot drops them one at a time.
 */
static int32_t G_BombSalvo(const GameClient *cl) {

  if (cl->ai) {
    return 1;
  }

  char value[MAX_INFO_STRING_VALUE];
  InfoString_Get(cl->persistent.userInfo, "salvo", value, sizeof(value));

  const long salvo = strtol(value, NULL, 10);

  return salvo >= 8 ? 8 : salvo >= 4 ? 4 : salvo >= 2 ? 2 : 1;
}

/**
 * @see g_aces.h
 */
const PMoveBomb *G_Bomb(const GameAircraftState *s) {
  return s->bomb ?: Pm_Bomb(0);
}

/**
 * @see g_aces.h
 */
void G_DropBomb(GameClient *cl, GameAircraftState *s) {

  // a press releases a stick of the pilot's salvo, once the last has fallen
  if (cl->latchedButtons & BUTTON_ATTACK3) {
    cl->latchedButtons &= ~BUTTON_ATTACK3;

    if (!s->salvo && s->bombTime <= gameLevel.time) {
      s->salvo = G_BombSalvo(cl);
    }
  }

  if (!s->salvo || s->bombTime > gameLevel.time) {
    return;
  }

  if (cl->inventory[AMMO_BOMBS] < 1) {
    s->salvo = 0;
    return;
  }

  GameEntity *bomb = G_AllocEntity(__func__);

  bomb->owner = cl->entity;
  bomb->s.origin = G_AircraftPoint(cl, PM_BOMB_RELEASE);
  bomb->s.angles = cl->angles;
  bomb->velocity = cl->ps.pmState.velocity;
  bomb->bounds = Box3f(.25f, .25f, .25f);
  // a bomb meets the world, and water; an aircraft's entity is a cube of its reach, mostly empty air
  bomb->clipMask = CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID;
  bomb->s.effects = EF_BOMB;
  bomb->s.data = (uint32_t) Pm_BombIndex(G_Bomb(s));
  bomb->Think = G_BombThink;
  bomb->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(bomb);

  cl->inventory[AMMO_BOMBS]--;

  s->salvo--;
  s->bombTime = gameLevel.time + (s->salvo ? G_BOMB_STICK_INTERVAL : G_BOMB_INTERVAL);
}

/**
 * @see g_aces.h
 */
bool G_BombImpact(const GameClient *cl, Vec3 *impact) {

  Vec3 origin = G_AircraftPoint(cl, PM_BOMB_RELEASE), velocity = cl->ps.pmState.velocity;

  // a few ticks at a time, each as the bomb's own, and the wind read once for them
  const int32_t ticks = 4;

  for (uint32_t time = 0; time < PM_BOMB_LIFE; time += ticks * QUETOO_TICK_MILLIS) {
    const Vec3 start = origin, wind = G_WindAt(origin);
    for (int32_t i = 0; i < ticks; i++) {
      Pm_ProjectileMoveInAir(&origin, &velocity, PM_BOMB_DRAG, QUETOO_TICK_SECONDS, wind);
    }

    const CollisionTrace tr = gi.Trace(start, origin, Box3_Zero(), cl->entity, CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);
    if (tr.startSolid || tr.fraction < 1.f) {
      *impact = tr.end;
      return true;
    }
  }

  return false;
}

/**
 * @see g_aces.h
 */
void G_InitItem_Aces(GameItem *it) {

  // a tag of Quetoo's names no item in aces: its definition is empty, and it has no behaviour
  if (it->def.type == ITEM_TYPE_NONE) {
    return;
  }

  switch (it->def.tag) {
    case WEAPON_GUNS:
      it->Think = G_FireGuns;
      break;
    default:
      gamePrevious.InitItem(it);
      return;
  }

  it->Use = G_UseWeapon;
}

/**
 * @brief The loadout a client chooses in the respawn menu: the share of the tank, in percent, which
 * their user info's `fuel` sets, clamped to what the tank holds; and the bombs, of the load that their
 * `bombLoad` names: 0 for none, or one of the aircraft's loads, counting from 1. A bot, or a client who
 * names no load that the aircraft has, flies with a full tank and its first load.
 */
static void G_ClientLoadout(const GameClient *cl, const PMoveAircraft *a, int16_t *fuel, int16_t *bombs,
                            const PMoveBomb **bomb) {

  long percent = 100, load = 1;

  if (!cl->ai) {
    char value[MAX_QPATH];

    // as atoi did: text that is no number reads as zero, and strtol saturates one too large, so
    // that the clamps below hold
    InfoString_Get(cl->persistent.userInfo, "fuel", value, sizeof(value));
    if (*value) {
      percent = strtol(value, NULL, 10);
    }

    InfoString_Get(cl->persistent.userInfo, "bombLoad", value, sizeof(value));

    char *end;
    const long chosen = strtol(value, &end, 10);
    if (end != value && chosen >= 0 && chosen <= a->numBombLoads) {
      load = chosen;
    }
  }

  // a tank is never left empty by the menu, and holds its full capacity at most
  *fuel = (int16_t) lroundf(a->fuel * 10.f * Clampf((float) percent, 1, 100) / 100.f);

  if (load > 0 && load <= a->numBombLoads) {
    *bombs = (int16_t) a->bombLoads[load - 1].count;
    *bomb = a->bombLoads[load - 1].bomb;
  } else {
    *bombs = 0;
    *bomb = NULL;
  }
}

/**
 * @see g_aces.h
 */
void G_InitInventory_Aces(GameClient *cl) {

  GameAircraftState *s = &gameAircraft[cl->ps.client];
  const PMoveAircraft *a = Pm_Aircraft(s->index);

  cl->inventory[WEAPON_GUNS] = 1;
  cl->inventory[AMMO_BULLETS] = a->bullets * a->numGuns;
  cl->inventory[AMMO_FLARES] = G_FLARES;

  G_ClientLoadout(cl, a, &cl->inventory[AMMO_FUEL], &cl->inventory[AMMO_BOMBS], &s->bomb);

  G_UseWeapon(cl, &gameItems[WEAPON_GUNS]);
}
