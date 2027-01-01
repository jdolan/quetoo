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
 * @brief Tests of how the bots fight: whom they attack, how, and what they keep clear of.
 */

/**
 * @brief A bot flies clear of a cloud that lies across its course, and not at all out of its way for clear sky.
 */
START_TEST(bot_skirts_a_cloud_across_its_course)
  {
    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1000.f));

    G_Ai_Clouds(&testClients[0], p);
    ck_assert_float_eq(p->direction.x, 1.f);

    testCloudCenter = MakeVec3(600.f, 0.f, 1000.f);
    testCloudRadius = 200.f;

    G_Ai_Clouds(&testClients[0], p);
    ck_assert_float_lt(p->direction.x, .99f);
    ck_assert_float_eq(G_CloudDepth(MakeVec3(0.f, 0.f, 1000.f), Vec3_Fmaf(MakeVec3(0.f, 0.f, 1000.f), 900.f, p->direction)), 0.f);

    // it keeps the side that it turned to, rather than dither across the cloud's face
    const float side = p->direction.y;
    p->direction = MakeVec3(1.f, 0.f, 0.f);
    G_Ai_Clouds(&testClients[0], p);
    ck_assert(p->direction.y * side > 0.f);

    // and a wingman holds its leader's company, and does not turn from one
    GameAiPilot *w = Test_CloudBot(1, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1000.f));
    w->leader = &testClients[0];
    G_Ai_Clouds(&testClients[1], w);
    ck_assert_float_eq(w->direction.x, 1.f);
  }
END_TEST

/**
 * @brief A flight's leader alone chooses a bomber or observation plane to escort, one that no other leader
 * has, and holds it; its wingmen follow their leader, and no fighter flies on the escorted aircraft.
 */
START_TEST(bot_leader_escorts_a_crew)
  {
    const int32_t fighter = Test_ArmedAircraft();
    const int32_t crewed = Test_CrewedAircraft(fighter);

    GameAiPilot *bomber = Test_FlightBot(0, &gameTeamList[TEAM_RED], crewed, MakeVec3(0.f, 0.f, 1000.f));
    GameAiPilot *leader = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(-1000.f, 0.f, 1000.f));
    GameAiPilot *wingman = Test_FlightBot(2, &gameTeamList[TEAM_RED], fighter, MakeVec3(-1100.f, 0.f, 1000.f));

    // a fighter does not fly on the bomber: a lone one with no other fighter to lead it has no leader
    G_Ai_UpdateFlight(&testClients[1], leader);
    ck_assert_ptr_null(leader->leader);

    G_Ai_UpdateEscort(&testClients[1], leader);
    ck_assert_int_eq(leader->escort, 1);

    // the second fighter joins the one that escorts, and leaves the choice to it
    G_Ai_UpdateFlight(&testClients[2], wingman);
    ck_assert_ptr_eq(wingman->leader, &testClients[1]);
    G_Ai_UpdateEscort(&testClients[2], wingman);
    ck_assert_int_eq(wingman->escort, 0);

    // and both stay as they are, thought after thought
    for (int32_t i = 0; i < 3; i++) {
      G_Ai_UpdateFlight(&testClients[1], leader);
      G_Ai_UpdateEscort(&testClients[1], leader);
      G_Ai_UpdateFlight(&testClients[2], wingman);
      ck_assert_ptr_null(leader->leader);
      ck_assert_int_eq(leader->escort, 1);
      ck_assert_ptr_eq(wingman->leader, &testClients[1]);
    }

    // another leader does not take a bomber that has its escort
    GameAiPilot *other = Test_FlightBot(3, &gameTeamList[TEAM_RED], fighter, MakeVec3(-200.f, 0.f, 1000.f));
    G_Ai_UpdateEscort(&testClients[3], other);
    ck_assert_int_eq(other->escort, 0);

    // and one that begins to fly home gives the bomber up to it
    leader->landing = 1;
    G_Ai_UpdateEscort(&testClients[3], other);
    ck_assert_int_eq(other->escort, 1);

    // the escort goes with the bomber's flight as its lead passes to another
    *wingman = (GameAiPilot) { 0 };
    Test_FlightBot(2, &gameTeamList[TEAM_RED], crewed, MakeVec3(100.f, 0.f, 1000.f));
    bomber->leader = &testClients[2];
    G_Ai_UpdateEscort(&testClients[3], other);
    ck_assert_int_eq(other->escort, 3);
    bomber->leader = NULL;

    // the bomber itself escorts nothing
    G_Ai_UpdateEscort(&testClients[0], bomber);
    ck_assert_int_eq(bomber->escort, 0);
  }
END_TEST

/**
 * @brief Bots that form up in the air make a flight of four, a leader and three wingmen; the crews of a flight that
 * a sortie wrote form up whole, as many as it has, up to eight.
 */
START_TEST(bot_flight_forms_up_as_large_as_its_crews)
  {
    const int32_t fighter = Test_ArmedAircraft();

    GameAiPilot *pilots[5];
    for (int32_t i = 0; i < 5; i++) {
      pilots[i] = Test_FlightBot(i, &gameTeamList[TEAM_RED], fighter, MakeVec3(-100.f * i, 0.f, 1000.f));
    }

    // bots with no flight of their own: the leader and three wingmen, and the fifth is left to itself
    for (int32_t i = 0; i < 5; i++) {
      G_Ai_UpdateFlight(&testClients[i], pilots[i]);
    }

    ck_assert_ptr_null(pilots[0]->leader);
    for (int32_t i = 1; i < 4; i++) {
      ck_assert_ptr_eq(pilots[i]->leader, &testClients[0]);
    }
    ck_assert_ptr_null(pilots[4]->leader);

    // but five who crew one flight, which a sortie wrote, fly as five
    for (int32_t i = 1; i < 5; i++) {
      pilots[i]->leader = NULL;
    }

    gameScenario.numFlights = 1;
    GameInfoFlight *flight = &gameScenario.flights[0];
    memset(flight, 0, sizeof(*flight));
    flight->free = true;
    flight->count = 5;
    flight->state = G_FLIGHT_FLYING;
    for (int32_t i = 0; i < 5; i++) {
      flight->crews[i] = &testClients[i];
    }

    for (int32_t i = 0; i < 5; i++) {
      G_Ai_UpdateFlight(&testClients[i], pilots[i]);
    }

    ck_assert_ptr_null(pilots[0]->leader);
    for (int32_t i = 1; i < 5; i++) {
      ck_assert_ptr_eq(pilots[i]->leader, &testClients[0]);
    }
  }
END_TEST

/**
 * @brief A bot notices what lies behind its tail or under its wings only as it glances there, as often and as
 * far as its awareness bids, or as that one fires from close by, and keeps it in mind for a while. What lies
 * ahead it sees at once, and a crew with a gunner alive misses nothing.
 */
START_TEST(bot_looks_behind_by_its_awareness)
  {
    int32_t scout = -1, gunship = -1;
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      if (scout < 0 && a->numGuns > 0 && a->numMounts == 0) {
        scout = i;
      }
      if (gunship < 0 && a->numMounts > 0) {
        gunship = i;
      }
    }
    ck_assert_int_ge(scout, 0);
    ck_assert_int_ge(gunship, 0);

    // a bot of no awareness glances in the first 600 ms of every ten seconds
    const struct {
      const char *name;
      float awareness, x, z;
      uint32_t time, fired;
      bool gunner, dead, seen;
    } cases[] = {
      { "ahead", 0.f, 200.f, 0.f, 5000, 0, false, false, true },
      { "behind, not looking", 0.f, -200.f, 0.f, 5000, 0, false, false, false },
      { "behind, glancing", 0.f, -200.f, 0.f, 10100, 0, false, false, true },
      { "behind, glancing, too far to make out", 0.f, -400.f, 0.f, 10100, 0, false, false, false },
      { "behind an ace", 1.f, -400.f, 0.f, 5000, 0, false, false, true },
      { "underneath, not looking", 0.f, 0.f, -200.f, 5000, 0, false, false, false },
      { "behind, firing", 0.f, -200.f, 0.f, 5000, 4500, false, false, true },
      { "behind, having fired a while ago", 0.f, -200.f, 0.f, 5000, 2000, false, false, false },
      { "behind a gunner", 0.f, -200.f, 0.f, 5000, 0, true, false, true },
      { "behind a dead gunner", 0.f, -200.f, 0.f, 5000, 0, true, true, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], cases[c].gunner ? gunship : scout,
                                     MakeVec3(0.f, 0.f, 1000.f));
      Test_CloudBot(1, &gameTeamList[TEAM_BLUE], scout, MakeVec3(cases[c].x, 0.f, 1000.f + cases[c].z));

      GameAi bot = { .personality = { .awareness = cases[c].awareness } };
      testClients[0].ai = &bot;
      gameAircraft[0].gunners[0].health = cases[c].gunner && !cases[c].dead ? PM_GUNNER_HEALTH : 0.f;
      gameAircraft[1].fireTime = cases[c].fired;
      memset(p->noticed, 0, sizeof(p->noticed));
      gameLevel.time = cases[c].time;

      ck_assert_msg((G_Ai_SelectTarget(&testClients[0], p) == testClients[1].entity) == cases[c].seen, "%s", cases[c].name);
      testClients[0].ai = NULL;
    }

    // one that it has noticed it keeps in mind for eight seconds
    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], scout, MakeVec3(0.f, 0.f, 1000.f));
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], scout, MakeVec3(-200.f, 0.f, 1000.f));

    GameAi bot = { .personality = { .awareness = 0.f } };
    testClients[0].ai = &bot;
    gameAircraft[1].fireTime = 0;
    memset(p->noticed, 0, sizeof(p->noticed));

    gameLevel.time = 10100;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&testClients[0], p), testClients[1].entity);
    gameLevel.time = 15100;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&testClients[0], p), testClients[1].entity);
    gameLevel.time = 19100;
    ck_assert_ptr_null(G_Ai_SelectTarget(&testClients[0], p));
    testClients[0].ai = NULL;
  }
END_TEST

/**
 * @brief In a cloud a bot holds its fire and its bombs, and the longer it is there, the further it strays.
 */
START_TEST(bot_is_lost_in_a_cloud)
  {
    testCloudCenter = MakeVec3(0.f, 0.f, 1000.f);
    testCloudRadius = 400.f;

    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), testCloudCenter);
    p->fire = p->bomb = true;

    gameLevel.time = 1000;
    G_Ai_Clouds(&testClients[0], p);
    ck_assert(!p->fire);
    ck_assert(!p->bomb);
    ck_assert_int_ne(p->cloudSince, 0);

    // it has only just gone in, and keeps its course, so far as it can find the way out
    const Vec3 east = MakeVec3(1.f, 0.f, 0.f);
    ck_assert_float_gt(Vec3_Dot(Vec3_Normalize(p->direction), east), .9f);

    // and later it is off it, and its nose is down, at some moment
    float most = 0.f, lowest = 0.f;
    for (int32_t t = 0; t < 40; t++) {
      gameLevel.time = 17000 + t * 500;
      p->direction = east;
      G_Ai_Clouds(&testClients[0], p);
      most = Maxf(most, acosf(Clampf(Vec3_Dot(Vec3_Normalize(p->direction), east), -1.f, 1.f)));
      lowest = Minf(lowest, p->direction.z);
    }

    ck_assert_float_gt(most, Radians(25.f));
    ck_assert_float_lt(lowest, -.05f);

    // out of the cloud, it is itself again
    Vec3 clear = MakeVec3(5000.f, 0.f, 1000.f);
    testClients[0].entity->s.origin = clear;
    p->direction = east;
    G_Ai_Clouds(&testClients[0], p);
    ck_assert_int_eq(p->cloudSince, 0);
    ck_assert_float_eq(p->direction.x, 1.f);
  }
END_TEST

/**
 * @brief A bot hit with an armed enemy on its tail breaks for a cloud, for a few seconds, and does not
 * again for a good while. A bot hit with no enemy near does not.
 */
START_TEST(bot_breaks_for_a_cloud_only_when_chased)
  {
    testCloudCenter = MakeVec3(0.f, 3000.f, 1000.f);
    testCloudRadius = 300.f;

    const int32_t armed = Test_ArmedAircraft();
    const Vec3 origin = MakeVec3(0.f, 0.f, 1000.f);

    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], armed, origin);
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(-300.f, 0.f, 1000.f));

    const Vec3 east = MakeVec3(1.f, 0.f, 0.f);

    gameLevel.time = 5000;
    G_Ai_Clouds(&testClients[0], p);
    ck_assert_float_eq(p->direction.x, 1.f);

    // hit, with the enemy on its tail, it turns for the cloud, to the north
    testClients[0].entity->health = 70;
    gameLevel.time += 100;
    G_Ai_Clouds(&testClients[0], p);
    ck_assert_float_gt(p->direction.y, .8f);
    ck_assert_float_eq(p->throttle, 1.f);

    // but only for a few seconds, and then it is let go, and is not drawn back for a good while
    gameLevel.time += 6000;
    p->direction = east;
    testClients[0].entity->health = 40;
    G_Ai_Clouds(&testClients[0], p);
    ck_assert_float_eq(p->direction.y, 0.f);

    gameLevel.time += 20000;
    testClients[0].entity->health = 20;
    G_Ai_Clouds(&testClients[0], p);
    ck_assert_float_eq(p->direction.y, 0.f);

    // and with the enemy far off, a hit sends it nowhere
    testClients[1].entity->s.origin = MakeVec3(-5000.f, 0.f, 1000.f);
    gameLevel.time += 60000;
    p->direction = east;
    testClients[0].entity->health = 10;
    G_Ai_Clouds(&testClients[0], p);
    ck_assert_float_eq(p->direction.y, 0.f);

    // near again, once its cooldown is done, and hit again, it breaks again
    testClients[1].entity->s.origin = MakeVec3(-300.f, 0.f, 1000.f);
    testClients[0].entity->health = 5;
    G_Ai_Clouds(&testClients[0], p);
    ck_assert_float_gt(p->direction.y, .8f);
  }
END_TEST

static const Entity *Test_NoKey(const Entity *entity, const char *key) {
  return &testNoKeys;
}

/**
 * @brief A bot with an enemy on its tail, firing at it, looks back at it, as its pilot's head shows others.
 */
START_TEST(bot_looks_back_at_its_tail)
  {
    const int32_t armed = Test_ArmedAircraft();
    const Vec3 origin = MakeVec3(0.f, 0.f, 1000.f);

    Test_CloudBot(0, &gameTeamList[TEAM_RED], armed, origin);
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(-100.f, 10.f, 1000.f));
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_NoKey;
    gi.Bsp = Test_NoBsp;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    gameAircraft[1].fireTime = gameLevel.time;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    const Vec3 look = Pm_Look(testClients[0].angles, cmd.muzzle);
    ck_assert_float_gt(fabsf(look.y), 170.f);
  }
END_TEST

/**
 * @brief A novice fighter pilot with an enemy on its tail, nose on it, high up, panics now and then, and holds the
 * stick back for a moment; an ace in the same place keeps its head, and so does a novice with the enemy ahead of it,
 * or looking away, or low down, or a bomber's.
 */
START_TEST(novice_panics_under_the_guns)
  {
    const int32_t armed = Test_ArmedAircraft();
    int32_t bomber = -1;
    Test_ForEachAeroplane(i) {
      if (Pm_Aircraft(i)->numGuns == 0 && bomber < 0) {
        bomber = i;
      }
    }
    ck_assert_int_ge(bomber, 0);

    const struct {
      const char *name;
      float skill, enemyX, enemyYaw, height;
      int32_t aircraft;
      bool panics;
    } cases[] = {
      { "a novice with an enemy on its tail", 0.f, -100.f, 0.f, 1500.f, armed, true },
      { "an ace with an enemy on its tail", .9f, -100.f, 0.f, 1500.f, armed, false },
      { "a pilot of today's lowest skill", .45f, -100.f, 0.f, 1500.f, armed, false },
      { "a novice with the enemy ahead, facing it", 0.f, 100.f, 180.f, 1500.f, armed, false },
      { "a novice with the enemy on its tail, looking away", 0.f, -100.f, 180.f, 1500.f, armed, false },
      { "a novice low down", 0.f, -100.f, 0.f, 200.f, armed, false },
      { "a novice bomber's pilot", 0.f, -100.f, 0.f, 1500.f, bomber, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], cases[c].aircraft, MakeVec3(0.f, 0.f, cases[c].height));
      Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(cases[c].enemyX, 10.f, cases[c].height));
      testClients[1].ps.pmState.viewAngles = MakeVec3(0.f, cases[c].enemyYaw, 0.f);
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_NoKey;
      gi.Bsp = Test_NoBsp;

      GameAi bot = { .personality = { .skill = cases[c].skill } };
      testClients[0].ai = &bot;
      testClients[0].inventory[AMMO_BULLETS] = INT16_MAX;
      gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;
      gi.Trace = cases[c].height < 1000.f ? Test_TraceGround : Test_OpenTrace;

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      gameLevel.time = 5000;
      p->panicUntil = p->panicCheck = 0;

      int32_t panics = 0;
      for (int32_t i = 0; i < 600; i++) {
        gameLevel.time += 100;
        G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
        panics += p->panicUntil == gameLevel.time + 1500;
      }
      testClients[0].ai = NULL;

      ck_assert_msg((panics > 0) == cases[c].panics, "%s: %d panics", cases[c].name, panics);
    }
  }
END_TEST

/**
 * @brief A bot low by the map's edge, as one just off a field beside it is, turns for the middle as it climbs
 * away from the ground; one low in the middle climbs straight ahead.
 */
START_TEST(bot_climbs_away_from_the_edge)
  {
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameAi ai;
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;

    for (int32_t i = 0; i < 2; i++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], gotha, MakeVec3(i ? 0.f : -7800.f, -1000.f, 60.f));
      gi.Trace = Test_TraceGround;
      testClients[0].ai = &ai;
      testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
      testClients[0].ps.pmState.velocity = MakeVec3(-30.f, 0.f, 0.f);
      p->departed = true;
      p->direction = MakeVec3(-1.f, 0.f, 0.f);

      gameLevel.time += 1000;
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

      if (i) {
        ck_assert_float_lt(fabsf(p->direction.y), .01f);
      } else {
        ck_assert_float_gt(fabsf(p->direction.y), .1f);
      }
    }
  }
END_TEST

/**
 * @brief A bot with a balloon abeam and overhead, inside its turn, flies on and climbs rather than circle
 * under it, and turns back for its pass once it is out, and level with it.
 */
START_TEST(bot_attacks_a_balloon_in_passes)
  {
    Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const Vec3 balloon = testBalloonEntity.s.origin;
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(),
                                    Vec3_Add(balloon, MakeVec3(0.f, -100.f, -200.f)));
    p->flying = p->departed = true;
    testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_ptr_eq(p->target, &testBalloonEntity);
    ck_assert_float_gt(p->direction.x, .9f);
    ck_assert(p->away);

    testClients[0].entity->s.origin = Vec3_Add(balloon, MakeVec3(0.f, -700.f, 20.f));
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 270.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(0.f, -40.f, 0.f);

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(!p->away);
    ck_assert_float_gt(p->direction.y, .9f);
  }
END_TEST

/**
 * @brief Ground that rises 1 m in 5 to the east of x = 200, and lies flat before it.
 */
static CollisionTrace Test_TraceHillEast(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip,
                             const int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  for (int32_t i = 0; i <= 4096; i++) {
    const Vec3 p = Vec3_Mix(start, end, i / 4096.f);
    if (p.z < Maxf(p.x - 200.f, 0.f) / 5.f) {
      tr.fraction = i / 4096.f;
      tr.end = p;
      break;
    }
  }

  return tr;
}

/**
 * @brief A bot that climbs out from its take-off turns away from ground that rises faster than it climbs,
 * once its wingtips are clear of the ground, and holds its heading until then.
 */
START_TEST(bot_climbs_out_away_from_a_hill)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t index = Pm_AircraftIndex("handley-page-o400");
    ck_assert_int_ge(index, 0);

    // just off the ground, climbing toward the hill
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], index, MakeVec3(0.f, 0.f, 30.f));
    gi.Trace = Test_TraceHillEast;
    gameAircraft[0].power = 1.f;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(-8.f, 0.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(29.f, 0.f, 1.5f);
    p->runway = MakeVec3(1.f, 0.f, 0.f);
    p->flying = true;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    // still climbing out, turned from the hill
    ck_assert(!p->departed);
    ck_assert_float_gt(fabsf(p->direction.y), .2f);

    // low down, it does not bank for the hill, which would put a wingtip into the ground
    testClients[0].entity->s.origin.z = 3.f;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_float_lt(fabsf(p->direction.y), .01f);
  }
END_TEST

/**
 * @brief A bot flying low turns away from a hill ahead that rises faster than it climbs as soon as it is
 * below its clearance, while it still has room to turn gently.
 */
START_TEST(bot_turns_early_from_a_hill)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t index = Pm_AircraftIndex("gotha-g5");
    ck_assert_int_ge(index, 0);

    // below its clearance, but more than half way up to it, flying toward the hill
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], index, MakeVec3(0.f, 0.f, 100.f));
    gi.Trace = Test_TraceHillEast;
    gameAircraft[0].power = 1.f;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = Vec3_Zero();
    testClients[0].ps.pmState.velocity = MakeVec3(30.f, 0.f, 0.f);
    p->flying = true;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_float_gt(fabsf(p->direction.y), .2f);
  }
END_TEST

/**
 * @brief The bots of a field take off along runways alike in a gusty wind: each turns into the level's
 * mean wind, and not into the gust where it stands, which turned their runs into each other.
 */
START_TEST(bots_of_a_field_take_off_alike)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1.f));
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 186.f, 0.f);
    testClients[0].ps.pmState.flags |= PMF_ON_GROUND;
    gameAircraft[0].power = 1.f;
    gi.Trace = Test_TraceGround;

    Pm_SetWind(&(PMoveWind) { .speed = 4.f, .angle = 0.f, .gust = 2.f, .turbulence = 1.2f });
    Pm_SetWindTime(0);

    // each place on the field has its own gust
    testGusts = true;
    Vec3 runway = Vec3_Zero();
    for (int32_t i = 0; i < 8; i++) {
      testClients[0].entity->s.origin = MakeVec3(i * 37.f, i * 53.f, 1.f);
      p->runway = Vec3_Zero();

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      gameLevel.time += 1000;
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

      ck_assert_float_gt(Vec3_Length(p->runway), .9f);
      if (i == 0) {
        runway = p->runway;
      }
      ck_assert_float_lt(Vec3_Distance(p->runway, runway), .001f);
    }

    testGusts = false;
    Pm_SetWind(NULL);
  }
END_TEST

/**
 * @brief A bot with only its guns strafes a field gun in passes: it runs in low and throttled back until the gun
 * lies at its angle of dive below it, dives on it, pulls out close to it, and flies out before it comes round.
 */
START_TEST(bot_strafes_a_field_gun_in_passes)
  {
    Test_SpawnGun("{ \"classname\" \"func_artillery_team1\" }", G_func_artillery, &gameTeamList[TEAM_RED]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 0.f, 150.f));
    p->flying = p->departed = true;
    testClients[0].inventory[AMMO_BULLETS] = 100;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    // far out, it runs in at its height, throttled back
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_ptr_eq(p->target, &testPieceEntity);
    ck_assert(!p->diving);
    ck_assert_float_lt(p->direction.x, -.9f);

    // within the distance that it flies out to, it throttles back
    testClients[0].entity->s.origin = MakeVec3(750.f, 0.f, 150.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(!p->diving);
    ck_assert_float_lt(p->throttle, .5f);

    // the gun at its angle of dive below it, but far off its nose, it turns for it rather than dive
    testClients[0].entity->s.origin = MakeVec3(600.f, 0.f, 150.f);
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(0.f, 40.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(!p->diving);
    ck_assert(!p->away);
    ck_assert_float_lt(p->direction.x, -.9f);

    // with the gun at its angle of dive below it, and near its nose, it dives on it, its guns on it, shallow
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(p->diving);
    ck_assert(p->aiming);
    ck_assert_float_lt(p->direction.z, -.15f);
    ck_assert_float_gt(p->direction.z, -.35f);
    ck_assert_float_lt(p->throttle, .5f);

    // close to it, it pulls out
    testClients[0].entity->s.origin = MakeVec3(100.f, 0.f, 25.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(p->away);
    ck_assert(!p->diving);

    // past it, it flies on
    testClients[0].entity->s.origin = MakeVec3(-500.f, 0.f, 150.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(p->away);
    ck_assert_float_lt(p->direction.x, -.9f);

    // and far enough out, it comes round
    testClients[0].entity->s.origin = MakeVec3(-1100.f, 0.f, 150.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(!p->away);

    // too high above the gun to dive at it, it flies out, to come in lower
    testClients[0].entity->s.origin = MakeVec3(-300.f, 0.f, 250.f);
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 0.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(p->away);
    ck_assert(!p->diving);
    ck_assert_float_gt(p->direction.x, .9f);

    // and on, past where a level pass would turn back, until a dive from its height can reach the gun
    testClients[0].entity->s.origin = MakeVec3(900.f, 0.f, 250.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(p->away);
    ck_assert_float_gt(p->direction.x, .9f);

    // far enough out for its height, it comes round
    testClients[0].entity->s.origin = MakeVec3(2400.f, 0.f, 500.f);
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(!p->away);
    ck_assert(!p->diving);

    // far out above its dive, it does not dive yet: so long a dive would carry it past its speed
    testClients[0].entity->s.origin = MakeVec3(2000.f, 0.f, 500.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(!p->diving);
    ck_assert(!p->away);

    // near, but steeply above the gun, it flies out again
    testClients[0].entity->s.origin = MakeVec3(900.f, 0.f, 400.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(!p->diving);
    ck_assert(p->away);

    // and near, at its angle of dive, it dives on it
    p->away = false;
    testClients[0].entity->s.origin = MakeVec3(900.f, 0.f, 250.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(p->diving);
    ck_assert_float_lt(p->direction.z, -.15f);
  }
END_TEST

/**
 * @brief A bot holds the gun that it strikes while it may strike it, though another comes nearer, as the other gun
 * of its battery does as it flies past; and with that gun destroyed, it strikes the other.
 */
START_TEST(bot_holds_the_gun_that_it_strikes)
  {
    Test_SpawnGun("{ \"classname\" \"func_artillery_team1\" }", G_func_artillery, &gameTeamList[TEAM_RED]);

    static GameEntity other;
    other = testPieceEntity;
    other.s.origin = MakeVec3(0.f, 200.f, 0.f);
    other.absBounds = MakeBox3(other.s.origin, other.s.origin);
    gameGroundGuns[1] = gameGroundGuns[0];
    gameGroundGuns[1].ent = &other;
    gameNumGroundGuns = 2;

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 50.f, 150.f));
    p->flying = p->departed = true;
    testClients[0].inventory[AMMO_BULLETS] = 100;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->strike, 1);

    testClients[0].entity->s.origin = MakeVec3(1500.f, 150.f, 150.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->strike, 1);
    ck_assert_ptr_eq(p->target, &testPieceEntity);

    gameGroundGuns[0].destroyed = true;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->strike, 2);
    ck_assert_ptr_eq(p->target, &other);

    // on its way home, it strikes none
    p->landing = G_AI_LANDING_CIRCLE;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->strike, 0);
    ck_assert_ptr_null(p->target);
  }
END_TEST

/**
 * @brief A bot strafes an enemy's aircraft on the ground that it comes upon, once its pilot has had a
 * minute to get away and it stands, or it has fired: not one that has just spawned, or that rolls, and not
 * where three of its team already do. A player who is still loading the map has no aircraft to strafe.
 */
START_TEST(bot_strafes_an_aircraft_on_the_ground)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    Test_CloudBot(1, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1.f));
    testClients[1].ps.pmState.flags = PMF_ON_GROUND;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(900.f, 0.f, 250.f));
    p->flying = p->departed = true;
    testClients[0].inventory[AMMO_BULLETS] = 100;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

    // a player who is loading the map is connected, and has no entity yet
    testClients[4].inUse = true;
    testClients[4].entity = NULL;

    // it has just spawned, and is let alone
    gameLevel.time = 30000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);

    // it rolls, and is let alone, however long ago it spawned
    testClients[1].ps.pmState.velocity = MakeVec3(10.f, 0.f, 0.f);
    gameLevel.time = 90000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);

    // it has fired, and is not
    gameAircraft[1].fireTime = 89000;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, &testEntities[1]);

    // it stands, having spawned long ago, and the bot dives on it
    p->target = NULL;
    gameAircraft[1].fireTime = 0;
    testClients[1].ps.pmState.velocity = Vec3_Zero();
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, &testEntities[1]);
    ck_assert(p->diving);
    ck_assert_float_lt(p->direction.z, -.15f);

    // turned for home in mid-dive, it gives the aircraft up, and its dive
    p->landing = G_AI_LANDING_CIRCLE;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);
    ck_assert(!p->diving);
    p->landing = G_AI_LANDING_NONE;

    // as does a wingman on its way home, whose leader strafes it
    Test_FlightBot(2, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(950.f, 0.f, 260.f));
    gamePilots[2].target = &testEntities[1];
    p->leader = &testClients[2];
    p->landing = G_AI_LANDING_CIRCLE;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);
    ck_assert(!p->diving);
    p->landing = G_AI_LANDING_NONE;
    p->leader = NULL;
    testClients[2].inUse = false;
    gamePilots[2].target = NULL;

    // once it is off the ground, it is fought as any enemy in the air
    testClients[1].ps.pmState.flags = 0;
    testClients[1].entity->s.origin = MakeVec3(0.f, 0.f, 200.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, &testEntities[1]);
    ck_assert(!p->diving);

    // and three of its team on that field are enough
    testClients[4].entity = &testEntities[4];
    testClients[1].ps.pmState.flags = PMF_ON_GROUND;
    testClients[1].entity->s.origin = MakeVec3(0.f, 0.f, 1.f);
    for (int32_t i = 2; i < 5; i++) {
      Test_FlightBot(i, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(-6000.f, i * 1000.f, 1000.f))->target = &testEntities[1];
    }
    p->target = NULL;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);
  }
END_TEST

/**
 * @brief A bot with no enemy in the air to fight, and none on the ground nor any gun to strike, strafes the enemy's
 * vehicles that it sees: a lorry, a car of a train or a vessel of the enemy's team, that is not destroyed. It leaves a
 * civilian's and its own team's alone, and does not leave a fight in the air for one, nor strafe one where three of its
 * team already do, nor with bombs aboard.
 */
START_TEST(bot_strafes_an_enemy_vehicle)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameEntity lorry;
    lorry = (GameEntity) { .inUse = true, .Think = G_Vehicle_Think };
    lorry.s.origin = MakeVec3(0.f, 0.f, 1.f);
    lorry.absBounds = Box3_FromCenterSize(lorry.s.origin, MakeVec3(6.f, 6.f, 6.f));

    memset(gameVehicles, 0, sizeof(gameVehicles));
    gameVehicles[0] = (GameVehicle) {
      .ent = &lorry,
      .team = &gameTeamList[TEAM_RED],
      .dir = MakeVec3(1.f, 0.f, 0.f),
      .speed = 8.f,
    };

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(900.f, 0.f, 250.f));
    p->flying = p->departed = true;
    testClients[0].inventory[AMMO_BULLETS] = 100;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 90000;

    // the enemy's lorry is strafed, in a dive, by a bot with nothing else to do
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, &lorry);
    ck_assert(p->diving);

    // a civilian's, its own team's and a wreck are let alone
    p->target = NULL;
    gameVehicles[0].team = NULL;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);

    gameVehicles[0].team = &gameTeamList[TEAM_BLUE];
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);

    gameVehicles[0].team = &gameTeamList[TEAM_RED];
    gameVehicles[0].destroyed = true;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);
    gameVehicles[0].destroyed = false;

    // with bombs aboard, it keeps them for the guns
    testClients[0].inventory[AMMO_BOMBS] = 2;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);
    testClients[0].inventory[AMMO_BOMBS] = 0;

    // three of its team on that road are enough
    for (int32_t i = 2; i < 5; i++) {
      Test_FlightBot(i, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(-6000.f, i * 1000.f, 1000.f))->target = &lorry;
    }
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_null(p->target);
    for (int32_t i = 2; i < 5; i++) {
      gamePilots[i].target = NULL;
      testClients[i].inUse = false;
    }

    // and it leaves no fight in the air for it: an enemy aircraft that flies is its target, and the lorry is not
    Test_CloudBot(1, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(700.f, 0.f, 300.f));
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, &testEntities[1]);

    memset(gameVehicles, 0, sizeof(gameVehicles));
  }
END_TEST

/**
 * @brief A fighter bot with bombs aboard that an enemy attacks, by hitting it or by firing from its tail, lets
 * them go; it holds them over its own side of the lines, and near the ground; and a two-seater keeps its own.
 */
START_TEST(bot_drops_its_bombs_when_attacked)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;
    gi.LoadFile = Test_LoadGround;
    gi.FreeFile = Test_FreeGround;
    Str_Copy(gameLevel.name, "fixture", sizeof(gameLevel.name));

    // the west is team 1's, and the east team 2's
    for (int32_t row = 0; row < 512; row++) {
      for (int32_t col = 0; col < 512; col++) {
        testGround[row * 512 + col] = col < 256 ? 1 : 2;
      }
    }

    const struct {
      const char *aircraft;
      float x, z;
      bool hit, tail, drops;
    } cases[] = {
      { "raf-se5a", 3000.f, 1000.f, false, false, false },
      { "raf-se5a", 3000.f, 1000.f, true, false, true },
      { "raf-se5a", 3000.f, 1000.f, false, true, true },
      { "raf-se5a", -3000.f, 1000.f, true, false, false },
      { "raf-se5a", 3000.f, 30.f, true, false, false },
      { "sopwith-strutter", 3000.f, 1000.f, true, false, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Pm_AircraftIndex(cases[c].aircraft),
                                      MakeVec3(cases[c].x, 0.f, cases[c].z));
      memset(p, 0, sizeof(*p));
      Test_Heading(0, p);
      gi.Trace = Test_TraceGround;
      testClients[0].inventory[AMMO_BOMBS] = 4;
      testClients[0].buttons = 0;
      memset(gameAircraft[0].damage, 0, sizeof(gameAircraft[0].damage));
      gameAircraft[0].damage[1] = cases[c].hit ? 10.f : 0.f;

      gameLevel.time = 10000 + (uint32_t) c * 1000;

      // behind it, as it flies west, with its nose on it, and firing, so that its tracers tell of it
      if (cases[c].tail) {
        Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(cases[c].x + 100.f, 0.f, cases[c].z), MakeVec3(-40.f, 0.f, 0.f));
        testClients[1].angles = testClients[1].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
        gameAircraft[1].index = Pm_AircraftIndex("fokker-d7");
        gameAircraft[1].fireTime = gameLevel.time;
      }

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

      ck_assert_msg(!!(cmd.buttons & BUTTON_ATTACK3) == cases[c].drops, "case %d: buttons %d", (int32_t) c, cmd.buttons);

      if (cases[c].tail) {
        testClients[1].inUse = false;
      }
    }

    testClients[0].ai = NULL;
  }
END_TEST

/**
 * @brief No more than two living bots hunt a balloon, and those that defend one already answer for it before
 * one that is a little nearer.
 */
START_TEST(bots_share_out_the_balloons)
  {
    Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    // the balloon is too far to be seen, and no flare lights it
    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    const Vec3 start = Vec3_Add(testBalloonEntity.s.origin, MakeVec3(-5000.f, 0.f, 0.f));
    const int32_t fighter = Test_ArmedAircraft();

    for (int32_t i = 1; i < 3; i++) {
      Test_FlightBot(i, &gameTeamList[TEAM_RED], fighter, Vec3_Add(start, MakeVec3(0.f, 500.f * i, 0.f)))->hunt = 1;
    }

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, start);
    p->flying = p->departed = true;
    testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->hunt, 0);

    // the two are shot down, and keep no place in the hunt while they wait to fly again
    for (int32_t i = 1; i < 3; i++) {
      testClients[i].entity->dead = true;
      G_Ai_PrepareCommand_Aces(&testClients[i], &cmd);
    }

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->hunt, 1);

    for (int32_t i = 1; i < 3; i++) {
      testClients[i].entity->dead = false;
    }

    // its own balloon, which an enemy has damaged, and which two others farther from it already defend
    Test_SpawnBalloon("{ \"classname\" \"func_balloon_team1\" \"height\" \"1500\" }", &gameTeamList[TEAM_RED]);
    gameBalloons[0].damage[3] = 10.f;
    Test_FlightBot(3, &gameTeamList[TEAM_BLUE], fighter, Vec3_Add(testBalloonEntity.s.origin, MakeVec3(300.f, 0.f, 0.f)));

    for (int32_t i = 0; i < 3; i++) {
      testClients[i].entity->s.origin = Vec3_Add(testBalloonEntity.s.origin, MakeVec3(i ? -2000.f : -1500.f, 300.f * i, 0.f));
      gamePilots[i].defend = i ? 1 : 0;
      gamePilots[i].hunt = 0;
    }

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->defend, 0);

    // and with them gone, it answers
    gamePilots[1].defend = gamePilots[2].defend = 0;
    testClients[1].entity->s.origin = testClients[2].entity->s.origin = Vec3_Add(testBalloonEntity.s.origin, MakeVec3(-3900.f, 2000.f, 0.f));
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->defend, 1);
  }
END_TEST

/**
 * @brief Steps the bot's decision, with the level clock at the time.
 */
static void Test_Decide(int32_t n, uint32_t time) {

  PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
  gameLevel.time = time;
  G_Ai_PrepareCommand_Aces(&testClients[n], &cmd);
}

/**
 * @brief A bot with nothing else to do flies to a sign in the sky that it makes out: a fight, a flare, or its
 * own team's flak. Not one that its own flight made, nor the enemy's flak, nor one too far or too old to set out
 * for; once it has set out, it flies to the place whatever becomes of the sign, and gives it up when it is there.
 */
START_TEST(bot_flies_to_a_sign_in_the_sky)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    const int32_t fighter = Test_ArmedAircraft();
    const Vec3 start = MakeVec3(0.f, 0.f, 1000.f);
    const Vec3 sign = MakeVec3(4000.f, 500.f, 1000.f);

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, start);
    p->flying = p->departed = true;
    testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    uint32_t time = 60000;

    // none in the sky, it flies on as it did
    Test_Decide(0, time);
    ck_assert(!p->signing);

    // its own made, or the enemy's flak, it does not go to; nor one beyond what it makes out
    G_Ai_Sign(sign, NULL, 0);
    G_Ai_Sign(Vec3_Add(sign, MakeVec3(0.f, 5000.f, 0.f)), &gameTeamList[TEAM_BLUE], -1);
    G_Ai_Sign(Vec3_Add(sign, MakeVec3(4000.f, 0.f, 0.f)), NULL, 3);
    Test_Decide(0, time += 1000);
    ck_assert(!p->signing);

    // a fight that another made, near enough, it does
    G_Ai_Sign(Vec3_Add(sign, MakeVec3(0.f, 2000.f, 0.f)), NULL, 3);
    Test_Decide(0, time += 1000);
    ck_assert(p->signing);
    ck_assert_float_eq_tol(p->sign.x, sign.x, 1.f);
    ck_assert_float_eq_tol(p->sign.y, sign.y + 2000.f, 1.f);

    // and its own team's flak, as it does the fight
    p->signing = false;
    gamePilots[0].signGone = 0;
    G_Ai_Sign(Vec3_Add(sign, MakeVec3(0.f, -1500.f, 0.f)), &gameTeamList[TEAM_RED], -1);
    Test_Decide(0, time += 1000);
    ck_assert(p->signing);

    // it holds to its place when the sign is old
    const Vec3 place = p->sign;
    Test_Decide(0, time += 60000);
    ck_assert(p->signing);
    ck_assert_float_eq_tol(p->sign.x, place.x, 1.f);

    // and it comes to the place, finds nothing, gives it up, and does not go to it again while it is fresh
    testClients[0].entity->s.origin = Vec3_Add(place, MakeVec3(-500.f, 0.f, 0.f));
    Test_Decide(0, time += 1000);
    ck_assert(!p->signing);
    ck_assert(p->signGone);

    G_Ai_Sign(Vec3_Add(place, MakeVec3(300.f, 0.f, 0.f)), NULL, 3);
    Test_Decide(0, time += 1000);
    ck_assert(!p->signing);
  }
END_TEST

/**
 * @brief No more aircraft fly to a sign than answer an alarm, each flight counting as all of its aircraft.
 */
START_TEST(bots_share_out_the_signs)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    const int32_t fighter = Test_ArmedAircraft();
    const Vec3 sign = MakeVec3(4000.f, 500.f, 1000.f);

    for (int32_t i = 0; i < 3; i++) {
      // the others far off, that it joins no flight of theirs
      GameAiPilot *p = Test_FlightBot(i, &gameTeamList[TEAM_RED], fighter, MakeVec3(0.f, 14000.f * i, 1000.f));
      p->flying = p->departed = true;
      testClients[i].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
    }

    // two have set out for it, and the third, as near, does not
    gamePilots[1].signing = gamePilots[2].signing = true;
    gamePilots[1].sign = gamePilots[2].sign = sign;

    gameLevel.time = 60000;
    G_Ai_Sign(sign, NULL, 3);
    Test_Decide(0, 60000);
    ck_assert(!gamePilots[0].signing);

    // with one of them gone, it goes
    gamePilots[2].signing = false;
    Test_Decide(0, 61000);
    ck_assert(gamePilots[0].signing);
  }
END_TEST

/**
 * @brief Sets up the bot that the sign tests fly: a red fighter alone at the start, in the air, and an enemy that
 * flies at the point, whose fire is the sign.
 */
static GameAiPilot *Test_SignBot(const Vec3 start, const Vec3 enemy) {

  gi.Worldspawn = Test_NoWorldspawn;
  gi.EntityValue = Test_ChartBounds;
  gi.Bsp = Test_NoBsp;

  const int32_t fighter = Test_ArmedAircraft();

  GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, start);
  p->flying = p->departed = true;
  testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
  gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

  // a player's, whose fire no bot's flight made
  Test_FlightBot(3, &gameTeamList[TEAM_BLUE], fighter, enemy);
  testClients[3].ai = NULL;

  return p;
}

/**
 * @brief Fire that is old is no sign, to a bot that comes to it idle long after: not after a gap in which no bot
 * decided, nor after one in which every bot was busy with something else, for the sign is of where the aircraft
 * was, which it has left, and not of where it is now.
 */
START_TEST(old_fire_is_no_sign)
  {
    const Vec3 enemy = MakeVec3(4000.f, 500.f, 1000.f);
    GameAiPilot *p = Test_SignBot(MakeVec3(0.f, 0.f, 1000.f), enemy);

    Test_Decide(0, 60000);
    ck_assert(!p->signing);

    // it fires, and fresh fire is a sign, which a bot that is idle sets out for
    gameAircraft[3].fireTime = 61000;
    Test_Decide(0, 61050);
    ck_assert(p->signing);

    // but with no bot to decide for 40 s, fire that is not fresh is none
    p->signing = false;
    p->signGone = 0;
    memset(&gamePilots[0].sign, 0, sizeof(gamePilots[0].sign));
    gameAircraft[3].fireTime = 62000;
    Test_Decide(0, 102000);
    ck_assert(!p->signing);
  }
END_TEST

/**
 * @brief Fire is seen as it is fired, whether or not a bot is idle to look into it: one that comes idle after
 * a minute busy with its own fight, or its way home, does not find it fresh.
 */
START_TEST(fire_is_seen_when_it_is_fired)
  {
    const Vec3 enemy = MakeVec3(4000.f, 500.f, 1000.f);
    GameAiPilot *p = Test_SignBot(MakeVec3(0.f, 0.f, 1000.f), enemy);

    // it is busy, on its way home, and decides every second, while the enemy fires, once
    p->landing = G_AI_LANDING_CIRCLE;
    p->origin = MakeVec3(-3000.f, 0.f, 1000.f);

    uint32_t time = 60000;
    Test_Decide(0, time);

    gameAircraft[3].fireTime = time + 500;
    for (int32_t i = 0; i < 40; i++) {
      Test_Decide(0, time += 1000);
      ck_assert(!p->signing);
    }

    // and idle at last, it finds the fire a minute old
    p->landing = G_AI_LANDING_NONE;
    Test_Decide(0, time += 1000);
    ck_assert(!p->signing);
  }
END_TEST

/**
 * @brief A bot on its way home holds no place at a sign, nor takes one, and the others do not count it.
 */
START_TEST(bot_going_home_holds_no_sign)
  {
    const Vec3 sign = MakeVec3(4000.f, 500.f, 1000.f);
    GameAiPilot *p = Test_SignBot(MakeVec3(0.f, 0.f, 1000.f), sign);

    // on its way home it takes no sign, and gives up one that it had
    p->landing = G_AI_LANDING_CIRCLE;
    p->origin = MakeVec3(-3000.f, 0.f, 1000.f);
    p->signing = true;
    p->sign = sign;

    gameLevel.time = 60000;
    G_Ai_Sign(sign, NULL, 3);
    Test_Decide(0, 60500);
    ck_assert(!p->signing);

    // and another, as near, is not counted against the two that may go to a sign
    p->landing = G_AI_LANDING_NONE;
    for (int32_t i = 1; i < 3; i++) {
      GameAiPilot *q = Test_FlightBot(i, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(0.f, 14000.f * i, 1000.f));
      q->flying = q->departed = true;
      q->signing = true;
      q->sign = sign;
    }
    gamePilots[2].landing = G_AI_LANDING_CIRCLE;

    G_Ai_Sign(sign, NULL, 3);
    Test_Decide(0, 61500);
    ck_assert(p->signing);
  }
END_TEST

/**
 * @brief An armed two-seater, which is no heavy fighter, does not chase: it fights an enemy that is at its elbow,
 * as a crew on a route does, and flies on its way from one that is not. A scout, and a heavy fighter, which a bot
 * flies as one, take an enemy as far as they see it.
 */
START_TEST(armed_two_seater_fights_only_at_its_elbow)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t scout = Pm_AircraftIndex("sopwith-camel");
    const int32_t twoSeater = Pm_AircraftIndex("albatros-c3");
    ck_assert_int_ge(scout, 0);
    ck_assert_int_ge(twoSeater, 0);

    PMoveAircraft *aircraft = (PMoveAircraft *) Pm_Aircraft(twoSeater);
    ck_assert_int_gt(aircraft->numGuns, 0);
    ck_assert_int_gt(aircraft->numSeats, 1);

    const bool kept = aircraft->heavyFighter;

    const struct {
      const char *name;
      int32_t aircraft;
      bool heavyFighter;
      float distance;
      bool fights;
    } cases[] = {
      { "a scout", scout, false, 1500.f, true },
      { "a two-seater, far", twoSeater, false, 1500.f, false },
      { "a two-seater, at its elbow", twoSeater, false, 400.f, true },
      { "a heavy fighter", twoSeater, true, 1500.f, true },
    };

    uint32_t time = 60000;

    for (size_t c = 0; c < lengthof(cases); c++) {
      aircraft->heavyFighter = cases[c].heavyFighter;

      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], cases[c].aircraft, MakeVec3(0.f, 0.f, 1000.f));
      p->flying = p->departed = true;
      testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

      Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(cases[c].distance, 0.f, 1000.f), MakeVec3(-40.f, 0.f, 0.f));
      gameAircraft[1].index = Pm_AircraftIndex("fokker-d7");

      Test_Decide(0, time += 1000);

      ck_assert_msg((p->target == testClients[1].entity) == cases[c].fights, "%s: target %p", cases[c].name, (void *) p->target);

      // nor is it one to fly to look into a fight, that a scout flies to: there is a sign, and no enemy to take
      testClients[1].inUse = false;
      p->signing = false;
      G_Ai_Sign(MakeVec3(1000.f, 3500.f, 1000.f), NULL, 3);

      Test_Decide(0, time += 1000);

      const bool crew = c == 1 || c == 2;
      ck_assert_msg(p->signing == !crew, "%s: signing %d", cases[c].name, p->signing);
    }

    aircraft->heavyFighter = kept;
  }
END_TEST

/**
 * @brief A free armed two-seater with its bombs aboard, and no enemy at its elbow, flies to bomb the enemy's gun, with
 * rounds left or none; with neither bombs nor rounds it has no gun to go for, and a crew on a scripted route holds
 * to its route as it did.
 */
START_TEST(free_armed_two_seater_bombs_the_artillery)
  {
    Test_SpawnGun("{ \"classname\" \"func_artillery_team1\" }", G_func_artillery, &gameTeamList[TEAM_RED]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t twoSeater = Pm_AircraftIndex("albatros-c3");
    ck_assert_int_ge(twoSeater, 0);

    const struct {
      const char *name;
      int32_t bombs, rounds;
      bool strikes;
    } cases[] = {
      { "bombs and rounds", 4, 100, true },
      { "bombs, no rounds", 4, 0, true },
      { "neither", 0, 0, false },
    };

    uint32_t time = 60000;

    for (size_t c = 0; c < lengthof(cases); c++) {
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], twoSeater, MakeVec3(1500.f, 0.f, 400.f));
      p->flying = p->departed = true;
      p->strike = 0;
      testClients[0].inventory[AMMO_BOMBS] = cases[c].bombs;
      testClients[0].inventory[AMMO_BULLETS] = cases[c].rounds;
      testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
      testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
      gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

      Test_Decide(0, time += 1000);

      ck_assert_msg((p->target == &testPieceEntity) == cases[c].strikes, "%s: target %p", cases[c].name, (void *) p->target);
    }
  }
END_TEST

/**
 * @brief Makes a fighter of the red team, in the air at the point, that flies on its own.
 */
static GameAiPilot *Test_CoverFighter(int32_t n, int32_t aircraft, const Vec3 origin) {

  GameAiPilot *p = Test_FlightBot(n, &gameTeamList[TEAM_RED], aircraft, origin);
  p->flying = p->departed = true;

  testClients[n].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
  gameAircraft[n].elevator = gameAircraft[n].ailerons = gameAircraft[n].rudder = 1.f;

  return p;
}

/**
 * @brief A bomber that an enemy shoots at, or that one comes within a kilometre of, is answered by the fighters
 * near enough to come, as many as an alarm allows, one flight at a time, and each goes for that enemy: but not an
 * escort, which holds to its station. An enemy farther off that has not hit it is no threat, nor is damage that was
 * done before it flew, nor is a bomber on the ground, nor does a fighter beyond reach come.
 */
START_TEST(bots_come_to_the_aid_of_a_crew_shot_at)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    const int32_t fighter = Test_ArmedAircraft();
    const int32_t crewed = Test_CrewedAircraft(fighter);

    // a bomber, a player's, which no bot escorts, an enemy two kilometres from it, flying at it, and three fighters
    // of its team, three, five and a half and seven kilometres from it, each of a flight of its own
    Test_FlightBot(0, &gameTeamList[TEAM_RED], crewed, MakeVec3(0.f, 0.f, 1000.f));
    testClients[0].ai = NULL;
    Test_FlightBot(3, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(2000.f, 0.f, 1000.f));
    testClients[3].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);

    GameAiPilot *near = Test_CoverFighter(1, fighter, MakeVec3(-3000.f, 0.f, 1000.f));
    GameAiPilot *mid = Test_CoverFighter(2, fighter, MakeVec3(0.f, 5500.f, 1000.f));
    GameAiPilot *far = Test_CoverFighter(4, fighter, MakeVec3(0.f, -7000.f, 1000.f));

    // the damage that the enemy did it before now is no one's business
    gameAircraft[0].damage[3] = 40.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;

    const int32_t fighters[3] = { 1, 2, 4 };
    for (int32_t round = 0; round < 3; round++) {
      for (int32_t i = 0; i < 3; i++) {
        G_Ai_PrepareCommand_Aces(&testClients[fighters[i]], &cmd);
      }

      // an enemy two kilometres off is not a threat to it, nor is what was done to it before it flew
      ck_assert_int_eq(near->defend, 0);
      ck_assert_int_eq(mid->defend, 0);
      gameLevel.time += 1000;
    }

    // it comes within a kilometre: the two that are near enough come, and go for it; the far one does not
    testClients[3].entity->s.origin = MakeVec3(900.f, 0.f, 1000.f);

    for (int32_t i = 0; i < 3; i++) {
      G_Ai_PrepareCommand_Aces(&testClients[fighters[i]], &cmd);
    }

    ck_assert_int_ne(near->defend, 0);
    ck_assert_ptr_eq(near->target, testClients[3].entity);
    ck_assert_int_ne(mid->defend, 0);
    ck_assert_ptr_eq(mid->target, testClients[3].entity);
    ck_assert_int_eq(far->defend, 0);

    // and it flies off, and has not hit it: the alarm ends at once
    testClients[3].entity->s.origin = MakeVec3(2000.f, 0.f, 1000.f);
    gameLevel.time += 1000;

    for (int32_t i = 0; i < 3; i++) {
      G_Ai_PrepareCommand_Aces(&testClients[fighters[i]], &cmd);
    }

    ck_assert_int_eq(near->defend, 0);
    ck_assert_int_eq(mid->defend, 0);

    // it shoots at it from where it is: the two come again, and go for the enemy that did it
    gameLevel.time += 1000;
    gameAircraft[0].damage[3] += 10.f;

    for (int32_t i = 0; i < 3; i++) {
      G_Ai_PrepareCommand_Aces(&testClients[fighters[i]], &cmd);
    }

    ck_assert_int_ne(near->defend, 0);
    ck_assert_ptr_eq(near->target, testClients[3].entity);
    ck_assert_int_ne(mid->defend, 0);
    ck_assert_ptr_eq(mid->target, testClients[3].entity);
    ck_assert_int_eq(far->defend, 0);

    // a fighter that escorts it does not come, but holds to its station, and in the count of those that may answer is
    // no one: the one behind it comes, as if it had been the nearest
    testClients[0].ai = &testGameAi;
    near->defend = mid->defend = 0;
    near->escort = 1;
    gameLevel.time += 1000;
    gameAircraft[0].damage[3] += 10.f;

    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    G_Ai_PrepareCommand_Aces(&testClients[2], &cmd);
    ck_assert_int_eq(near->defend, 0);
    ck_assert_int_eq(near->escort, 1);
    ck_assert_int_ne(mid->defend, 0);
    near->escort = 0;
    testClients[0].ai = NULL;

    // with more fighters than the alarm allows, the nearest answer, and the rest keep to the air: the fourth, within
    // reach, but not the first of the team's flights to be, is left
    far->defend = 0;
    testClients[4].entity->s.origin = MakeVec3(0.f, -5800.f, 1000.f);
    gameLevel.time += 1000;
    gameAircraft[0].damage[3] += 10.f;

    for (int32_t i = 0; i < 3; i++) {
      G_Ai_PrepareCommand_Aces(&testClients[fighters[i]], &cmd);
    }

    ck_assert_int_ne(near->defend, 0);
    ck_assert_int_ne(mid->defend, 0);
    ck_assert_int_eq(far->defend, 0);

    // and the alarm lapses, a while after the last of it
    gameLevel.time += 60000;
    for (int32_t i = 0; i < 3; i++) {
      G_Ai_PrepareCommand_Aces(&testClients[fighters[i]], &cmd);
    }

    ck_assert_int_eq(near->defend, 0);
    ck_assert_int_eq(mid->defend, 0);

    // a bomber on the ground is not shot at in the air: nothing is done for it, whoever comes near it
    testClients[0].ps.pmState.flags |= PMF_ON_GROUND;
    testClients[3].entity->s.origin = MakeVec3(900.f, 0.f, 1000.f);
    gameAircraft[0].damage[3] += 10.f;
    gameLevel.time += 1000;

    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_int_eq(near->defend, 0);
  }
END_TEST

static const Entity wideChartBounds = { .string = "-30000 -30000 30000 30000" };

static const Entity *Test_WideChartBounds(const Entity *entity, const char *key) {
  return strcmp(key, "chart_bounds") ? &testNoKeys : &wideChartBounds;
}

/**
 * @brief The fighter that answers for a crew goes after the enemy that shot at it for as long as the alarm sounds,
 * through the seconds between the passes of an enemy that comes round again: and when that enemy is shot down, or is
 * gone, the alarm ends at once. The escort that the bomber has is not drawn off it.
 */
START_TEST(bot_stays_on_the_attacker_of_a_crew_between_passes)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    const int32_t fighter = Test_ArmedAircraft();
    const int32_t crewed = Test_CrewedAircraft(fighter);

    Test_FlightBot(0, &gameTeamList[TEAM_RED], crewed, MakeVec3(0.f, 0.f, 1000.f));
    Test_FlightBot(3, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(2000.f, 0.f, 1000.f));
    testClients[3].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);

    // a fighter that escorts the bomber, and another, more than a flight's reach from it, that has none to escort
    GameAiPilot *guard = Test_CoverFighter(2, fighter, MakeVec3(-300.f, 0.f, 1000.f));
    GameAiPilot *answerer = Test_CoverFighter(1, fighter, MakeVec3(0.f, 5200.f, 1000.f));

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;

    // the first escorts the bomber, with no enemy to answer for, and the other finds it escorted
    G_Ai_PrepareCommand_Aces(&testClients[2], &cmd);
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_int_eq(guard->escort, 1);
    ck_assert_int_eq(answerer->escort, 0);
    ck_assert_int_eq(answerer->defend, 0);

    // the enemy hits it, and the other answers, and the escort does not
    gameAircraft[0].damage[3] += 10.f;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[2], &cmd);
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_int_ne(answerer->defend, 0);
    ck_assert_ptr_eq(answerer->target, testClients[3].entity);
    ck_assert_int_eq(guard->defend, 0);
    ck_assert_int_eq(guard->escort, 1);

    // the enemy flies out and comes round, and in the seconds between its passes is still the one it goes after
    for (int32_t seconds = 5; seconds <= 25; seconds += 5) {
      gameLevel.time += 5000;
      G_Ai_PrepareCommand_Aces(&testClients[2], &cmd);
      G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
      ck_assert_int_ne(answerer->defend, 0);
      ck_assert_ptr_eq(answerer->target, testClients[3].entity);
      ck_assert_int_eq(guard->defend, 0);
    }

    // its next pass is in time: the alarm has not lapsed, and the fighter has not let it go
    gameAircraft[0].damage[3] += 10.f;
    gameLevel.time += 5000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_ptr_eq(answerer->target, testClients[3].entity);

    // it is shot down: the alarm ends at once
    testClients[3].entity->dead = true;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_int_eq(answerer->defend, 0);

    // an enemy that has gone too far from it is no more its business, whatever time the alarm had
    testClients[3].entity->dead = false;
    testClients[3].entity->s.origin = MakeVec3(9000.f, 0.f, 1000.f);
    gameAircraft[0].damage[3] += 10.f;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_int_eq(answerer->defend, 0);

    // and one that has not hit it for half a minute, and is not near it, is none at all
    testClients[3].entity->s.origin = MakeVec3(2000.f, 0.f, 1000.f);
    gameAircraft[0].damage[3] += 10.f;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_int_ne(answerer->defend, 0);

    gameLevel.time += 31000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_int_eq(answerer->defend, 0);

    // while one within a kilometre of it is a threat for as long as it is there, hit or not, and no longer
    testClients[3].entity->s.origin = MakeVec3(900.f, 0.f, 1000.f);
    for (int32_t i = 0; i < 4; i++) {
      gameLevel.time += 20000;
      G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
      ck_assert_int_ne(answerer->defend, 0);
      ck_assert_ptr_eq(answerer->target, testClients[3].entity);
    }

    testClients[3].entity->s.origin = MakeVec3(1500.f, 0.f, 1000.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_int_eq(answerer->defend, 0);
  }
END_TEST

/**
 * @brief A crewed bomber, escorted, that an enemy has just shot at, and a fighter of the aircraft's that has no
 * charge and is 5 km from it: what the fighter does about the alarm.
 * @return The fighter's pilot, and the enemy by `enemy`.
 */
static GameAiPilot *Test_AlarmAnswerer(int32_t aircraft, const GameEntity **enemy) {

  gi.Worldspawn = Test_NoWorldspawn;
  gi.EntityValue = Test_ChartBounds;
  gi.Bsp = Test_NoBsp;

  static Cvar noEntities = { .integer = 0 };
  sv_maxEntities = &noEntities;

  const int32_t fighter = Test_ArmedAircraft();
  const int32_t crewed = Test_CrewedAircraft(fighter);

  Test_FlightBot(0, &gameTeamList[TEAM_RED], crewed, MakeVec3(0.f, 0.f, 1000.f));
  Test_FlightBot(3, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(2000.f, 0.f, 1000.f));
  testClients[3].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);

  // a fighter that escorts the bomber, which holds to its station for any alarm
  GameAiPilot *guard = Test_CoverFighter(2, fighter, MakeVec3(-300.f, 0.f, 1000.f));
  GameAiPilot *answerer = Test_CoverFighter(1, aircraft, MakeVec3(0.f, 5200.f, 1000.f));

  PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
  gameLevel.time = 60000;

  G_Ai_PrepareCommand_Aces(&testClients[2], &cmd);
  G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
  ck_assert_int_eq(guard->escort, 1);
  ck_assert_int_eq(answerer->escort, 0);
  ck_assert_int_eq(answerer->defend, 0);

  // the enemy hits the bomber
  gameAircraft[0].damage[3] += 10.f;
  gameLevel.time += 1000;
  G_Ai_PrepareCommand_Aces(&testClients[2], &cmd);
  G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);

  *enemy = testClients[3].entity;
  return answerer;
}

/**
 * @brief A bomber that an enemy shoots at is answered by a Sopwith Strutter, which is a heavy fighter and flies as
 * a scout does.
 */
START_TEST(heavy_fighter_answers_an_alarm)
  {
    const int32_t strutter = Pm_AircraftIndex("sopwith-strutter");
    ck_assert_int_ge(strutter, 0);
    ck_assert(Pm_Aircraft(strutter)->heavyFighter);

    const GameEntity *enemy = NULL;
    const GameAiPilot *p = Test_AlarmAnswerer(strutter, &enemy);

    ck_assert_int_ne(p->defend, 0);
    ck_assert_ptr_eq(p->target, enemy);
  }
END_TEST

/**
 * @brief and not by an Albatros C.III, a recon two-seater whose gun is for what comes near it.
 */
START_TEST(armed_two_seater_answers_no_alarm)
  {
    const int32_t twoSeater = Pm_AircraftIndex("albatros-c3");
    ck_assert_int_ge(twoSeater, 0);
    ck_assert(!Pm_Aircraft(twoSeater)->heavyFighter);

    const GameEntity *enemy = NULL;
    const GameAiPilot *p = Test_AlarmAnswerer(twoSeater, &enemy);

    ck_assert_int_eq(p->defend, 0);
    ck_assert_ptr_eq(p->target, NULL);
  }
END_TEST

/**
 * @brief An escort holds to its station for any alarm, its charge's too, and a fighter with no charge answers: an
 * escort that went to meet the enemy would be passed by it, and leave the bomber to it, and one that answered for
 * another's would leave its own.
 */
START_TEST(bot_escort_holds_to_its_station_for_a_crews_alarm)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    const int32_t fighter = Test_ArmedAircraft();
    const int32_t crewed = Test_CrewedAircraft(fighter);

    // a bomber, and another, a player's, four kilometres to the side of it, which no bot escorts, and an enemy two
    // kilometres from each
    Test_FlightBot(0, &gameTeamList[TEAM_RED], crewed, MakeVec3(0.f, 0.f, 1000.f));
    Test_FlightBot(1, &gameTeamList[TEAM_RED], crewed, MakeVec3(0.f, 4000.f, 1000.f));
    testClients[1].ai = NULL;
    Test_FlightBot(2, &gameTeamList[TEAM_BLUE], fighter, MakeVec3(0.f, 2000.f, 1000.f));
    testClients[2].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);

    // a fighter that escorts the first, and another, a flight of its own, that has none to escort
    GameAiPilot *escort = Test_CoverFighter(3, fighter, MakeVec3(-3000.f, 0.f, 1000.f));
    GameAiPilot *free = Test_CoverFighter(4, fighter, MakeVec3(3000.f, 2000.f, 1000.f));

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;

    for (int32_t round = 0; round < 2; round++) {
      G_Ai_PrepareCommand_Aces(&testClients[3], &cmd);
      G_Ai_PrepareCommand_Aces(&testClients[4], &cmd);
      gameLevel.time += 1000;
    }

    ck_assert_int_eq(escort->escort, 1);
    ck_assert_int_eq(free->escort, 0);

    // the enemy hits the other bomber: the free fighter answers, and the escort keeps to its station
    gameAircraft[1].damage[2] += 10.f;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[3], &cmd);
    G_Ai_PrepareCommand_Aces(&testClients[4], &cmd);

    ck_assert_int_ne(free->defend, 0);
    ck_assert_ptr_eq(free->target, testClients[2].entity);
    ck_assert_int_eq(escort->defend, 0);
    ck_assert_int_eq(escort->escort, 1);

    // it hits the one that the escort escorts: the free fighter answers, and the escort keeps its station
    gameLevel.time += 60000;
    G_Ai_PrepareCommand_Aces(&testClients[3], &cmd);
    G_Ai_PrepareCommand_Aces(&testClients[4], &cmd);
    ck_assert_int_eq(free->defend, 0);

    gameAircraft[0].damage[2] += 10.f;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[3], &cmd);
    G_Ai_PrepareCommand_Aces(&testClients[4], &cmd);

    ck_assert_int_eq(escort->defend, 0);
    ck_assert_int_eq(escort->escort, 1);
    ck_assert_int_ne(free->defend, 0);
    ck_assert_ptr_eq(free->target, testClients[2].entity);
  }
END_TEST

/**
 * @brief A new level forgets the last one's edge: a bot near it turns for the middle, and in a wider level of
 * the same name it flies on.
 */
START_TEST(bot_forgets_the_last_level_edge)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(-7700.f, -1000.f, 1000.f));
    p->flying = p->departed = true;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;
    p->waypoint = MakeVec3(-20000.f, -1000.f, 0.f);

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_float_gt(p->direction.x, -.99f);

    gi.EntityValue = Test_WideChartBounds;
    G_Ai_ClearLevel();

    p->direction = MakeVec3(-1.f, 0.f, 0.f);
    p->waypoint = MakeVec3(-20000.f, -1000.f, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_float_lt(p->direction.x, -.99f);
  }
END_TEST

/**
 * @brief A bot low over the ground holds its bank to what its aircraft turns at without sinking, a heavy
 * bomber gently; high above it, it banks as it likes.
 */
START_TEST(bot_banks_gently_near_the_ground)
  {
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameAi ai;
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;

    for (int32_t i = 0; i < 2; i++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], gotha, MakeVec3(0.f, 0.f, i ? 1000.f : 60.f));
      gi.Trace = Test_TraceGround;
      testClients[0].ai = &ai;
      testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
      testClients[0].ps.pmState.velocity = MakeVec3(-30.f, 0.f, 0.f);
      p->departed = true;

      gameLevel.time += 1000;
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

      if (i) {
        // high above it, it banks as its crew does, which a bomber's is gently, and no more than that
        ck_assert_float_eq_tol(p->bankLimit, Radians(30.f), 1e-5f);
      } else {
        ck_assert_float_gt(p->bankLimit, 0.f);
        ck_assert_float_lt(p->bankLimit, Radians(45.f));
      }
    }
  }
END_TEST

/**
 * @brief A trace that meets a hill ahead of a bot, high above open ground: it hits whatever goes forward along x
 * from where it starts, and nothing that goes down.
 */
static CollisionTrace Test_TraceHillAhead(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {
  return (CollisionTrace) { .fraction = end.x > start.x + 10.f ? .5f : 1.f, .end = end };
}

/**
 * @brief The pilot of an aircraft with a crew banks it no further than its crew's limit, which is less the
 * more of them there are, and wider as it turns from an enemy on its tail or the ground; a scout's pilot is
 * not limited, nor is a heavy fighter's, which a bot flies as one, and the key is all that tells it from the
 * two-seater that is not.
 */
START_TEST(bot_banks_a_crew_gently)
  {
    const int32_t scout = Pm_AircraftIndex("sopwith-camel");
    const int32_t twoSeater = Pm_AircraftIndex("albatros-c3");
    const int32_t bomber = Pm_AircraftIndex("gotha-g5");
    ck_assert_int_ge(scout, 0);
    ck_assert_int_ge(twoSeater, 0);
    ck_assert_int_ge(bomber, 0);

    PMoveAircraft *heavy = (PMoveAircraft *) Pm_Aircraft(twoSeater);
    const bool kept = heavy->heavyFighter;

    const struct {
      const char *name;
      int32_t aircraft;
      bool heavyFighter;
      float height, enemyX;
      float bank;
      bool urgent, clearing, hill;
    } cases[] = {
      { "a scout", scout, false, 1500.f, 0.f, 0.f, false, false, false },
      { "a scout with an enemy on its tail", scout, false, 1500.f, -100.f, 0.f, false, false, false },
      { "a two-seater", twoSeater, false, 1500.f, 0.f, 45.f, false, false, false },
      { "a two-seater with an enemy on its tail", twoSeater, false, 1500.f, -100.f, 60.f, false, false, false },
      { "a two-seater with an enemy ahead of it", twoSeater, false, 1500.f, 100.f, 45.f, false, false, false },
      { "a heavy fighter", twoSeater, true, 1500.f, 0.f, 0.f, false, false, false },
      { "a heavy fighter with an enemy on its tail", twoSeater, true, 1500.f, -100.f, 0.f, false, false, false },
      { "a bomber", bomber, false, 1500.f, 0.f, 30.f, false, false, false },
      { "a bomber with an enemy on its tail", bomber, false, 1500.f, -100.f, 45.f, false, false, false },
      { "a two-seater turning from the ground", twoSeater, false, 100.f, 0.f, 90.f, false, true, false },
      { "a two-seater turning from a hill ahead", twoSeater, false, 1200.f, 0.f, 0.f, false, true, true },
      { "a bomber turning from a hill ahead", bomber, false, 1200.f, 0.f, 0.f, false, true, true },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      heavy->heavyFighter = cases[c].heavyFighter;

      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], cases[c].aircraft, MakeVec3(0.f, 0.f, cases[c].height));
      const int32_t armed = Test_ArmedAircraft();
      if (cases[c].enemyX) {
        Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(cases[c].enemyX, 10.f, cases[c].height));
        testClients[1].ps.pmState.viewAngles = MakeVec3(0.f, cases[c].enemyX < 0.f ? 0.f : 180.f, 0.f);
      } else {
        Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(50000.f, 50000.f, 1500.f));
      }
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_NoKey;
      gi.Bsp = Test_NoBsp;
      gi.Trace = cases[c].hill ? Test_TraceHillAhead : cases[c].height < 1000.f ? Test_TraceGround : Test_OpenTrace;
      testClients[0].ps.pmState.velocity = MakeVec3(60.f, 0.f, 0.f);

      GameAi bot = { .personality = { .skill = .9f } };
      testClients[0].ai = &bot;
      testClients[0].inventory[AMMO_BULLETS] = INT16_MAX;
      gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

      // its gunners are alive, and watch its tail
      for (int32_t i = 0; i < Pm_Aircraft(cases[c].aircraft)->numMounts; i++) {
        gameAircraft[0].gunners[i].health = 100.f;
      }

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      gameLevel.time = 5000;
      p->nextDecision = 0;
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
      testClients[0].ai = NULL;

      ck_assert_msg(p->urgent == cases[c].urgent, "%s: urgent is %d", cases[c].name, p->urgent);
      ck_assert_msg(p->clearing == cases[c].clearing, "%s: clearing is %d", cases[c].name, p->clearing);

      // near the ground, the ground's limit may be the lesser
      if (cases[c].bank == 0.f) {
        ck_assert_msg(p->bankLimit == 0.f, "%s: banks to %g degrees", cases[c].name, Degrees(p->bankLimit));
      } else if (cases[c].height < 1000.f) {
        ck_assert_msg(p->bankLimit > 0.f && p->bankLimit <= Radians(cases[c].bank) + 1e-5f,
                      "%s: banks to %g degrees", cases[c].name, Degrees(p->bankLimit));
      } else {
        ck_assert_msg(fabsf(p->bankLimit - Radians(cases[c].bank)) < 1e-5f, "%s: banks to %g degrees, not %g",
                      cases[c].name, Degrees(p->bankLimit), cases[c].bank);
      }
    }

    heavy->heavyFighter = kept;
  }
END_TEST

/**
 * @brief A bot bombs the enemy's machine guns with bombs aboard, a fighter and a bomber alike, and never
 * strafes them: with its bombs gone, it leaves them.
 */
START_TEST(bot_bombs_a_nest_and_never_strafes_it)
  {
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_RED]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 0.f, 300.f));
    p->flying = p->departed = true;
    testClients[0].inventory[AMMO_BULLETS] = 100;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->strike, 0);

    testClients[0].inventory[AMMO_BOMBS] = 4;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->strike, 1);
    ck_assert_ptr_eq(p->target, &testPieceEntity);

    testClients[0].inventory[AMMO_BOMBS] = 0;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->strike, 0);
    ck_assert_ptr_null(p->target);

    // a bomber, whose pilot has no gun, finds it, too, though it is no battery
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    GameAiPilot *bomber = Test_FlightBot(1, &gameTeamList[TEAM_BLUE], gotha, MakeVec3(1500.f, 0.f, 500.f));
    bomber->flying = bomber->departed = true;
    testClients[1].inventory[AMMO_BOMBS] = 6;
    testClients[1].angles = testClients[1].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[1].ps.pmState.velocity = MakeVec3(-30.f, 0.f, 0.f);
    gameAircraft[1].elevator = gameAircraft[1].ailerons = gameAircraft[1].rudder = 1.f;

    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);

    ck_assert_int_eq(bomber->strike, 1);
    ck_assert_ptr_eq(bomber->target, &testPieceEntity);
  }
END_TEST

/**
 * @brief A bot comes to a balloon that hangs low within a machine gun nest's reach across the line between
 * them, rather than over the nest; to one that hangs above the nest's reach, it flies straight.
 */
START_TEST(bot_comes_to_a_low_balloon_clear_of_a_nest)
  {
    Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"height\" \"150\" }", &gameTeamList[TEAM_BLUE]);
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team2\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const Vec3 balloon = testBalloonEntity.s.origin;
    testPieceEntity.s.origin = MakeVec3(balloon.x + 300.f, balloon.y, 0.f);
    testPieceEntity.absBounds = MakeBox3(testPieceEntity.s.origin, testPieceEntity.s.origin);

    // from beyond the nest, and a little to one side of the line, it flies for that side
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(),
                                    Vec3_Add(balloon, MakeVec3(1000.f, 100.f, 100.f)));
    p->flying = p->departed = true;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_ptr_eq(p->target, &testBalloonEntity);
    ck_assert_float_gt(p->direction.y, .3f);

    // with the nest gone, it flies for the balloon
    gameGroundGuns[0].destroyed = true;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_float_lt(p->direction.x, -.9f);
  }
END_TEST

/**
 * @brief A bot keeps a balloon that is its target though it can not see it, as when it flies out from it
 * by night; an enemy that it sees takes it off the balloon, and so do the balloon's burning and a
 * distance that it could not see it from by day.
 */
START_TEST(bot_keeps_a_balloon_that_it_loses_sight_of)
  {
    GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t armed = Test_ArmedAircraft();
    const Vec3 balloon = testBalloonEntity.s.origin;
    const Vec3 origin = Vec3_Add(balloon, MakeVec3(0.f, -700.f, 0.f));
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, origin);
    ck_assert_ptr_eq(G_Ai_SelectTarget(&testClients[0], p), &testBalloonEntity);

    // night falls, with no flares alight, and it sees no farther than 240 m: one that had not the balloon
    // has it no longer
    static Cvar noEntities;
    sv_maxEntities = &noEntities;
    testLight = 0.f;
    ck_assert_ptr_null(G_Ai_SelectTarget(&testClients[0], p));
    p->target = &testBalloonEntity;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&testClients[0], p), &testBalloonEntity);

    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, Vec3_Add(origin, MakeVec3(150.f, 0.f, 0.f)));
    ck_assert_ptr_eq(G_Ai_SelectTarget(&testClients[0], p), &testEntities[1]);
    gameAircraft[1].fire = true;

    testClients[0].entity->s.origin = Vec3_Add(balloon, MakeVec3(0.f, -3500.f, 0.f));
    ck_assert_ptr_null(G_Ai_SelectTarget(&testClients[0], p));
    testClients[0].entity->s.origin = origin;

    b->state = G_BALLOON_BURNING;
    ck_assert_ptr_null(G_Ai_SelectTarget(&testClients[0], p));
  }
END_TEST

/**
 * @brief A wingman far below its leader climbs toward it no more steeply than its aircraft holds its
 * speed, rather than pitching straight up at it, and stalling.
 */
START_TEST(bot_rejoins_within_its_climb)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t fighter = Test_ArmedAircraft();
    GameAiPilot *leader = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, MakeVec3(0.f, 0.f, 2000.f));
    GameAiPilot *p = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(-100.f, 60.f, 1000.f));
    leader->flying = leader->departed = p->flying = p->departed = true;
    testClients[0].ps.pmState.velocity = testClients[1].ps.pmState.velocity = MakeVec3(25.f, 0.f, 0.f);
    testClients[1].ps.pmState.origin = testClients[1].entity->s.origin;
    gameAircraft[1].elevator = gameAircraft[1].ailerons = gameAircraft[1].rudder = 1.f;
    gameAircraft[1].power = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);

    const PMoveAircraft *a = Pm_Aircraft(fighter);
    const float speed = Pm_ClimbSpeed(a, 1000.f);
    const float limit = Pm_ClimbLimit(&testClients[1].ps.pmState, Vec3_Zero(), speed, Pm_ClimbRate(a, 1000.f, speed, 1.f, 1.f));

    ck_assert_ptr_eq(p->leader, &testClients[0]);
    ck_assert_float_le(p->direction.z, sinf(limit) + .001f);
  }
END_TEST

/**
 * @brief A wingman left far above its leader comes down to it no more steeply than it would after an
 * enemy, and near its never-exceed speed not at all, its throttle closed, and turning gently.
 */
START_TEST(bot_rejoins_within_its_dive)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t fighter = Test_ArmedAircraft();
    GameAiPilot *leader = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, MakeVec3(0.f, 0.f, 1000.f));
    GameAiPilot *p = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, MakeVec3(-100.f, 60.f, 2500.f));
    leader->flying = leader->departed = p->flying = p->departed = true;
    testClients[0].ps.pmState.velocity = testClients[1].ps.pmState.velocity = MakeVec3(25.f, 0.f, 0.f);
    testClients[1].ps.pmState.origin = testClients[1].entity->s.origin;
    gameAircraft[1].elevator = gameAircraft[1].ailerons = gameAircraft[1].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);

    ck_assert_ptr_eq(p->leader, &testClients[0]);
    ck_assert_float_lt(p->direction.z, -.5f);
    ck_assert_float_ge(p->direction.z, -.71f);

    // at that speed, and crossing its leader's heading
    testClients[1].ps.pmState.velocity = MakeVec3(0.f, Pm_Aircraft(fighter)->vne, 0.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);

    ck_assert_float_ge(p->direction.z, -.01f);
    ck_assert_float_eq(p->throttle, 0.f);
    ck_assert_float_gt(p->direction.y / Vec2_Length(Vec3_XY(p->direction)), .96f);
  }
END_TEST

/**
 * @brief A pilot's aggression, which its roster entry gives it, is how far off it fires.
 */
START_TEST(bot_fires_as_far_off_as_its_aggression)
  {
    const int32_t armed = Test_ArmedAircraft();

    // beyond the range at which the cautious fire, and within that at which the reckless do
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1000.f));
    Test_FlightBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(340.f, 0.f, 1000.f));
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    gameLevel.time = 100000;
    p->flying = p->departed = true;
    for (int32_t i = 0; i < 2; i++) {
      testClients[i].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
    }

    testGameAi.personality.aggression = 0.f;
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, testClients[1].entity);
    ck_assert(!p->fire);

    testGameAi.personality.aggression = 1.f;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_ptr_eq(p->target, testClients[1].entity);
    ck_assert(p->fire);
  }
END_TEST

/**
 * @brief A bot turns for home once it has flown the sortie that g_aiSortie asks of it, which a trial of take-offs and
 * landings sets, and not before; with it at 0, it flies on.
 */
START_TEST(bot_turns_for_home_after_its_sortie)
  {
    const int32_t armed = Test_ArmedAircraft();

    const struct {
      float sortie;
      uint32_t flown;
      bool home;
    } cases[] = {
      { 60.f, 20000, false },
      { 60.f, 40000, true },
      { 0.f, 400000, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      memset(gamePilots, 0, sizeof(gamePilots[0]));
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1500.f));
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_ChartBounds;
      gi.Bsp = Test_NoBsp;
      gi.Trace = Test_OpenTrace;

      GameAi bot = { .personality = { .skill = .5f } };
      testClients[0].ai = &bot;
      testClients[0].inventory[AMMO_BULLETS] = testClients[0].inventory[AMMO_FUEL] = INT16_MAX;
      testClients[0].entity->health = testClients[0].entity->maxHealth = 100;
      gameAircraft[0].engine = gameAircraft[0].power = gameAircraft[0].airframe = gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

      g_aiSortie->value = cases[c].sortie;

      gameLevel.time = 500000;
      p->flying = p->departed = p->lifted = true;
      p->liftedTime = gameLevel.time - cases[c].flown;
      testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
      testClients[0].ai = NULL;
      g_aiSortie->value = 0.f;

      ck_assert_msg((p->landing != 0) == cases[c].home, "sortie %g, flown %u: landing %d", cases[c].sortie, cases[c].flown, p->landing);
    }
  }
END_TEST

/**
 * @brief A pilot that has fought for the time that it is given, an enemy within gun range and nothing gained, turns the
 * other way, however it has weaved, and whoever it has turned after; a hit on an enemy, its nose upon one, or a spell out of
 * range of every enemy begins the time again.
 */
START_TEST(pilot_leaves_a_circle_that_gains_nothing)
  {
    const int32_t armed = Test_ArmedAircraft();

    enum { HIT = 1, NOSE = 2, SWAP = 4, FAR = 8 };

    // each segment flies at a rate, in degrees a second, to its left, for as many seconds, and what happens at its start
    typedef struct {
      float rate, seconds;
      int32_t what;
    } Segment;

    const struct {
      const char *name;
      Segment segments[4];
      int32_t move;
      float side;
    } cases[] = {
      { "round and round", { { 20.f, 38.f, 0 } }, 1, -1.f },
      { "a circle that has barely begun", { { 20.f, 20.f, 0 } }, 0, 0.f },
      { "its guns hit", { { 20.f, 19.f, 0 }, { 20.f, 19.f, HIT } }, 0, 0.f },
      { "its nose comes upon its enemy", { { 20.f, 19.f, 0 }, { 20.f, 19.f, NOSE } }, 0, 0.f },
      { "it changes its target", { { 20.f, 19.f, 0 }, { 20.f, 19.f, SWAP } }, 1, 0.f },
      { "it flies straight a while", { { 20.f, 19.f, 0 }, { 0.f, 3.f, 0 }, { 20.f, 19.f, 0 } }, 1, 0.f },
      { "it turns the other way", { { 20.f, 19.f, 0 }, { -20.f, 19.f, 0 } }, 1, 0.f },
      { "it weaves both ways for a minute", { { 20.f, 12.f, 0 }, { -20.f, 12.f, 0 }, { 20.f, 12.f, 0 }, { -20.f, 12.f, 0 } }, 1, 0.f },
      { "it weaves both ways and lands a hit", { { 20.f, 12.f, 0 }, { -20.f, 12.f, 0 }, { 20.f, 12.f, HIT }, { -20.f, 12.f, 0 } }, 0, 0.f },
      { "its enemy is out of range for a while", { { 20.f, 20.f, 0 }, { 20.f, 5.f, FAR }, { 20.f, 20.f, 0 } }, 0, 0.f },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      memset(gamePilots, 0, 3 * sizeof(gamePilots[0]));
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1500.f));
      Test_FlightBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(0.f, 0.f, 1500.f));
      Test_FlightBot(2, &gameTeamList[TEAM_BLUE], armed, MakeVec3(0.f, 0.f, 1500.f));
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_ChartBounds;
      gi.Bsp = Test_NoBsp;
      gi.Trace = Test_TraceGround;

      GameAi bot = { .personality = { .skill = .5f } };
      testClients[0].ai = &bot;
      testClients[1].ai = testClients[2].ai = NULL;
      testClients[0].inventory[AMMO_BULLETS] = testClients[0].inventory[AMMO_FUEL] = INT16_MAX;
      testClients[0].entity->health = testClients[0].entity->maxHealth = 100;
      gameAircraft[0].engine = gameAircraft[0].power = gameAircraft[0].airframe = gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;
      p->flying = p->departed = true;

      // the enemy flies abeam of the bot to its left, as it would in a circle that neither wins
      int32_t move = 0, enemy = 1;
      float yaw = 0.f;

      gameLevel.time = 100000;
      for (size_t i = 0; i < lengthof(cases[c].segments) && !move; i++) {
        const Segment *segment = &cases[c].segments[i];
        if (segment->seconds == 0.f) {
          break;
        }

        if (segment->what & HIT) {
          p->hitTime = gameLevel.time;
        }
        if (segment->what & SWAP) {
          enemy = 2;
        }

        for (float t = 0.f; t < segment->seconds && !move; t += .1f) {
          gameLevel.time += 100;
          yaw += Radians(segment->rate) * .1f;

          const Vec3 track = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
          const Vec3 left = MakeVec3(-sinf(yaw), cosf(yaw), 0.f);
          const Vec3 mine = MakeVec3(0.f, 0.f, 1500.f);

          testClients[0].ps.pmState.velocity = Vec3_Scale(track, 50.f);
          testClients[0].ps.pmState.viewAngles = Vec3_Euler(track);
          testClients[0].entity->s.origin = mine;

          for (int32_t other = 1; other < 3; other++) {
            Vec3 where = MakeVec3(0.f, 0.f, 1500.f + 6000.f);
            if (other == enemy) {
              where = Vec3_Add(mine, Vec3_Scale((segment->what & NOSE) && t == 0.f ? track : left, (segment->what & FAR) ? 1000.f : 150.f));
            }

            testClients[other].ps.pmState.velocity = testClients[0].ps.pmState.velocity;
            testClients[other].ps.pmState.viewAngles = testClients[0].ps.pmState.viewAngles;
            testClients[other].entity->s.origin = where;
          }

          PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
          G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

          move = p->circleMove;
        }
      }
      testClients[0].ai = NULL;

      ck_assert_msg(move == cases[c].move, "%s: left it by %d, not %d", cases[c].name, move, cases[c].move);
      if (cases[c].side < 0.f) {
        ck_assert_float_lt(p->circleSide, 0.f);
      }
    }
  }
END_TEST

/**
 * @brief A pilot that has fought for the time that it is given, and is slow and near the deck, flies straight out of the
 * fight, away from its nearest enemy, rather than turning the other way, which it has not the speed for; it is out of the
 * fight when it has the speed and the height to turn back in from above, or has tried long enough.
 */
START_TEST(pilot_flies_out_of_a_circle_when_slow_and_low)
  {
    const int32_t armed = Test_ArmedAircraft();
    const PMoveAircraft *a = Pm_Aircraft(armed);

    enum { REVERSE = 1, EXTEND = 2 };

    // the height and the speed, as a share of its best climbing speed, that the bot circles at, and then flies at
    const struct {
      const char *name;
      float height, share;
      float thenHeight, thenShare, thenSeconds;
      int32_t move, then;
    } cases[] = {
      { "slow and low", 400.f, 1.f, 400.f, 1.f, 5.f, EXTEND, EXTEND },
      { "slow, just within the margin of the deck", 740.f, 1.f, 740.f, 1.f, 5.f, EXTEND, EXTEND },
      { "slow, just beyond the margin of the deck", 760.f, 1.f, 760.f, 1.f, 9.f, REVERSE, 0 },
      { "slow and high", 1500.f, 1.f, 1500.f, 1.f, 9.f, REVERSE, 0 },
      { "fast and low", 400.f, 2.f, 400.f, 2.f, 9.f, REVERSE, 0 },
      { "out of it, fast and high", 400.f, 1.f, 900.f, 2.f, 1.f, EXTEND, 0 },
      { "fast, but not high", 400.f, 1.f, 400.f, 2.f, 5.f, EXTEND, EXTEND },
      { "high, but not fast", 400.f, 1.f, 900.f, 1.f, 5.f, EXTEND, EXTEND },
      { "it has tried long enough", 400.f, 1.f, 400.f, 1.f, 13.f, EXTEND, 0 },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      memset(gamePilots, 0, 3 * sizeof(gamePilots[0]));
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, cases[c].height));
      Test_FlightBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(0.f, 0.f, cases[c].height));
      Test_FlightBot(2, &gameTeamList[TEAM_BLUE], armed, MakeVec3(0.f, 0.f, cases[c].height));
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_ChartBounds;
      gi.Bsp = Test_NoBsp;
      gi.Trace = Test_TraceGround;

      GameAi bot = { .personality = { .skill = .5f } };
      testClients[0].ai = &bot;
      testClients[1].ai = testClients[2].ai = NULL;
      testClients[0].inventory[AMMO_BULLETS] = testClients[0].inventory[AMMO_FUEL] = INT16_MAX;
      testClients[0].entity->health = testClients[0].entity->maxHealth = 100;
      gameAircraft[0].engine = gameAircraft[0].power = gameAircraft[0].airframe = gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;
      p->flying = p->departed = true;

      const float climb = Pm_ClimbSpeed(a, cases[c].height);

      int32_t move = 0, then = 0;
      float yaw = 0.f, away = 0.f;
      float height = cases[c].height, share = cases[c].share;

      // it circles to its left, its enemy abeam of it, for as long as it takes to be told to leave
      gameLevel.time = 100000;
      for (float t = 0.f; t < 60.f; t += .1f) {
        gameLevel.time += 100;
        yaw += Radians(20.f) * .1f;

        const Vec3 track = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
        const Vec3 left = MakeVec3(-sinf(yaw), cosf(yaw), 0.f);
        const Vec3 mine = MakeVec3(0.f, 0.f, height);

        testClients[0].ps.pmState.velocity = Vec3_Scale(track, share * climb);
        testClients[0].ps.pmState.viewAngles = Vec3_Euler(track);
        testClients[0].entity->s.origin = mine;

        testClients[1].ps.pmState.velocity = testClients[2].ps.pmState.velocity = testClients[0].ps.pmState.velocity;
        testClients[1].ps.pmState.viewAngles = testClients[2].ps.pmState.viewAngles = testClients[0].ps.pmState.viewAngles;
        testClients[1].entity->s.origin = Vec3_Add(mine, Vec3_Scale(left, 150.f));
        testClients[2].entity->s.origin = Vec3_Add(mine, MakeVec3(0.f, 0.f, 6000.f));

        PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
        G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

        move = p->circleMove;
        if (move) {
          away = Vec3_Dot(p->direction, left);
          break;
        }
      }

      // and then it flies as it does
      if (move) {
        height = cases[c].thenHeight;
        share = cases[c].thenShare;

        for (float t = 0.f; t < cases[c].thenSeconds; t += .1f) {
          gameLevel.time += 100;
          yaw += Radians(20.f) * .1f;

          const Vec3 track = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
          const Vec3 left = MakeVec3(-sinf(yaw), cosf(yaw), 0.f);
          const Vec3 mine = MakeVec3(0.f, 0.f, height);

          testClients[0].ps.pmState.velocity = Vec3_Scale(track, share * climb);
          testClients[0].ps.pmState.viewAngles = Vec3_Euler(track);
          testClients[0].entity->s.origin = mine;
          testClients[1].ps.pmState.velocity = testClients[0].ps.pmState.velocity;
          testClients[1].entity->s.origin = Vec3_Add(mine, Vec3_Scale(left, 150.f));
          testClients[2].entity->s.origin = Vec3_Add(mine, MakeVec3(0.f, 0.f, 6000.f));

          PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
          G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
        }
        then = p->circleMove;
      }
      testClients[0].ai = NULL;

      ck_assert_msg(move == cases[c].move, "%s: left it by %d, not %d", cases[c].name, move, cases[c].move);
      ck_assert_msg(then == cases[c].then, "%s: later it is leaving by %d, not %d", cases[c].name, then, cases[c].then);

      // it flies out of the fight away from its enemy, and turns the other way into it
      if (move == EXTEND) {
        ck_assert_msg(away < 0.f, "%s: flies %g toward its enemy", cases[c].name, away);
      }
    }
  }
END_TEST

/**
 * @brief A pilot that is flying out of a fight still breaks from an aircraft that it is about to strike: leaving a circle is
 * no reason to fly into an enemy that closes head-on.
 */
START_TEST(pilot_flying_out_of_a_circle_still_breaks_from_a_collision)
  {
    const int32_t armed = Test_ArmedAircraft();

    for (int32_t extending = 0; extending <= 1; extending++) {
      memset(gamePilots, 0, 3 * sizeof(gamePilots[0]));
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 400.f));
      Test_FlightBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(45.f, 0.f, 400.f));
      Test_FlightBot(2, &gameTeamList[TEAM_BLUE], armed, MakeVec3(0.f, 0.f, 6400.f));
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_ChartBounds;
      gi.Bsp = Test_NoBsp;
      gi.Trace = Test_TraceGround;

      GameAi bot = { .personality = { .skill = .5f } };
      testClients[0].ai = &bot;
      testClients[1].ai = testClients[2].ai = NULL;
      testClients[0].inventory[AMMO_BULLETS] = testClients[0].inventory[AMMO_FUEL] = INT16_MAX;
      testClients[0].entity->health = testClients[0].entity->maxHealth = 100;
      gameAircraft[0].engine = gameAircraft[0].power = gameAircraft[0].airframe = gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;
      p->flying = p->departed = true;

      // the bot flies out of a fight, its speed low, and an enemy closes on it head-on
      gameLevel.time = 100000;
      p->circleTime = gameLevel.time - 100;
      p->circleMove = extending ? 2 : 0;
      p->circleMoveSince = gameLevel.time - 1000;

      testClients[0].ps.pmState.velocity = MakeVec3(25.f, 0.f, 0.f);
      testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 0.f, 0.f);
      testClients[1].ps.pmState.velocity = MakeVec3(-50.f, 0.f, 0.f);
      testClients[1].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
      testClients[0].ai = NULL;

      ck_assert_msg(p->urgent, "extending %d: it does not break from the enemy that closes on it", extending);
      ck_assert_msg(p->breakUntil > gameLevel.time, "extending %d: it makes no break", extending);
    }
  }
END_TEST

/**
 * @brief A flat ground, at the height that `raisedGround` gives.
 */
static float raisedGround;

static CollisionTrace Test_TraceRaisedGround(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  if (start.z < raisedGround) {
    tr.startSolid = true;
    tr.fraction = 0.f;
    tr.end = start;
  } else if (end.z < raisedGround) {
    tr.fraction = (start.z - raisedGround) / (start.z - end.z);
    tr.end = Vec3_Mix(start, end, tr.fraction);
  }

  return tr;
}

/**
 * @brief A pilot with an enemy within range of its guns, close below it and behind it, outside its cone, pulls down
 * at it, as the fight is a circle that its nose must come onto the enemy to win; out of range of its guns, or low,
 * it does not, but holds its height or climbs, to come in above the enemy, as it did.
 */
START_TEST(pilot_pulls_down_at_an_enemy_close_below)
  {
    const int32_t armed = Test_ArmedAircraft();

    const struct {
      const char *name;
      float skill, height, above, enemyX, enemyY;
      bool pullsDown;
    } cases[] = {
      { "an ace, an enemy close below and abeam, 1500 m up", .9f, 1500.f, 1500.f, 40.f, 70.f, true },
      { "an ace, an enemy close below and abeam, 500 m up", .9f, 1500.f, 500.f, 40.f, 70.f, true },
      { "an ace, an enemy close below and abeam, 400 m up", .9f, 1500.f, 400.f, 40.f, 70.f, false },
      { "a new pilot, an enemy close below and abeam, 1500 m up", .1f, 1500.f, 1500.f, 40.f, 70.f, false },
      { "an ace, an enemy below and abeam, out of range of its guns", .9f, 1500.f, 1500.f, 100.f, 600.f, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      memset(gamePilots, 0, 2 * sizeof(gamePilots[0]));
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, cases[c].height));
      testGameAi.personality.skill = cases[c].skill;
      Test_FlightBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(cases[c].enemyX, cases[c].enemyY, cases[c].height - 60.f));
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_ChartBounds;
      gi.Bsp = Test_NoBsp;
      gi.Trace = Test_TraceRaisedGround;
      raisedGround = cases[c].height - cases[c].above;

      gameLevel.time = 100000;
      gameAircraft[1].fireTime = gameLevel.time;
      p->flying = p->departed = true;
      p->target = NULL;
      for (int32_t i = 0; i < 2; i++) {
        testClients[i].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
        gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
      }

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

      ck_assert_msg(p->target == testClients[1].entity, "%s: no target", cases[c].name);
      if (cases[c].pullsDown) {
        ck_assert_msg(p->direction.z < -.1f, "%s: direction.z %.2f", cases[c].name, p->direction.z);
      } else {
        ck_assert_msg(p->direction.z > -.05f, "%s: direction.z %.2f", cases[c].name, p->direction.z);
      }
    }
  }
END_TEST

/**
 * @brief A pilot closing fast on the enemy that it hunts breaks off sooner than a slow one, and to the side that
 * passes astern of the enemy, rather than across its nose.
 */
START_TEST(pilot_breaks_off_a_fast_close_astern)
  {
    const int32_t armed = Test_ArmedAircraft();

    const struct {
      const char *name;
      float speed, enemyHeading;
      bool breaks, astern;
    } cases[] = {
      { "a fast closer, the enemy flying to the left", 150.f, 90.f, true, true },
      { "a fast closer, the enemy flying to the right", 150.f, -90.f, true, true },
      { "a slow closer at the same range", 40.f, 90.f, false, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      memset(gamePilots, 0, 2 * sizeof(gamePilots[0]));
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1500.f));
      Test_FlightBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(100.f, 90.f, 1500.f));
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_ChartBounds;
      gi.Bsp = Test_NoBsp;
      gi.Trace = Test_OpenTrace;

      GameAi bot = { .personality = { .skill = .9f } };
      testClients[0].ai = &bot;
      testClients[0].inventory[AMMO_BULLETS] = testClients[0].inventory[AMMO_FUEL] = INT16_MAX;
      testClients[0].entity->health = testClients[0].entity->maxHealth = 100;
      gameAircraft[0].engine = gameAircraft[0].power = gameAircraft[0].airframe = gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

      gameLevel.time = 100000;
      p->flying = p->departed = true;
      testClients[0].ps.pmState.velocity = MakeVec3(cases[c].speed, 0.f, 0.f);

      // the enemy flies across, to its left or its right
      testClients[1].ps.pmState.viewAngles = MakeVec3(0.f, cases[c].enemyHeading, 0.f);
      testClients[1].ps.pmState.velocity = Vec3_Scale(Vec3_Normalize(MakeVec3(0.f, cases[c].enemyHeading > 0.f ? 1.f : -1.f, 0.f)), 20.f);
      gameAircraft[1].fireTime = gameLevel.time;

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
      testClients[0].ai = NULL;

      ck_assert_msg(p->target == testClients[1].entity, "%s: no target", cases[c].name);

      const bool breaks = p->direction.z > .3f;
      ck_assert_msg(breaks == cases[c].breaks, "%s: direction %.2f %.2f %.2f", cases[c].name, p->direction.x, p->direction.y, p->direction.z);

      // astern of the enemy is against the way that it flies
      if (cases[c].astern) {
        ck_assert_msg(p->direction.y * (cases[c].enemyHeading > 0.f ? 1.f : -1.f) < -.3f, "%s: direction %.2f %.2f %.2f",
                      cases[c].name, p->direction.x, p->direction.y, p->direction.z);
      }
    }
  }
END_TEST

/**
 * @brief An ace judges the pilot that turns toward its path by the turn that it makes, and breaks away from it where
 * a straight line would miss it by far; a new pilot, who carries on no turn, flies on.
 */
START_TEST(ace_avoids_a_pilot_turning_into_its_path)
  {
    const int32_t armed = Test_ArmedAircraft();

    const struct {
      const char *name;
      float skill, turn;
      bool breaks;
    } cases[] = {
      { "an ace, the other turning", .9f, -.5f, true },
      { "an ace, the other flying straight", .9f, 0.f, false },
      { "a new pilot, the other turning", .1f, -.5f, false },
    };

    for (size_t c = 0; c < lengthof(cases); c++) {
      memset(gamePilots, 0, 2 * sizeof(gamePilots[0]));
      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1500.f));
      Test_FlightBot(1, &gameTeamList[TEAM_RED], armed, MakeVec3(120.f, 60.f, 1500.f));
      gi.Worldspawn = Test_NoWorldspawn;
      gi.EntityValue = Test_ChartBounds;
      gi.Bsp = Test_NoBsp;
      gi.Trace = Test_OpenTrace;

      GameAi bot = { .personality = { .skill = cases[c].skill } };
      testClients[0].ai = &bot;
      testClients[0].inventory[AMMO_BULLETS] = testClients[0].inventory[AMMO_FUEL] = INT16_MAX;
      testClients[0].entity->health = testClients[0].entity->maxHealth = 100;
      gameAircraft[0].engine = gameAircraft[0].power = gameAircraft[0].airframe = gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

      gameLevel.time = 100000;
      p->flying = p->departed = true;
      testClients[0].ps.pmState.velocity = MakeVec3(60.f, 0.f, 0.f);
      testClients[1].ps.pmState.velocity = MakeVec3(0.f, -60.f, 0.f);

      // the other turns hard, toward the bot's path, as its last moves show
      gamePilots[1].turn = MakeVec3(0.f, 0.f, cases[c].turn);
      gamePilots[1].lastVelocity = testClients[1].ps.pmState.velocity;
      gamePilots[1].turnTime = gameLevel.time;
      gamePilots[0].turnTime = gameLevel.time;

      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
      testClients[0].ai = NULL;

      ck_assert_msg((p->breakUntil > gameLevel.time) == cases[c].breaks, "%s: breakUntil %u", cases[c].name, p->breakUntil);
    }
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameAiTests(TCase *tcase) {

  tcase_add_test(tcase, bot_leader_escorts_a_crew);
  tcase_add_test(tcase, bot_flight_forms_up_as_large_as_its_crews);
  tcase_add_test(tcase, bot_looks_behind_by_its_awareness);
  tcase_add_test(tcase, bot_skirts_a_cloud_across_its_course);
  tcase_add_test(tcase, bot_is_lost_in_a_cloud);
  tcase_add_test(tcase, bot_breaks_for_a_cloud_only_when_chased);
  tcase_add_test(tcase, bot_looks_back_at_its_tail);
  tcase_add_test(tcase, novice_panics_under_the_guns);
  tcase_add_test(tcase, bot_fires_as_far_off_as_its_aggression);
  tcase_add_test(tcase, bot_climbs_away_from_the_edge);
  tcase_add_test(tcase, bot_attacks_a_balloon_in_passes);
  tcase_add_test(tcase, bot_climbs_out_away_from_a_hill);
  tcase_add_test(tcase, bot_turns_early_from_a_hill);
  tcase_add_test(tcase, bots_of_a_field_take_off_alike);
  tcase_add_test(tcase, bot_strafes_a_field_gun_in_passes);
  tcase_add_test(tcase, bot_holds_the_gun_that_it_strikes);
  tcase_add_test(tcase, bot_strafes_an_aircraft_on_the_ground);
  tcase_add_test(tcase, bot_strafes_an_enemy_vehicle);
  tcase_add_test(tcase, bot_drops_its_bombs_when_attacked);
  tcase_add_test(tcase, bots_share_out_the_balloons);
  tcase_add_test(tcase, bot_flies_to_a_sign_in_the_sky);
  tcase_add_test(tcase, bots_share_out_the_signs);
  tcase_add_test(tcase, old_fire_is_no_sign);
  tcase_add_test(tcase, fire_is_seen_when_it_is_fired);
  tcase_add_test(tcase, bot_going_home_holds_no_sign);
  tcase_add_test(tcase, armed_two_seater_fights_only_at_its_elbow);
  tcase_add_test(tcase, free_armed_two_seater_bombs_the_artillery);
  tcase_add_test(tcase, bots_come_to_the_aid_of_a_crew_shot_at);
  tcase_add_test(tcase, bot_stays_on_the_attacker_of_a_crew_between_passes);
  tcase_add_test(tcase, heavy_fighter_answers_an_alarm);
  tcase_add_test(tcase, armed_two_seater_answers_no_alarm);
  tcase_add_test(tcase, bot_escort_holds_to_its_station_for_a_crews_alarm);
  tcase_add_test(tcase, bot_forgets_the_last_level_edge);
  tcase_add_test(tcase, bot_banks_gently_near_the_ground);
  tcase_add_test(tcase, bot_banks_a_crew_gently);
  tcase_add_test(tcase, bot_bombs_a_nest_and_never_strafes_it);
  tcase_add_test(tcase, bot_comes_to_a_low_balloon_clear_of_a_nest);
  tcase_add_test(tcase, bot_keeps_a_balloon_that_it_loses_sight_of);
  tcase_add_test(tcase, bot_rejoins_within_its_climb);
  tcase_add_test(tcase, bot_rejoins_within_its_dive);
  tcase_add_test(tcase, bot_turns_for_home_after_its_sortie);
  tcase_add_test(tcase, pilot_leaves_a_circle_that_gains_nothing);
  tcase_add_test(tcase, pilot_flies_out_of_a_circle_when_slow_and_low);
  tcase_add_test(tcase, pilot_flying_out_of_a_circle_still_breaks_from_a_collision);
  tcase_add_test(tcase, pilot_pulls_down_at_an_enemy_close_below);
  tcase_add_test(tcase, pilot_breaks_off_a_fast_close_astern);
  tcase_add_test(tcase, ace_avoids_a_pilot_turning_into_its_path);
}
