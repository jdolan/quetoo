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

#include "tests_g_aces.h"

/**
 * @file
 * @brief Tests of what a match is won by: objectives, combat air patrols, points and time.
 */

/**
 * @brief An objective scores the pilot and their team; the team that reaches the objective limit wins,
 * and the team's state carries its objectives and the limit after its points.
 */
START_TEST(objective_score_and_limit)
  {
    gi.BroadcastPrint = Test_BroadcastPrint;

    gameLevel.teams = true;
    gameLevel.numTeams = 2;
    Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));

    GameClient *pilot = Test_Client(0, NULL, NULL);
    pilot->persistent.team = &gameTeamList[TEAM_RED];

    G_ScoreObjective(pilot, 3);
    ck_assert_int_eq(pilot->persistent.objectives, 3);
    ck_assert_int_eq(gameTeamList[TEAM_RED].objectives, 3);
    ck_assert_int_eq(gameTeamList[TEAM_BLUE].objectives, 0);

    // the team's alone, as a combat air patrol scores it
    G_ScoreTeamObjective(&gameTeamList[TEAM_RED], 5);
    ck_assert_int_eq(pilot->persistent.objectives, 3);
    ck_assert_int_eq(gameTeamList[TEAM_RED].objectives, 8);

    // no limit, no winner
    ck_assert(!G_CheckWinner_Aces());

    gameLevel.objectiveLimit = 10;
    ck_assert(!G_CheckWinner_Aces());

    char state[64];
    gameTeamList[TEAM_RED].frags = 34;
    G_FormatTeamState_Aces(&gameTeamList[TEAM_RED], state, sizeof(state));
    ck_assert_str_eq(state, "8:34 points, 10 to win");

    // at the limit the match is won, and flown on
    G_ScoreObjective(pilot, 2);
    ck_assert(!G_CheckWinner_Aces());
    ck_assert(gameLevel.decided);
    ck_assert_str_eq(testBroadcast, "Objective limit hit: the Entente win. One minute left\n");

    // the points still decide a match at their own limit
    gameLevel.decided = false;
    gameLevel.objectiveLimit = 0;
    gameLevel.scoreLimit = 30;
    ck_assert(!G_CheckWinner_Aces());
    ck_assert(gameLevel.decided);
    ck_assert_str_eq(testBroadcast, "Score limit hit: the Entente win. One minute left\n");
  }
END_TEST

/**
 * @brief A match that is won is flown on for a minute, by the clock, whatever time it had left: each team is told
 * who won, and what is left to it; what is scored then is the pilot's, and does not change the result.
 */
START_TEST(last_minute_of_a_match) {

  gi.BroadcastPrint = Test_BroadcastPrint;

  gameLevel.teams = true;
  gameLevel.numTeams = 2;
  gameLevel.objectiveLimit = 10;
  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));

  GameClient *loser = Test_Client(0, NULL, NULL);
  loser->persistent.team = &gameTeamList[TEAM_BLUE];

  static const int32_t limits[] = { 0, 1800000, 510000 };

  for (size_t i = 0; i < lengthof(limits); i++) {
    gameLevel.time = 500000;
    gameLevel.timeLimit = limits[i];
    gameLevel.decided = false;

    gameTeamList[TEAM_RED].objectives = 10;
    gameTeamList[TEAM_BLUE].objectives = 9;
    gameTeamList[TEAM_BLUE].frags = 20;
    loser->persistent.objectives = 0;

    ck_assert(!G_CheckWinner_Aces());
    ck_assert_int_eq(gameLevel.timeLimit, 560000);
    ck_assert_str_eq(testCenterPrinted[TEAM_RED], "The Entente win!\nOne minute left: stay alive");
    ck_assert_str_eq(testCenterPrinted[TEAM_BLUE], "The Entente win!\nOne minute left: get even");

    // the losers pass the limit too, and too late
    gameLevel.time += 30000;
    G_ScoreObjective(loser, 5);
    G_ScorePoints(loser, 5);
    ck_assert(!G_CheckWinner_Aces());
    ck_assert_int_eq(loser->persistent.objectives, 5);
    ck_assert_int_eq(gameTeamList[TEAM_BLUE].objectives, 9);
    ck_assert_int_eq(gameTeamList[TEAM_BLUE].frags, 20);

    // it ends a frame before the clock would, which announces a time limit
    gameLevel.time = 560000 - 2 * QUETOO_TICK_MILLIS;
    ck_assert(!G_CheckWinner_Aces());
    gameLevel.time += QUETOO_TICK_MILLIS;
    ck_assert(G_CheckWinner_Aces());
  }
} END_TEST

/**
 * @brief At the time limit, the team ahead on objectives wins, where the level plays for them, the
 * points breaking a tie; and without objectives, the team ahead on points.
 */
START_TEST(time_limit_winner)
  {
    gi.BroadcastPrint = Test_BroadcastPrint;

    gameLevel.teams = true;
    gameLevel.numTeams = 2;
    Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
    Str_Copy(gameTeamList[TEAM_BLUE].name, "Central Powers", sizeof(gameTeamList[TEAM_BLUE].name));

    gameTeamList[TEAM_RED].frags = 40;
    gameTeamList[TEAM_BLUE].frags = 25;

    G_AnnounceTimeLimit();
    ck_assert_str_eq(testBroadcast, "The Entente win on points, 40 to 25\n");

    gameTeamList[TEAM_BLUE].objectives = 10;
    gameTeamList[TEAM_RED].objectives = 5;

    G_AnnounceTimeLimit();
    ck_assert_str_eq(testBroadcast, "The Central Powers win on objectives, 10 to 5\n");

    gameTeamList[TEAM_RED].objectives = 10;
    G_AnnounceTimeLimit();
    ck_assert_str_eq(testBroadcast, "The Entente win on points, 40 to 25\n");

    gameTeamList[TEAM_BLUE].frags = 40;
    G_AnnounceTimeLimit();
    ck_assert_str_eq(testBroadcast, "The match is drawn\n");
  }
END_TEST

/**
 * @brief The level's only combat air patrol, Proyart, 1 km about its origin and 1 km tall, 1.5 km up,
 * scoring 5 a minute, of two teams in play.
 */
static GameCap *Test_Cap(void) {

  gi.SetConfigString = Test_SetConfigString;
  gi.BroadcastPrint = Test_BroadcastPrint;

  gameLevel.teams = true;
  gameLevel.numTeams = 2;
  Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
  Str_Copy(gameTeamList[TEAM_BLUE].name, "Central Powers", sizeof(gameTeamList[TEAM_BLUE].name));

  static GameEntity capEntity;
  memset(&capEntity, 0, sizeof(capEntity));
  capEntity.inUse = true;

  gameNumCaps = 1;

  GameCap *cap = &gameCaps[0];
  cap->ent = &capEntity;
  Str_Copy(cap->name, "Proyart", sizeof(cap->name));
  cap->origin = MakeVec3(0.f, 0.f, 1500.f);
  cap->radius = 1000.f;
  cap->height = 1000.f;
  cap->points = 5;

  return cap;
}

/**
 * @brief Runs the combat air patrol's ticks for the milliseconds.
 */
static void Test_RunCap(GameCap *cap, uint32_t millis) {

  for (uint32_t t = 0; t < millis; t += QUETOO_TICK_MILLIS) {
    gameLevel.time += QUETOO_TICK_MILLIS;
    G_Cap_Think(cap->ent);
  }
}

START_TEST(cap_spawns_as_a_cylinder)
  {
    gi.EntityValue = Entity_Value;
    gi.SetConfigString = Test_SetConfigString;
    gi.Warn = Test_Warn;

    testConfigStrings = 0;

    List *defs = Entity_LoadAll("{\n\"classname\" \"func_cap\"\n\"origin\" \"100 200 1500\"\n}\n"
                                "{\n\"classname\" \"func_cap\"\n\"name\" \"Proyart\"\n\"origin\" \"0 0 2000\"\n"
                                "\"radius\" \"1500\"\n\"height\" \"600\"\n\"points\" \"2\"\n}\n");

    static GameEntity ents[2];
    memset(ents, 0, sizeof(ents));

    int32_t i = 0;
    for (const ListNode *node = defs->head; node; node = node->next, i++) {
      ents[i].def = node->element;
      ents[i].inUse = true;
      ents[i].classname = Entity_Value(node->element, "classname")->string;
      ents[i].s.origin = Entity_Value(node->element, "origin")->vec3;
      G_func_cap(&ents[i]);
    }

    ck_assert_int_eq(gameNumCaps, 2);
    ck_assert_int_eq(testConfigStrings, 2);

    const GameCap *a = &gameCaps[0], *b = &gameCaps[1];
    ck_assert_ptr_eq(G_Cap(&ents[0]), a);
    ck_assert(ents[0].Think == G_Cap_Think);

    ck_assert_float_eq(a->radius, 1000.f);
    ck_assert_float_eq(a->height, 1000.f);
    ck_assert_str_eq(a->name, "");

    ck_assert_str_eq(b->name, "Proyart");
    ck_assert_float_eq(b->radius, 1500.f);
    ck_assert_float_eq(b->height, 600.f);

    // the floor is half the height below the origin, and the ceiling half above
    ck_assert(G_Cap_Contains(a, MakeVec3(100.f, 200.f, 1001.f)));
    ck_assert(!G_Cap_Contains(a, MakeVec3(100.f, 200.f, 999.f)));
    ck_assert(G_Cap_Contains(a, MakeVec3(100.f, 200.f, 1999.f)));
    ck_assert(!G_Cap_Contains(a, MakeVec3(100.f, 200.f, 2001.f)));
    ck_assert(G_Cap_Contains(a, MakeVec3(1090.f, 200.f, 1500.f)));
    ck_assert(!G_Cap_Contains(a, MakeVec3(800.f, 950.f, 1500.f)));

    ck_assert(!G_Cap_Contains(b, MakeVec3(0.f, 0.f, 1690.f)));
    ck_assert(G_Cap_Contains(b, MakeVec3(1400.f, 0.f, 2290.f)));

    for (const ListNode *node = defs->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(defs);
  }
END_TEST

/**
 * @brief The team with more aircraft in a combat air patrol holds it; a tie, or an empty one, is no
 * one's; and an aircraft on the ground, or outside its cylinder, or dead, does not count.
 */
START_TEST(cap_held_by_the_greater_number)
  {
    GameCap *cap = Test_Cap();

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];

    ck_assert_ptr_null(G_Cap_Holder(cap));

    GameClient *a = Test_Flier(0, entente, MakeVec3(100.f, 0.f, 1500.f), Vec3_Zero());
    ck_assert_ptr_eq(G_Cap_Holder(cap), entente);

    GameClient *b = Test_Flier(1, central, MakeVec3(-300.f, 200.f, 1200.f), Vec3_Zero());
    ck_assert_ptr_null(G_Cap_Holder(cap));

    GameClient *c = Test_Flier(2, central, MakeVec3(0.f, -900.f, 1900.f), Vec3_Zero());
    ck_assert_ptr_eq(G_Cap_Holder(cap), central);

    // above its ceiling, or beyond its radius, an aircraft is not in it
    c->entity->s.origin = MakeVec3(0.f, 0.f, 2100.f);
    ck_assert_ptr_null(G_Cap_Holder(cap));

    c->entity->s.origin = MakeVec3(1100.f, 0.f, 1500.f);
    ck_assert_ptr_null(G_Cap_Holder(cap));

    // nor on the ground within it, nor dead
    c->entity->s.origin = MakeVec3(0.f, 0.f, 1500.f);
    c->ps.pmState.flags |= PMF_ON_GROUND;
    ck_assert_ptr_null(G_Cap_Holder(cap));

    c->ps.pmState.flags &= ~PMF_ON_GROUND;
    ck_assert_ptr_eq(G_Cap_Holder(cap), central);

    b->entity->dead = true;
    ck_assert_ptr_null(G_Cap_Holder(cap));

    a->entity->dead = true;
    ck_assert_ptr_eq(G_Cap_Holder(cap), central);
  }
END_TEST

/**
 * @brief A team that holds a combat air patrol every moment of a minute scores its points, and so does
 * each of its pilots in it; the moment it changes hands, or is tied, the minute begins again. Everyone
 * is told when a team takes it, and when a minute scores. Its hold is published as it passes.
 */
START_TEST(cap_scores_a_minute_unbroken)
  {
    GameCap *cap = Test_Cap();

    // a minute counts toward the objective the patrol names, which scores its points
    G_ResetObjectives();
    Str_Copy(gameObjectives[0].name, "Patrol", sizeof(gameObjectives[0].name));
    gameObjectives[0].points = 5;
    gameObjectives[0].count = 100;
    gameNumObjectives = 1;
    Str_Copy(cap->objective, "Patrol", sizeof(cap->objective));

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];

    GameClient *a = Test_Flier(0, entente, MakeVec3(100.f, 0.f, 1500.f), Vec3_Zero());
    GameClient *b = Test_Flier(1, entente, MakeVec3(5000.f, 0.f, 1500.f), Vec3_Zero());

    gameLevel.time = 1000;

    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    ck_assert_ptr_eq(cap->holder, entente);
    ck_assert_str_eq(testBroadcast, "The Entente hold the Proyart CAP\n");

    // most of a minute, then a tie: the hold begins again
    Test_RunCap(cap, 50000);
    ck_assert_int_eq(entente->objectives, 0);

    GameClient *c = Test_Flier(2, central, MakeVec3(-200.f, 0.f, 1500.f), Vec3_Zero());
    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    ck_assert_ptr_null(cap->holder);

    // and a moment later the Entente have it back, which they are not told again
    *testBroadcast = '\0';
    c->entity->s.origin = MakeVec3(-5000.f, 0.f, 1500.f);
    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    ck_assert_ptr_eq(cap->holder, entente);
    ck_assert_str_eq(testBroadcast, "");

    Test_RunCap(cap, 59000);
    ck_assert_int_eq(entente->objectives, 0);

    testConfigStrings = 0;
    Test_RunCap(cap, 1000);
    ck_assert_int_eq(entente->objectives, 5);
    ck_assert_int_eq(a->persistent.objectives, 5);
    ck_assert_int_eq(b->persistent.objectives, 0);
    ck_assert_int_eq(central->objectives, 0);
    ck_assert_str_eq(testBroadcast, "The Entente held the Proyart CAP for a minute: 5 points, 5 objective points\n");
    ck_assert_int_ge(testConfigStrings, 1);

    // and the next minute scores again
    Test_RunCap(cap, 60000);
    ck_assert_int_eq(entente->objectives, 10);
    ck_assert_int_eq(a->persistent.objectives, 10);

    // the other team takes it: its hold is its own, from the moment it took it
    c->entity->s.origin = MakeVec3(-200.f, 0.f, 1500.f);
    Test_Flier(3, central, MakeVec3(200.f, 0.f, 1500.f), Vec3_Zero());
    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    ck_assert_ptr_eq(cap->holder, central);
    ck_assert_str_eq(testBroadcast, "The Central Powers hold the Proyart CAP\n");

    Test_RunCap(cap, 59000);
    ck_assert_int_eq(central->objectives, 0);
    Test_RunCap(cap, 1000);
    ck_assert_int_eq(central->objectives, 5);
    ck_assert_int_eq(c->persistent.objectives, 5);
    ck_assert_int_eq(entente->objectives, 10);
  }
END_TEST

/**
 * @brief The enemy's bombs on a field of a team's close it, once their damage reaches its health: none
 * spawns at it, and the pilot who did it the most damage scores its objective points. Its own team's bombs,
 * and those that burst beyond a blast of it, do it no damage. Once it is repaired, it is open again, whole.
 */
START_TEST(aerodrome_bombed_closes_and_reopens)
  {
    gi.SetConfigString = Test_SetConfigString;
    gi.BroadcastPrint = Test_BroadcastPrint;

    gameLevel.teams = true;
    gameLevel.numTeams = 2;

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];

    // Bertangles, the Entente's field, 400 m by 200 m, and a bomb's worth less than six of its health
    static GameEntity fields[3];
    memset(fields, 0, sizeof(fields));

    for (int32_t i = 0; i < gameNumAerodromes; i++) {
      fields[i].inUse = true;
      fields[i].s.number = 100 + i;
      gameAerodromes[i].entity = &fields[i];
    }

    GameAerodrome *bertangles = &gameAerodromes[0];
    bertangles->team = entente;
    bertangles->maxHealth = bertangles->health = 1100;
    bertangles->points = 5;

    // it counts toward the objective it names, which scores that objective's points
    G_ResetObjectives();
    Str_Copy(gameObjectives[0].name, "Mission", sizeof(gameObjectives[0].name));
    gameObjectives[0].points = 2;
    gameObjectives[0].count = 10;
    gameNumObjectives = 1;
    Str_Copy(bertangles->objective, "Mission", sizeof(bertangles->objective));
    bertangles->repair = 180000;
    fields[0].absBounds = MakeBox3(MakeVec3(-200.f, -100.f, 0.f), MakeVec3(200.f, 100.f, 50.f));

    // a hangar at its field, and one 5 km off, at no field of this level's
    gi.WriteByte = Test_WriteByte;
    gi.WritePosition = Test_WritePosition;
    gi.Multicast = Test_Multicast;
    gi.LinkEntity = Test_LinkEntity;

    static GameEntity hangars[2];
    memset(hangars, 0, sizeof(hangars));
    memset(gameHangars, 0, sizeof(gameHangars));
    gameNumHangars = 0;

    for (int32_t i = 0; i < 2; i++) {
      hangars[i].inUse = true;
      hangars[i].solid = SOLID_BOX;
      hangars[i].s.model1 = 1;
      hangars[i].s.origin = i ? MakeVec3(5000.f, 0.f, 0.f) : MakeVec3(150.f, 90.f, 0.f);
      hangars[i].bounds = MakeBox3(MakeVec3(-15.f, -11.f, 0.f), MakeVec3(15.f, 11.f, 8.1f));
      hangars[i].absBounds = Box3_Translate(hangars[i].bounds, hangars[i].s.origin);

      gameHangars[gameNumHangars++] = (GameHangar) {
        .ent = &hangars[i],
        .aerodrome = -1,
        .model = 1,
        .ruinModel = 2,
        .bounds = hangars[i].bounds,
      };
    }

    G_InitHangars();
    ck_assert_int_eq(gameHangars[0].aerodrome, 0);
    ck_assert_int_eq(gameHangars[1].aerodrome, -1);

    GameClient *udet = Test_Client(0, NULL, NULL);
    GameClient *goering = Test_Client(1, NULL, NULL);
    GameClient *ball = Test_Client(2, "spawn", "Bertangles");
    udet->persistent.team = goering->persistent.team = central;
    ball->persistent.team = entente;
    Str_Copy(udet->persistent.netName, "Udet", sizeof(udet->persistent.netName));

    static GameEntity bomb;
    memset(&bomb, 0, sizeof(bomb));

    // its own team's bomb does it no damage, nor one that bursts beyond a blast of its edge
    bomb.s.origin = MakeVec3(0.f, 0.f, 10.f);
    G_Aerodrome_Blast(&bomb, &testEntities[2], 200, 30.f);
    ck_assert_int_eq(bertangles->health, 1100);

    bomb.s.origin = MakeVec3(240.f, 0.f, 10.f);
    G_Aerodrome_Blast(&bomb, &testEntities[0], 200, 30.f);
    ck_assert_int_eq(bertangles->health, 1100);

    // one that bursts just beyond its edge, some of it; on it, the whole of it
    bomb.s.origin = MakeVec3(215.f, 0.f, 10.f);
    G_Aerodrome_Blast(&bomb, &testEntities[1], 200, 30.f);
    ck_assert_int_eq(bertangles->health, 1000);

    bomb.s.origin = MakeVec3(-50.f, 20.f, 10.f);
    for (int32_t i = 0; i < 4; i++) {
      G_Aerodrome_Blast(&bomb, &testEntities[0], 200, 30.f);
    }
    ck_assert_int_eq(bertangles->health, 200);
    ck_assert(!G_Aerodrome_IsClosed(bertangles));
    ck_assert_ptr_eq(G_SpawnAerodrome(ball), bertangles);

    testConfigStrings = 0;
    G_Aerodrome_Blast(&bomb, &testEntities[1], 200, 30.f);
    ck_assert(G_Aerodrome_IsClosed(bertangles));
    ck_assert_int_eq(testConfigStrings, 1);
    ck_assert_str_eq(testBroadcast, "Bertangles is bombed out by Udet, and closed for 3 minutes\n");

    // its field's hangar is to be blown up, within three seconds, and stands until then; the other is not its
    // field's and is no part of it
    const uint32_t closed = gameLevel.time;
    ck_assert_uint_gt(gameHangars[0].blowAt, closed);
    ck_assert_uint_le(gameHangars[0].blowAt, closed + 3100);
    ck_assert_int_eq(hangars[0].s.model1, 1);
    ck_assert_ptr_nonnull(hangars[0].Think);
    ck_assert_uint_eq(gameHangars[1].blowAt, 0);
    ck_assert_ptr_null(hangars[1].Think);

    // blown up, it is a ruin, burning and smoking, solid as rubble
    gameLevel.time = closed + 3200;
    hangars[0].Think(&hangars[0]);
    ck_assert_int_eq(hangars[0].s.model1, 2);
    ck_assert_int_eq(testBlast.count, 1);
    ck_assert_int_eq(testBlast.effect, AE_HANGAR_DESTROYED);
    ck_assert_ptr_eq(testBlast.entity, &hangars[0]);
    ck_assert((hangars[0].s.effects & (EF_ENGINE_FIRE | EF_ENGINE_SMOKE)) == (EF_ENGINE_FIRE | EF_ENGINE_SMOKE));
    ck_assert_float_eq_tol(hangars[0].bounds.maxs.z, 3.5f, .001f);
    ck_assert_float_eq_tol(hangars[0].bounds.maxs.x, 15.f, .001f);
    ck_assert_int_eq(hangars[0].solid, SOLID_BOX);
    ck_assert_int_eq(hangars[1].s.model1, 1);

    // two minutes on, the flames are out, and it smokes on
    gameLevel.time = closed + 3200 + 120000;
    hangars[0].Think(&hangars[0]);
    ck_assert((hangars[0].s.effects & EF_ENGINE_FIRE) == 0);
    ck_assert((hangars[0].s.effects & EF_ENGINE_SMOKE) != 0);
    ck_assert_int_eq(hangars[0].s.model1, 2);
    gameLevel.time = closed;

    // Udet did the most damage, and is credited with it, and his team
    // its points are the destruction's, to the frag score, and its objective points the objective's
    ck_assert_int_eq(udet->persistent.score, 5);
    ck_assert_int_eq(udet->persistent.objectives, 2);
    ck_assert_int_eq(goering->persistent.objectives, 0);
    ck_assert_int_eq(central->objectives, 2);
    ck_assert_int_eq(entente->objectives, 0);

    // closed, no one spawns at it, and it takes no more damage
    ck_assert_ptr_ne(G_SpawnAerodrome(ball), bertangles);
    G_Aerodrome_Blast(&bomb, &testEntities[0], 200, 30.f);
    ck_assert_int_eq(udet->persistent.objectives, 2);

    // repaired, it is open again, whole, and its damage forgotten
    gameLevel.time += 179000;
    G_RunAerodromes();
    ck_assert(G_Aerodrome_IsClosed(bertangles));

    gameLevel.time += 1000;
    G_RunAerodromes();
    ck_assert(!G_Aerodrome_IsClosed(bertangles));
    ck_assert_int_eq(bertangles->health, 1100);
    ck_assert_float_eq(bertangles->damage[0], 0.f);
    ck_assert_str_eq(testBroadcast, "Bertangles is repaired, and open again\n");
    ck_assert_ptr_eq(G_SpawnAerodrome(ball), bertangles);

    // and its hangar stands as it was
    ck_assert_int_eq(hangars[0].s.model1, 1);
    ck_assert_int_eq(hangars[0].s.effects & (EF_ENGINE_FIRE | EF_ENGINE_SMOKE), 0);
    ck_assert_float_eq_tol(hangars[0].bounds.maxs.z, 8.1f, .001f);
    ck_assert_uint_eq(gameHangars[0].blowAt, 0);
    ck_assert_uint_eq(gameHangars[0].blownAt, 0);
  }
END_TEST

/**
 * @brief A `func_objective` spawns as its name, its points and its count; a member names it by its
 * `objective` key, and the level counts each objective's members when it is configured, by default.
 */
START_TEST(objective_spawns_and_counts_its_members)
  {
    gi.EntityValue = Entity_Value;
    gi.SetConfigString = Test_SetConfigString;
    gi.Warn = Test_Warn;

    testConfigStrings = 0;
    memset(gameCaps, 0, sizeof(gameCaps));
    gameNumCaps = 0;
    G_ResetObjectives();

    List *defs = Entity_LoadAll("{\n\"classname\" \"func_objective\"\n\"name\" \"Mission\"\n\"points\" \"2\"\n}\n"
                                "{\n\"classname\" \"func_cap\"\n\"name\" \"Proyart\"\n\"origin\" \"0 0 2000\"\n"
                                "\"objective\" \"Mission\"\n}\n"
                                "{\n\"classname\" \"func_cap\"\n\"origin\" \"500 0 2000\"\n\"objective\" \"Nowhere\"\n}\n");

    static GameEntity ents[3];
    memset(ents, 0, sizeof(ents));

    int32_t i = 0;
    for (const ListNode *node = defs->head; node; node = node->next, i++) {
      ents[i].def = node->element;
      ents[i].inUse = true;
      ents[i].classname = Entity_Value(node->element, "classname")->string;
      ents[i].s.origin = Entity_Value(node->element, "origin")->vec3;

      if (!Str_Compare(ents[i].classname, "func_objective")) {
        G_func_objective(&ents[i]);
      } else {
        G_func_cap(&ents[i]);
      }
    }

    ck_assert_int_eq(gameNumObjectives, 1);
    ck_assert_str_eq(gameObjectives[0].name, "Mission");
    ck_assert_int_eq(gameObjectives[0].points, 2);
    ck_assert_int_eq(gameObjectives[0].count, 0);

    ck_assert_str_eq(gameCaps[0].objective, "Mission");
    ck_assert_str_eq(gameCaps[1].objective, "Nowhere");

    // one member names Mission, so it is completed by one event, and the other names nothing the level has
    G_InitObjectives();
    ck_assert_int_eq(gameObjectives[0].count, 1);

    for (const ListNode *node = defs->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    release(defs);

    G_ResetObjectives();
    ck_assert_int_eq(gameNumObjectives, 0);
  }
END_TEST

/**
 * @brief A team completes an objective with the count of its members' events, announced once; each event
 * scores the objective's points to the pilot who made it, if any, and to the team; and an event of an
 * objective that no one has is nothing.
 */
START_TEST(objective_completed_by_a_team)
  {
    gi.BroadcastPrint = Test_BroadcastPrint;

    gameLevel.teams = true;
    gameLevel.numTeams = 2;
    Str_Copy(gameTeamList[TEAM_RED].name, "Entente", sizeof(gameTeamList[TEAM_RED].name));
    gameTeamList[TEAM_RED].objectives = 0;
    gameTeamList[TEAM_BLUE].objectives = 0;

    G_ResetObjectives();
    Str_Copy(gameObjectives[0].name, "Mission", sizeof(gameObjectives[0].name));
    gameObjectives[0].points = 2;
    gameObjectives[0].count = 2;
    gameNumObjectives = 1;

    GameClient *pilot = Test_Client(0, NULL, NULL);
    pilot->persistent.team = &gameTeamList[TEAM_RED];

    // a pilot's event scores the pilot, and the team
    G_Objective_Event("Mission", pilot->persistent.team, pilot);
    ck_assert_int_eq(gameObjectives[0].progress[TEAM_RED], 1);
    ck_assert_int_eq(pilot->persistent.objectives, 2);
    ck_assert_int_eq(gameTeamList[TEAM_RED].objectives, 2);
    ck_assert_ptr_eq(gameObjectives[0].winner, NULL);

    // a team's event alone scores the team, and completes it, once
    testBroadcast[0] = '\0';
    G_Objective_Event("Mission", &gameTeamList[TEAM_RED], NULL);
    ck_assert_int_eq(gameTeamList[TEAM_RED].objectives, 4);
    ck_assert_ptr_eq(gameObjectives[0].winner, &gameTeamList[TEAM_RED]);
    ck_assert_str_eq(testBroadcast, "The Entente complete the Mission objective\n");

    testBroadcast[0] = '\0';
    G_Objective_Event("Mission", &gameTeamList[TEAM_BLUE], NULL);
    ck_assert_int_eq(gameObjectives[0].progress[TEAM_BLUE], 1);
    ck_assert_ptr_eq(gameObjectives[0].winner, &gameTeamList[TEAM_RED]);
    ck_assert_str_eq(testBroadcast, "");

    // one that no objective has is nothing
    G_Objective_Event("Nowhere", &gameTeamList[TEAM_RED], NULL);
    G_Objective_Event("", &gameTeamList[TEAM_RED], NULL);
    ck_assert_int_eq(gameObjectives[0].progress[TEAM_RED], 2);

    G_ResetObjectives();
  }
END_TEST

/**
 * @brief A combat air patrol that names no objective still scores its points: each pilot of the holding team
 * in it scores them, as a kill does, and the team with them, and no objective points at all.
 */
START_TEST(cap_scores_points_without_an_objective)
  {
    GameCap *cap = Test_Cap();

    G_ResetObjectives();
    cap->objective[0] = '\0';

    GameTeam *entente = &gameTeamList[TEAM_RED];
    GameClient *a = Test_Flier(0, entente, MakeVec3(100.f, 0.f, 1500.f), Vec3_Zero());
    GameClient *b = Test_Flier(1, entente, MakeVec3(5000.f, 0.f, 1500.f), Vec3_Zero());

    gameLevel.time = 1000;
    Test_RunCap(cap, QUETOO_TICK_MILLIS);
    *testBroadcast = '\0';

    Test_RunCap(cap, 60000);
    ck_assert_int_eq(a->persistent.score, 5);
    // b is outside the patrol, and scores nothing
    ck_assert_int_eq(b->persistent.score, 0);
    ck_assert_int_eq(entente->frags, 5);
    ck_assert_int_eq(a->persistent.objectives, 0);
    ck_assert_int_eq(entente->objectives, 0);
    ck_assert_str_eq(testBroadcast, "The Entente held the Proyart CAP for a minute: 5 points\n");
  }
END_TEST

/**
 * @brief Where the level plays for no objectives, a team's card shows its points, and no text beneath.
 */
START_TEST(team_card_shows_points_without_objectives)
  {
    gameLevel.teams = true;
    gameLevel.numTeams = 2;
    gameLevel.objectiveLimit = 0;
    gameNumCaps = 0;
    gameNumObjectives = 0;

    gameTeamList[TEAM_RED].frags = 34;
    gameTeamList[TEAM_RED].objectives = 0;
    gameTeamList[TEAM_BLUE].objectives = 0;

    G_ForEachClient(cl, {
      cl->persistent.objectives = 0;
    });

    char state[64];
    G_FormatTeamState_Aces(&gameTeamList[TEAM_RED], state, sizeof(state));
    ck_assert_str_eq(state, "34:");
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameObjectiveTests(TCase *tcase) {

  tcase_add_test(tcase, objective_score_and_limit);
  tcase_add_test(tcase, last_minute_of_a_match);
  tcase_add_test(tcase, time_limit_winner);
  tcase_add_test(tcase, cap_spawns_as_a_cylinder);
  tcase_add_test(tcase, cap_held_by_the_greater_number);
  tcase_add_test(tcase, cap_scores_a_minute_unbroken);
  tcase_add_test(tcase, aerodrome_bombed_closes_and_reopens);
  tcase_add_test(tcase, objective_spawns_and_counts_its_members);
  tcase_add_test(tcase, objective_completed_by_a_team);
  tcase_add_test(tcase, team_card_shows_points_without_objectives);
  tcase_add_test(tcase, cap_scores_points_without_an_objective);
}
