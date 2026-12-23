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
bool G_IsNoClipping(const GameClient *cl) {
  const GameEntity *ent = cl->entity;
  return cl->inUse && ent && ent->inUse && !ent->dead && !cl->persistent.spectator && ent->moveType == MOVE_TYPE_NO_CLIP;
}

/**
 * @see g_aces.h
 */
void G_WriteScore_Aces(const GameClient *cl, GameScore *s) {

  gamePrevious.WriteScore(cl, s);

  s->assists = (uint16_t) Mini(cl->persistent.assists, UINT16_MAX);
  s->flightTime = (uint16_t) Mini(cl->persistent.flightTime / 60000, UINT16_MAX);
  s->objectives = (uint16_t) Mini(cl->persistent.objectives, UINT16_MAX);
}

/**
 * @see g_aces.h
 */
void G_WriteTeamScore_Aces(const GameTeam *team, GameScore *s) {

  gamePrevious.WriteTeamScore(team, s);

  s->objectives = (uint16_t) Maxi(team->objectives, 0);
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
}

/**
 * @see g_aces.h
 */
void G_WriteStats_Aces(GameClient *cl) {

  gamePrevious.WriteStats(cl);

  G_WriteAircraftStats(cl);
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
    if (seat != -1 && s->gunners[m].health <= 0.f) {
      killed |= Pm_GunnerBit(a, seat);
    }
  }

  // the legs sit, which the client game knows without being told, so they carry the gunners killed; set
  // directly, as G_SetAnimation gives a death to the torso too
  cl->entity->s.AIRCRAFT_GUNNERS = Pm_KilledGunners(killed);
}

/**
 * @see g_aces.h
 */
GameEntity *G_ClientKiller_Aces(GameClient *cl, GameEntity *attacker, uint32_t mod) {

  const GameAircraftState *s = &gameAircraft[cl->ps.client];

  GameEntity *killer = NULL;
  float most = 0.f;

  // not G_IsFlying: the pilot who did the most damage is credited even if they were shot down since, or
  // died with the aircraft; only one with no entity in the world is passed over
  G_ForEachClient(other, {
    if (other != cl && other->entity && other->entity->inUse && s->damage[other->ps.client] > most) {
      most = s->damage[other->ps.client];
      killer = other->entity;
    }
  });

  return killer ?: attacker;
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
GameClient *G_ScoreDestruction(const float *damage, const GameTeam *team, int32_t points, GameClient *blow, bool *own) {

  *own = false;

  // the damage that counts is the enemy's: a pilot of its own team is credited with none of it
  float enemy[MAX_CLIENTS] = { 0.f };
  G_ForEachClient(cl, {
    if (!team || cl->persistent.team != team) {
      enemy[cl->ps.client] = damage[cl->ps.client];
    }
  });

  const int32_t credit = Pm_BalloonCredit(enemy, MAX_CLIENTS);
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

  G_ForEachClient(other, {
    if (other != cl && enemy[other->ps.client] > 0.f) {
      G_ScorePoints(other, G_ASSIST_POINTS);
      other->persistent.assists++;
    }
  });

  return cl;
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

  const GameAircraftState *s = &gameAircraft[cl->ps.client];

  // not G_IsFlying, for the same reason: an assist is earned by the damage done, not by living to see it
  G_ForEachClient(other, {
    if (other != cl && other != killer->client && other->entity && other->entity->inUse && s->damage[other->ps.client] > 0.f) {
      G_ScorePoints(other, G_ASSIST_POINTS);
      other->persistent.assists++;
    }
  });
}

/**
 * @see g_aces.h
 */
void G_FormatObituary_Aces(const GameClient *cl, const GameEntity *attacker, uint32_t mod, char *obituary, size_t size) {

  // the gun on the ground whose fire dealt the blow, whoever is credited with the death
  const GameGroundGun *a = G_GroundGun(gameAircraft[cl->ps.client].blow);
  if (!a) {
    gamePrevious.FormatObituary(cl, attacker, mod, obituary, size);
    return;
  }

  char gun[MAX_QPATH * 2];
  G_GroundGun_Title(a, cl, gun, sizeof(gun));

  const char *name = cl->persistent.netName;
  const bool ground = cl->ps.pmState.flags & PMF_ON_GROUND;

  // an enemy pilot who shot them up first is credited, and the gun finished them
  if (attacker && attacker->client && attacker->client != cl) {
    const char *shooter = attacker->client->persistent.netName;

    switch (a->piece->role) {
      case ARTILLERY_FLAK:
        Str_Format(obituary, size, "%s, shot up by %s, was finished by Archie, %s :explosive:", name, shooter, gun);
        break;
      case ARTILLERY_MACHINE_GUN:
        Str_Format(obituary, size, "%s, shot up by %s, was finished by %s :machinegun:", name, shooter, gun);
        break;
      default:
        Str_Format(obituary, size, "%s, shot up by %s, was finished by %s :explosive:", name, shooter, gun);
        break;
    }
    return;
  }

  switch (a->piece->role) {
    case ARTILLERY_FLAK:
      Str_Format(obituary, size, "%s was brought down by Archie, %s :explosive:", name, gun);
      break;
    case ARTILLERY_MACHINE_GUN:
      Str_Format(obituary, size, ground ? "%s was cut down on the ground by %s :machinegun:" : "%s was cut down by %s :machinegun:", name, gun);
      break;
    default:
      Str_Format(obituary, size, ground ? "%s was shelled on the ground by %s :explosive:" : "%s flew into a barrage from %s :explosive:", name, gun);
      break;
  }
}

/**
 * @see g_aces.h
 */
void G_ClientWillDisconnect_Aces(GameClient *cl) {

  gamePrevious.ClientWillDisconnect(cl);

  G_Flight_ClientWillDisconnect(cl);

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    gameAircraft[i].damage[cl->ps.client] = 0.f;
  }

  for (int32_t i = 0; i < G_MAX_BALLOONS; i++) {
    gameBalloons[i].damage[cl->ps.client] = 0.f;
  }

  for (int32_t i = 0; i < G_MAX_GROUND_GUNS; i++) {
    gameGroundGuns[i].damage[cl->ps.client] = 0.f;
  }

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
void G_ClientRequestTeam_Aces(GameClient *cl) {
}

/**
 * @brief The speed, in metres per second, under which an aircraft on the ground is at rest.
 */
#define G_FINISH_FLIGHT_SPEED 2.f

/**
 * @brief Answers `finishFlight`: a pilot whose aircraft sits on the ground, at rest or nearly so,
 * ends their flight and returns to the respawn menu, as a pilot does after a death, but with no
 * death, no frags and no score lost, and no wreck left. They leave their team as any spectator
 * does, and choose one again to fly. A bot that has landed runs it too.
 */
void G_FinishFlight(GameClient *cl) {

  if (gameLevel.intermission.time || !cl->entity) {
    return;
  }

  if (cl->persistent.spectator || cl->entity->dead) {
    gi.ClientPrint(cl, PRINT_HIGH, "You are not flying\n");
    return;
  }

  if (!(cl->ps.pmState.flags & PMF_ON_GROUND) || Vec3_Length(cl->ps.pmState.velocity) >= G_FINISH_FLIGHT_SPEED) {
    gi.ClientPrint(cl, PRINT_HIGH, "Land and stop first\n");
    return;
  }

  // not voluntary, in the sense G_ClientRespawn means it: that clears the pilot's scores
  G_ClientSpectate(cl, false);

  gi.BroadcastPrint(PRINT_HIGH, "%s finished their flight\n", cl->persistent.netName);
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

  // the team their `team` setting names, which they join, or change to while they are dead
  const GameTeam *team = G_RequestedTeam(cl);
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
void G_ClientWillThink_Aces(GameClient *cl, const PMoveCmd *cmd) {

  gamePrevious.ClientWillThink(cl, cmd);

  if (gameAircraft[cl->ps.client].respawn && cl->entity->dead) {
    cl->latchedButtons |= BUTTON_ATTACK;
  }
}
