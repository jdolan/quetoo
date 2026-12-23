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
 * @brief The artillery: placed by `func_artillery`, a piece stands behind its team's lines and shells
 * the targets it is given, in turn, at its rate of fire, each round dispersed about its aim as a real
 * battery's were. Its shells fly, a tick at a time, as `Pm_ShellRange` reckons them, and burst on the
 * ground, or on what stands on it, damaging what is about them, an aircraft low over the lines among it.
 * A bullet or a blast that strikes a piece damages it; destroyed, it burns, and fires no more for the
 * rest of the level, and its destruction scores for the enemy pilot who did it the most damage.
 */

/**
 * @brief The points an enemy pilot scores for destroying a piece, unless its `points` says otherwise:
 * a balloon's.
 */
#define G_ARTILLERY_POINTS 3

/**
 * @brief The spawnflag that holds a piece's fire until it is used.
 */
#define G_ARTILLERY_START_OFF 1

/**
 * @brief The share of the interval between rounds by which each is early or late, at random.
 */
#define G_ARTILLERY_JITTER .15f

/**
 * @brief A round's dispersal about its aim, each the standard deviation of a normal spread: its muzzle
 * velocity's, as a share of it, which the charge and the wear of the bore varied by; and its elevation's
 * and its bearing's, in degrees, a mil or so of laying. At 4 km, half of a field gun's rounds fall within
 * 10 m of the aim along the line of fire and 4 m across it, and nine in ten within 26 m and 9 m.
 */
#define G_ARTILLERY_VELOCITY_ERROR .003f
#define G_ARTILLERY_ELEVATION_ERROR .05f
#define G_ARTILLERY_BEARING_ERROR .08f

/**
 * @brief How far a target may lie from the way a piece faces, in degrees, before the level is warned:
 * its carriage traversed some 4 degrees either way, and its crew swung its trail about for more.
 */
#define G_ARTILLERY_FACING 30.f

/**
 * @brief How far short of a target, in metres, a piece's round may strike the ground before the level is
 * warned that it does not clear a crest between them: a little more than its dispersal.
 */
#define G_ARTILLERY_CREST 100.f

/**
 * @brief How soon, in milliseconds, a piece that is used opens fire, at the most: a barrage opens
 * together.
 */
#define G_ARTILLERY_OPENING 2000

/**
 * @brief How long, in milliseconds, a destroyed piece burns, and then smokes.
 */
#define G_ARTILLERY_BURN_MILLIS 45000
#define G_ARTILLERY_SMOKE_MILLIS 120000

/**
 * @brief The shell's model, which the client game draws to its calibre.
 */
#define G_SHELL_MODEL "models/projectiles/shell/shell.obj"

/**
 * @see g_aces.h
 */
GameGroundGun gameGroundGuns[G_MAX_GROUND_GUNS];
int32_t gameNumGroundGuns;

static void G_GroundGun_Think(GameEntity *ent);

/**
 * @see g_aces.h
 */
GameGroundGun *G_GroundGun(const GameEntity *ent) {

  if (!ent || ent->Think != G_GroundGun_Think) {
    return NULL;
  }

  for (int32_t i = 0; i < gameNumGroundGuns; i++) {
    if (gameGroundGuns[i].ent == ent) {
      return &gameGroundGuns[i];
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
bool G_GroundGun_IsStanding(const GameGroundGun *a) {
  return a && a->ent && a->ent->inUse && !a->destroyed;
}

/**
 * @see g_aces.h
 */
bool G_GroundGun_IsUnderCover(const GameGroundGun *a) {
  return a && gameLevel.time < a->coverTime;
}

/**
 * @see g_aces.h
 */
int32_t G_Artillery_Targets(const GameEntity *target, const GameEntity **targets, int32_t max) {

  if (!target || max < 1) {
    return 0;
  }

  if (!target->team || !target->teamMaster) {
    targets[0] = target;
    return 1;
  }

  int32_t count = 0;

  for (const GameEntity *e = target; e && count < max; e = e->teamNext) {
    targets[count++] = e;
  }

  for (const GameEntity *e = target->teamMaster; e && e != target && count < max; e = e->teamNext) {
    targets[count++] = e;
  }

  return count;
}

/**
 * @see g_aces.h
 */
const GameArtilleryTarget *G_Artillery_NextTarget(GameGroundGun *a) {

  if (a->numTargets < 1) {
    return NULL;
  }

  const GameArtilleryTarget *target = &a->targets[a->nextTarget % a->numTargets];
  a->nextTarget = (a->nextTarget + 1) % a->numTargets;

  return target;
}

/**
 * @see g_aces.h
 */
Vec3 G_Artillery_Point(const GameGroundGun *a, const Vec3 local) {

  Vec3 forward, right;
  Vec3_Vectors(MakeVec3(0.f, a->ent->s.angles.y, 0.f), &forward, &right, NULL);

  Vec3 point = Vec3_Fmaf(a->ent->s.origin, local.x, forward);
  point = Vec3_Fmaf(point, -local.y, right);
  point.z += local.z;

  return point;
}

/**
 * @see g_aces.h
 */
uint32_t G_Artillery_Interval(const GameGroundGun *a) {
  return (uint32_t) (60000.f / a->rate * (1.f + RandomRangef(-G_ARTILLERY_JITTER, G_ARTILLERY_JITTER)));
}

/**
 * @see g_aces.h
 */
float G_Artillery_Normal(void) {

  const float u = Maxf(Randomf(), 1e-6f), v = Randomf();

  return sqrtf(-2.f * logf(u)) * cosf(2.f * (float) M_PI * v);
}

/**
 * @return The piece's name, if it has one, else what it is, for a message.
 */
static const char *G_GroundGun_Name(const GameGroundGun *a) {

  if (*a->name) {
    return a->name;
  }

  static char title[MAX_QPATH];
  Str_Copy(title, a->piece->title, sizeof(title));

  for (char *c = title; *c; c++) {
    *c = (char) tolower(*c);
  }

  return title;
}

/**
 * @return The article that the word takes: "an Entente field gun", "a Central Powers howitzer".
 */
static const char *G_GroundGun_Article(const char *word) {
  return *word && strchr("AEIOUaeiou", *word) ? "an" : "a";
}

/**
 * @see g_aces.h
 */
void G_GroundGun_Title(const GameGroundGun *a, const GameClient *cl, char *title, size_t size) {

  const char *what = G_GroundGun_Name(a);

  if (a->team && cl && cl->persistent.team == a->team) {
    Str_Format(title, size, "their own team's %s", what);
  } else if (*a->name) {
    Str_Format(title, size, "the %s", what);
  } else if (a->team) {
    Str_Format(title, size, "%s %s %s", G_GroundGun_Article(a->team->name), a->team->name, what);
  } else {
    Str_Format(title, size, "%s %s", G_GroundGun_Article(what), what);
  }
}

/**
 * @brief Publishes the piece in its `CS_ARTILLERY`, for the client game's chart and markers.
 */
static void G_GroundGun_Publish(const GameGroundGun *a) {

  const GameEntity *ent = a->ent;

  char info[MAX_INFO_STRING_STRING] = "";
  if (*a->name) {
    InfoString_Set(info, "name", a->name);
  }
  InfoString_Set(info, "title", a->piece->title);
  InfoString_Set(info, "team", va("%d", a->team ? a->team->id : TEAM_NONE));
  InfoString_Set(info, "piece", va("%d", (int32_t) (a->piece - Pm_Artillery(0))));
  InfoString_Set(info, "role", va("%d", a->piece->role));
  InfoString_Set(info, "entity", va("%d", ent->s.number));
  InfoString_Set(info, "origin", va("%.0f %.0f %.0f", ent->s.origin.x, ent->s.origin.y, ent->s.origin.z));
  if (a->destroyed) {
    InfoString_Set(info, "destroyed", "1");
  }

  gi.SetConfigString(CS_ARTILLERY + (int32_t) (a - gameGroundGuns), info);
}

/**
 * @brief Scores the piece's destruction: its points to the enemy pilot who did it the most damage, and an
 * assist's to every other enemy pilot who damaged it; or, destroyed by one of its own team with no enemy's
 * hand in it, a team kill's cost.
 */
static void G_GroundGun_Score(const GameGroundGun *a, GameClient *blow) {

  bool own;
  GameClient *cl = G_ScoreDestruction(a->damage, a->team, a->points, blow, &own);
  if (!cl) {
    return;
  }

  if (own) {
    gi.BroadcastPrint(PRINT_HIGH, "%s destroyed their own team's %s\n", cl->persistent.netName, G_GroundGun_Name(a));
  } else {
    if (*a->name) {
      gi.BroadcastPrint(PRINT_HIGH, "%s destroyed the enemy's %s\n", cl->persistent.netName, a->name);
    } else {
      gi.BroadcastPrint(PRINT_HIGH, "%s destroyed an enemy %s\n", cl->persistent.netName, G_GroundGun_Name(a));
    }

    G_Objective_Event(a->objective, cl->persistent.team, cl);
  }
}

/**
 * @brief Destroys the piece: it fires no more, its ammunition goes up, and it burns, knocked askew, and
 * then smokes, and stands, a wreck, for the rest of the level. Its destruction is scored once, now.
 */
static void G_GroundGun_Destroy(GameGroundGun *a, GameClient *blow) {

  GameEntity *ent = a->ent;

  a->destroyed = true;
  a->firing = false;
  a->destroyedTime = gameLevel.time;

  ent->takeDamage = false;
  ent->dead = true;
  ent->health = 0;
  ent->s.effects |= EF_CORPSE | EF_ENGINE_FIRE;
  ent->s.angles.x = RandomRangef(-6.f, 6.f);
  ent->s.angles.z = RandomRangef(-9.f, 9.f);
  ent->nextThink = gameLevel.time + 1000;

  gi.LinkEntity(ent);

  const Vec3 center = Box3_Center(ent->absBounds);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_ARTILLERY_DESTROYED);
  gi.WritePosition(center);
  gi.Multicast(center, MULTICAST_PHS);

  G_GroundGun_Publish(a);
  G_GroundGun_Score(a, blow);

  G_Ai_Profile_Event(blow ? blow->ps.client : -1, "ARTILLERY", "event=destroyed piece=%d team=%d credit=%d",
                     (int32_t) (a - gameGroundGuns), a->team ? (int32_t) a->team->id : -1,
                     Pm_BalloonCredit(a->damage, MAX_CLIENTS));
}

/**
 * @brief Damage to the piece, from the attacker: an enemy's damages it, and is remembered, for the credit,
 * and its own team's, as `g_friendlyFire` allows; its own team's shells damage it no more than its pilots.
 */
static void G_GroundGun_Damage_(GameGroundGun *a, const GameEntity *attacker, float damage) {

  if (a->destroyed || damage <= 0.f) {
    return;
  }

  GameClient *cl = attacker ? attacker->client : NULL;

  const GameGroundGun *gun = attacker ? G_GroundGun(attacker) : NULL;
  const GameTeam *team = cl ? cl->persistent.team : gun ? gun->team : NULL;

  if (gameLevel.teams && a->team && team == a->team) {
    damage *= Clampf(g_friendlyFire->value, 0.f, 1.f);
    if (damage <= 0.f) {
      return;
    }
  }

  if (cl) {
    a->damage[cl->ps.client] += damage;
  }

  a->ent->health -= (int16_t) Clampf(ceilf(damage), 0.f, INT16_MAX);

  if (a->ent->health <= 0) {
    G_GroundGun_Destroy(a, cl);
  }
}

/**
 * @brief How long a crew keeps under cover after the last bullets strike their piece, or one of their
 * team's within `G_ARTILLERY_COVER_RADIUS` metres of it, whose crew scatter too.
 */
#define G_ARTILLERY_COVER_MILLIS 60000
#define G_ARTILLERY_COVER_RADIUS 40.f

/**
 * @brief Bullets from an enemy send the crew of the piece they strike to cover, and the crews of their
 * team's pieces beside it: they hold their fire for a minute after the last. Strafing so silences a
 * battery, while a wingman goes for its balloon, but scarcely damages it: destroying one wants bombs.
 * Their own team's bullets, and a gun that belongs to no team, scatter no one.
 */
static void G_GroundGun_Strafe(GameGroundGun *a, const GameEntity *attacker) {

  if (a->destroyed || !a->team || !attacker) {
    return;
  }

  const GameClient *cl = attacker->client;
  const GameGroundGun *gun = G_GroundGun(attacker);
  const GameTeam *team = cl ? cl->persistent.team : gun ? gun->team : NULL;

  if (team == a->team) {
    return;
  }

  const uint32_t coverTime = gameLevel.time + G_ARTILLERY_COVER_MILLIS;

  for (int32_t i = 0; i < gameNumGroundGuns; i++) {
    GameGroundGun *b = &gameGroundGuns[i];

    if (!G_GroundGun_IsStanding(b) || b->team != a->team) {
      continue;
    }

    if (b != a && Vec3_Distance(b->ent->s.origin, a->ent->s.origin) > G_ARTILLERY_COVER_RADIUS) {
      continue;
    }

    b->coverTime = coverTime;
  }
}

/**
 * @see g_aces.h
 */
void G_GroundGun_Damage(GameGroundGun *a, GameDamage *dmg) {

  const int32_t damage = dmg->damage;
  dmg->damage = 0;
  dmg->knockback = 0;

  // a blast reaches it by G_GroundGun_Blast, which sees it past its own box
  if (dmg->flags & DMG_RADIUS) {
    return;
  }

  if (dmg->flags & DMG_BULLET) {
    G_GroundGun_Strafe(a, dmg->attacker);
  }

  G_GroundGun_Damage_(a, dmg->attacker, damage);
}

/**
 * @return The share of a blast's damage that reaches what is `distance` from it: all of it at its point,
 * three quarters halfway to its radius, and none at its radius.
 */
static float G_GroundGun_Falloff(float distance, float radius) {

  const float f = Clampf01(distance / radius);
  return 1.f - f * f;
}

/**
 * @see g_aces.h
 */
void G_GroundGun_Blast(GameEntity *inflictor, GameEntity *attacker, int32_t damage, float radius) {

  const Vec3 origin = Vec3_Fmaf(inflictor->s.origin, .5f, Vec3_Up());

  for (int32_t i = 0; i < gameNumGroundGuns; i++) {
    GameGroundGun *a = &gameGroundGuns[i];
    if (!G_GroundGun_IsStanding(a)) {
      continue;
    }

    const GameEntity *ent = a->ent;
    const float distance = Vec3_Distance(Box3_ClampPoint(ent->absBounds, inflictor->s.origin), inflictor->s.origin);
    if (distance >= radius) {
      continue;
    }

    // the blast must see the piece's middle: the trace passes through the piece itself
    const CollisionTrace tr = gi.Trace(origin, Box3_Center(ent->absBounds), Box3_Zero(), ent, CONTENTS_MASK_SOLID);
    if (tr.startSolid || tr.fraction < 1.f) {
      continue;
    }

    G_GroundGun_Damage_(a, attacker, damage * G_GroundGun_Falloff(distance, radius));
  }
}

/**
 * @brief The shell's burst reaches what is about it, but the artillery, which G_GroundGun_Blast reaches:
 * the aircraft, on the ground or low, and the balloons. Its own team's are spared, as their pilots' fire
 * spares them, unless `g_friendlyFire` says otherwise.
 */
static void G_Shell_Splash(GameEntity *shell, GameEntity *attacker, const GameTeam *team, int32_t damage, float radius) {

  G_GroundGun_Blast(shell, attacker, damage, radius);

  G_ForEachEntity(ent, {
    if (!ent->takeDamage || ent == shell || G_GroundGun(ent)) {
      continue;
    }

    const GameBalloon *balloon = ent->client ? NULL : G_Balloon(ent);
    if (!ent->client && !balloon) {
      continue;
    }

    float scale = 1.f;

    const GameTeam *own = ent->client ? ent->client->persistent.team : balloon->team;
    if (gameLevel.teams && team && own == team) {
      scale = Clampf(g_friendlyFire->value, 0.f, 1.f);
      if (scale <= 0.f) {
        continue;
      }
    }

    // an aircraft's entity is a cube of its reach, mostly air: its middle is what the blast must reach
    const Vec3 point = ent->client ? ent->s.origin : Box3_ClampPoint(ent->absBounds, shell->s.origin);
    const float distance = Vec3_Distance(point, shell->s.origin);
    if (distance >= radius) {
      continue;
    }

    if (!G_CanDamage(ent, shell)) {
      continue;
    }

    const int32_t d = (int32_t) (damage * G_GroundGun_Falloff(distance, radius) * scale);
    if (d <= 0) {
      continue;
    }

    const Vec3 dir = Vec3_Normalize(Vec3_Subtract(point, shell->s.origin));

    G_Damage(&(GameDamage) {
      .target = ent,
      .inflictor = shell,
      .attacker = attacker,
      .dir = dir,
      .point = point,
      .normal = Vec3_Negate(dir),
      .damage = Mini(d, INT16_MAX),
      .flags = DMG_RADIUS,
      .mod = MOD_EXPLOSIVE,
    });
  });
}

/**
 * @see g_aces.h
 */
bool G_ThrowsEarth(const CollisionTrace *trace) {
  return !(trace->contents & CONTENTS_MASK_LIQUID) && !(gi.PointContents(trace->end) & CONTENTS_MASK_LIQUID);
}

/**
 * @brief The shell bursts where it struck: on the ground, which it throws up and leaves a crater in, or
 * on the water, which it throws up; and it damages what is about it. One that leaves the world through
 * the sky is gone.
 */
static void G_Shell_Burst(GameEntity *shell, const CollisionTrace *trace) {

  GameEntity *gun = shell->owner;
  const GameGroundGun *a = G_GroundGun(gun);
  const PMoveArtillery *piece = a ? a->piece : Pm_Artillery(PM_ARTILLERY_LIGHT_GUN);

  if (trace->surface & SURF_SKY) {
    G_FreeEntity(shell);
    return;
  }

  shell->s.origin = trace->end;
  gi.LinkEntity(shell);

  const bool earth = G_ThrowsEarth(trace);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_SHELL_BURST);
  gi.WritePosition(trace->end);
  gi.WriteByte(shell->s.SHELL_CALIBRE);
  gi.WriteByte(earth);
  gi.Multicast(trace->end, MULTICAST_PHS);

  G_Shell_Splash(shell, gun, a ? a->team : NULL, piece->damage, piece->radius);

  G_FreeEntity(shell);
}

/**
 * @brief A shell flies, a tick at a time, falling and slowing as Pm_ShellRange reckons it, and bursts on
 * the world, on water, or on another piece, that it meets. It passes the aircraft in the air, whose
 * entities are cubes of their reach, as a bomb does.
 */
static void G_Shell_Think(GameEntity *shell) {

  const GameGroundGun *a = G_GroundGun(shell->owner);
  const float drag = a ? a->piece->drag : Pm_Artillery(PM_ARTILLERY_LIGHT_GUN)->drag;

  Vec3 origin = shell->s.origin, velocity = shell->velocity;
  Pm_ProjectileMove(&origin, &velocity, drag, QUETOO_TICK_SECONDS);

  const CollisionTrace trace = gi.Trace(shell->s.origin, origin, Box3_Zero(), shell, shell->clipMask);
  if (trace.startSolid || trace.fraction < 1.f) {
    G_Shell_Burst(shell, &trace);
    return;
  }

  if (gameLevel.time - shell->timestamp > (uint32_t) (PM_SHELL_LIFE * 1000.f)) {
    G_FreeEntity(shell);
    return;
  }

  shell->s.origin = origin;
  shell->s.angles = Vec3_Euler(Vec3_Normalize(velocity));
  shell->velocity = velocity;
  shell->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(shell);
}

/**
 * @brief Fires a round at the piece's next target, from its muzzle, at the charge and the elevation that
 * reach it, dispersed by the charge's and the laying's errors. The flash, the smoke and the report go
 * out to every client, as the report carries for kilometres.
 */
static void G_Artillery_Fire(GameGroundGun *a) {

  const GameArtilleryTarget *target = G_Artillery_NextTarget(a);
  if (!target) {
    return;
  }

  const PMoveArtillery *piece = a->piece;
  const Vec3 muzzle = G_Artillery_Point(a, piece->muzzle);

  const Vec3 delta = Vec3_Subtract(target->point, muzzle);
  const float bearing = Radians(Degrees(atan2f(delta.y, delta.x)) + G_ARTILLERY_BEARING_ERROR * G_Artillery_Normal());
  const float elevation = Radians(target->data.elevation + G_ARTILLERY_ELEVATION_ERROR * G_Artillery_Normal());
  const float velocity = target->data.velocity * (1.f + G_ARTILLERY_VELOCITY_ERROR * G_Artillery_Normal());

  const Vec3 dir = MakeVec3(cosf(elevation) * cosf(bearing), cosf(elevation) * sinf(bearing), sinf(elevation));

  GameEntity *shell = G_AllocEntity("shell");

  shell->owner = a->ent;
  shell->s.origin = muzzle;
  shell->s.angles = Vec3_Euler(dir);
  shell->s.model1 = gi.ModelIndex(G_SHELL_MODEL);
  shell->s.SHELL_CALIBRE = (uint8_t) Clampf(roundf(piece->calibre * 1000.f), 1.f, 255.f);
  shell->velocity = Vec3_Scale(dir, velocity);
  shell->solid = SOLID_NOT;
  shell->moveType = MOVE_TYPE_NONE;
  shell->clipMask = CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID;
  shell->timestamp = gameLevel.time;
  shell->Think = G_Shell_Think;
  shell->nextThink = gameLevel.time + QUETOO_TICK_MILLIS;

  gi.LinkEntity(shell);

  gi.WriteByte(SV_CMD_AIRCRAFT_EFFECT);
  gi.WriteByte(AE_ARTILLERY_FIRE);
  gi.WritePosition(muzzle);
  gi.WritePosition(dir);
  gi.WriteByte(shell->s.SHELL_CALIBRE);
  gi.WriteShort(0);
  gi.Multicast(muzzle, MULTICAST_ALL);
}

/**
 * @brief A piece's tick: firing, a round at a time, at its rate; or, destroyed, burning, then smoking,
 * and then cold.
 */
static void G_GroundGun_Think(GameEntity *ent) {

  GameGroundGun *a = G_GroundGun(ent);
  if (!a) {
    return;
  }

  if (a->destroyed) {
    const uint32_t elapsed = gameLevel.time - a->destroyedTime;

    if (elapsed > G_ARTILLERY_BURN_MILLIS + G_ARTILLERY_SMOKE_MILLIS) {
      ent->s.effects &= ~(EF_ENGINE_FIRE | EF_ENGINE_SMOKE);
      ent->nextThink = 0;
      return;
    }

    if (elapsed > G_ARTILLERY_BURN_MILLIS) {
      ent->s.effects = (ent->s.effects & ~EF_ENGINE_FIRE) | EF_ENGINE_SMOKE;
    }

    ent->nextThink = gameLevel.time + 1000;
    return;
  }

  // a crew under cover holds its fire, and comes out to lay on an aircraft afresh
  if (a->firing && G_GroundGun_IsUnderCover(a)) {
    a->aircraft = NULL;
    a->settle = 0.f;
    ent->nextThink = a->coverTime;
    return;
  }

  // a gun that fires at aircraft finds its own, and keeps its own time
  if (a->firing && a->piece->role != ARTILLERY_FIELD) {
    G_Antiaircraft_Think(a);
    return;
  }

  if (!a->firing || !a->numTargets) {
    ent->nextThink = 0;
    return;
  }

  G_Artillery_Fire(a);

  ent->nextThink = gameLevel.time + G_Artillery_Interval(a);
}

/**
 * @brief A piece that is used ceases fire, or opens it, within a moment, but no sooner than its crew
 * could load: a barrage opens together.
 */
static void G_GroundGun_Use(GameEntity *ent, GameEntity *other, GameEntity *activator) {

  GameGroundGun *a = G_GroundGun(ent);
  if (!a || a->destroyed) {
    return;
  }

  a->firing = !a->firing;

  if (a->firing && (a->numTargets || a->piece->role != ARTILLERY_FIELD)) {
    ent->nextThink = gameLevel.time + (uint32_t) RandomRangef(QUETOO_TICK_MILLIS, G_ARTILLERY_OPENING);
  } else {
    ent->nextThink = 0;
  }

  G_Debug("%s %s\n", etos(ent), a->firing ? "opens fire" : "ceases fire");
}

/**
 * @return The ground beneath the point, or the point, if there is none.
 */
static Vec3 G_GroundGun_Ground(const GameEntity *ent, const Vec3 point) {

  const CollisionTrace tr = gi.Trace(Vec3_Fmaf(point, 16.f, Vec3_Up()), Vec3_Fmaf(point, -8000.f, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);

  if (tr.startSolid || tr.fraction == 1.f) {
    return point;
  }

  return tr.end;
}

/**
 * @return How far short of its target, across the ground, the piece's round strikes the world, flown as
 * its shell flies, without its dispersal: a crest between them, which a gun's low arc may not clear;
 * or 0, if it reaches its target.
 */
static float G_Artillery_Clearance(const GameGroundGun *a, const Vec3 muzzle, const GameArtilleryTarget *t) {

  const float bearing = atan2f(t->point.y - muzzle.y, t->point.x - muzzle.x);
  const float elevation = Radians(t->data.elevation);

  Vec3 origin = muzzle;
  Vec3 velocity = Vec3_Scale(MakeVec3(cosf(elevation) * cosf(bearing), cosf(elevation) * sinf(bearing), sinf(elevation)),
                             t->data.velocity);

  // a few ticks at a time, which is fine enough for the ground
  const int32_t ticks = 4;

  for (float time = 0.f; time < t->data.time + 1.f; time += ticks * QUETOO_TICK_SECONDS) {
    const Vec3 start = origin;
    for (int32_t i = 0; i < ticks; i++) {
      Pm_ProjectileMove(&origin, &velocity, a->piece->drag, QUETOO_TICK_SECONDS);
    }

    const CollisionTrace tr = gi.Trace(start, origin, Box3_Zero(), a->ent, CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);
    if (tr.startSolid || tr.fraction < 1.f) {
      return Vec2_Distance(tr.end.xy, t->point.xy);
    }
  }

  return 0.f;
}

/**
 * @brief Resolves the piece's targets, and their firing data, and warns of each that it can not reach,
 * that lies far from the way it faces, or that its rounds do not clear the ground to.
 */
static void G_Artillery_Aim(GameGroundGun *a) {

  GameEntity *ent = a->ent;

  a->numTargets = a->nextTarget = 0;

  if (!ent->target) {
    G_Warn("%s has no target: it does not fire\n", etos(ent));
    return;
  }

  const GameEntity *target = G_Find(NULL, EOFS(targetName), ent->target);
  if (!target) {
    G_Warn("%s targets %s, which is nothing: it does not fire\n", etos(ent), ent->target);
    return;
  }

  const GameEntity *members[G_MAX_ARTILLERY_TARGETS];
  const int32_t count = G_Artillery_Targets(target, members, lengthof(members));

  if (target->team && target->teamMaster) {
    int32_t size = 0;
    for (const GameEntity *e = target->teamMaster; e; e = e->teamNext) {
      size++;
    }
    if (size > count) {
      G_Warn("%s fires at %d of the %d targets of team %s\n", etos(ent), count, size, target->team);
    }
  }

  const PMoveArtillery *piece = a->piece;
  const Vec3 muzzle = G_Artillery_Point(a, piece->muzzle);

  float nearest = FLT_MAX, farthest = 0.f;

  for (int32_t i = 0; i < count; i++) {
    GameArtilleryTarget *t = &a->targets[a->numTargets++];

    t->ent = members[i];
    t->point = G_GroundGun_Ground(members[i], members[i]->s.origin);

    const float distance = Vec2_Distance(muzzle.xy, t->point.xy);
    t->data = Pm_FiringData(piece, distance, muzzle.z - t->point.z);

    nearest = Minf(nearest, distance);
    farthest = Maxf(farthest, distance);

    if (!t->data.reaches) {
      G_Warn("%s can not reach %s, %.0f m off: it fires at its greatest range toward it, %.0f m\n",
             etos(ent), etos(members[i]), distance, t->data.range);
    }

    const float bearing = Degrees(atan2f(t->point.y - muzzle.y, t->point.x - muzzle.x));
    const float off = fabsf(AngleDelta(ent->s.angles.y, bearing));
    if (off > G_ARTILLERY_FACING) {
      G_Warn("%s faces %.0f, and %s lies at %.0f: it fires %.0f degrees off the way it faces\n",
             etos(ent), ent->s.angles.y, etos(members[i]), bearing, off);
    }

    const float shortfall = G_Artillery_Clearance(a, muzzle, t);
    if (shortfall > G_ARTILLERY_CREST) {
      G_Warn("%s's rounds strike the ground %.0f m short of %s: they do not clear the ground between\n",
             etos(ent), shortfall, etos(members[i]));
    }
  }

  gi.Print("  %s fires at ^2%d^7 target%s, %.0f to %.0f m off\n", *a->name ? a->name : piece->title,
           a->numTargets, a->numTargets == 1 ? "" : "s", nearest, farthest);
}

/**
 * @see g_aces.h
 */
void G_InitArtillery(void) {

  for (int32_t i = 0; i < gameNumGroundGuns; i++) {
    GameGroundGun *a = &gameGroundGuns[i];
    if (!a->ent || !a->ent->inUse) {
      continue;
    }

    // a field piece's targets are the map's; a gun that fires at aircraft finds its own as they come
    if (a->piece->role == ARTILLERY_FIELD) {
      G_Artillery_Aim(a);
    }

    G_GroundGun_Publish(a);

    // the battery's fire is spread through its first interval, rather than every piece at once; a gun
    // that fires at aircraft is manned at once, and looks for them
    if (a->firing && !a->destroyed) {
      if (a->piece->role != ARTILLERY_FIELD) {
        a->ent->nextThink = gameLevel.time + (uint32_t) RandomRangef(QUETOO_TICK_MILLIS, G_ARTILLERY_OPENING);
      } else if (a->numTargets) {
        a->ent->nextThink = gameLevel.time + (uint32_t) RandomRangef(1000.f, 60000.f / a->rate);
      }
    }
  }
}

/**
 * @see g_aces.h
 */
void G_GroundGun_Box(GameGroundGun *a) {

  GameEntity *ent = a->ent;

  // its box, which does not turn, holds the piece turned to its angle
  Vec3 forward, right;
  Vec3_Vectors(MakeVec3(0.f, ent->s.angles.y, 0.f), &forward, &right, NULL);

  const Box3 bounds = a->piece->bounds;
  Box3 box = Box3_Null();
  for (int32_t i = 0; i < 4; i++) {
    const float x = (i & 1) ? bounds.maxs.x : bounds.mins.x;
    const float y = (i & 2) ? bounds.maxs.y : bounds.mins.y;
    const Vec3 corner = Vec3_Fmaf(Vec3_Scale(forward, x), -y, right);
    box = Box3_Append(box, MakeVec3(corner.x, corner.y, bounds.mins.z));
    box = Box3_Append(box, MakeVec3(corner.x, corner.y, bounds.maxs.z));
  }

  ent->bounds = box;
}

/**
 * @see g_aces.h
 */
GameGroundGun *G_GroundGun_Spawn(GameEntity *ent, const GameTeam *team, const PMoveArtillery *piece, const char *model) {

  if (gameNumGroundGuns == G_MAX_GROUND_GUNS) {
    G_Warn("%s is more than %d artillery pieces, and is dropped\n", etos(ent), G_MAX_GROUND_GUNS);
    G_FreeEntity(ent);
    return NULL;
  }

  GameGroundGun *a = &gameGroundGuns[gameNumGroundGuns++];
  memset(a, 0, sizeof(*a));

  a->ent = ent;
  a->piece = piece;
  a->team = team;
  a->points = G_EntityPoints(ent, G_ARTILLERY_POINTS);
  a->firing = !(ent->spawnFlags & G_ARTILLERY_START_OFF);

  Str_Copy(a->name, gi.EntityValue(ent->def, "name")->string, sizeof(a->name));

  Str_Copy(a->objective, gi.EntityValue(ent->def, "objective")->string, sizeof(a->objective));
  G_Objective_Ref(a->objective);

  // a field piece fires a few rounds a minute, and a machine gun hundreds
  const Entity *rate = gi.EntityValue(ent->def, "rate");
  a->rate = (rate->parsed & ENTITY_FLOAT) && rate->value > 0.f ? Clampf(rate->value, .1f, Maxf(30.f, 2.f * piece->rate)) : piece->rate;

  // it stands on the ground beneath it, facing its angle, level
  ent->s.origin = G_GroundGun_Ground(ent, ent->s.origin);
  ent->s.angles = MakeVec3(0.f, ent->s.angles.y, 0.f);

  G_GroundGun_Box(a);

  ent->s.model1 = gi.ModelIndex(model);
  ent->solid = SOLID_BOX;
  ent->moveType = MOVE_TYPE_NONE;
  ent->maxHealth = ent->health = ent->health > 0 ? ent->health : piece->health;
  ent->takeDamage = true;
  ent->Use = G_GroundGun_Use;
  ent->Think = G_GroundGun_Think;
  ent->nextThink = 0;

  gi.LinkEntity(ent);

  return a;
}

/*QUAKED func_artillery (.6 .5 .3) (-2.5 -1.75 0) (2.5 1.75 2.25) START_OFF
 Aces: an artillery piece, which stands behind the lines and shells its target, or, if its target is of a team, each of the team's members in turn, at its rate of fire, until it is destroyed. Its model is one of three pieces, each modelled on a real piece of the war, whose size, muzzle velocity, range, rate of fire and burst it takes. Place it on the ground, or above it: the game stands it on the ground beneath it, facing its angle. Its target is an info_notnull, or a chain of them that share a team key; it fires at the ground beneath each. A gun fires its low arc, at its full charge; a howitzer fires the least of its five charges that reaches, at its high arc where its barrel elevates to it, so that its shells plunge. Each round disperses about its aim, tens of metres along the line of fire at long range. A target beyond its range is fired at at its greatest range, toward it, and warned of. The shells burst on what they strike, and damage what is about them: aircraft on the ground or low, balloons and other artillery, but not their own team's, but as g_friendlyFire allows. This one belongs to no team, and every pilot's fire damages it; func_artillery_team1 is the Entente's, and func_artillery_team2 the Central Powers'. Bullets and bombs damage it, and its own team's damage it no more than they damage its aircraft. Bullets from an enemy also send its crew under cover for a minute after the last, and the crews of its team's pieces within 40 m of it: they hold their fire. A pilot can so silence a battery, but destroying one wants bombs. Destroyed, it burns, then smokes, and fires no more for the rest of the level, and its destruction scores for the pilot who did it the most damage, three points or its points, and an assist's for any other enemy pilot who damaged it; it costs a pilot who destroys their own team's what a team kill does. It is solid, and an aircraft that strikes it crashes. It is marked, by its name or what it is, on the chart and among the markers.

 -------- Keys --------
 model : The piece: models/mapobjects/artillery/light-gun/light-gun.obj, a field gun, the QF 18-pounder; models/mapobjects/artillery/field-howitzer/field-howitzer.obj, the QF 4.5-inch howitzer; or models/mapobjects/artillery/heavy-howitzer/heavy-howitzer.obj, the BL 6-inch 26 cwt howitzer (default the field gun).
 name : Its name, which the chart and the markers show, e.g. "Bois de Vaux battery"; unset, it is marked by what it is.
 target : The targetname of the info_notnull it fires at; if that has a team, it fires at each of the team's members in turn, from it on.
 targetname : The name by which it is used: using it ceases its fire, or opens it again.
 angle : The way it faces, in degrees (default 0, east). It fires at any bearing, but a target more than 30 degrees off it is warned of.
 rate : Its rate of fire, in rounds a minute, each a little early or late (default 4 for the field gun and the 4.5-inch howitzer, and 2 for the 6-inch).
 health : How much damage it takes before it is destroyed (default 250 for the field gun, 300 for the 4.5-inch and 450 for the 6-inch; a bullet does 10, and a bomb up to 200).
 points : The points that destroying it scores an enemy pilot, a whole number, 0 or more (default 3, as a balloon's; an aircraft scores 5): more for a well defended objective.
 objective : The name of the func_objective that it counts toward, by its name: each event of it that an enemy pilot or team scores is progress toward the objective, which scores the objective's points. Unset, it counts toward none.

 -------- Spawn flags --------
 START_OFF : It holds its fire until it is used.
*/
void G_func_artillery(GameEntity *ent, const GameTeam *team) {

  int32_t index = Pm_ArtilleryIndex(ent->model);
  if (index < 0 || Pm_Artillery(index)->role != ARTILLERY_FIELD) {
    if (ent->model) {
      G_Warn("%s's model %s is no artillery piece: it is a field gun\n", etos(ent), ent->model);
    }
    index = PM_ARTILLERY_LIGHT_GUN;
  }

  const PMoveArtillery *piece = Pm_Artillery(index);

  if (G_GroundGun_Spawn(ent, team, piece, piece->model)) {

    // its shell, registered with it, so that no client loads it late
    gi.ModelIndex(G_SHELL_MODEL);
  }
}
