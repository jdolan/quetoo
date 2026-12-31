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
 * @brief The pilots: their scores, the kills and assists that the damage they do earns them, the teams
 * they join, and the respawn menu's commands, to fly again and to finish a flight.
 */

/**
 * @see g_aces.h
 */
bool G_IsFlying(const GameClient *cl) {
  return cl->inUse && cl->entity && cl->entity->inUse && !cl->entity->dead && cl->ps.pmState.type == PM_NORMAL;
}

/**
 * @see g_aces.h
 */
bool G_IsAirborne(const GameClient *cl) {
  return G_IsFlying(cl) && !(cl->ps.pmState.flags & PMF_ON_GROUND);
}

/**
 * @see g_aces.h
 */
bool G_IsAirborneEnemy(const GameTeam *team, const GameClient *cl) {
  return G_IsAirborne(cl) && (!gameLevel.teams || !team || cl->persistent.team != team);
}

/**
 * @see g_aces.h
 */
bool G_IsNoClipping(const GameClient *cl) {
  const GameEntity *ent = cl->entity;
  return cl->inUse && ent && ent->inUse && !ent->dead && !cl->persistent.spectator && ent->moveType == MOVE_TYPE_NO_CLIP;
}

/**
 * @see g_aces.h
 */
bool G_IsBetweenFlights(const GameClient *cl) {
  return cl->entity && cl->entity->dead && cl->entity->health > 0 && !cl->persistent.spectator;
}

/**
 * @see g_aces.h
 */
void G_HidePilot(GameEntity *ent) {

  ent->solid = SOLID_NOT;
  ent->serverFlags |= SVF_NO_CLIENT;

  ent->s.event = EV_NONE;
  ent->s.effects = 0;
  ent->s.trail = TRAIL_NONE;
  ent->s.model1 = 0;
  ent->s.model2 = 0;
  ent->s.model3 = 0;
  ent->s.model4 = 0;
  ent->s.sound = 0;
  ent->s.AIRCRAFT_MIXTURE = 0.f;
}

/**
 * @see g_aces.h
 */
void G_WriteScore_Aces(const GameClient *cl, GameScore *s) {

  gamePrevious.WriteScore(cl, s);

  s->assists = (uint16_t) Mini(cl->persistent.assists, UINT16_MAX);
  s->flightTime = (uint16_t) Mini(cl->persistent.flightTime / 60000, UINT16_MAX);
  s->objectives = (uint16_t) Mini(cl->persistent.objectives, UINT16_MAX);
  s->captured = (uint16_t) Mini(cl->persistent.captured, UINT16_MAX);
}

/**
 * @see g_aces.h
 */
void G_WriteTeamScore_Aces(const GameTeam *team, GameScore *s) {

  gamePrevious.WriteTeamScore(team, s);

  s->objectives = (uint16_t) Maxi(team->objectives, 0);
}

/**
 * @brief The results of the match so far, of the pilots who left it, or NULL once they are posted: a pilot's
 * score stays on the scoreboard through the intermission, and is no part of the next match.
 */
static Vector *results;

/**
 * @brief Adds the pilot's result to the match's, as their score stands. A bot has none, nor has one who
 * has not flown.
 */
static void G_AddResult(const GameClient *cl) {

  const GameClientPersistent *p = &cl->persistent;

  if (!results || cl->ai || !*p->guid || !(p->flightTime || p->score || p->deaths)) {
    return;
  }

  GameResult result = {
    .points = p->score,
    .objectives = (int32_t) p->objectives,
    .frags = p->frags,
    .assists = p->assists,
    .deaths = p->deaths,
    .duration = (int32_t) (p->flightTime / 1000),
    .time = (uint32_t) time(NULL),
  };

  Str_Copy(result.level, gameLevel.name, sizeof(result.level));
  Str_Copy(result.player, p->netName, sizeof(result.player));
  Str_Copy(result.playerGuid, p->guid, sizeof(result.playerGuid));
  Str_Copy(result.team, p->team ? p->team->name : "", sizeof(result.team));

  $(results, add, &result);
}

/**
 * @see g_aces.h
 */
void G_ClearResults(void) {

  release(results);
  results = $(alloc(Vector), initWithSize, sizeof(GameResult));
}

/**
 * @see g_aces.h
 */
void G_PostResults(void) {

  if (!results) {
    return;
  }

  G_ForEachClient(cl, {
    G_AddResult(cl);
  });

  gi.PostResults((const GameResult *) results->elements, results->count);

  results = release(results);
}

/**
 * @see g_aces.h
 */
void G_ClientWillResetStats_Aces(GameClient *cl) {

  gamePrevious.ClientWillResetStats(cl);

  G_AddResult(cl);
}

/**
 * @see g_aces.h
 */
const char *G_WeaponName_Aces(uint32_t mod) {

  switch (mod & ~MOD_FRIENDLY_FIRE) {
    case MOD_MACHINEGUN:
      return "Machine gun";
    case MOD_FIREBALL:
      return "Fire";
    case MOD_FALLING:
      return "Crash";
    case MOD_EXPLOSIVE:
      return "Explosion";
    default:
      return gamePrevious.WeaponName(mod);
  }
}

/**
 * @see g_aces.h
 */
void G_ClientDidResetStats_Aces(GameClient *cl) {

  gamePrevious.ClientDidResetStats(cl);

  // aces' own counts of the match, which its scoreboard shows
  cl->persistent.assists = 0;
  cl->persistent.flightTime = 0;
  cl->persistent.objectives = 0;
  cl->persistent.captured = 0;
}

/**
 * @see g_aces.h
 */
void G_WriteStats_Aces(GameClient *cl) {

  gamePrevious.WriteStats(cl);

  G_WriteAircraftStats(cl);

  // a pilot between flights is as a dead one is to the common game, but keeps their health, which tells
  // the client game that they did not die
  if (G_IsBetweenFlights(cl)) {
    cl->ps.stats[STAT_HEALTH] = cl->entity->health;
  }
}

/**
 * @see g_aces.h
 */
void G_WriteItemStats_Aces(GameClient *cl) {
  (void) cl;
}

/**
 * @see g_aces.h
 */
void G_ClientWorldAngles_Aces(GameClient *cl) {
  cl->entity->s.angles = cl->angles;
}

/**
 * @see g_aces.h
 */
void G_ClientAnimation_Aces(GameClient *cl) {

  if (cl->entity->s.model1 != MODEL_CLIENT) {
    return;
  }

  const GameAircraftState *s = &gameAircraft[cl->ps.client];
  const PMoveAircraft *a = Pm_Aircraft(s->index);

  uint32_t killed = 0;
  for (int32_t m = 0; m < a->numMounts; m++) {
    const int32_t seat = Pm_MountSeat(a, m);
    if (seat != -1 && Pm_MountGunner(a, m) == m && s->gunners[m].health <= 0.f) {
      killed |= Pm_GunnerBit(a, seat);
    }
  }

  // the legs sit, which the client game knows without being told, so they carry the gunners killed; set
  // directly, as G_SetAnimation gives a death to the torso too
  cl->entity->s.AIRCRAFT_GUNNERS = Pm_KilledGunners(killed);
}

/**
 * @brief The damage that each pilot but its own did to the client's aircraft. A pilot counts even if they were
 * shot down since, or died with the aircraft, as they are credited for what they did and not for living to see
 * it; only one with no entity in the world is passed over.
 */
static void G_DamageByOthers(const GameClient *cl, float damage[MAX_CLIENTS]) {

  memset(damage, 0, sizeof(float) * MAX_CLIENTS);

  G_ForEachClient(other, {
    if (other != cl && other->entity && other->entity->inUse) {
      damage[other->ps.client] = gameAircraft[cl->ps.client].damage[other->ps.client];
    }
  });
}

/**
 * @brief Scores an assist to each pilot who had a hand in what another is credited with, but for those of the
 * team whose it was.
 */
static void G_ScoreAssists(const float *damage, const GameTeam *team, const GameClient *credited) {

  G_ForEachClient(cl, {
    if (cl != credited && damage[cl->ps.client] > 0.f && !(gameLevel.teams && team && cl->persistent.team == team)) {
      G_ScorePoints(cl, G_ASSIST_POINTS);
      cl->persistent.assists++;
    }
  });
}

/**
 * @see g_aces.h
 */
GameEntity *G_ClientKiller_Aces(GameClient *cl, GameEntity *attacker, uint32_t mod) {

  float damage[MAX_CLIENTS];
  G_DamageByOthers(cl, damage);

  // the pilot who did the aircraft the most damage is credited with its downing, if they did it enough
  const int32_t killer = Pm_MostDamage(damage, MAX_CLIENTS);

  return killer >= 0 && damage[killer] > G_KILL_DAMAGE ? ge.clients[killer]->entity : attacker;
}

/**
 * @see g_aces.h
 */
void G_ScorePoints(GameClient *cl, int32_t points) {

  cl->persistent.score += points;

  if (gameLevel.teams && cl->persistent.team) {
    cl->persistent.team->frags += points;
  }
}

/**
 * @see g_aces.h
 */
int32_t G_EntityPoints(const GameEntity *ent, int32_t points) {

  const Entity *value = gi.EntityValue(ent->def, "points");

  if (*value->string && (value->parsed & ENTITY_INTEGER)) {
    if (value->integer >= 0) {
      return value->integer;
    }
    G_Warn("%s scores %d points: it scores none or more, and scores %d\n", etos(ent), value->integer, points);
  }

  return points;
}

/**
 * @see g_aces.h
 */
const GameTeam *G_AttackerTeam(const GameEntity *attacker) {

  if (!attacker) {
    return NULL;
  }

  if (attacker->client) {
    return attacker->client->persistent.team;
  }

  const GameGroundGun *gun = G_GroundGun(attacker);
  return gun ? gun->team : NULL;
}

/**
 * @see g_aces.h
 */
float G_FriendlyFire(const GameTeam *team, const GameTeam *attacker) {
  return gameLevel.teams && team && team == attacker ? Clampf01(g_friendlyFire->value) : 1.f;
}

/**
 * @see g_aces.h
 */
GameClient *G_ScoreDestruction(const float *damage, const GameTeam *team, int32_t points, GameClient *blow, bool *own) {

  *own = false;

  // the damage that counts is the enemy's: a pilot of its own team is credited with none of it
  float enemy[MAX_CLIENTS] = { 0.f };
  G_ForEachClient(cl, {
    if (!team || cl->persistent.team != team) {
      enemy[cl->ps.client] = damage[cl->ps.client];
    }
  });

  const int32_t credit = Pm_MostDamage(enemy, MAX_CLIENTS);
  if (credit < 0) {

    // its own team's, destroyed by one of its own, costs them what a team kill does
    if (blow && blow->inUse && team && blow->persistent.team == team) {
      blow->persistent.frags--;
      G_ScorePoints(blow, -G_KILL_POINTS);
      *own = true;
      return blow;
    }

    return NULL;
  }

  GameClient *cl = ge.clients[credit];

  G_ScorePoints(cl, points);

  G_ScoreAssists(enemy, team, cl);

  return cl;
}

/**
 * @return The prop that is the `index`th of the table.
 */
static GameProp *G_Prop_At(GameProp *props, size_t size, int32_t index) {
  return (GameProp *) ((byte *) props + (size_t) index * size);
}

/**
 * @see g_aces.h
 */
bool G_Prop_IsInUse(const GameProp *prop, void (*Think)(GameEntity *ent)) {
  return prop->ent && prop->ent->inUse && prop->ent->Think == Think;
}

/**
 * @see g_aces.h
 */
GameProp *G_Prop_Find(GameProp *props, size_t size, int32_t count, const GameEntity *ent, void (*Think)(GameEntity *ent)) {

  if (ent->Think != Think) {
    return NULL;
  }

  for (int32_t i = 0; i < count; i++) {
    GameProp *prop = G_Prop_At(props, size, i);
    if (prop->ent == ent) {
      return prop;
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
GameProp *G_Prop_Slot(GameProp *props, size_t size, int32_t count, const GameEntity *ent, void (*Think)(GameEntity *ent)) {

  // an entry of an earlier level, or of this entity's own, is not this prop's
  for (int32_t i = 0; i < count; i++) {
    GameProp *prop = G_Prop_At(props, size, i);
    if (prop->ent == ent) {
      memset(prop, 0, size);
    }
  }

  for (int32_t i = 0; i < count; i++) {
    GameProp *prop = G_Prop_At(props, size, i);
    if (!G_Prop_IsInUse(prop, Think)) {
      return prop;
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
int32_t G_Prop_Damage(GameProp *prop, GameDamage *dmg, bool standing) {

  const int32_t damage = standing ? (int32_t) ceilf(dmg->damage * G_FriendlyFire(prop->team, G_AttackerTeam(dmg->attacker))) : 0;

  dmg->damage = 0;

  if (damage <= 0) {
    return 0;
  }

  const GameClient *attacker = dmg->attacker ? dmg->attacker->client : NULL;
  if (attacker) {
    prop->damage[attacker->ps.client] += damage;
  }

  return damage;
}

/**
 * @see g_aces.h
 */
void G_Prop_Score(const GameProp *prop, GameClient *blow, const char *verb, const char *what, const char *place) {

  bool own;
  GameClient *cl = G_ScoreDestruction(prop->damage, prop->team, prop->points, blow, &own);
  if (!cl) {
    return;
  }

  if (own) {
    gi.BroadcastPrint(PRINT_HIGH, "%s %s their own team's %s%s\n", cl->persistent.netName, verb, what, place);
  } else {
    gi.BroadcastPrint(PRINT_HIGH, "%s %s %s %s%s\n", cl->persistent.netName, verb, prop->team ? "an enemy" : "a", what, place);

    G_Objective_Event(prop->objective, cl->persistent.team, cl);
  }
}

/**
 * @see g_aces.h
 */
void G_Prop_Forget(GameProp *props, size_t size, int32_t count, int32_t client) {

  for (int32_t i = 0; i < count; i++) {
    G_Prop_At(props, size, i)->damage[client] = 0.f;
  }
}

/**
 * @see g_aces.h
 */
void G_ClientScoreKill_Aces(GameClient *cl, GameEntity *killer, uint32_t mod) {

  // the enemy's guns, which no pilot had a hand in, score for no one, and cost the pilot nothing
  if (killer && G_GroundGun(killer)) {
    return;
  }

  if (!killer || !killer->client || killer->client == cl) {
    gamePrevious.ClientScoreKill(cl, killer, mod);
    return;
  }

  // downing one of their own team costs the pilot a kill's worth, and their team with them
  if (G_OnSameTeam(killer->client, cl)) {
    killer->client->persistent.frags--;
    G_ScorePoints(killer->client, -G_KILL_POINTS);
    return;
  }

  killer->client->persistent.frags++;
  G_ScorePoints(killer->client, G_KILL_POINTS);

  float damage[MAX_CLIENTS];
  G_DamageByOthers(cl, damage);

  G_ScoreAssists(damage, cl->persistent.team, killer->client);
}

/**
 * @brief The obituary of a death that a gun on the ground dealt the blow of: by what the gun is for, and whose
 * it is, or by its name. A pilot whom an enemy had done enough damage is told of as shot up by them, and finished
 * by the gun, as the pilot is credited with the kill.
 */
static void G_FormatObituary_GroundGun(const GameClient *cl, const GameEntity *attacker, const GameGroundGun *a, char *obituary,
                                       size_t size) {

  char gun[MAX_QPATH * 2];
  G_GroundGun_Title(a, cl, gun, sizeof(gun));

  const char *name = cl->persistent.netName;
  const bool ground = cl->ps.pmState.flags & PMF_ON_GROUND;

  if (attacker && attacker->client && attacker->client != cl) {
    const char *shooter = attacker->client->persistent.netName;

    switch (a->piece->role) {
      case ARTILLERY_FLAK:
        Str_Format(obituary, size, "%s, shot up by %s, was finished by Archie, %s", name, shooter, gun);
        break;
      case ARTILLERY_MACHINE_GUN:
        Str_Format(obituary, size, "%s, shot up by %s, was finished by %s", name, shooter, gun);
        break;
      default:
        Str_Format(obituary, size, "%s, shot up by %s, was finished by %s", name, shooter, gun);
        break;
    }
    return;
  }

  switch (a->piece->role) {
    case ARTILLERY_FLAK:
      Str_Format(obituary, size, "%s was brought down by Archie, %s", name, gun);
      break;
    case ARTILLERY_MACHINE_GUN:
      Str_Format(obituary, size, ground ? "%s was cut down on the ground by %s" : "%s was cut down by %s", name, gun);
      break;
    default:
      Str_Format(obituary, size, ground ? "%s was shelled on the ground by %s" : "%s flew into a barrage from %s", name, gun);
      break;
  }
}

/**
 * @see g_aces.h
 */
void G_FormatObituary_Aces(const GameClient *cl, const GameEntity *attacker, uint32_t mod, char *obituary, size_t size) {

  const GameAircraftState *s = &gameAircraft[cl->ps.client];

  // the gun on the ground whose fire dealt the blow, whoever is credited with the death
  const GameGroundGun *gun = G_GroundGun(s->blow);
  if (gun) {
    G_FormatObituary_GroundGun(cl, attacker, gun, obituary, size);
    return;
  }

  const char *name = cl->persistent.netName;

  const bool friendlyFire = (mod & MOD_FRIENDLY_FIRE) == MOD_FRIENDLY_FIRE;
  mod &= ~MOD_FRIENDLY_FIRE;

  // the pilot who is credited with the death, whether their bullets, their bombs or the fire they lit dealt the blow, or
  // it was a crash or a collision that they had done enough damage to: their gunner's are theirs
  if (attacker && attacker->client && attacker->client != cl) {
    // on the ground is where it stood, struck there, and not where it crashed
    const bool ground = (cl->ps.pmState.flags & PMF_ON_GROUND) && !(cl->ps.pmState.flags & PMF_CRASHED) && mod != MOD_FALLING;

    Str_Format(obituary, size, ground ? "%s was destroyed on the ground by %s" : "%s was shot down by %s", name,
               attacker->client->persistent.netName);

    if (friendlyFire) {
      Str_Append(obituary, " (^1TEAMKILL^7)", size);
    }
    return;
  }

  // what is no pilot's kill: the collision that broke the aircraft, if it was recent, whatever it then fell by
  const bool collided = s->collision.with && gameLevel.time - s->collision.time <= G_COLLISION_FATAL;

  if (collided && (mod == MOD_FALLING || mod == MOD_FIREBALL)) {
    const GameEntity *with = s->collision.with;

    if (with == ge.entities[0]) {
      Str_Format(obituary, size, "%s flew into the trees", name);
    } else if (G_Balloon(with)) {
      Str_Format(obituary, size, "%s flew into a balloon", name);
    } else if (with->client && with->inUse) {
      Str_Format(obituary, size, "%s collided with %s", name, with->client->persistent.netName);
    } else {
      Str_Format(obituary, size, "%s collided with another aircraft", name);
    }
    return;
  }

  switch (mod) {
    case MOD_SUICIDE:
      Str_Format(obituary, size, "%s abandoned the aircraft", name);
      return;
    case MOD_FALLING:
      Str_Format(obituary, size, "%s crashed", name);
      return;
    case MOD_FIREBALL:
      Str_Format(obituary, size, "%s went down in flames", name);
      return;
    case MOD_EXPLOSIVE:
      Str_Format(obituary, size, "%s was killed in an explosion", name);
      return;
    default:
      break;
  }

  // what no aircraft is killed by, but a trigger or the level's own hand, is the common game's
  gamePrevious.FormatObituary(cl, attacker, mod | (friendlyFire ? MOD_FRIENDLY_FIRE : 0), obituary, size);
}

/**
 * @see g_aces.h
 */
void G_ClientWillDisconnect_Aces(GameClient *cl) {

  gamePrevious.ClientWillDisconnect(cl);

  G_AddResult(cl);

  G_Flight_ClientWillDisconnect(cl);

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    gameAircraft[i].damage[cl->ps.client] = 0.f;
    gamePilots[i].noticed[cl->ps.client] = 0;
  }

  for (int32_t i = 0; i < MAX_AERODROMES; i++) {
    gameAerodromes[i].damage[cl->ps.client] = 0.f;
  }

  G_Prop_Forget((GameProp *) gameBalloons, sizeof(*gameBalloons), G_MAX_BALLOONS, cl->ps.client);
  G_Prop_Forget((GameProp *) gameGroundGuns, sizeof(*gameGroundGuns), G_MAX_GROUND_GUNS, cl->ps.client);
  G_Prop_Forget((GameProp *) gameParkedAircraft, sizeof(*gameParkedAircraft), G_MAX_PARKED_AIRCRAFT, cl->ps.client);
  G_Prop_Forget((GameProp *) gameVehicles, sizeof(*gameVehicles), PM_MAX_VEHICLES, cl->ps.client);

  G_ForgetTouches(cl);
}

/**
 * @see g_aces.h
 */
bool G_AutoJoin_Aces(const GameClient *cl) {
  return cl->ai;
}

/**
 * @see g_aces.h
 */
bool G_ClientAnnounced_Aces(const GameClient *cl) {
  return !gameLevel.practice;
}

/**
 * @see g_aces.h
 */
void G_ClientRequestTeam_Aces(GameClient *cl) {
}

/**
 * @brief The squares a side of charts/<map>/teams.dat, a byte each over the worldspawn's `chart_bounds`,
 * rows from north to south, each from west to east: 1 for the first team's ground, 2 for the second's,
 * and 0 for no man's land.
 */
#define G_GROUND_SIZE 512

/**
 * @brief The time, in milliseconds, that a pilot must have flown for where they land to count, so that
 * hopping off a field and back scores nothing.
 */
#define G_SORTIE_TIME 120000

/**
 * @see g_aces.h
 */
int32_t G_GroundTeam(const Vec3 origin) {

  static char level[MAX_QPATH];
  static uint8_t ground[G_GROUND_SIZE * G_GROUND_SIZE];
  static bool loaded;

  if (!*level || Str_Compare(level, gameLevel.name)) {
    Str_Copy(level, gameLevel.name, sizeof(level));
    loaded = false;

    void *buffer = NULL;
    const int64_t len = gi.LoadFile(va("charts/%s/teams.dat", level), &buffer);
    if (len == sizeof(ground)) {
      memcpy(ground, buffer, sizeof(ground));
      loaded = true;
    } else if (len >= 0) {
      gi.Warn("charts/%s/teams.dat is not %d bytes\n", level, (int32_t) sizeof(ground));
    }

    if (buffer) {
      gi.FreeFile(buffer);
    }
  }

  Box3 chart;
  if (!loaded || !G_ChartBounds(&chart)) {
    return -1;
  }

  const Vec3 size = Box3_Size(chart);
  const int32_t col = (int32_t) floorf((origin.x - chart.mins.x) / size.x * G_GROUND_SIZE);
  const int32_t row = (int32_t) floorf((chart.maxs.y - origin.y) / size.y * G_GROUND_SIZE);

  if (col < 0 || col >= G_GROUND_SIZE || row < 0 || row >= G_GROUND_SIZE) {
    return -1;
  }

  return ground[row * G_GROUND_SIZE + col];
}

/**
 * @return The aerodrome, open and of the pilot's team or of none, whose field they are on, or NULL.
 */
static const GameAerodrome *G_HomeField(const GameClient *cl) {

  const Vec3 origin = cl->entity->s.origin;

  for (int32_t i = 0; i < gameNumAerodromes; i++) {
    const GameAerodrome *a = &gameAerodromes[i];

    if (a->air || G_Aerodrome_IsClosed(a) || (a->team && a->team != cl->persistent.team)) {
      continue;
    }

    const Box3 field = a->entity->absBounds;
    if (origin.x >= field.mins.x && origin.x <= field.maxs.x && origin.y >= field.mins.y && origin.y <= field.maxs.y) {
      return a;
    }
  }

  return NULL;
}

/**
 * @see g_aces.h
 */
GameFlightEnd G_ScoreLanding(GameClient *cl) {

  const GameTeam *team = cl->persistent.team;
  const uint32_t start = gameAircraft[cl->ps.client].sortie.flightTime;

  if (!gameLevel.teams || !team || cl->persistent.flightTime < start + G_SORTIE_TIME) {
    return FLIGHT_FINISHED;
  }

  const GameAerodrome *home = G_HomeField(cl);
  if (home) {
    G_Ai_Profile_Event(cl->ps.client, "LANDED", "points=2 captured=0");
    G_ScorePoints(cl, 2);
    gi.BroadcastPrint(PRINT_HIGH, "%s came home to %s\n", cl->persistent.netName, home->name);
    return FLIGHT_HOME;
  }

  const int32_t ground = G_GroundTeam(cl->entity->s.origin);
  if (ground < 0) {
    return FLIGHT_FINISHED;
  }

  G_Ai_Profile_Event(cl->ps.client, "LANDED", "points=%d captured=%d", ground == team->id + 1, ground != team->id + 1);

  if (ground == team->id + 1) {
    G_ScorePoints(cl, 1);
    gi.BroadcastPrint(PRINT_HIGH, "%s landed behind their own lines\n", cl->persistent.netName);
    return FLIGHT_BEHIND_LINES;
  }

  cl->persistent.captured++;
  gi.BroadcastPrint(PRINT_HIGH, "%s was taken prisoner\n", cl->persistent.netName);
  return FLIGHT_CAPTURED;
}

/**
 * @see g_aces.h
 */
void G_Debrief(GameClient *cl, GameFlightEnd end) {

  if (cl->ai) {
    return;
  }

  const GameAircraftState *s = &gameAircraft[cl->ps.client];

  char name[MAX_QPATH * 2] = "";
  if (end == FLIGHT_HOME) {
    const GameAerodrome *home = G_HomeField(cl);
    if (home) {
      Str_Copy(name, home->name, sizeof(name));
    }
  } else if (end == FLIGHT_KILLED) {
    const GameEntity *killer = G_ClientKiller_Aces(cl, NULL, 0);
    const GameGroundGun *gun = G_GroundGun(s->blow);
    if (killer) {
      Str_Copy(name, killer->client->persistent.netName, sizeof(name));
    } else if (gun) {
      G_GroundGun_Title(gun, cl, name, sizeof(name));
    }
  }

  G_MissionFlightEnded(cl, end);

  gi.WriteByte(SV_CMD_DEBRIEF);
  gi.WriteByte(end);
  gi.WriteString(name);
  gi.WriteLong((int32_t) (cl->persistent.flightTime - s->sortie.flightTime));
  gi.WriteShort(cl->persistent.score - s->sortie.score);
  gi.WriteShort((int32_t) cl->persistent.objectives - s->sortie.objectives);
  gi.WriteShort(cl->persistent.frags - s->sortie.kills);
  gi.WriteShort((int32_t) cl->persistent.assists - s->sortie.assists);
  gi.WriteByte(gameLevel.singleLife);
  gi.Unicast(cl, true);

  // the menu may pause the game at once, so the scores must not be those of half a second ago
  gameLevel.scoresTime = cl->scoresTime = 0;
}

/**
 * @brief Takes the pilot out of their aircraft, which goes with them, until they choose their next. They
 * wait for it as a dead pilot does, of their team and on its scoreboard, but they have not died: they
 * keep their health, no death is counted, and no wreck is left.
 */
static void G_LeaveAircraft(GameClient *cl) {

  GameEntity *ent = cl->entity;

  ent->dead = true;
  ent->takeDamage = false;
  ent->Die = NULL;
  ent->Pain = NULL;
  ent->velocity = Vec3_Zero();

  G_HidePilot(ent);

  cl->ps.pmState.type = PM_DEAD;
  cl->respawnTime = gameLevel.time;
  cl->forceRespawnTime = 0;
  cl->latchedButtons = 0;
  cl->showScores = true;

  gi.LinkEntity(ent);
}

/**
 * @brief Answers `finishFlight`: a pilot on the ground, at rest or nearly so, ends their flight, scoring where they
 * are (G_ScoreLanding), is told what it did (G_Debrief), and returns to the respawn menu to choose their next aircraft
 * (G_LeaveAircraft). One in the air, or on the ground too fast to climb out, dies of it, as by `kill`, and forfeits the
 * points that the flight scored, of which the menu warns them. A bot that has landed runs it too.
 */
void G_FinishFlight(GameClient *cl) {

  if (gameLevel.intermission.time || !cl->entity) {
    return;
  }

  if (cl->entity->dead) {
    gi.ClientPrint(cl, PRINT_HIGH, "You are not flying\n");
    return;
  }

  if (!Pm_MayClimbOut(&cl->ps.pmState)) {

    // first, as their death tells them what the flight scored
    G_ScorePoints(cl, Mini(0, gameAircraft[cl->ps.client].sortie.score - cl->persistent.score));

    G_Kill_f(cl);
    return;
  }

  const GameFlightEnd end = G_ScoreLanding(cl);
  if (end == FLIGHT_FINISHED) {
    gi.BroadcastPrint(PRINT_HIGH, "%s finished their flight\n", cl->persistent.netName);
  }

  G_Debrief(cl, end);

  G_LeaveAircraft(cl);
}

/**
 * @see g_aces.h
 */
bool G_HandleClientCommand_Aces(GameClient *cl, const char *cmd) {

  if (!Str_CaseCompare(cmd, "finishFlight")) {
    G_FinishFlight(cl);
    return true;
  }

  // the pilot's switches, as they work them, each set to 1 or 0: the magnetos, in no-clip too, where
  // they stay as the pilot leaves them, and the auto-level, if the server allows it
  if (!Str_CaseCompare(cmd, "setMagnetos") || !Str_CaseCompare(cmd, "setAutoLevel")) {
    if (gi.Argc() > 1 && (G_IsFlying(cl) || G_IsNoClipping(cl))) {
      const GameAircraftState *s = &gameAircraft[cl->ps.client];
      const bool on = strtol(gi.Argv(1), NULL, 10) != 0;

      if (!Str_CaseCompare(cmd, "setMagnetos")) {
        G_SetSwitches(cl, on, s->autoLevel);
      } else {
        G_SetSwitches(cl, s->magnetos, on && G_Allows(REALISM_AUTO_LEVEL));
      }
    }
    return true;
  }

  // an aircraft's guns are its own: there is no weapon or item to use, nor to drop, whatever a
  // pilot's binds from Quetoo ask
  if (!Str_CaseCompare(cmd, "use") || !Str_CaseCompare(cmd, "drop")) {
    return true;
  }

  // nor any item to give: an aircraft's guns, rounds, bombs and flares are its own, and Quetoo's
  // `give` would fill a pilot's inventory to Quetoo's maxima, not their aircraft's
  if (!Str_CaseCompare(cmd, "give")) {
    gi.ClientPrint(cl, PRINT_HIGH, "There is nothing to give in Aces\n");
    return true;
  }

  // a human hands the plane of a flight that they fly back to it, and a bot flies on
  if (!Str_CaseCompare(cmd, "release")) {
    if (!G_Flight_Release(cl)) {
      gi.ClientPrint(cl, PRINT_HIGH, "You are not flying a flight's plane\n");
    }
    return true;
  }

  // a human takes an open seat of a flight holding on its field, or a bot's plane in the air, for their team
  if (!Str_CaseCompare(cmd, "claim")) {
    // with a client number, the plane of that bot, which the chart's click names
    const int32_t client = gi.Argc() > 1 ? (int32_t) strtol(gi.Argv(1), NULL, 10) : -1;

    if (!G_Flight_Claim(cl, client)) {
      gi.ClientPrint(cl, PRINT_HIGH, "No seat to claim: die or join first, and find a flight holding on your field\n");
    }
    return true;
  }

  // what is left is Quetoo's, but respawn, which the respawn menu's Fly sends
  if (Str_CaseCompare(cmd, "respawn")) {
    return gamePrevious.HandleClientCommand(cl, cmd);
  }

  if (gameLevel.intermission.time || !cl->entity) {
    return true;
  }

  // the team their `team` setting names, which they join, or change to while they are dead; but a mission's
  // player flies for its team
  const GameTeam *team = G_MissionTeam() ?: G_RequestedTeam(cl);
  if (gameLevel.teams && !team) {
    gi.ClientPrint(cl, PRINT_HIGH, "Choose a team first\n");
    return true;
  }

  if (cl->persistent.spectator) {
    if (gameLevel.teams) {
      G_AddClientToTeam(cl, team->name);
    }
    cl->persistent.spectator = false;
    G_ClientRespawn(cl, true);
    return true;
  }

  if (cl->entity->dead) {
    if (gameLevel.teams && cl->persistent.team != team) {
      G_AddClientToTeam(cl, team->name);
    }
    gameAircraft[cl->ps.client].respawn = true;
  }

  return true;
}

/**
 * @see g_aces.h
 */
bool G_ChartBounds(Box3 *bounds) {

  float b[4];
  const char *chart = gi.EntityValue(gi.Worldspawn(), "chart_bounds")->string;

  if (!chart || sscanf(chart, "%f %f %f %f", &b[0], &b[1], &b[2], &b[3]) != 4 || b[2] <= b[0] || b[3] <= b[1]) {
    return false;
  }

  *bounds = MakeBox3(MakeVec3(b[0], b[1], 0.f), MakeVec3(b[2], b[3], 0.f));
  return true;
}

/**
 * @brief The interval, in milliseconds, at which a pilot who has left the chart is told so: a little less than the
 * three seconds that a client shows a center print for, so that it stays up until they return.
 */
#define G_OFF_CHART_INTERVAL 2500

/**
 * @brief Tells a player who has flown past the edge of the level's chart to turn back, until they do: the land goes
 * on beyond it, and nothing there shows where the level ends. A bot keeps within it by itself.
 */
static void G_WarnOffChart(GameClient *cl) {

  GameAircraftState *state = &gameAircraft[cl->ps.client];

  if (cl->ai || !G_IsFlying(cl) || gameLevel.time < state->offChartTime) {
    return;
  }

  state->offChartTime = gameLevel.time + G_OFF_CHART_INTERVAL;

  Box3 chart;
  if (!G_ChartBounds(&chart)) {
    return;
  }

  const Vec3 origin = cl->entity->s.origin;
  if (origin.x < chart.mins.x || origin.x > chart.maxs.x || origin.y < chart.mins.y || origin.y > chart.maxs.y) {
    G_ClientCenterPrint(cl, "You have left the map\nTurn back");
  }
}

/**
 * @see g_aces.h
 */
void G_ClientWillThink_Aces(GameClient *cl, const PMoveCmd *cmd) {

  gamePrevious.ClientWillThink(cl, cmd);

  // a player of a single life does not fly again
  if (gameLevel.singleLife && !cl->ai && cl->entity->dead) {
    cl->respawnTime = UINT32_MAX;
    return;
  }

  if (gameAircraft[cl->ps.client].respawn && cl->entity->dead) {
    cl->latchedButtons |= BUTTON_ATTACK;
  }

  G_WarnOffChart(cl);
}
