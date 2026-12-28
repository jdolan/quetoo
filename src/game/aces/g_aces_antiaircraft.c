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
 * @brief The guns that fire at aircraft: the anti-aircraft guns, which `func_flak` stands, and which fire
 * flak, time-fused shells that burst about an aircraft and strike it with their fragments; and the
 * machine guns, which `func_machine_gun_nest` stands, and which fire bursts of an aircraft gun's bullets,
 * and their tracer. Each is an artillery piece, of its own role, which stands, takes damage, burns, scores
 * and is marked as a field piece is: this is only how it finds an aircraft, and fires at it.
 */

/**
 * @brief How far, in metres, a gun on the ground sees an aircraft at night, as a pilot does: as far as
 * the moon lights it, a share of the day's sight from the dark of the moon to a full moon high in a clear
 * sky, some 1,200 m; and how far the flashes of its guns give it away, for how long, in milliseconds. A
 * burning aircraft is seen as far as by day.
 */
#define G_ANTIAIRCRAFT_SIGHT 3000.f
#define G_ANTIAIRCRAFT_NIGHT_SIGHT .08f
#define G_ANTIAIRCRAFT_GUNFLASH_SIGHT .7f
#define G_ANTIAIRCRAFT_GUNFLASH_MILLIS 2000

/**
 * @brief How much nearer than another an aircraft must be for a crew to leave the one they engage for
 * it, and how much nearer one coming at them counts than one going away.
 */
#define G_ANTIAIRCRAFT_HOLD 1.3f
#define G_ANTIAIRCRAFT_APPROACH .75f

/**
 * @brief How often, in milliseconds, a crew looks for an aircraft to engage, and follows the one it
 * engages, and how fast, in degrees a second, it turns its gun toward it.
 */
#define G_ANTIAIRCRAFT_SCAN 500
#define G_ANTIAIRCRAFT_TRACK 250
#define G_ANTIAIRCRAFT_TRAVERSE 30.f

/**
 * @brief An anti-aircraft gun's crew: how long, in milliseconds, they take to lay their gun on an
 * aircraft they have just seen, before they fire; the nearest, in metres, that they engage one, as their
 * fuse can be set no shorter; and how near, in metres, an aircraft of their own team's may be to the one
 * they engage, or to where their round would burst, before they hold their fire. Their bursts err by
 * hundreds of metres, and would fall among their own as readily as on the enemy they fight.
 */
#define G_FLAK_LAYING 3000
#define G_FLAK_NEAREST 400.f
#define G_FLAK_FRIEND 400.f

/**
 * @brief The most of a burst's fragments that strike one aircraft, which spares the network a storm of
 * hits for a burst on top of it, which has done its worst by then.
 */
#define G_FLAK_MOST_HITS 60

/**
 * @brief The field of `GameEntity` that an anti-aircraft gun's shell carries its fuse in, the seconds
 * after it is fired that it bursts.
 */
#define FLAK_FUSE wait

/**
 * @brief The calibre, in millimetres, by which the client game draws an anti-aircraft gun's flash, its
 * smoke and its report, and its shell's burst on the ground.
 */
#define G_FLAK_CALIBRE 76

/**
 * @brief A machine gun's crew: their skill, an aircraft's gunner's of middling skill, which sets how long
 * they take to open fire on an aircraft they have just seen, and their error in a burst; how many rounds
 * a burst may be, at the fewest and the most; how long, in milliseconds, they rest between bursts, at the
 * least and the most; how fast, in degrees a second, they swing their gun in bearing, and in elevation, and
 * how fast they take it up and bring it to rest, in degrees a second a second; how far down and up it
 * points; how near the lead, in degrees, the barrel must be for them to fire, and how far from it for them
 * to lose the aircraft; and how often, in milliseconds, they swing it, and the longest that one swing makes
 * up for, in seconds. The rest of their aim is any machine gun's crew's (`GameBurst`).
 */
#define G_NEST_SKILL .3f
#define G_NEST_BURST_MIN 10
#define G_NEST_BURST_MAX 25
#define G_NEST_REST_MIN 1000.f
#define G_NEST_REST_MAX 2500.f
#define G_NEST_TRAVERSE 40.f
#define G_NEST_ELEVATE 30.f
#define G_NEST_ACCEL 80.f
#define G_NEST_DEPRESS -10.f
#define G_NEST_ELEVATE_MAX 85.f
#define G_NEST_CONE 3.f
#define G_NEST_LOSE 30.f
#define G_NEST_TICK 50

/**
 * @brief A machine gun's crew near the front, with no aircraft to fire at, fire across the lines at the enemy's
 * trenches from time to time, as every gun along the front did, which tells a pilot where they are: how near the
 * enemy's ground must be, in metres; how long, in milliseconds, between their bursts, at the least and the most;
 * how far to either side of the nearest of the enemy's ground they lay, in degrees; how far off, in metres, the
 * ground is that they lay on; and how fast, in degrees a second, they swing their fire along it at the most.
 */
#define G_NEST_FRONT 1500.f
#define G_NEST_SWEEP_MIN 6000.f
#define G_NEST_SWEEP_MAX 40000.f
#define G_NEST_SWEEP_ARC 25.f
#define G_NEST_SWEEP_RANGE 800.f
#define G_NEST_SWEEP_RATE 4.f
#define G_NEST_AIM_MAX .2f

/**
 * @see g_aces.h
 */
float G_Antiaircraft_FriendlyFire(const GameEntity *gun, const GameEntity *target) {

  const GameGroundGun *a = G_GroundGun(gun);
  if (!a || !target || !target->client) {
    return 1.f;
  }

  return G_FriendlyFire(target->client->persistent.team, a->team);
}

/**
 * @return How far the gun's crew sees the aircraft: by day, as far as the gun reaches; at night, as far
 * as the moon lights it, unless it gives itself away, burning, or firing its guns, or a searchlight holds it.
 */
static float G_Antiaircraft_Sight(const GameGroundGun *a, const GameClient *cl) {

  const float light = G_Light();
  if (light >= 1.f) {
    return a->range;
  }

  const GameAircraftState *s = &gameAircraft[cl->ps.client];
  if (s->fire || G_SearchlightLit(cl)) {
    return a->range;
  }

  float sight = G_ANTIAIRCRAFT_SIGHT * Mixf(G_ANTIAIRCRAFT_NIGHT_SIGHT, 1.f, light);

  if (s->fireTime && gameLevel.time - s->fireTime < G_ANTIAIRCRAFT_GUNFLASH_MILLIS) {
    sight = Maxf(sight, G_ANTIAIRCRAFT_GUNFLASH_SIGHT * G_ANTIAIRCRAFT_SIGHT);
  }

  return Minf(sight, a->range);
}

/**
 * @return True if the gun's crew sees the aircraft, `distance` metres from its muzzle: near enough, by
 * day or by the light of the night, through the weather, with nothing solid between them.
 */
static bool G_Antiaircraft_Sees(const GameGroundGun *a, const Vec3 muzzle, const GameClient *cl, float distance) {

  if (distance > G_Antiaircraft_Sight(a, cl)) {
    return false;
  }

  const Vec3 origin = cl->entity->s.origin;

  if (!G_WeatherClear(muzzle, origin)) {
    return false;
  }

  return gi.Trace(muzzle, origin, Box3_Zero(), a->ent, CONTENTS_MASK_SOLID).fraction == 1.f;
}

/**
 * @return The aircraft that the gun's crew engages: of the enemy aircraft that they see within their
 * range, above their least elevation and beyond `nearest`, the nearest, one coming at them counted nearer
 * than one going away; but they hold to the one they engage until another is markedly nearer.
 */
static const GameClient *G_Antiaircraft_Choose(const GameGroundGun *a, const Vec3 muzzle, float nearest) {

  const GameClient *best = NULL;
  float closest = FLT_MAX;

  G_ForEachClient(cl, {
    // nor what only passes by, which they would bring down on its way
    if (!G_IsAirborneEnemy(a->team, cl) || G_Flight_Passes(cl)) {
      continue;
    }

    float distance;
    const Vec3 dir = Vec3_NormalizeLength(Vec3_Subtract(cl->entity->s.origin, muzzle), &distance);

    if (distance > a->range || distance < nearest) {
      continue;
    }

    if (Degrees(asinf(Clampf(dir.z, -1.f, 1.f))) < a->piece->least) {
      continue;
    }

    if (!G_Antiaircraft_Sees(a, muzzle, cl, distance)) {
      continue;
    }

    float reckoned = distance;

    if (Vec3_Dot(cl->ps.pmState.velocity, dir) < 0.f) {
      reckoned *= G_ANTIAIRCRAFT_APPROACH;
    }

    if (cl->entity == a->aircraft) {
      reckoned /= G_ANTIAIRCRAFT_HOLD;
    }

    if (reckoned < closest) {
      closest = reckoned;
      best = cl;
    }
  });

  return best;
}

/**
 * @return The gun's muzzle, as its barrel is turned and raised.
 */
static Vec3 G_Antiaircraft_Muzzle(const GameGroundGun *a) {

  const PMoveArtillery *piece = a->piece;
  const float pitch = Radians(a->elevation);

  return G_Artillery_Point(a, MakeVec3(cosf(pitch) * piece->muzzle.x, piece->muzzle.y, piece->trunnions + sinf(pitch) * piece->muzzle.x));
}

/**
 * @brief Turns the gun toward the point, and raises it, as fast as its crew traverses it, since it last turned: its
 * model, its box and its muzzle with it.
 */
static void G_Antiaircraft_Traverse(GameGroundGun *a, const Vec3 point, float rate) {

  GameEntity *ent = a->ent;

  const Vec3 dir = Vec3_Subtract(point, MakeVec3(ent->s.origin.x, ent->s.origin.y, ent->s.origin.z + a->piece->trunnions));
  const float bearing = Degrees(atan2f(dir.y, dir.x));
  const float elevation = Clampf(Degrees(atan2f(dir.z, Vec2_Length(dir.xy))), a->piece->least, a->piece->elevation);

  const float off = AngleDelta(ent->s.angles.y, bearing), above = elevation - a->elevation;
  if (fabsf(off) < .5f && fabsf(above) < .5f) {
    return;
  }

  const float elapsed = Clampf((gameLevel.time - ent->timestamp) / 1000.f, QUETOO_TICK_SECONDS, 1.f);

  a->elevation += Clampf(above, -rate * elapsed, rate * elapsed);

  ent->s.angles.y = AngleMod(ent->s.angles.y + Clampf(off, -rate * elapsed, rate * elapsed));
  ent->s.angles.x = -a->elevation;
  ent->timestamp = gameLevel.time;

  G_GroundGun_Box(a);
  gi.LinkEntity(ent);
}

/**
 * @brief Swings a position, in degrees, toward its goal at a rate that the crew take up and bring to rest at the
 * acceleration of their mount, no faster than its limit, and so as to stop on the goal and not to pass it.
 * @return How far it moved.
 */
static float G_Nest_Slew(float *position, float *rate, float goal, float limit, bool wrap, float dt) {

  float off = goal - *position;
  if (wrap) {
    off = AngleDelta(*position, goal);
  }

  const float want = copysignf(Minf(limit, sqrtf(2.f * G_NEST_ACCEL * fabsf(off))), off);
  *rate += Clampf(want - *rate, -G_NEST_ACCEL * dt, G_NEST_ACCEL * dt);

  float step = *rate * dt;
  if (fabsf(step) >= fabsf(off)) {
    step = off;
    *rate = 0.f;
  }

  *position += step;
  if (wrap) {
    *position = AngleMod(*position);
  }

  return step;
}

/**
 * @see g_aces.h
 */
void G_Nest_Aim(GameGroundGun *a, const Vec3 lead) {

  GameEntity *ent = a->ent;

  const float dt = Clampf((gameLevel.time - ent->timestamp) / 1000.f, QUETOO_TICK_SECONDS, G_NEST_AIM_MAX);
  ent->timestamp = gameLevel.time;

  const Vec3 dir = Vec3_Normalize(lead);
  const float bearing = Degrees(atan2f(dir.y, dir.x));
  const float elevation = Clampf(Degrees(asinf(Clampf(dir.z, -1.f, 1.f))), G_NEST_DEPRESS, G_NEST_ELEVATE_MAX);

  float yaw = ent->s.angles.y;
  const float turned = G_Nest_Slew(&yaw, &a->yawRate, bearing, G_NEST_TRAVERSE, true, dt);
  const float raised = G_Nest_Slew(&a->elevation, &a->elevationRate, elevation, G_NEST_ELEVATE, false, dt);

  // the model turns, with its box and its muzzle, and its barrel tilts
  if (turned != 0.f || raised != 0.f) {
    ent->s.angles.y = yaw;
    ent->s.angles.x = -a->elevation;
    G_GroundGun_Box(a);
    gi.LinkEntity(ent);
  }
}

/**
 * @see g_aces.h
 */
Vec3 G_Nest_Barrel(const GameGroundGun *a) {

  const float yaw = Radians(a->ent->s.angles.y);
  const float pitch = Radians(a->elevation);

  return MakeVec3(cosf(pitch) * cosf(yaw), cosf(pitch) * sinf(yaw), sinf(pitch));
}

/**
 * @return A number drawn from the Poisson distribution of the mean: how many fragments strike, of so many
 * expected. A mean too great to count to is drawn from the normal distribution that it nears.
 */
static int32_t G_Flak_Poisson(float mean) {

  if (mean <= 0.f) {
    return 0;
  }

  if (mean > 30.f) {
    return Maxi(0, (int32_t) lroundf(mean + sqrtf(mean) * G_Artillery_Normal()));
  }

  const float limit = expf(-mean);

  int32_t count = 0;
  for (float p = Randomf(); p > limit; p *= Randomf()) {
    count++;
  }

  return count;
}

/**
 * @brief The fragments of a shell that bursts at the point strike the client's aircraft, each where it
 * strikes, as a bullet does: as many as Pm_FlakHits expects of the shadow that the aircraft casts toward
 * the burst, at its distance, and each on one of its parts, as likely as the part's own shadow. They damage
 * an aircraft of the gun's own team's as `g_friendlyFire` allows.
 */
static void G_Flak_Strike(GameEntity *shell, const Vec3 point, GameClient *cl) {

  GameEntity *gun = shell->owner;
  GameEntity *ent = cl->entity;

  const PMoveArtillery *piece = Pm_Artillery(PM_ARTILLERY_AA_GUN);

  float distance;
  const Vec3 dir = Vec3_NormalizeLength(Vec3_Subtract(ent->s.origin, point), &distance);
  if (distance >= piece->radius) {
    return;
  }

  const float share = G_Antiaircraft_FriendlyFire(gun, ent);
  if (share <= 0.f || !G_CanDamage(ent, shell)) {
    return;
  }

  const PMoveAircraft *aircraft = Pm_Aircraft(gameAircraft[cl->ps.client].index);

  Vec3 forward, right, up;
  Vec3_Vectors(ent->s.angles, &forward, &right, &up);

  // the shadow it casts toward the burst, in its own space, box by box
  const Vec3 local = MakeVec3(Vec3_Dot(dir, forward), -Vec3_Dot(dir, right), Vec3_Dot(dir, up));

  float areas[MAX_AIRCRAFT_HIT_BOXES];
  const float area = Pm_AircraftArea(aircraft, local, areas);

  const int32_t hits = Mini(G_Flak_Poisson(Pm_FlakHits(piece, area, distance)), G_FLAK_MOST_HITS);
  const int32_t damage = Maxi(1, (int32_t) lroundf(piece->damage * share));

  for (int32_t i = 0; i < hits && G_IsFlying(cl); i++) {

    int32_t box = 0;
    for (float pick = Randomf() * area; box < aircraft->numHitBoxes - 1 && pick > areas[box]; box++) {
      pick -= areas[box];
    }

    const Box3 b = aircraft->hitBoxes[box];
    const Vec3 p = MakeVec3(RandomRangef(b.mins.x, b.maxs.x), RandomRangef(b.mins.y, b.maxs.y), RandomRangef(b.mins.z, b.maxs.z));

    Vec3 struck = Vec3_Fmaf(ent->s.origin, p.x, forward);
    struck = Vec3_Fmaf(struck, -p.y, right);
    struck = Vec3_Fmaf(struck, p.z, up);

    const Vec3 path = Vec3_Normalize(Vec3_Subtract(struck, point));

    G_Damage(&(GameDamage) {
      .target = ent,
      .inflictor = shell,
      .attacker = gun,
      .dir = path,
      .point = struck,
      .normal = Vec3_Negate(path),
      .damage = damage,
      .flags = DMG_BULLET,
      .mod = MOD_EXPLOSIVE,
    });
  }
}

/**
 * @brief The fragments of a shell that bursts at the point strike the aircraft about it.
 */
static void G_Flak_Fragments(GameEntity *shell, const Vec3 point) {

  shell->s.origin = point;
  gi.LinkEntity(shell);

  G_ForEachClient(cl, {
    if (G_IsFlying(cl)) {
      G_Flak_Strike(shell, point, cl);
    }
  });
}

/**
 * @brief The shell bursts at the point: in the air, as its fuse runs out, in a black puff, which every
 * client is told of, as the sky is seen from anywhere; or on what it strikes first, the ground or the
 * water, as a field gun's shell does. Its fragments strike the aircraft about it.
 */
static void G_Flak_Burst(GameEntity *shell, const Vec3 point, const CollisionTrace *trace) {

  if (trace) {
    const bool earth = G_ThrowsEarth(trace);

    gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
    gi.WriteByte(AE_SHELL_BURST);
    gi.WritePosition(point);
    gi.WriteByte(G_FLAK_CALIBRE);
    gi.WriteByte(earth);
    gi.Multicast(point, MULTICAST_PHS);
  } else {
    gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
    gi.WriteByte(AE_FLAK_BURST);
    gi.WritePosition(point);
    gi.Multicast(point, MULTICAST_ALL);

    // and it tells its gun's team, who watch the sky for the enemy, where to look: not the enemy, to whom a gun is no sign
    const GameGroundGun *a = G_GroundGun(shell->owner);
    if (a && a->team) {
      G_Ai_Sign(point, a->team, -1);
    }
  }

  G_Flak_Fragments(shell, point);

  G_FreeEntity(shell);
}

/**
 * @brief An anti-aircraft gun's shell flies, a tick at a time, as Pm_FlakAim flew it, and bursts where its
 * fuse runs out, between one tick and the next; or on the world, if it strikes it first. It passes the
 * aircraft, whose entities are cubes of their reach, as a field gun's shell does: its fragments find them.
 */
static void G_Flak_Think(GameEntity *shell) {

  // its fuse may run out this tick, a share of the way through it; the client game flies it alike
  Vec3 velocity = shell->velocity, end;
  const bool fused = Pm_FlakTick(shell->s.origin, &velocity, gameLevel.time - shell->timestamp, shell->FLAK_FUSE, &end);

  const CollisionTrace trace = gi.Trace(shell->s.origin, end, Box3_Zero(), shell, CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);
  if (trace.startSolid || trace.fraction < 1.f) {
    if (trace.surface & SURF_SKY) {
      G_FreeEntity(shell);
    } else {
      G_Flak_Burst(shell, trace.end, &trace);
    }
    return;
  }

  if (fused) {
    G_Flak_Burst(shell, end, NULL);
    return;
  }

  shell->s.origin = end;
  shell->velocity = velocity;
  shell->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(shell);
}

/**
 * @return True if an aircraft of the gun's own team's is so near the aircraft it engages, at `target`, or
 * where its round would burst, at `point`, that its crew holds its fire: on a fight that their own are in.
 */
static bool G_Flak_FriendNear(const GameGroundGun *a, const Vec3 target, const Vec3 point) {

  if (!gameLevel.teams || !a->team) {
    return false;
  }

  const float reach = G_FLAK_FRIEND * G_FLAK_FRIEND;

  G_ForEachClient(cl, {
    if (G_IsFlying(cl) && cl->persistent.team == a->team &&
        (Vec3_DistanceSquared(cl->entity->s.origin, target) < reach ||
         Vec3_DistanceSquared(cl->entity->s.origin, point) < reach)) {
      return true;
    }
  });

  return false;
}

/**
 * @brief Fires the gun's round, laid by the data, from its muzzle: a shell on its fuse, unseen, which the
 * game flies; and its flash, its smoke and its report, which every client is told of, as a field gun's,
 * with its laying and its fuse, by which each flies the shell again, to draw the faint trail it leaves to
 * its burst. Its fuse is set to the millisecond that it is sent in, so that the two fly it alike.
 */
static void G_Flak_Fire(GameGroundGun *a, const Vec3 muzzle, const PMoveFlakData *data) {

  const int32_t fuse = (int32_t) Clampf(roundf(data->time * 1000.f), 1.f, INT16_MAX);

  GameEntity *shell = G_AllocEntity("flak");

  shell->owner = a->ent;
  shell->s.origin = muzzle;
  shell->velocity = Vec3_Scale(data->dir, PM_FLAK_VELOCITY);
  shell->solid = SOLID_NOT;
  shell->moveType = MOVE_TYPE_NONE;
  shell->serverFlags = SVF_NO_CLIENT;
  shell->timestamp = gameLevel.time;
  shell->FLAK_FUSE = fuse / 1000.f;
  shell->Think = G_Flak_Think;
  shell->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(shell);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_ARTILLERY_FIRE);
  gi.WritePosition(muzzle);
  gi.WritePosition(data->dir);
  gi.WriteByte(G_FLAK_CALIBRE);
  gi.WriteShort(fuse);
  gi.Multicast(muzzle, MULTICAST_ALL);
}

/**
 * @brief An anti-aircraft gun's tick: its crew finds the aircraft to engage, turns their gun toward it,
 * and lays on it, which takes them a few seconds for one they have just seen; then fires a round at it at
 * their rate, leading it, as settled on its course as it lets them, their burst dispersed by their errors.
 * They hold their fire where it would burst among their own team's.
 */
static void G_Antiaircraft_Flak(GameGroundGun *a) {

  GameEntity *ent = a->ent;
  const PMoveArtillery *piece = a->piece;

  const Vec3 muzzle = G_Antiaircraft_Muzzle(a);

  const GameClient *target = G_Antiaircraft_Choose(a, muzzle, G_FLAK_NEAREST);
  if (!target) {
    a->aircraft = NULL;
    ent->nextThink = gameLevel.time + G_ANTIAIRCRAFT_SCAN;
    return;
  }

  const Vec3 origin = target->entity->s.origin, velocity = target->ps.pmState.velocity;

  // one they have just seen they lay on, watching its course as they do
  if (target->entity != a->aircraft) {
    a->aircraft = target->entity;
    a->settle = 0.f;
    a->course = velocity;
    if (a->nextFire < gameLevel.time + G_FLAK_LAYING) {
      a->nextFire = gameLevel.time + G_FLAK_LAYING;
    }
  }

  G_Antiaircraft_Traverse(a, origin, G_ANTIAIRCRAFT_TRAVERSE);

  ent->nextThink = gameLevel.time + G_ANTIAIRCRAFT_TRACK;

  if (gameLevel.time < a->nextFire) {
    return;
  }

  PMoveFlakData data = Pm_FlakLead(piece, muzzle, origin, velocity);
  if (!data.reaches || G_Flak_FriendNear(a, origin, data.point)) {
    return;
  }

  a->settle = Pm_FlakSettle(a->settle, a->course, velocity);
  a->course = velocity;

  const float dice[3] = { G_Artillery_Normal(), G_Artillery_Normal(), G_Artillery_Normal() };

  data = Pm_FlakAim(piece, muzzle, Pm_FlakDisperse(muzzle, data.point, a->settle, dice));
  if (!data.reaches) {
    return;
  }

  G_Flak_Fire(a, muzzle, &data);

  a->nextFire = gameLevel.time + G_Artillery_Interval(a);

  G_Debug("%s fires at %s, %.0f m off, settled %.2f, its fuse %.1f s\n", etos(ent),
          target->persistent.netName, Vec3_Distance(muzzle, origin), a->settle, data.time);
}

/**
 * @brief Fires a round of the machine gun's burst along the direction, within its spread: an aircraft
 * gun's bullet, its own, and its tracer, which the clients that hear it are told of, as they draw it from
 * the muzzle.
 */
static void G_Nest_Fire(GameGroundGun *a, const Vec3 muzzle, const Vec3 dir) {

  const float spread = a->piece->spread;

  const Vec3 aim = G_TurnedDir(dir, RandomRangef(-spread, spread), RandomRangef(-spread, spread));

  const GameEntity *bullet = G_SpawnBullet(a->ent, muzzle, Vec3_Scale(aim, PM_BULLET_SPEED), a->piece->damage);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_GROUND_GUNFIRE);
  gi.WritePosition(muzzle);
  gi.WriteShort(bullet->s.number);
  gi.WritePosition(bullet->velocity);
  gi.Multicast(muzzle, MULTICAST_PHS);
}

/**
 * @brief Ends the machine gun's burst, and rests its crew, or, its belt spent, has them load another.
 */
static void G_Nest_Rest(GameGroundGun *a) {

  a->burst.rounds = 0;

  if (a->rounds <= 0) {
    a->rounds = a->piece->belt;
    a->restTime = gameLevel.time + a->piece->reload;
  } else {
    a->restTime = gameLevel.time + (uint32_t) RandomRangef(G_NEST_REST_MIN, G_NEST_REST_MAX);
  }

  a->ent->nextThink = a->restTime;
}

/**
 * @return The way to the nearest of the enemy's ground, level, or zero if none is near enough, or the level does
 * not say whose ground is whose.
 */
static Vec3 G_Nest_Front(const GameGroundGun *a) {

  for (float range = 50.f; range <= G_NEST_FRONT; range += 50.f) {

    Vec3 front = Vec3_Zero();

    for (int32_t i = 0; i < 36; i++) {
      const float yaw = Radians(i * 10.f);
      const Vec3 dir = MakeVec3(cosf(yaw), sinf(yaw), 0.f);

      const int32_t ground = G_GroundTeam(Vec3_Fmaf(a->ent->s.origin, range, dir));
      if (ground > 0 && ground != a->team->id + 1) {
        front = Vec3_Add(front, dir);
      }
    }

    if (Vec3_Length(front) > .1f) {
      return Vec3_Normalize(front);
    }
  }

  return Vec3_Zero();
}

/**
 * @brief Has the crew of a machine gun near the front begin a burst across the lines, if it is time for one, at
 * the ground toward the enemy's trenches.
 * @return True if they do.
 */
static bool G_Nest_BeginSweep(GameGroundGun *a, const Vec3 muzzle) {

  if (!gameLevel.teams || !a->team || gameLevel.time < a->sweepTime) {
    return false;
  }

  // the first is at any time, so that the guns of a front do not all open fire together
  if (!a->sweepTime) {
    a->front = G_Nest_Front(a);
    a->sweepTime = gameLevel.time + (uint32_t) RandomRangef(1.f, G_NEST_SWEEP_MAX);
    return false;
  }

  a->sweepTime = gameLevel.time + (uint32_t) RandomRangef(G_NEST_SWEEP_MIN, G_NEST_SWEEP_MAX);

  if (Vec3_Equal(a->front, Vec3_Zero())) {
    return false;
  }

  const Vec3 way = G_TurnedDir(a->front, RandomRangef(-1.f, 1.f) * Radians(G_NEST_SWEEP_ARC), 0.f);
  const Vec3 over = Vec3_Fmaf(Vec3_Fmaf(muzzle, G_NEST_SWEEP_RANGE, way), 1000.f, Vec3_Up());

  const CollisionTrace ground = gi.Trace(over, Vec3_Fmaf(over, -2000.f, Vec3_Up()), Box3_Zero(), a->ent, CONTENTS_MASK_SOLID);
  if (ground.fraction == 1.f || ground.startSolid) {
    return false;
  }

  a->sweep = Vec3_Normalize(Vec3_Subtract(Vec3_Fmaf(ground.end, 1.f, Vec3_Up()), muzzle));
  a->sweepRate = RandomRangef(-1.f, 1.f) * Radians(G_NEST_SWEEP_RATE);
  a->sweeping = true;

  a->burst.rounds = RandomRangei(G_NEST_BURST_MIN, G_NEST_BURST_MAX + 1);
  a->nextFire = gameLevel.time;

  G_Debug("%s fires a burst of %d across the lines\n", etos(a->ent), a->burst.rounds);

  return true;
}

/**
 * @brief Runs a burst across the lines: the crew swing their gun onto the ground they fire at, and along it as
 * they fire, and hold their fire as one of their own team's aircraft comes into the line of it.
 */
static void G_Nest_Sweep(GameGroundGun *a, const Vec3 muzzle) {

  a->sweep = G_TurnedDir(a->sweep, a->sweepRate * G_NEST_TICK / 1000.f, 0.f);

  G_Nest_Aim(a, a->sweep);

  const Vec3 dir = G_Nest_Barrel(a);
  const float off = Degrees(acosf(Clampf(Vec3_Dot(dir, a->sweep), -1.f, 1.f)));

  // the burst's first round waits for the gun to come round
  if (off > G_NEST_CONE) {
    a->nextFire = gameLevel.time;
  } else if (gameLevel.time >= a->nextFire) {

    if (!G_FriendInLine(a->team, NULL, muzzle, dir, G_NEST_SWEEP_RANGE)) {
      G_Nest_Fire(a, muzzle, dir);
    }

    a->nextFire += (uint32_t) (60000.f / a->rate);
    a->burst.rounds--;
    a->rounds--;

    if (a->burst.rounds <= 0 || a->rounds <= 0) {
      a->sweeping = false;
      G_Nest_Rest(a);
      return;
    }
  }

  const uint32_t tick = gameLevel.time + G_NEST_TICK;
  a->ent->nextThink = a->nextFire > gameLevel.time && a->nextFire < tick ? a->nextFire : tick;
}

/**
 * @brief A machine gun's tick: its crew finds the aircraft to engage, swings their gun onto it, and takes a
 * moment to open fire on one they have just seen; then fires a burst at it, leading it, at their rate,
 * their error in the burst walked off it by their tracer, round by round; and rests, or loads a fresh belt.
 * A burst ends as the aircraft gets away, out of their sight or past their range, or as one of their own
 * team's comes into the line of fire. With none to engage, a crew near the front fire across the lines.
 */
static void G_Antiaircraft_MachineGun(GameGroundGun *a) {

  GameEntity *ent = a->ent;

  const Vec3 muzzle = G_Antiaircraft_Muzzle(a);

  if (a->sweeping) {
    G_Nest_Sweep(a, muzzle);
    return;
  }

  if (a->burst.rounds > 0) {
    const GameClient *target = a->aircraft ? a->aircraft->client : NULL;
    if (!target || !G_IsAirborneEnemy(a->team, target)) {
      G_Nest_Rest(a);
      return;
    }

    const Vec3 origin = target->entity->s.origin;
    const float distance = Vec3_Distance(muzzle, origin);

    // they follow one they have begun a burst at a little past their range, and their sight
    if (!G_Antiaircraft_Sees(a, muzzle, target, distance / G_BURST_FOLLOW)) {
      G_Nest_Rest(a);
      return;
    }

    G_Burst_Watch(&a->burst, target->ps.pmState.velocity, G_NEST_TICK / 1000.f);
    const Vec3 lead = G_Burst_Lead(&a->burst, muzzle, Vec3_Zero(), origin);

    // the crew swing their gun after the lead, as fast as their mount lets them
    G_Nest_Aim(a, lead);

    // an aircraft that outruns the gun, as one crossing close by does, is lost, and its crew lay on it afresh
    Vec3 dir = G_Nest_Barrel(a);
    const float off = Degrees(acosf(Clampf(Vec3_Dot(dir, lead), -1.f, 1.f)));
    if (off > G_NEST_LOSE) {
      a->aircraft = NULL;
      G_Nest_Rest(a);
      return;
    }

    // and a round leaves along the barrel, with their error
    dir = G_TurnedDir(dir, a->burst.errorRight, a->burst.errorUp);

    if (G_FriendInLine(a->team, NULL, muzzle, dir, distance)) {
      G_Nest_Rest(a);
      return;
    }

    // they hold their fire until the barrel is on the lead, within a small cone
    const uint32_t interval = (uint32_t) (60000.f / a->rate);

    if (gameLevel.time >= a->nextFire && off <= G_NEST_CONE) {

      // rounds that the gun was not on target for are not fired in a rush after
      if (gameLevel.time - a->nextFire > interval) {
        a->nextFire = gameLevel.time;
      }

      G_Nest_Fire(a, muzzle, dir);

      // its tracers tell every team's bots where an aircraft is fired at, as an aircraft's do where it fires; but
      // not the bursts that it fires across the lines, which are no one's fight
      G_Ai_Sign(origin, NULL, target->ps.client);

      G_Burst_Fired(&a->burst);

      a->nextFire += interval;
      a->rounds--;

      // on the ground, they walk off their error too, which a gunner, tossed about in the air, does not
      a->burst.errorRight *= G_BURST_WALK;
      a->burst.errorUp *= G_BURST_WALK;

      if (a->burst.rounds <= 0 || a->rounds <= 0) {
        G_Nest_Rest(a);
        return;
      }
    }

    // the crew keep swinging between rounds, and while they wait for the gun to come onto the lead
    const uint32_t tick = gameLevel.time + G_NEST_TICK;
    ent->nextThink = a->nextFire > gameLevel.time && a->nextFire < tick ? a->nextFire : tick;
    return;
  }

  if (gameLevel.time < a->restTime) {
    ent->nextThink = a->restTime;
    return;
  }

  const GameClient *target = G_Antiaircraft_Choose(a, muzzle, PM_GUNNER_RANGE_MIN);
  if (!target) {
    a->aircraft = NULL;
    ent->nextThink = gameLevel.time + (G_Nest_BeginSweep(a, muzzle) ? G_NEST_TICK : G_ANTIAIRCRAFT_SCAN);
    return;
  }

  // one they have just seen takes them a moment to open fire on
  if (target->entity != a->aircraft) {
    a->aircraft = target->entity;
    a->aimTime = gameLevel.time + Pm_GunnerReaction(G_NEST_SKILL);
    a->burst.seen = target->ps.pmState.velocity;
  }

  G_Burst_Watch(&a->burst, target->ps.pmState.velocity, G_NEST_TICK / 1000.f);
  G_Nest_Aim(a, Pm_GunLead(muzzle, Vec3_Zero(), target->entity->s.origin, a->burst.seen));

  // they swing their gun onto it while they take their moment to open fire
  if (gameLevel.time < a->aimTime) {
    const uint32_t tick = gameLevel.time + G_NEST_TICK;
    ent->nextThink = a->aimTime < tick ? a->aimTime : tick;
    return;
  }

  G_Burst_Begin(&a->burst, RandomRangei(G_NEST_BURST_MIN, G_NEST_BURST_MAX + 1), G_NEST_SKILL);
  a->nextFire = gameLevel.time;

  ent->nextThink = gameLevel.time;

  G_Debug("%s fires a burst of %d at %s, %.0f m off\n", etos(ent), a->burst.rounds, target->persistent.netName,
          Vec3_Distance(muzzle, target->entity->s.origin));
}

/**
 * @see g_aces.h
 */
void G_Antiaircraft_Think(GameGroundGun *a) {

  switch (a->piece->role) {
    case ARTILLERY_FLAK:
      G_Antiaircraft_Flak(a);
      break;
    case ARTILLERY_MACHINE_GUN:
      G_Antiaircraft_MachineGun(a);
      break;
    default:
      a->ent->nextThink = 0;
      break;
  }
}

/**
 * @return The slant range, in metres, within which the gun engages aircraft: the entity's `range`, else
 * the piece's.
 */
static float G_Antiaircraft_Range(const GameEntity *ent, const PMoveArtillery *piece) {

  const Entity *range = gi.EntityValue(ent->def, "range");

  if ((range->parsed & ENTITY_FLOAT) && range->value > 0.f) {
    return Clampf(range->value, 100.f, 10000.f);
  }

  return piece->range;
}

/*QUAKED func_flak (.45 .45 .55) (-2.5 -1.75 0) (2.5 1.75 2.25) START_OFF
 Aces: an anti-aircraft gun, "Archie" to the pilots it fired at, which fires flak at the enemy's aircraft in the air within its range, until it is destroyed. It stands for the 3-inch guns of 1916 to 1918, the British 13-pounder 9 cwt, the German 7.7 cm BAK and the French 75 mm autocanon: its shell leaves at 580 m/s on a time fuse, 15 rounds a minute, from 10 to 80 degrees of elevation, and bursts in a black puff that hangs and drifts with the wind, its fragments striking an aircraft within 60 m of it, the more the nearer. Its crew engages the nearest aircraft that it sees, one coming at it before one going away, and holds to it; takes a few seconds to lay on one it has just seen; and leads it. But their range, their fuse and their laying err, by hundreds of metres at a few kilometres, and by a hundred or so once they have settled on an aircraft that holds its course, a minute or more of it, round by round, and by hundreds again as it turns, climbs or dives between rounds: as the war's flak was, it is more a nuisance than a danger to a pilot who jinks, and one who holds his course over it for long is holed, and in time brought down. They hold their fire while an aircraft of their own team's is within 400 m of the aircraft they engage, or of where their round would burst, and its fragments damage their own team's no more than g_friendlyFire allows. They see by day as far as the gun reaches, through the weather, and at night only as far as the moon lights an aircraft, unless it burns, or its guns flash. Place it on the ground, or above it: the game stands it on the ground beneath it, facing its angle, and turns it toward what it engages. This one belongs to no team, and fires at every aircraft; func_flak_team1 is the Entente's, and fires at the Central Powers', and func_flak_team2 the Central Powers', and fires at the Entente's. Bullets and bombs damage it, and bullets send its crew under cover, as they do an artillery piece's; destroyed, it burns, then smokes, and fires no more for the rest of the level, and its destruction scores for the pilot who did it the most damage, three points or its points, and an assist's for any other enemy pilot who damaged it; it costs a pilot who destroys their own team's what a team kill does. It is solid, and an aircraft that strikes it crashes. It is marked, by its name or what it is, on the chart and among the markers.

 -------- Keys --------
 model : The model it is drawn with (default models/mapobjects/artillery/aa-gun/base.obj, its own, whose mount turns and whose barrel tilts). Its box is the same whatever draws it.
 name : Its name, which the chart and the markers show, e.g. "Bray anti-aircraft section"; unset, it is marked by what it is.
 targetname : The name by which it is used: using it ceases its fire, or opens it again.
 angle : The way it faces, in degrees (default 0, east), until it turns toward an aircraft.
 rate : Its rate of fire, in rounds a minute, each a little early or late (default 15).
 range : The slant range, in metres, within which it engages an aircraft (default 4000); its fuse runs out at some 5,500 m, and it engages none nearer than 400 m.
 health : How much damage it takes before it is destroyed (default 250; a bullet does 10, and a bomb up to 200).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default 3, as an artillery piece's; an aircraft scores 5).

 -------- Spawn flags --------
 START_OFF : It holds its fire until it is used.
*/
void G_func_flak(GameEntity *ent, const GameTeam *team) {

  const PMoveArtillery *piece = Pm_Artillery(PM_ARTILLERY_AA_GUN);

  GameGroundGun *a = G_GroundGun_Spawn(ent, team, piece, ent->model ?: piece->model);
  if (a) {
    a->range = G_Antiaircraft_Range(ent, piece);

    gi.Print("  %s at %s engages aircraft within ^2%.0f^7 m\n", *a->name ? a->name : piece->title, vtos(ent->s.origin), a->range);
  }
}

/*QUAKED func_machine_gun_nest (.4 .45 .35) (-2.5 -1.75 0) (2.5 1.75 2.25) START_OFF
 Aces: a machine gun nest, a machine gun on an anti-aircraft mounting behind its sandbags, which fires at the enemy's aircraft in the air within its range, until it is destroyed: the defence of an aerodrome, a balloon's winch or a trench line against an aircraft that comes down low. It stands for the Vickers, the Maxim MG 08 and the Hotchkiss: it fires an aircraft gun's bullet, and its tracer, 500 rounds a minute, from a belt of 250, which its crew changes in 8 s. Its crew engages the nearest aircraft that it sees, one coming at it before one going away, and holds to it; takes a moment to open fire on one it has just seen; and fires bursts of 10 to 25 rounds at it, a second or two apart, leading it, as an aircraft's gunner of middling skill does, walking each burst onto it by its tracer, round by round. It follows an aircraft that it has begun a burst at a little past its range, and holds its fire on its own team's aircraft in the line of fire, and its bullets damage its own team's no more than g_friendlyFire allows. Within 1,500 m of the enemy's ground, as the chart's teams.dat has it, and with no aircraft to fire at, its crew fire a burst across the lines at ground level every so often, 6 to 40 seconds apart, which shows where it is, and strikes an aircraft that flies through it. It sees by day as far as it reaches, through the weather, and at night only as far as the moon lights an aircraft, unless it burns, or its guns flash. Place it on the ground, or above it: the game stands it on the ground beneath it, facing its angle, and swings it toward what it engages, by hand: 40 degrees a second at most, slow to start and to stop, so that an aircraft crossing close by outruns it, and its crew lose it, and lay on it afresh. Its rounds leave along its barrel, and its crew hold their fire until the barrel is on the lead. This one belongs to no team, and fires at every aircraft; func_machine_gun_nest_team1 is the Entente's, and fires at the Central Powers', and func_machine_gun_nest_team2 the Central Powers', and fires at the Entente's. Bullets and bombs damage it, and bullets send its crew under cover, as they do an artillery piece's; destroyed, it burns, then smokes, and fires no more for the rest of the level, and its destruction scores for the pilot who did it the most damage, three points or its points, and an assist's for any other enemy pilot who damaged it; it costs a pilot who destroys their own team's what a team kill does. It is solid, and an aircraft that strikes it crashes. It is marked, by its name or what it is, on the chart and among the markers.

 -------- Keys --------
 model : The model it is drawn with (default models/mapobjects/artillery/machine-gun/base.obj, its own, whose mount turns and whose barrel tilts). Its box is the same whatever draws it.
 name : Its name, which the chart and the markers show, e.g. "Bertangles machine gun"; unset, it is marked by what it is.
 targetname : The name by which it is used: using it ceases its fire, or opens it again.
 angle : The way it faces, in degrees (default 0, east), until it swings toward an aircraft.
 rate : Its rate of fire, in rounds a minute (default 500).
 range : The slant range, in metres, within which it engages an aircraft (default 700).
 health : How much damage it takes before it is destroyed (default 150; a bullet does 10, and a bomb up to 200).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default 3, as an artillery piece's; an aircraft scores 5).

 -------- Spawn flags --------
 START_OFF : It holds its fire until it is used.
*/
void G_func_machine_gun_nest(GameEntity *ent, const GameTeam *team) {

  const PMoveArtillery *piece = Pm_Artillery(PM_ARTILLERY_MACHINE_GUN);

  GameGroundGun *a = G_GroundGun_Spawn(ent, team, piece, ent->model ?: piece->model);
  if (a) {
    a->range = G_Antiaircraft_Range(ent, piece);
    a->rounds = piece->belt;

    gi.Print("  %s at %s engages aircraft within ^2%.0f^7 m\n", *a->name ? a->name : piece->title, vtos(ent->s.origin), a->range);
  }
}
