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
 * @brief Tests of when a bot goes home, and of how it comes down.
 */

/**
 * @brief A bot hunts an enemy aircraft that it sees, but leaves one that burns to burn, and hunts it again
 * if a dive blows its fire out.
 */
START_TEST(bot_leaves_a_burning_aircraft)
  {
    const int32_t armed = Test_ArmedAircraft();
    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], armed, MakeVec3(0.f, 0.f, 1000.f));
    Test_CloudBot(1, &gameTeamList[TEAM_BLUE], armed, MakeVec3(300.f, 0.f, 1000.f));

    ck_assert_ptr_eq(G_Ai_SelectTarget(&testClients[0], p), &testEntities[1]);

    gameAircraft[1].fire = true;
    ck_assert_ptr_null(G_Ai_SelectTarget(&testClients[0], p));

    gameAircraft[1].fire = false;
    ck_assert_ptr_eq(G_Ai_SelectTarget(&testClients[0], p), &testEntities[1]);
  }
END_TEST

/**
 * @brief A bot turns for home while it has the fuel to get there.
 */
START_TEST(bot_goes_home_low_on_fuel)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 0.f, 1000.f));
    p->flying = p->departed = true;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

    // with most of an hour in its tank, it goes on
    const PMoveAircraft *a = Pm_Aircraft(gameAircraft[0].index);
    const float burn = 10.f * a->powerplant->fuelBurn * a->power / 3600.f;
    testClients[0].inventory[AMMO_FUEL] = (int32_t) (burn * 3000.f);
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_int_eq(p->landing, G_AI_LANDING_NONE);

    // with little more than it needs to get home, it turns for it
    testClients[0].inventory[AMMO_FUEL] = (int32_t) (burn * 200.f);
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
  }
END_TEST

/**
 * @brief A damaged bot turns for home however low over the ground it is, while it climbs away from it.
 */
START_TEST(bot_turns_home_when_low)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(1500.f, 0.f, 60.f));
    gi.Trace = Test_TraceGround;
    p->flying = p->departed = true;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 180.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(-40.f, 0.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;
    gameAircraft[0].engine = .42f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
    ck_assert_float_gt(p->direction.z, 0.f);
  }
END_TEST

/**
 * @brief A bot with a round left to its guns fights on; with none, it turns for home, and turns on no enemy at
 * its elbow.
 */
START_TEST(bot_goes_home_with_empty_guns)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t se5a = Pm_AircraftIndex("raf-se5a");
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], se5a, MakeVec3(1500.f, 0.f, 1000.f));
    Test_Heading(0, p);

    Test_Flier(1, &gameTeamList[TEAM_RED], MakeVec3(1300.f, 0.f, 1000.f), MakeVec3(-40.f, 0.f, 0.f));
    gameAircraft[1].index = se5a;
    testClients[1].entity->health = 100;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

    testClients[0].inventory[AMMO_BULLETS] = 1;
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_int_eq(p->landing, G_AI_LANDING_NONE);
    ck_assert_ptr_eq(p->target, testClients[1].entity);

    testClients[0].inventory[AMMO_BULLETS] = 0;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
    ck_assert_ptr_null(p->target);
  }
END_TEST

/**
 * @brief A two-seater with no round left to its pilot goes home, though its gunner lives; a bomber, whose pilot
 * has no gun, is not sent home.
 */
START_TEST(bot_with_a_gunner_goes_home_with_empty_guns)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const int32_t strutter = Pm_AircraftIndex("sopwith-strutter");
    ck_assert_int_gt(Pm_Aircraft(strutter)->numGuns, 0);
    ck_assert_int_gt(Pm_Aircraft(strutter)->numMounts, 0);

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], strutter, MakeVec3(1500.f, 0.f, 1000.f));
    Test_Heading(0, p);
    testClients[0].inventory[AMMO_BULLETS] = 0;
    gameAircraft[0].gunners[0].health = PM_GUNNER_HEALTH;

    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    GameAiPilot *bomber = Test_FlightBot(1, &gameTeamList[TEAM_BLUE], gotha, MakeVec3(1500.f, 2000.f, 1000.f));
    Test_Heading(1, bomber);
    ck_assert_int_eq(testClients[1].inventory[AMMO_BULLETS], 0);

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);
    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
    ck_assert_int_eq(bomber->landing, G_AI_LANDING_NONE);
  }
END_TEST

/**
 * @brief A fighter with empty guns and bombs aboard flies to bomb an enemy's gun, as a bomber does, and goes
 * home once there is none to bomb.
 */
START_TEST(bot_with_empty_guns_bombs_before_it_goes_home)
  {
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_RED]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Pm_AircraftIndex("raf-se5a"), MakeVec3(1500.f, 0.f, 500.f));
    Test_Heading(0, p);
    testClients[0].inventory[AMMO_BULLETS] = 0;
    testClients[0].inventory[AMMO_BOMBS] = 4;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 5000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_int_eq(p->landing, G_AI_LANDING_NONE);
    ck_assert_int_eq(p->strike, 1);
    ck_assert_ptr_eq(p->target, &testPieceEntity);

    gameNumGroundGuns = 0;
    gameLevel.time += 1000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
  }
END_TEST

/**
 * @brief A bot on its way home is in no flight and hunts nothing, however often it decides, and no teammate
 * counts on it: a damaged wingman does not go on holding a place in its flight, or one of the two that may hunt
 * a balloon.
 */
START_TEST(bot_going_home_leads_follows_and_answers_nothing)
  {
    Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);

    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    const Vec3 start = Vec3_Add(testBalloonEntity.s.origin, MakeVec3(-5000.f, 0.f, 0.f));
    const int32_t fighter = Test_ArmedAircraft();

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], fighter, start);
    GameAiPilot *leader = Test_FlightBot(1, &gameTeamList[TEAM_RED], fighter, Vec3_Add(start, MakeVec3(100.f, 100.f, 0.f)));

    for (int32_t i = 0; i < 2; i++) {
      gamePilots[i].flying = gamePilots[i].departed = true;
      testClients[i].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      gameAircraft[i].elevator = gameAircraft[i].ailerons = gameAircraft[i].rudder = 1.f;
    }

    // the balloon is too far to be seen, and no flare lights it
    static Cvar noEntities = { .integer = 0 };
    sv_maxEntities = &noEntities;

    // its engine is hit, and it was flying on the other, and hunting
    gameAircraft[0].engine = .42f;
    p->leader = &testClients[1];
    p->hunt = 1;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 60000;

    for (int32_t i = 0; i < 3; i++) {
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
      G_Ai_PrepareCommand_Aces(&testClients[1], &cmd);

      ck_assert_int_ne(p->landing, G_AI_LANDING_NONE);
      ck_assert_ptr_null(p->leader);
      ck_assert_int_eq(p->hunt, 0);
      ck_assert_int_eq(p->patrol, 0);
      ck_assert_int_eq(p->escort, 0);
      ck_assert_int_eq(p->defend, 0);
      ck_assert_int_eq(p->strike, 0);

      // and the whole one hunts, flying on no one that goes home
      ck_assert_ptr_null(leader->leader);
      ck_assert_int_eq(leader->hunt, 1);

      gameLevel.time += 1000;
    }
  }
END_TEST

/**
 * @brief Readies the client's bot to fly the aircraft over flat ground at z = 0, from `origin`, along +y at
 * `speed`, with its engine, its controls and its airframe whole, and nothing on its mind.
 */
static GameAiPilot *Test_LandingBot(int32_t aircraft, const Vec3 origin, float speed) {

  const PMoveAircraft *a = Pm_Aircraft(aircraft);
  static GameAi ai;

  memset(&gamePilots[0], 0, sizeof(gamePilots[0]));
  GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], aircraft, origin);
  p->flying = p->departed = true;

  GameClient *cl = &testClients[0];
  cl->ai = &ai;
  cl->inventory[AMMO_FUEL] = 1000;
  cl->entity->dead = false;
  cl->ps.pmState = (PMoveState) { .type = PM_NORMAL };
  cl->ps.pmState.params.gravity = PM_GRAVITY;
  cl->ps.pmState.params.bounds = a->bounds;
  cl->angles = cl->ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);
  cl->ps.pmState.velocity = MakeVec3(0.f, speed, 0.f);

  gameAircraft[0] = (GameAircraftState) {
    .index = aircraft,
    .rpm = a->rpm,
    .temperature = .5f * (a->temperatureMin + a->temperatureMax),
    .engine = 1.f,
    .power = 1.f,
    .elevator = 1.f,
    .ailerons = 1.f,
    .rudder = 1.f,
    .airframe = 1.f,
    .magnetos = true,
  };

  return p;
}

/**
 * @brief Flies the client's bot over flat ground, a command a frame, as the server moves it, until it is down
 * and still, or has crashed, or ten minutes have gone.
 * @return True if it is down and whole.
 */
static bool Test_BotComesDown(const PMoveAircraft *a) {

  GameClient *cl = &testClients[0];

  gi.Trace = Test_TraceGround;
  gi.PointContents = Test_PointContents;
  gi.BoxContents = Test_BoxContents;
  Test_Flood(-FLT_MAX);

  G_WriteAircraftStats(cl);
  cl->ps.stats[STAT_HEALTH] = cl->entity->health;
  gameLevel.time = 10000;

  for (int32_t i = 0; i < 900 * 1000 / QUETOO_TICK_MILLIS; i++) {
    gameLevel.time += QUETOO_TICK_MILLIS;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    G_Ai_PrepareCommand_Aces(cl, &cmd);

    // the server takes the controls from the command, which the next one moves on from
    gameAircraft[cl->ps.client].controls = Pm_Controls(&cmd);

    PMove pm = {
      .s = cl->ps.pmState,
      .cmd = cmd,
      .stats = cl->ps.stats,
      .bounds = a->bounds,
      .Trace = Test_TraceFloor,
      .PointContents = Test_PointContents,
      .BoxContents = Test_BoxContents,
    };
    pm.s.origin = cl->entity->s.origin;

    Pm_SetWindTime(gameLevel.time);
    Pm_Move(&pm);

    cl->ps.pmState = pm.s;
    cl->entity->s.origin = pm.s.origin;
    cl->entity->s.angles = pm.s.viewAngles;
    cl->entity->velocity = pm.s.velocity;

    if (pm.s.flags & PMF_CRASHED) {
      return false;
    }
    if ((pm.s.flags & PMF_ON_GROUND) && Vec3_Length(pm.s.velocity) < 3.f) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Every aeroplane whose engine stops at 300 m over flat ground comes down on it whole.
 */
START_TEST(bot_comes_down_whole_with_a_dead_engine)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      Test_LandingBot(i, MakeVec3(0.f, -6000.f, 300.f), Pm_ClimbSpeed(a, 300.f));
      gameAircraft[0].engine = gameAircraft[0].power = 0.f;

      ck_assert_msg(Test_BotComesDown(a), "%s did not come down whole", a->name);
    }
  }
END_TEST

/**
 * @brief Every aeroplane with its elevator half shot away, on its final, lands whole.
 */
START_TEST(bot_lands_with_a_damaged_elevator)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      GameAiPilot *p = Test_LandingBot(i, MakeVec3(0.f, -1200.f, 105.f), 1.35f * a->stallSpeed);
      gameAircraft[0].elevator = .4f;

      p->landing = G_AI_LANDING_FINAL;
      p->approach = MakeVec3(0.f, 1.f, 0.f);
      p->touchdown = Vec3_Zero();

      ck_assert_msg(Test_BotComesDown(a), "%s did not land whole", a->name);
    }
  }
END_TEST

/**
 * @brief Flat ground, and a hangar in the way of a run over it toward the west.
 */
static CollisionTrace Test_TraceHangarWest(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = Test_TraceGround(start, end, bounds, skip, contents);

  if (start.z == end.z && end.x < start.x) {
    tr.fraction = .5f;
    tr.end = Vec3_Mix(start, end, tr.fraction);
  }

  return tr;
}

/**
 * @brief With no wind, a bot lands from the side it comes on, unless its final would then start off the map, as
 * from that side of a field near the edge, or a hangar would stand in the way of its roll out: it lands the other way.
 */
START_TEST(bot_lands_from_within_the_map)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameEntity field;
    field = (GameEntity) { .inUse = true };
    memset(gameAerodromes, 0, sizeof(gameAerodromes));
    gameAerodromes[0].entity = &field;
    gameNumAerodromes = 1;

    // in the middle of the map, and by its eastern edge, coming on each from the east
    const float middles[] = { 0.f, 6500.f };
    for (int32_t i = 0; i < 2; i++) {
      field.absBounds = MakeBox3(MakeVec3(middles[i] - 400.f, -100.f, 0.f), MakeVec3(middles[i] + 400.f, 100.f, 10.f));

      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(middles[i] + 700.f, 0.f, 800.f));
      memset(p, 0, sizeof(*p));
      gi.Trace = Test_TraceGround;

      ck_assert(G_Ai_LandHome(&testClients[0]));
      ck_assert_float_eq(p->approach.x, i ? 1.f : -1.f);
      ck_assert_float_gt((p->touchdown.x - middles[i]) * p->approach.x, -400.f);
    }

    // coming from the east again, but with a hangar at the western end
    field.absBounds = MakeBox3(MakeVec3(-400.f, -100.f, 0.f), MakeVec3(400.f, 100.f, 10.f));
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(700.f, 0.f, 800.f));
    memset(p, 0, sizeof(*p));
    gi.Trace = Test_TraceHangarWest;

    ck_assert(G_Ai_LandHome(&testClients[0]));
    ck_assert_float_eq(p->approach.x, 1.f);

    testClients[0].ai = NULL;
  }
END_TEST

/**
 * @brief The height of the ground that `Test_TraceTerrain` traces.
 */
static float (*testTerrain)(float x, float y);

/**
 * @brief The ground at the heights of `testTerrain`: a trace stops near where it goes beneath it.
 */
static CollisionTrace Test_TraceTerrain(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  for (int32_t i = 0; i <= 8000; i++) {
    const Vec3 point = Vec3_Mix(start, end, i / 8000.f);
    if (point.z < testTerrain(point.x, point.y)) {
      tr.startSolid = i == 0;
      tr.fraction = i / 8000.f;
      tr.end = point;
      break;
    }
  }

  return tr;
}

/**
 * @brief A hill in the way of a final from the east, and another from the west too, about the first field.
 */
static float Test_HillEast(float x, float y) {
  return x > 600.f && x < 1500.f && y < 1000.f ? 200.f : 0.f;
}

static float Test_HillsBoth(float x, float y) {
  return fabsf(x) > 600.f && fabsf(x) < 1500.f && y < 1000.f ? 200.f : 0.f;
}

/**
 * @brief A hill in the way of a final from the east, and a shed at the east end of the first field, where a
 * landing from the west would roll into it.
 */
static float Test_HillAndShed(float x, float y) {
  return x > 330.f && x < 390.f && y < 1000.f ? 30.f : Test_HillEast(x, y);
}

/**
 * @brief The east end of the first field standing a little above the rest, as a sloping field does, which a
 * glide from the east meets as it flares.
 */
static float Test_RisingEnd(float x, float y) {
  return x > 340.f && x < 600.f && y < 1000.f ? 10.f : 0.f;
}

/**
 * @brief Ground that stands too high to come down to a final 1.8 km out, but not one 2.4 km out.
 */
static float Test_Highlands(float x, float y) {
  return fabsf(x) > 1500.f ? 80.f : 0.f;
}

/**
 * @brief A bot lands at a field from where its final is clear of the ground: from the other end of its runway,
 * or at another field, rather than into a hill; further out, where the ground stands high; and where no field
 * has a clear one, at the nearest all the same. It does not turn about to roll out into a shed.
 */
START_TEST(bot_keeps_its_final_clear_of_the_ground)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameEntity fields[2];
    fields[0] = (GameEntity) { .inUse = true, .absBounds = MakeBox3(MakeVec3(-400.f, -100.f, 0.f), MakeVec3(400.f, 100.f, 10.f)) };
    fields[1] = (GameEntity) { .inUse = true, .absBounds = MakeBox3(MakeVec3(-400.f, 2900.f, 0.f), MakeVec3(400.f, 3100.f, 10.f)) };
    memset(gameAerodromes, 0, sizeof(gameAerodromes));
    gameAerodromes[0].entity = &fields[0];
    gameAerodromes[1].entity = &fields[1];

    // it comes from the east, and would land from there; with each, how many fields there are, the field it
    // takes, the heading of its approach, and how far out its final starts
    static const struct {
      float (*terrain)(float x, float y);
      int32_t numFields, field;
      float heading, range;
    } cases[] = {
      { Test_HillEast, 2, 0, 1.f, 1800.f },
      { Test_HillsBoth, 2, 1, -1.f, 1800.f },
      { Test_HillsBoth, 1, 0, -1.f, 1800.f },
      { Test_Highlands, 2, 0, -1.f, 2400.f },
      { Test_RisingEnd, 2, 0, -1.f, 1800.f },
      { Test_HillAndShed, 2, 1, -1.f, 1800.f },
      { Test_HillAndShed, 1, 0, -1.f, 1800.f },
    };

    for (size_t i = 0; i < lengthof(cases); i++) {
      gameNumAerodromes = cases[i].numFields;
      testTerrain = cases[i].terrain;

      GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(700.f, 0.f, 800.f));
      memset(p, 0, sizeof(*p));
      gi.Trace = Test_TraceTerrain;

      ck_assert(G_Ai_LandHome(&testClients[0]));
      ck_assert_float_eq_tol(p->touchdown.y, cases[i].field * 3000.f, 1.f);
      ck_assert_float_eq(p->approach.x, cases[i].heading);
      ck_assert_float_eq_tol(p->finalRange, cases[i].range, 1.f);
    }

    testClients[0].ai = NULL;
  }
END_TEST

/**
 * @brief A bot sent home from high over its field turns out to its approach, comes down, and lands, whatever it
 * flies, the heavy bombers too.
 */
START_TEST(bot_lands_from_over_its_field)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);
      GameAiPilot *p = Test_LandingBot(i, MakeVec3(600.f, 0.f, 1200.f), 1.5f * a->stallSpeed);

      p->landing = G_AI_LANDING_JOIN;
      p->approach = MakeVec3(0.f, 1.f, 0.f);
      p->touchdown = Vec3_Zero();
      p->finalRange = 1800.f;

      ck_assert_msg(Test_BotComesDown(a), "%s did not land whole", a->name);
    }
  }
END_TEST

/**
 * @brief A bot that comes to its field from far out, and fast, slows before its final, and so stops on it, with
 * its rounds aboard, as one that goes home more often has them than not.
 */
START_TEST(bot_slows_before_its_final)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    // from far out and to one side, and from nearer, higher and faster still
    static const float starts[][4] = { { 900.f, -3500.f, 500.f, 2.f }, { 0.f, -2600.f, 600.f, 2.5f } };

    for (size_t s = 0; s < lengthof(starts); s++) {
      Test_ForEachAeroplane(i) {
        const PMoveAircraft *a = Pm_Aircraft(i);
        GameAiPilot *p = Test_LandingBot(i, MakeVec3(starts[s][0], starts[s][1], starts[s][2]),
                                         starts[s][3] * a->stallSpeed);

        p->landing = G_AI_LANDING_JOIN;
        p->approach = MakeVec3(0.f, 1.f, 0.f);
        p->touchdown = Vec3_Zero();
        p->finalRange = 1800.f;

        ck_assert_msg(Test_BotComesDown(a), "%s did not land whole", a->name);

        // a field is 750 m, and it touches down aiming well in along it
        const float past = Vec3_Dot(testClients[0].entity->s.origin, p->approach);
        ck_assert_msg(past < 650.f, "%s stopped %.0f m past its aim point", a->name, past);
      }
    }
  }
END_TEST

/**
 * @brief A bot whose engine stops over flat ground glides down to land on it ahead, rather than flying on.
 */
START_TEST(bot_glides_down_with_a_dead_engine)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameAi ai;
    GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 300.f));
    gi.Trace = Test_TraceGround;
    testClients[0].ai = &ai;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);
    // at its climbing speed, faster than which it would hold its height a while to slow
    testClients[0].ps.pmState.velocity = MakeVec3(0.f, Pm_ClimbSpeed(Pm_Aircraft(Test_ArmedAircraft()), 300.f), 0.f);
    gameAircraft[0].engine = 0.f;
    p->flying = p->departed = true;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert(p->forced);
    ck_assert_int_eq(p->landing, G_AI_LANDING_FINAL);
    ck_assert_float_gt(p->touchdown.y, 1000.f);
    ck_assert_float_lt(fabsf(p->touchdown.z), 2.f);
    ck_assert_float_lt(p->direction.z, 0.f);
  }
END_TEST

/**
 * @brief A bot whose engine is too weak to hold its aircraft up, with no field to glide to, puts down where it
 * can; one whose engine holds it up flies on.
 */
START_TEST(bot_puts_down_too_weak_to_stay_up)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    static GameAi ai;
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;

    for (int32_t i = 0; i < 2; i++) {
      GameAiPilot *p = Test_CloudBot(0, &gameTeamList[TEAM_RED], gotha, MakeVec3(0.f, 0.f, 200.f));
      gi.Trace = Test_TraceGround;
      testClients[0].ai = &ai;
      testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 90.f, 0.f);
      testClients[0].ps.pmState.velocity = MakeVec3(0.f, Pm_ClimbSpeed(Pm_Aircraft(gotha), 200.f), 0.f);
      gameAircraft[0].engine = i ? 1.f : .45f;
      p->flying = p->departed = true;
      p->forced = false;
      p->landing = G_AI_LANDING_NONE;

      gameLevel.time += 1000;
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

      ck_assert_int_eq(p->forced, i == 0);
    }
  }
END_TEST

/**
 * @brief A bot on its way home comes down below the deck as it nears its field, so as to turn onto its final,
 * rather than circle there too high to land.
 */
START_TEST(bot_comes_down_as_it_nears_home)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;

    // its final starts 1.8 km west of where it touches down, and it is a kilometre north of there, at the deck
    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(-1800.f, 1000.f, 600.f));
    p->flying = p->departed = true;
    p->landing = G_AI_LANDING_JOIN;
    p->touchdown = Vec3_Zero();
    p->approach = MakeVec3(1.f, 0.f, 0.f);
    p->finalRange = 1800.f;
    gi.Trace = Test_TraceGround;
    testClients[0].ps.pmState.origin = testClients[0].entity->s.origin;
    testClients[0].angles = testClients[0].ps.pmState.viewAngles = MakeVec3(0.f, 270.f, 0.f);
    testClients[0].ps.pmState.velocity = MakeVec3(0.f, -40.f, 0.f);
    gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameLevel.time = 10000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);

    ck_assert_float_lt(p->direction.z, -.02f);
  }
END_TEST

/**
 * @brief A bot down with no fuel gives up its aircraft, as a pilot may, once it has sat a while with no enemy
 * near: no one is credited, and it counts no death.
 */
START_TEST(bot_gives_up_a_stranded_aircraft)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;
    gi.LinkEntity = Test_LinkEntity;
    gi.BroadcastPrint = Test_BroadcastPrint;

    Test_CloudBot(1, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), MakeVec3(300.f, 0.f, 200.f));

    GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_BLUE], Test_ArmedAircraft(), MakeVec3(0.f, 0.f, 1.f));
    p->flying = p->departed = true;
    testClients[0].ps.pmState.flags = PMF_ON_GROUND;
    testClients[0].inventory[AMMO_FUEL] = 0;
    testClients[0].persistent.deaths = 0;

    PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

    // with an enemy near, it sits, however long
    for (gameLevel.time = 10000; gameLevel.time <= 60000; gameLevel.time += 5000) {
      G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
      ck_assert(!G_IsBetweenFlights(&testClients[0]));
    }

    // with none, after a while, it gives it up
    testClients[1].entity->s.origin = MakeVec3(5000.f, 0.f, 200.f);
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert(!G_IsBetweenFlights(&testClients[0]));

    gameLevel.time += 31000;
    G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
    ck_assert(G_IsBetweenFlights(&testClients[0]));
    ck_assert_int_eq(testClients[0].persistent.deaths, 0);
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameLandingTests(TCase *tcase) {

  tcase_add_test(tcase, bot_leaves_a_burning_aircraft);
  tcase_add_test(tcase, bot_goes_home_low_on_fuel);
  tcase_add_test(tcase, bot_gives_up_a_stranded_aircraft);
  tcase_add_test(tcase, bot_comes_down_as_it_nears_home);
  tcase_add_test(tcase, bot_turns_home_when_low);
  tcase_add_test(tcase, bot_goes_home_with_empty_guns);
  tcase_add_test(tcase, bot_with_a_gunner_goes_home_with_empty_guns);
  tcase_add_test(tcase, bot_with_empty_guns_bombs_before_it_goes_home);
  tcase_add_test(tcase, bot_going_home_leads_follows_and_answers_nothing);
  tcase_add_test(tcase, bot_comes_down_whole_with_a_dead_engine);
  tcase_add_test(tcase, bot_lands_with_a_damaged_elevator);
  tcase_add_test(tcase, bot_lands_from_over_its_field);
  tcase_add_test(tcase, bot_slows_before_its_final);
  tcase_add_test(tcase, bot_lands_from_within_the_map);
  tcase_add_test(tcase, bot_keeps_its_final_clear_of_the_ground);
  tcase_add_test(tcase, bot_glides_down_with_a_dead_engine);
  tcase_add_test(tcase, bot_puts_down_too_weak_to_stay_up);
}
