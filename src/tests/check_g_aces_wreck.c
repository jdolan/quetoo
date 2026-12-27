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
 * @brief Tests of crashes, and of the wrecks that they leave.
 */

/**
 * @brief The crashes that the game sent: where the last was, at what velocity, whose wreck, and how
 * many it has sent.
 */
static struct {
  Vec3 origin, velocity;
  int32_t entity;
  int32_t count;
} testCrash;

void G_AircraftCrash(const Vec3 origin, const Vec3 velocity, int32_t entity) {
  testCrash.origin = origin;
  testCrash.velocity = velocity;
  testCrash.entity = entity;
  testCrash.count++;
}

/**
 * @brief Where and how an aircraft struck the ground: the time of the frame that first carries its
 * wreck, its velocity as the move that crashed it began, where that move left it, and the time of the
 * frame that carries its crash, or 0.
 */
typedef struct {
  uint32_t impact;
  Vec3 velocity, origin;
  uint32_t sent;
} Test_Crash;

/**
 * @brief Flies the client's aircraft into flat ground at z = 0, under water to the height `water`, or
 * none at -FLT_MAX, as the server moves it, a command a frame, and runs the frames until the game sends
 * its crash, or for `most` frames.
 * @return True if it crashed.
 */
static bool Test_FlyIntoGround(GameClient *cl, int32_t index, float speed, float pitch, float altitude, float water,
                               int32_t most, Test_Crash *crash) {

  GameEntity *ent = cl->entity;
  GameAircraftState *s = &gameAircraft[cl->ps.client];
  const PMoveAircraft *a = Pm_Aircraft(index);

  Test_Flood(water);

  gi.Trace = Test_TraceFloorBox;
  gi.PointContents = Test_PointContents;
  gi.BoxContents = Test_BoxContents;
  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WriteShort = Test_WriteShort;
  gi.WritePosition = Test_WritePosition;
  gi.WriteDir = Test_WriteDir;
  gi.Multicast = Test_Multicast;
  gamePrevious.ClientDidMove = Test_NoClientDidMove;
  testCrashKills = true;
  memset(&testCrash, 0, sizeof(testCrash));
  memset(crash, 0, sizeof(*crash));

  *s = (GameAircraftState) {
    .index = index,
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

  cl->inventory[AMMO_FUEL] = 1000;
  cl->ps.pmState = (PMoveState) { .type = PM_NORMAL };
  cl->ps.pmState.params.gravity = PM_GRAVITY;
  cl->ps.pmState.params.bounds = a->bounds;
  cl->ps.pmState.viewAngles = MakeVec3(pitch, 0.f, 0.f);

  Vec3 forward;
  Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);
  cl->ps.pmState.velocity = Vec3_Scale(forward, speed);

  ent->s.origin = MakeVec3(0.f, 0.f, altitude);
  ent->s.angles = cl->ps.pmState.viewAngles;
  ent->bounds = Box3fv(Vec3_Scale(Vec3_One(), 2.f * a->radius));
  ent->dead = false;
  G_WriteAircraftStats(cl);

  gameLevel.time = 1000;

  for (int32_t i = 0; i < most && !crash->sent; i++) {

    // the pilot's command, which the server runs as it arrives, between frames
    if (!ent->dead) {
      PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
      Pm_EncodeControls(&(const PMoveControls) { .throttle = 1.f, .mixture = Pm_IdealMixture(a, 0.f), .radiator = 1.f }, &cmd);

      PMove pm = { 0 };
      pm.s = cl->ps.pmState;
      pm.s.origin = ent->s.origin;
      pm.cmd = cmd;
      pm.stats = cl->ps.stats;
      pm.bounds = a->bounds;
      pm.Trace = Test_TraceFloor;
      pm.PointContents = Test_PointContents;
      pm.BoxContents = Test_BoxContents;

      const Vec3 before = pm.s.velocity;

      Pm_SetWindTime(gameLevel.time);
      Pm_Move(&pm);

      cl->ps.pmState = pm.s;
      ent->s.origin = pm.s.origin;
      ent->s.angles = pm.s.viewAngles;
      ent->velocity = pm.s.velocity;

      G_ClientDidMove_Aces(cl, &cmd);

      if (ent->dead) {
        crash->impact = gameLevel.time + QUETOO_TICK_MILLIS;
        crash->velocity = before;
        crash->origin = pm.s.origin;
      }
    }

    // the frame, which runs what thinks, and carries what was sent since the last
    gameLevel.time += QUETOO_TICK_MILLIS;

    Test_RunThinks();

    if (testCrash.count) {
      crash->sent = gameLevel.time;
    }
  }

  return crash->impact != 0;
}

/**
 * @brief An aircraft that flies into the ground crashes where it strikes, at the velocity it struck
 * at, and the game sends its crash with the first frame that carries its wreck there. It once sent it
 * only once the wreck, stopped dead where the aircraft's propeller or nose met the ground, its middle
 * 1.6 to 7.8 m above it, had fallen from rest until its middle was half a metre from the ground: 425 to
 * 1175 ms late, and half a metre up.
 */
START_TEST(crash_sent_at_impact)
  {
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);

      const float pitches[] = { 30.f, 45.f, 60.f };
      for (size_t p = 0; p < lengthof(pitches); p++) {
        GameClient *cl = Test_Client(0, NULL, NULL);

        Test_Crash crash;
        ck_assert_msg(Test_FlyIntoGround(cl, i, 42.f, pitches[p], 8.f, -FLT_MAX, 1000, &crash), "%s did not crash at %.0f", a->name, pitches[p]);
        ck_assert_msg(crash.sent, "%s crashed, but no crash was sent", a->name);

        Test_Report("%s, %.0f degrees nose down at 42 m/s: struck with its middle %.2f m up, at %.1f m/s; its crash is sent "
                    "%u ms after the frame that carries its wreck, from %.2f m up, at %.1f m/s\n", a->name, pitches[p],
                    crash.origin.z, Vec3_Length(crash.velocity), crash.sent - crash.impact, testCrash.origin.z,
                    Vec3_Length(testCrash.velocity));

        ck_assert_int_eq(crash.sent, crash.impact);
        ck_assert_int_eq(testCrash.count, 1);
        ck_assert_int_eq(testCrash.entity, cl->corpse->s.number);
        ck_assert_float_lt(Vec3_Distance(testCrash.origin, crash.origin), .01f);
        ck_assert_float_lt(Vec3_Distance(testCrash.velocity, crash.velocity), .01f);
      }
    }
  }
END_TEST

/**
 * @brief A wreck that crashed skids on a little, its wings and tail torn away, and settles onto the
 * ground, where it lies on the lowest of what is left of it, not on its middle, nor in the air where its
 * propeller or nose struck; and burns, without crashing again.
 */
START_TEST(crash_wreck_settles)
  {
    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);

      GameClient *cl = Test_Client(0, NULL, NULL);

      Test_Crash crash;
      ck_assert(Test_FlyIntoGround(cl, i, 42.f, 30.f, 8.f, -FLT_MAX, 1000, &crash));

      GameEntity *wreck = cl->corpse;
      ck_assert_ptr_nonnull(wreck);

      for (int32_t j = 0; j < 200; j++) {
        gameLevel.time += QUETOO_TICK_MILLIS;
        Test_RunThinks();
      }

      // it lies on the lowest of it, whose middle is above the ground: no higher than it struck, but for
      // a nose that dug a few centimetres deeper into the ground than the move met it, which rises out
      const float lowest = wreck->s.origin.z + wreck->bounds.mins.z;

      const float skid = wreck->s.origin.x - crash.origin.x;

      Test_Report("%s: struck with its middle %.2f m up, and skids %.1f m, to lie with it %.2f m up, its lowest point "
                  "%.3f m up\n", a->name, crash.origin.z, skid, wreck->s.origin.z, lowest);

      ck_assert_msg(fabsf(lowest) < .01f, "%s lies with its lowest point %.3f m up", a->name, lowest);
      ck_assert_float_gt(skid, 2.f);
      ck_assert_float_lt(skid, 25.f);
      ck_assert_float_gt(wreck->s.origin.z, .1f);
      ck_assert_float_lt(wreck->s.origin.z, crash.origin.z + .25f);
      ck_assert(Vec3_Equal(wreck->velocity, Vec3_Zero()));
      ck_assert(wreck->s.effects & EF_ENGINE_FIRE);
      ck_assert_int_eq(testCrash.count, 1);
    }
  }
END_TEST

/**
 * @brief An aircraft that flies into water 10 m deep crashes where it strikes the water, not the ground
 * beneath it, and its wreck does not burn, nor skid on, but sinks, a metre a second at most, to lie on
 * the bottom.
 */
START_TEST(crash_wreck_sinks)
  {
    const float water = 10.f;

    Test_ForEachAeroplane(i) {
      const PMoveAircraft *a = Pm_Aircraft(i);

      GameClient *cl = Test_Client(0, NULL, NULL);

      Test_Crash crash;
      ck_assert(Test_FlyIntoGround(cl, i, 42.f, 30.f, water + 8.f, water, 1000, &crash));
      ck_assert_msg(crash.origin.z > water, "%s struck with its middle %.2f m up, under the water", a->name, crash.origin.z);
      ck_assert_int_eq(testCrash.count, 1);

      GameEntity *wreck = cl->corpse;
      ck_assert_ptr_nonnull(wreck);
      ck_assert(!(wreck->s.effects & EF_ENGINE_FIRE));

      const Vec3 struck = wreck->s.origin;

      int32_t frames = 0;
      for (; frames < 1000 && (frames == 0 || !Vec3_Equal(wreck->velocity, Vec3_Zero())); frames++) {
        const float z = wreck->s.origin.z;

        gameLevel.time += QUETOO_TICK_MILLIS;
        Test_RunThinks();

        ck_assert_float_ge(wreck->s.origin.z - z, -1.f * QUETOO_TICK_SECONDS - .001f);
        ck_assert(!(wreck->s.effects & EF_ENGINE_FIRE));
      }

      const float lowest = wreck->s.origin.z + wreck->bounds.mins.z;

      Test_Report("%s: struck the water with its middle %.2f m up, and sinks for %.1f s, to lie with its lowest point "
                  "%.3f m up\n", a->name, crash.origin.z, frames * QUETOO_TICK_SECONDS, lowest);

      ck_assert_msg(fabsf(lowest) < .01f, "%s lies with its lowest point %.3f m up", a->name, lowest);
      ck_assert_float_lt(Vec2_Distance(Vec3_XY(wreck->s.origin), Vec3_XY(struck)), .01f);
      ck_assert_int_eq(testCrash.count, 1);
    }
  }
END_TEST

/**
 * @brief A roof, 40 m up, under everything astern of x = -30, over the ground at z = 0: a trace stops where
 * it meets either, and starts solid beneath them.
 */
#define TEST_ROOF 40.f

static float Test_RoofAt(const Vec3 p) {
  return p.x < -30.f ? TEST_ROOF : 0.f;
}

static CollisionTrace Test_TraceRoof(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  // a box is felt at the foot of its two ends and its middle, as a hull of its length lies on a roof
  const Vec3 feet[] = {
    MakeVec3(bounds.mins.x, 0.f, bounds.mins.z),
    MakeVec3(.5f * (bounds.mins.x + bounds.maxs.x), 0.f, bounds.mins.z),
    MakeVec3(bounds.maxs.x, 0.f, bounds.mins.z)
  };

  for (size_t j = 0; j < lengthof(feet); j++) {

    if (start.z + feet[j].z < Test_RoofAt(Vec3_Add(start, feet[j]))) {
      tr.startSolid = true;
      tr.fraction = 0.f;
      tr.end = start;
      return tr;
    }

    for (int32_t i = 1; i <= 64; i++) {
      const float t = i / 64.f;
      const Vec3 p = Vec3_Add(Vec3_Mix(start, end, t), feet[j]);
      if (p.z < Test_RoofAt(p) && (i - 1) / 64.f < tr.fraction) {
        tr.fraction = (i - 1) / 64.f;
        tr.end = Vec3_Mix(start, end, tr.fraction);
        tr.plane.normal = Vec3_Up();
        break;
      }
    }
  }

  return tr;
}

/**
 * @brief A dead airship's hull comes down onto what its keel meets first, and lies on that, as the whole of
 * a hull of two hundred metres does: with its stern low, on a roof that is under its stern alone, and not
 * through it, onto the ground under its middle.
 */
START_TEST(airship_wreck_lies_on_a_roof_under_its_stern)
  {
    const int32_t zeppelin = Pm_AircraftIndex("zeppelin-l30");
    ck_assert_int_ge(zeppelin, 0);
    const PMoveAircraft *a = Pm_Aircraft(zeppelin);

    GameClient *cl = Test_Client(0, NULL, NULL);
    GameAircraftState *s = &gameAircraft[cl->ps.client];

    Test_Flood(-FLT_MAX);
    gi.Trace = Test_TraceRoof;
    gi.PointContents = Test_PointContents;
    gi.BoxContents = Test_BoxContents;
    gi.LinkEntity = Test_LinkEntity;
    gi.WriteByte = Test_WriteByte;
    gi.WriteShort = Test_WriteShort;
    gi.WritePosition = Test_WritePosition;
    gi.WriteDir = Test_WriteDir;
    gi.Multicast = Test_Multicast;
    gamePrevious.ClientDidMove = Test_NoClientDidMove;

    // its gas is out, as a hull that has broken has lost it: it comes down, and does not float on
    *s = (GameAircraftState) { .index = zeppelin, .engine = 1.f, .airframe = 1.f, .hull = { .leaked = 1.f } };

    cl->ps.pmState = (PMoveState) { .type = PM_NORMAL };
    cl->inventory[AMMO_FUEL] = 1000;

    GameEntity *ent = cl->entity;
    ent->s.origin = MakeVec3(0.f, 0.f, 1000.f);
    ent->s.angles = Vec3_Zero();
    ent->bounds = Box3fv(Vec3_Scale(Vec3_One(), 2.f * a->radius));
    ent->dead = true;
    G_WriteAircraftStats(cl);

    memset(&testCrash, 0, sizeof(testCrash));
    G_ClientLeaveBody_Aces(cl, MOD_FALLING, Vec3_Zero());

    GameEntity *wreck = cl->corpse;
    ck_assert_ptr_nonnull(wreck);

    // its pilot is in a SPAD before the hull is down, and the hull is the airship that it was
    const int32_t spad = Pm_AircraftIndex("spad-s7");
    ck_assert_int_ge(spad, 0);

    for (int32_t j = 0; j < 10 * QUETOO_TICK_RATE; j++) {
      gameLevel.time += QUETOO_TICK_MILLIS;
      Test_RunThinks();
    }

    ck_assert_float_gt(wreck->s.origin.z, 100.f);
    s->index = spad;

    // and on to rest
    for (int32_t j = 0; j < 120 * QUETOO_TICK_RATE; j++) {
      gameLevel.time += QUETOO_TICK_MILLIS;
      Test_RunThinks();
    }

    // the lowest of its keel, at the stern and at the nose, as it lies
    Vec3 forward, right, up;
    Vec3_Vectors(wreck->s.angles, &forward, &right, &up);

    float lowest = FLT_MAX, ground = 0.f;
    for (int32_t i = 0; i < a->numHitBoxes; i++) {
      if (a->hitZones[i] != PM_ZONE_GAS) {
        continue;
      }
      for (int32_t k = 0; k <= 8; k++) {
        const float x = Mixf(a->hitBoxes[i].mins.x, a->hitBoxes[i].maxs.x, k / 8.f);
        const Vec3 p = MakeVec3(x, 0.f, a->hitBoxes[i].mins.z);
        const Vec3 at = Vec3_Add(Vec3_Add(Vec3_Fmaf(wreck->s.origin, p.x, forward), Vec3_Scale(up, p.z)), Vec3_Scale(right, -p.y));
        const float margin = at.z - Test_RoofAt(at);
        if (margin < lowest) {
          lowest = margin;
          ground = Test_RoofAt(at);
        }
      }
    }

    Test_Report("zeppelin-l30: its wreck lies with its middle %.1f m up, its lowest point %.2f m above the %.0f m under it, "
                "pitched %.1f degrees\n", wreck->s.origin.z, lowest, ground, wreck->s.angles.x);

    // none of it is in the roof, and its stern, which is lowest, lies on it: not 40 m up in the air, nor through
    ck_assert_float_gt(lowest, -2.f);
    ck_assert_float_lt(lowest, 3.f);
    ck_assert_float_gt(wreck->s.origin.z, 20.f);
  }
END_TEST

/**
 * @brief A wreck that comes down on anything but its wheels ends where it touches: a wingtip, its nose or its propeller
 * that scrape along the ground slowly do not wreck an aircraft that a pilot flies, but a wreck has no pilot to spare,
 * and does not scrape on for the time that it takes to burn out, held up by the ground that it drags on.
 */
START_TEST(wreck_ends_where_it_touches_with_more_than_its_wheels)
  {
    const struct {
      const char *name;
      float pitch, bank, speed;
    } cases[] = {
      { "on a wingtip", 0.f, 50.f, 1.3f },
      { "on its nose", 17.f, 0.f, .6f },
    };

    int32_t tested = 0;

    for (size_t c = 0; c < lengthof(cases); c++) {
      Test_ForEachAeroplane(i) {

        const PMoveAircraft *a = Pm_Aircraft(i);

        GameClient *cl = Test_Client(0, NULL, NULL);
        GameAircraftState *s = &gameAircraft[cl->ps.client];

        Test_Flood(-FLT_MAX);
        gi.Trace = Test_TraceFloorBox;
        gi.PointContents = Test_PointContents;
        gi.BoxContents = Test_BoxContents;
        gi.LinkEntity = Test_LinkEntity;
        gi.WriteByte = Test_WriteByte;
        gi.WriteShort = Test_WriteShort;
        gi.WritePosition = Test_WritePosition;
        gi.WriteDir = Test_WriteDir;
        gi.Multicast = Test_Multicast;
        gamePrevious.ClientDidMove = Test_NoClientDidMove;

        *s = (GameAircraftState) { .index = i, .rpm = a->rpm, .engine = 1.f, .power = 1.f, .airframe = 1.f, .magnetos = true };

        // slower than a wreck that scrapes may be, and sinking by less than its crash speed, else it crashes
        const float speed = cases[c].speed * a->stallSpeed;
        cl->inventory[AMMO_FUEL] = 1000;
        cl->ps.pmState = (PMoveState) { .type = PM_NORMAL };
        cl->ps.pmState.params.gravity = PM_GRAVITY;
        cl->ps.pmState.params.bounds = a->bounds;
        cl->ps.pmState.viewAngles = MakeVec3(cases[c].pitch, 0.f, cases[c].bank);

        Vec3 forward;
        Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, NULL, NULL);
        cl->ps.pmState.velocity = Vec3_Scale(forward, speed);

        GameEntity *ent = cl->entity;

        // its lowest extremity is within half a metre of the ground, so that it touches it soon, and slowly
        Vec3 right, up;
        Vec3_Vectors(cl->ps.pmState.viewAngles, &forward, &right, &up);

        float lowest = FLT_MAX;
        for (int32_t k = 0; k < a->numExtremities; k++) {
          lowest = Minf(lowest, Pm_BodyOffset(a->extremities[k], forward, right, up).z);
        }
        ent->s.origin = MakeVec3(0.f, 0.f, .4f - lowest);
        ent->s.angles = cl->ps.pmState.viewAngles;
        ent->bounds = Box3fv(Vec3_Scale(Vec3_One(), 2.f * a->radius));
        ent->dead = true;
        G_WriteAircraftStats(cl);

        gameLevel.time = 1000;
        memset(&testCrash, 0, sizeof(testCrash));
        G_ClientLeaveBody_Aces(cl, MOD_MACHINEGUN, cl->ps.pmState.velocity);

        ck_assert_ptr_nonnull(cl->corpse);

        // it ends well within the time that a wreck is let to fly on, and does not scrape on to the end of it
        int32_t j = 0;
        for (; j < 30 * QUETOO_TICK_RATE && !testCrash.count; j++) {
          gameLevel.time += QUETOO_TICK_MILLIS;
          Test_RunThinks();
        }

        Test_Report("%s's wreck, %s at %.0f m/s: %s after %.1f s\n", a->name, cases[c].name, speed,
                    testCrash.count ? "ends" : "scrapes on", (float) j / QUETOO_TICK_RATE);

        ck_assert_msg(testCrash.count, "%s's wreck, %s at %.0f m/s, scrapes on for %d s and does not end", a->name, cases[c].name, speed,
                      j / QUETOO_TICK_RATE);
        tested++;
      }
    }

    ck_assert_int_gt(tested, 0);
  }
END_TEST

/**
 * @brief A pilot whose propeller strikes the ground is told, once, that their engine is wrecked: it will not turn over,
 * and the engine's own message, that it will not catch, is not told while its health is gone. A bot is told nothing.
 */
START_TEST(propeller_strike_is_told_once_to_a_pilot_and_not_to_a_bot)
  {
    const int32_t camel = Pm_AircraftIndex("sopwith-camel");
    ck_assert_int_ge(camel, 0);
    const PMoveAircraft *a = Pm_Aircraft(camel);

    for (int32_t bot = 0; bot <= 1; bot++) {
      GameClient *cl = Test_Client(0, NULL, NULL);
      GameAi ai = { .personality = { .skill = .5f } };
      cl->ai = bot ? &ai : NULL;

      gi.ClientPrint = Test_ClientPrint;
      testClientPrints = 0;

      // it comes down nose first, slowly, its lowest point a hand's breadth off the ground, which scrapes it, and does
      // not wreck it
      Vec3 forward, right, up;
      Vec3_Vectors(MakeVec3(20.f, 0.f, 0.f), &forward, &right, &up);

      float lowest = FLT_MAX;
      for (int32_t k = 0; k < a->numExtremities; k++) {
        lowest = Minf(lowest, Pm_BodyOffset(a->extremities[k], forward, right, up).z);
      }

      Test_Crash crash;
      ck_assert(!Test_FlyIntoGround(cl, camel, 6.f, 20.f, .3f - lowest, -FLT_MAX, 5 * QUETOO_TICK_RATE, &crash));
      ck_assert_float_eq(gameAircraft[cl->ps.client].engine, 0.f);

      ck_assert_msg(testClientPrints == (bot ? 0 : 1), "%s is told %d times that its engine is wrecked", bot ? "a bot" : "a pilot", testClientPrints);
      if (!bot) {
        ck_assert_str_eq(testClientPrinted, "Your propeller struck the ground, and your engine is wrecked\n");
      }
      cl->ai = NULL;
    }
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameWreckTests(TCase *tcase) {

  tcase_add_test(tcase, crash_sent_at_impact);
  tcase_add_test(tcase, crash_wreck_settles);
  tcase_add_test(tcase, airship_wreck_lies_on_a_roof_under_its_stern);
  tcase_add_test(tcase, crash_wreck_sinks);
  tcase_add_test(tcase, wreck_ends_where_it_touches_with_more_than_its_wheels);
  tcase_add_test(tcase, propeller_strike_is_told_once_to_a_pilot_and_not_to_a_bot);
}
