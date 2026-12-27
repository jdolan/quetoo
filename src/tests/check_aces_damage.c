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

#include "tests_aces.h"
#include "cg_aces_goggles.h"

/**
 * @file
 * @brief Damage tests of the aces aircraft: a wreck flown down by its slumped pilot, an aircraft
 * flown down with its surfaces lost or broken up, or shimmying as its airframe weakens, and the kite
 * balloon, which sways, is hauled up, and is shot down; and what the pilot sees their wounds and their
 * engine's oil by.
 */

/**
 * @brief What a wreck did, flown by `Pm_FlyWreck` from a slump to the ground, or to the cap.
 */
typedef struct {
  bool grounded;
  float seconds;
  float angle;
  float speed;
  float spun;
  float turned;
  float elevator;
} Test_WreckResult;

/**
 * @return A number in [0, 1), from a generator that every run of the tests shares.
 */
static float Test_Dice(uint32_t *seed) {
  *seed = *seed * 1664525u + 1013904223u;
  return (float) (*seed >> 8) / (float) (1 << 24);
}

/**
 * @brief Flies the aircraft from the state, slumps its pilot's stick, and flies on as the game flies
 * a wreck, until it meets the ground, or the cap passes.
 */
static Test_WreckResult Test_Wreck(int32_t index, float speed, float pitch, float bank, float altitude, int32_t lost, uint32_t *seed) {

  Test_Flight t;
  Test_Launch(&t, index, speed, pitch, altitude);

  t.pm.Trace = Test_TraceFloor;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.viewAngles.z = bank;

  if (lost & PM_LOST_ELEVATOR) {
    t.stats[STAT_ELEVATOR] = 0;
  }
  if (lost & PM_LOST_AILERONS) {
    t.stats[STAT_AILERONS] = 0;
  }
  if (lost & PM_LOST_RUDDER) {
    t.stats[STAT_RUDDER] = 0;
  }

  Vec3 forward;
  Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
  t.pm.s.velocity = Vec3_Scale(forward, speed);

  float dice[4];
  for (int32_t i = 0; i < 4; i++) {
    dice[i] = Test_Dice(seed);
  }

  PMoveControls controls = Pm_Slump(&t.controls, dice);

  Test_WreckResult r = { 0 };
  const float dt = TEST_MSEC / 1000.f;

  while (r.seconds * 1000.f < PM_SLUMP_LIMIT) {
    const Vec3 velocity = t.pm.s.velocity;
    const float yaw = t.pm.s.viewAngles.y;

    Pm_FlyWreck(&t.pm, &controls, dt);
    Pm_SlumpCreep(&controls, dt);

    r.seconds += dt;
    r.turned += fabsf(ClampEuler(t.pm.s.viewAngles.y - yaw + 180.f) - 180.f);

    if (t.pm.s.flags & PMF_SPINNING) {
      r.spun += dt;
    }

    if (t.pm.s.flags & (PMF_CRASHED | PMF_ON_GROUND)) {
      r.grounded = true;
      r.speed = Vec3_Length(velocity);
      r.angle = Degrees(asinf(Clampf(-velocity.z / Maxf(r.speed, 1.f), -1.f, 1.f)));
      break;
    }
  }

  r.elevator = controls.elevator;
  return r;
}

/**
 * @brief A kite balloon sways within a few tens of metres of where it hangs, and its sway differs by
 * phase; a burning one falls no faster than its terminal speed; the pilot who did it the most damage is
 * credited with downing it.
 */
START_TEST(check_Aces_Balloon) {

  float most = 0.f;
  bool differs = false;

  for (uint32_t t = 0; t < 600000; t += 500) {
    Vec3 angles, other;
    const Vec3 offset = Pm_BalloonSway(t, 0.f, &angles);
    const Vec3 offset2 = Pm_BalloonSway(t, 77.f, &other);

    most = Maxf(most, Vec3_Length(offset));
    ck_assert(fabsf(angles.y) < 15.f && fabsf(angles.z) < 5.f);
    differs |= !Vec3_Equal(offset, offset2);
  }

  ck_assert(most > 5.f && most < 40.f);
  ck_assert(differs);

  float speed = 0.f;
  for (int32_t i = 0; i < 4000; i++) {
    const float next = Pm_BalloonFall(speed, .025f);
    ck_assert(next >= speed && next <= PM_BALLOON_TERMINAL);
    speed = next;
  }
  ck_assert_float_eq(speed, PM_BALLOON_TERMINAL);

  const float damage[4] = { 10.f, 0.f, 30.f, 30.f };
  ck_assert_int_eq(2, Pm_MostDamage(damage, 4));
  ck_assert_int_eq(-1, Pm_MostDamage((const float[2]) { 0.f, 0.f }, 2));
} END_TEST

/**
 * @brief The structure of the airframe that a round strains is the one that it strikes: the tail behind the forward
 * edge of the tail's own parts, the wing on the side that it meets, and either wing at the fuselage's centre, as
 * the other says. It was once the one where the round entered the cube that the entity is, so that every round
 * from astern strained the tail, and one from below strained whichever the cube's face it met.
 */
START_TEST(check_Aces_AirframeStructure) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    float tail = -FLT_MAX;
    for (int32_t j = 0; j < a->numHitBoxes; j++) {
      if (a->hitZones[j] == PM_ZONE_ELEVATOR || a->hitZones[j] == PM_ZONE_RUDDER) {
        tail = fmaxf(tail, a->hitBoxes[j].maxs.x);
      }
    }
    ck_assert_msg(tail > -FLT_MAX, "%s has no tail", a->name);

    ck_assert_int_eq(2, Pm_AirframeStructure(a, MakeVec3(tail - .1f, 0.f, 0.f), false));
    ck_assert_int_eq(2, Pm_AirframeStructure(a, MakeVec3(tail - .1f, 3.f, 1.f), true));

    ck_assert_int_eq(0, Pm_AirframeStructure(a, MakeVec3(tail + .5f, 3.f, 1.f), false));
    ck_assert_int_eq(1, Pm_AirframeStructure(a, MakeVec3(tail + .5f, -3.f, 1.f), true));

    ck_assert_int_eq(0, Pm_AirframeStructure(a, MakeVec3(tail + .5f, 0.f, 0.f), false));
    ck_assert_int_eq(1, Pm_AirframeStructure(a, MakeVec3(tail + .5f, 0.f, 0.f), true));
  }
} END_TEST

/**
 * @brief Two pilots shoot a balloon: the one who did it the most damage is credited with it, whoever lit
 * it, and the damage is all still there when it has. Bullets burn it in 25 hits, and not before.
 */
START_TEST(check_Aces_BalloonDamage) {

  float damage[3] = { 0.f, 0.f, 0.f };
  int32_t health = PM_BALLOON_HEALTH, hits = 0;

  while (health > 0) {
    const int32_t shooter = hits % 3 == 2 ? 2 : 0; // pilot 0 fires twice as often as pilot 2
    damage[shooter] += 10.f;
    health -= 10;
    hits++;
  }

  ck_assert_int_eq(25, hits);
  ck_assert_int_eq(0, Pm_MostDamage(damage, 3));
  ck_assert(damage[0] > damage[2] && damage[2] > 0.f && damage[1] == 0.f);

} END_TEST

/**
 * @brief A balloon is hauled up from its winch at a winch's pace, 4 to 5 metres a second, so that a
 * kilometre takes three to four minutes, and has risen, whole, by the time it is there.
 */
START_TEST(check_Aces_BalloonHaul) {

  ck_assert_float_eq(Pm_BalloonClimb(0, 1000.f), PM_BALLOON_CLEARANCE);

  uint32_t arrived = 0;
  float last = 0.f;
  for (uint32_t t = 0; t < 600000; t += 1000) {
    const float climb = Pm_BalloonClimb(t, 1000.f);
    ck_assert(climb >= last && climb <= 1000.f);
    if (!arrived && climb >= 1000.f) {
      arrived = t;
    }
    last = climb;
  }

  ck_assert(PM_BALLOON_HAUL_SPEED >= 4.f && PM_BALLOON_HAUL_SPEED <= 5.f);
  ck_assert(arrived >= 180000 && arrived <= 250000);

} END_TEST

/**
 * @brief The slump's elevator goes forward in about seven of ten, and back in three, each within
 * its limits, and the other controls stray a little; the levers are held; and the creep takes the
 * stick toward nose down, to its floor and no farther.
 */
START_TEST(check_Aces_Slump) {

  const PMoveControls held = { .throttle = .8f, .mixture = .6f, .radiator = .3f, .flaps = .5f, .elevator = .9f };

  uint32_t seed = 1;
  int32_t forward = 0;
  const int32_t n = 10000;

  for (int32_t i = 0; i < n; i++) {
    float dice[4];
    for (int32_t j = 0; j < 4; j++) {
      dice[j] = Test_Dice(&seed);
    }

    const PMoveControls c = Pm_Slump(&held, dice);

    if (c.elevator < 0.f) {
      forward++;
      ck_assert(c.elevator <= -PM_SLUMP_PUSH_MIN && c.elevator >= -PM_SLUMP_PUSH_MAX);
    } else {
      ck_assert(c.elevator >= PM_SLUMP_PULL_MIN && c.elevator <= PM_SLUMP_PULL_MAX);
    }

    ck_assert(fabsf(c.aileron) <= PM_SLUMP_ROLL && fabsf(c.rudder) <= PM_SLUMP_YAW);
    ck_assert(c.throttle == held.throttle && c.mixture == held.mixture);
    ck_assert(c.radiator == held.radiator && c.flaps == held.flaps);
  }

  ck_assert(forward > .66f * n && forward < .74f * n);

  PMoveControls c = held;
  for (int32_t i = 0; i < 100000; i++) {
    Pm_SlumpCreep(&c, .008f);
  }
  ck_assert(c.elevator == PM_SLUMP_FLOOR);
} END_TEST

/**
 * @brief A slumped aircraft, flown on from combat states at 50 to 3000 metres, comes down within the
 * cap, mostly in a dive that is not a spin. Prints what each state did.
 */
START_TEST(check_Aces_WreckFlies) {

  const struct {
    const char *name;
    float speed, pitch, bank;
  } states[] = {
    { "level", .75f, 0.f, 0.f },
    { "climbing", .6f, -15.f, 0.f },
    { "diving", .9f, 35.f, 0.f },
    { "turning", .7f, 0.f, 60.f },
  };

  const float altitudes[] = { 50.f, 500.f, 1500.f, 3000.f };

  Test_Report("\n%-9s %6s %5s %7s %7s %7s %7s %6s %6s %6s\n", "state", "alt", "n", "ground", "t med", "t max", "angle", "speed", "spun", "turn/s");

  int32_t total = 0, grounded = 0, spun = 0;

  for (size_t si = 0; si < lengthof(states); si++) {
    for (size_t ai = 0; ai < lengthof(altitudes); ai++) {

      float times[256];
      int32_t n = 0, down = 0, spins = 0;
      float angle = 0.f, speed = 0.f, turned = 0.f, seconds = 0.f, longest = 0.f;

      uint32_t seed = 7 + (uint32_t) (si * 10 + ai);

      Test_ForEachAeroplane(i) {

        for (int32_t k = 0; k < 6; k++) {
          const PMoveAircraft *a = Pm_Aircraft(i);
          const Test_WreckResult r = Test_Wreck(i, states[si].speed * a->maxSpeed, states[si].pitch, states[si].bank, altitudes[ai], 0, &seed);

          times[n++] = r.seconds;
          longest = Maxf(longest, r.seconds);
          if (r.grounded) {
            down++;
            angle += r.angle;
            speed += r.speed;
          }
          if (r.spun > 3.f) {
            spins++;
          }
          turned += r.turned;
          seconds += r.seconds;
        }
      }

      for (int32_t i = 0; i < n; i++) {
        for (int32_t j = i + 1; j < n; j++) {
          if (times[j] < times[i]) {
            const float swap = times[i]; times[i] = times[j]; times[j] = swap;
          }
        }
      }

      Test_Report("%-9s %6.0f %5d %6.0f%% %6.1fs %6.1fs %6.1f° %5.1fm/s %5.0f%% %6.1f\n", states[si].name, altitudes[ai], n,
             100.f * down / n, times[n / 2], longest, down ? angle / down : 0.f, down ? speed / down : 0.f, 100.f * spins / n, turned / seconds);

      total += n;
      grounded += down;
      spun += spins;
    }
  }

  Test_Report("total %d, grounded %d, spun %d\n", total, grounded, spun);

  // an aircraft that lost control surfaces flies on as the movement flies it, with none of that surface
  const struct {
    const char *name;
    int32_t lost;
  } damaged[] = {
    { "no elevator", PM_LOST_ELEVATOR },
    { "no ailerons", PM_LOST_AILERONS },
    { "no rudder", PM_LOST_RUDDER },
    { "no surfaces", PM_LOST_ELEVATOR | PM_LOST_AILERONS | PM_LOST_RUDDER },
    { "no elev+ail", PM_LOST_ELEVATOR | PM_LOST_AILERONS },
    { "no elev+rud", PM_LOST_ELEVATOR | PM_LOST_RUDDER },
    { "no ail+rud", PM_LOST_AILERONS | PM_LOST_RUDDER },
  };

  for (size_t di = 0; di < lengthof(damaged); di++) {
    int32_t n = 0, down = 0, spins = 0;
    float seconds = 0.f, angle = 0.f, speed = 0.f;
    uint32_t seed = 99 + (uint32_t) di;

    Test_ForEachAeroplane(i) {

      for (size_t ai = 0; ai < lengthof(altitudes); ai++) {
        const PMoveAircraft *a = Pm_Aircraft(i);
        const Test_WreckResult r = Test_Wreck(i, .75f * a->maxSpeed, 0.f, 0.f, altitudes[ai], damaged[di].lost, &seed);

        n++;
        seconds += r.seconds;
        if (r.grounded) {
          down++;
          angle += r.angle;
          speed += r.speed;
        }
        spins += r.spun > 3.f;
      }
    }

    Test_Report("%-12s n %3d  ground %3.0f%%  mean t %5.1fs  angle %5.1f°  speed %5.1fm/s  spun %3.0f%%\n", damaged[di].name, n,
           100.f * down / n, seconds / n, down ? angle / down : 0.f, down ? speed / down : 0.f, 100.f * spins / n);

    // without its elevator nothing steers the nose: only its droop brings a wreck down, gently, so a
    // wreck from high up may not reach the ground within the cap, and falls as it does, scripted
    if (damaged[di].lost & PM_LOST_ELEVATOR) {
      ck_assert(down >= .25f * n);
    } else {
      total += n;
      grounded += down;
    }
    spun += spins;
  }

  fflush(stdout);

  ck_assert(grounded >= .98f * total);
  ck_assert(spun <= .15f * total);
} END_TEST

/**
 * @brief What a live pilot did, flying a damaged aircraft down with what was left of it.
 */
typedef struct {
  bool grounded;
  bool crashed;
  float seconds;
  float sink;
  float spun;
} Test_PilotResult;

/**
 * @brief Flies the aircraft in the state with the surfaces lost, as a pilot who means to land it:
 * the throttle works the sink, the elevator the speed, and the wings are held level by the ailerons
 * or, without them, the rudder, which rolls it a little by its dihedral.
 */
static Test_PilotResult Test_Pilot(int32_t index, float speed, float pitch, float bank, float altitude, int32_t lost) {

  Test_Flight t;
  Test_Launch(&t, index, speed, pitch, altitude);

  t.pm.Trace = Test_TraceFloor;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.viewAngles.z = bank;

  Vec3 forward;
  Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
  t.pm.s.velocity = Vec3_Scale(forward, speed);

  t.stats[STAT_ELEVATOR] = (lost & PM_LOST_ELEVATOR) ? 0 : 1000;
  t.stats[STAT_AILERONS] = (lost & PM_LOST_AILERONS) ? 0 : 1000;
  t.stats[STAT_RUDDER] = (lost & PM_LOST_RUDDER) ? 0 : 1000;

  const float dt = TEST_MSEC / 1000.f;
  const float approach = 1.4f * t.aircraft->stallSpeed;

  Test_PilotResult r = { 0 };
  float throttle = .5f, integral = .5f, smooth = 0.f;

  while (r.seconds < 400.f) {
    const float height = t.pm.s.origin.z;
    const float vz = t.pm.s.velocity.z;

    // the throttle works the sink, slowly, as an aircraft that holds its angle of attack answers it, and the elevator holds the speed
    const float target = -Clampf(height / 25.f, 1.f, 3.f);
    smooth += (vz - smooth) * Minf(1.f, dt / 3.f);
    integral = Clampf(integral + .003f * (target - smooth) * dt, 0.f, 1.f);
    throttle = Clampf(integral + .01f * (target - smooth), 0.f, 1.f);

    Test_HoldSpeed(&t, approach);
    t.controls.throttle = throttle;

    // the last of the descent is flared, with the throttle closed
    if (height < 10.f && !(lost & PM_LOST_ELEVATOR)) {
      t.controls.throttle = 0.f;
      t.controls.elevator = Clampf(t.controls.elevator + .1f * (-1.f - vz), -1.f, 1.f);
    }

    const float level = Clampf(-.03f * t.pm.s.viewAngles.z, -1.f, 1.f);
    t.controls.aileron = level;
    t.controls.rudder = (lost & PM_LOST_AILERONS) ? level : 0.f;

    // banked past what it can be rolled out of, a pilot sits tight, and does not pull it into a stall
    if ((lost & PM_LOST_AILERONS) && (lost & PM_LOST_RUDDER) && fabsf(t.pm.s.viewAngles.z) > 30.f) {
      t.controls.elevator = 0.f;
    }

    const Vec3 velocity = t.pm.s.velocity;
    Test_Step(&t);
    r.seconds += dt;

    if (t.pm.s.flags & PMF_SPINNING) {
      r.spun += dt;
    }

    if (t.pm.s.flags & (PMF_CRASHED | PMF_ON_GROUND)) {
      r.grounded = true;
      r.crashed = t.pm.s.flags & PMF_CRASHED;
      r.sink = -velocity.z;
      break;
    }
  }

  return r;
}

/**
 * @brief An aircraft that loses one control surface, or any two, does not stall or spin by it, and a
 * pilot who flies it down with what is left reaches the ground at a rate that the aircraft survives.
 * Prints what each did.
 */
START_TEST(check_Aces_LostSurfaces) {

  const struct {
    const char *name;
    int32_t lost;
  } cases[] = {
    { "none", 0 },
    { "elevator", PM_LOST_ELEVATOR },
    { "ailerons", PM_LOST_AILERONS },
    { "rudder", PM_LOST_RUDDER },
    { "elev+ail", PM_LOST_ELEVATOR | PM_LOST_AILERONS },
    { "elev+rud", PM_LOST_ELEVATOR | PM_LOST_RUDDER },
    { "ail+rud", PM_LOST_AILERONS | PM_LOST_RUDDER },
  };

  const struct {
    const char *name;
    float speed, pitch, bank;
  } states[] = {
    { "level", .75f, 0.f, 0.f },
    { "climbing", .6f, -15.f, 0.f },
    { "diving", .9f, 35.f, 0.f },
    { "turning", .7f, 0.f, 60.f },
  };

  Test_Report("\n%-9s %-9s %4s %6s %9s %8s %7s %6s\n", "lost", "state", "n", "ground", "survived", "t mean", "sink", "spun");

  int32_t total = 0, grounded = 0, spun = 0;

  for (size_t ci = 0; ci < lengthof(cases); ci++) {
    for (size_t si = 0; si < lengthof(states); si++) {

      int32_t n = 0, down = 0, lived = 0, spins = 0;
      float seconds = 0.f, sink = 0.f;

      Test_ForEachAeroplane(i) {

        const PMoveAircraft *a = Pm_Aircraft(i);
        const Test_PilotResult r = Test_Pilot(i, states[si].speed * a->maxSpeed, states[si].pitch, states[si].bank, 300.f, cases[ci].lost);

        n++;
        seconds += r.seconds;
        if (r.grounded) {
          down++;
          sink += r.sink;
          lived += !r.crashed;
        }
        spins += r.spun > 3.f;
      }

      Test_Report("%-9s %-9s %4d %5.0f%% %8.0f%% %7.1fs %5.1fm/s %5.0f%%\n", cases[ci].name, states[si].name, n, 100.f * down / n,
             100.f * lived / n, seconds / n, down ? sink / down : 0.f, 100.f * spins / n);

      // the first case is the pilot with nothing lost, whose own spins the others are measured against
      if (cases[ci].lost) {
        total += n;
        grounded += down;
        spun += spins;
      }
    }
  }

  fflush(stdout);

  ck_assert(grounded >= .98f * total);
  ck_assert(spun <= .04f * total);
} END_TEST

/**
 * @brief What an aircraft that broke up did, flown from level flight at its state, by a pilot who tried
 * to hold it level, or as a wreck with the stick slumped.
 */
typedef struct {
  bool grounded;
  bool crashed;
  float seconds;
  float lost;
  float bank;
  float pitch;
  float held;
  float spun;
} Test_BreakResult;

/**
 * @brief Breaks the structures off an aircraft in flight, from a state, 300 metres up, and flies what is
 * left of it: the pilot holds the altitude and the wings level, with the ailerons or, without them,
 * the rudder, which is as much as they can do, or it is a wreck, which holds nothing. Records how far
 * it fell in the first ten seconds, the most it banked and pitched in them, how long it was held
 * within thirty degrees of level and a few metres a second of level, and when it struck the ground.
 */
static Test_BreakResult Test_Break(int32_t index, float speed, float pitch, float bank, int32_t broken, bool wreck) {

  Test_Flight t;
  Test_Launch(&t, index, speed, pitch, 300.f);

  t.pm.Trace = Test_TraceFloor;
  t.pm.bounds = t.aircraft->bounds;
  t.pm.s.params.bounds = t.aircraft->bounds;
  t.pm.s.viewAngles.z = bank;

  Vec3 forward;
  Vec3_Vectors(t.pm.s.viewAngles, &forward, NULL, NULL);
  t.pm.s.velocity = Vec3_Scale(forward, speed);

  const int32_t lost = Pm_LostWithStructures(broken);
  t.stats[STAT_BROKEN] = (int16_t) broken;
  t.stats[STAT_ELEVATOR] = (lost & PM_LOST_ELEVATOR) ? 0 : 1000;
  t.stats[STAT_AILERONS] = (lost & PM_LOST_AILERONS) ? 0 : 1000;
  t.stats[STAT_RUDDER] = (lost & PM_LOST_RUDDER) ? 0 : 1000;

  const float dt = TEST_MSEC / 1000.f;
  const float altitude = 300.f;

  PMoveControls slump = { .throttle = t.controls.throttle, .radiator = 1.f, .mixture = t.controls.mixture };

  Test_BreakResult r = { 0 };

  while (r.seconds < 200.f) {

    if (wreck) {
      Pm_FlyWreck(&t.pm, &slump, dt);
    } else {
      Test_HoldAltitude(&t, altitude);

      // without its ailerons, the rudder rolls it a little, by its dihedral
      if (lost & PM_LOST_AILERONS) {
        t.controls.rudder = t.controls.aileron;
      }
      Test_Step(&t);
    }
    r.seconds += dt;

    Vec3 f, right, up;
    Vec3_Vectors(t.pm.s.viewAngles, &f, &right, &up);
    const float roll = Degrees(atan2f(-right.z, up.z));
    const float nose = Degrees(asinf(Clampf(f.z, -1.f, 1.f)));

    if (r.seconds <= 10.f) {
      r.lost = Maxf(r.lost, altitude - t.pm.s.origin.z);
      r.bank = Maxf(r.bank, fabsf(roll));
      r.pitch = Maxf(r.pitch, fabsf(nose));
    }

    if (r.held == r.seconds - dt && fabsf(roll) < 30.f && fabsf(nose) < 30.f && fabsf(t.pm.s.velocity.z) < 5.f) {
      r.held = r.seconds;
    }

    if (t.pm.s.flags & PMF_SPINNING) {
      r.spun += dt;
    }

    if (t.pm.s.flags & (PMF_CRASHED | PMF_ON_GROUND)) {
      r.grounded = true;
      r.crashed = t.pm.s.flags & PMF_CRASHED;
      break;
    }
  }

  return r;
}

/**
 * @brief An aircraft that has lost its left wings, its right wings or its tail in the air can not be
 * flown out of it: with any of them gone, from level, climbing, diving and turning flight, a pilot who
 * means to hold it level can not for even ten seconds, and the aircraft, flown or let go, strikes
 * the ground, as a wreck, within a few minutes. Prints what each did.
 */
START_TEST(check_Aces_BrokenUp) {

  const struct {
    const char *name;
    int32_t broken;
  } cases[] = {
    { "left wing", PM_LOST_WING_LEFT },
    { "right wing", PM_LOST_WING_RIGHT },
    { "tail", PM_LOST_TAIL },
  };

  const struct {
    const char *name;
    float speed, pitch, bank;
  } states[] = {
    { "level", .75f, 0.f, 0.f },
    { "climbing", .6f, -15.f, 0.f },
    { "diving", .9f, 35.f, 0.f },
    { "turning", .7f, 0.f, 60.f },
  };

  Test_Report("\n%-10s %-9s %-6s %4s %6s %7s %7s %6s %6s %6s\n", "lost", "state", "flown", "n", "ground", "t mean", "t max", "fall10", "bank", "pitch");

  int32_t total = 0, grounded = 0, held = 0;

  for (size_t ci = 0; ci < lengthof(cases); ci++) {
    for (size_t si = 0; si < lengthof(states); si++) {
      for (int32_t wreck = 0; wreck < 2; wreck++) {

        int32_t n = 0, down = 0, kept = 0;
        float seconds = 0.f, longest = 0.f, fall = 0.f, bank = 0.f, pitch = 0.f;

        Test_ForEachAeroplane(i) {

          const PMoveAircraft *a = Pm_Aircraft(i);
          const Test_BreakResult r = Test_Break(i, states[si].speed * a->maxSpeed, states[si].pitch, states[si].bank, cases[ci].broken, wreck);

          n++;
          if (!(r.grounded && r.crashed)) {
            Test_Report("  %s did not crash: %.1fs, grounded %d\n", a->name, r.seconds, r.grounded);
          }
          down += r.grounded && r.crashed;
          seconds += r.seconds;
          longest = Maxf(longest, r.seconds);
          fall += r.lost;
          bank += r.bank;
          pitch += r.pitch;
          kept += r.held >= 10.f;
        }

        Test_Report("%-10s %-9s %-6s %4d %5.0f%% %6.1fs %6.1fs %5.0fm %5.0f° %5.0f°\n", cases[ci].name, states[si].name,
               wreck ? "wreck" : "pilot", n, 100.f * down / n, seconds / n, longest, fall / n, bank / n, pitch / n);

        total += n;
        grounded += down;
        held += kept;
      }
    }
  }

  fflush(stdout);

  // all of them come down, crashed, and none is held level for ten seconds
  ck_assert_int_eq(grounded, total);
  ck_assert_int_eq(held, 0);
} END_TEST

/**
 * @brief How an aircraft shook as it was flown straight and level, at its airframe's health: the root
 * mean square of its bank, in degrees, and of its roll and pitch rates, in degrees per second; the
 * most that it strayed from its height, in metres; and whether it stalled.
 */
typedef struct {
  float bank, roll, pitch;
  float strayed;
  bool stalled;
  PMoveState s;
} Test_ShimmyResult;

/**
 * @brief Flies the aircraft straight and level at the speed, with its airframe's health in thousandths,
 * for the seconds, holding its height and its wings level as a pilot does.
 */
static Test_ShimmyResult Test_Shimmy(int32_t index, float speed, int16_t airframe, float seconds) {

  const float altitude = 1000.f;

  Test_Flight t;
  Test_Launch(&t, index, speed, 0.f, altitude);
  t.stats[STAT_AIRFRAME] = airframe;

  // the throttle that holds the speed, roughly, so that each flies where it was put
  t.controls.throttle = .75f;

  // it settles into its trim first, which the shimmy is measured from
  for (int32_t i = 0; i < 2000 / TEST_MSEC; i++) {
    Test_HoldAltitude(&t, altitude);
    Test_Step(&t);
  }

  Test_ShimmyResult r = { 0 };
  int32_t n = 0;

  for (int32_t i = 0; i < seconds * 1000.f / TEST_MSEC; i++, n++) {
    Test_HoldAltitude(&t, altitude);
    Test_Step(&t);

    const float bank = ClampEuler(t.pm.s.viewAngles.z + 180.f) - 180.f;
    r.bank += bank * bank;
    r.roll += Degrees(t.pm.s.angularVelocity.z) * Degrees(t.pm.s.angularVelocity.z);
    r.pitch += Degrees(t.pm.s.angularVelocity.x) * Degrees(t.pm.s.angularVelocity.x);
    r.strayed = Maxf(r.strayed, fabsf(t.pm.s.origin.z - altitude));
    r.stalled |= (t.pm.s.flags & (PMF_STALLED | PMF_SPINNING)) != 0;
  }

  r.bank = sqrtf(r.bank / n);
  r.roll = sqrtf(r.roll / n);
  r.pitch = sqrtf(r.pitch / n);
  r.s = t.pm.s;

  return r;
}

/**
 * @brief An airframe that the bullets have weakened shimmies, the more the less is left of it, and
 * mildly: a whole one flies as smoothly as ever, and one about to break up shakes its pilot, who
 * holds it straight and level as well as before, near enough. It shakes by the movement's state
 * alone, so that the same flight shakes the same way twice, as the client predicts the server's.
 * Prints what each did.
 */
START_TEST(check_Aces_Shimmy) {

  const int16_t healths[] = { 1000, 900, 750, 500, 250, 50 };

  Test_Report("\n%-24s %6s %7s %7s %7s %7s\n", "aircraft", "health", "bank", "roll/s", "pitch/s", "strayed");

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    const float speed = .75f * a->maxSpeed;

    Test_ShimmyResult whole = { 0 }, previous = { 0 };

    for (size_t j = 0; j < lengthof(healths); j++) {
      const Test_ShimmyResult r = Test_Shimmy(i, speed, healths[j], 20.f);

      Test_Report("%-24s %6d %6.2f° %6.2f° %6.2f° %6.1fm%s\n", a->name, healths[j], r.bank, r.roll, r.pitch, r.strayed,
                  r.stalled ? " stalled" : "");

      if (j == 0) {
        whole = r;
        ck_assert_msg(r.roll < .25f, "%s shook whole: %.2f°/s", a->name, r.roll);
      } else {
        ck_assert_msg(r.roll > previous.roll, "%s shook no harder at %d than at %d", a->name, healths[j], healths[j - 1]);

        // its pilot holds it as well as before, near enough, and it stalls no more than it did
        ck_assert_msg(r.bank < whole.bank + 2.f, "%s banked %.2f° at %d", a->name, r.bank, healths[j]);
        ck_assert_msg(r.strayed < whole.strayed + 3.f, "%s strayed %.1fm at %d", a->name, r.strayed, healths[j]);
        ck_assert_msg(!r.stalled || whole.stalled, "%s stalled at %d", a->name, healths[j]);
      }

      previous = r;
    }

    // a few holes are felt, and an airframe about to break up shakes, mildly
    ck_assert_msg(previous.roll > 2.f && previous.roll < 6.f, "%s shook %.2f°/s about to break up", a->name, previous.roll);
  }

  // the same flight shakes the same way twice
  const Test_ShimmyResult first = Test_Shimmy(0, .75f * Pm_Aircraft(0)->maxSpeed, 250, 5.f);
  const Test_ShimmyResult second = Test_Shimmy(0, .75f * Pm_Aircraft(0)->maxSpeed, 250, 5.f);
  ck_assert(!memcmp(&first.s, &second.s, sizeof(first.s)));

  fflush(stdout);
} END_TEST

/**
 * @brief A bot flies an airframe about to break up as it flies a whole one, near enough: its stick,
 * worked by Pm_FlyTowardInWind, turns it onto a heading and holds it, and its height, climbs and dives,
 * through the shimmy, and never spins.
 */
START_TEST(check_Aces_ShimmyBots) {

  const struct {
    const char *name;
    Vec3 direction;
    int32_t seconds;
  } cases[] = {
    { "a right turn", { { 0.f, -1.f, 0.f } }, 15 },
    { "a reversal", { { -1.f, 0.f, 0.f } }, 20 },
    { "a climb", { { .97f, 0.f, .242f } }, 15 },
    { "a 20 degree dive", { { .94f, 0.f, -.342f } }, 10 },
  };

  Test_ForEachAeroplane(i) {

    for (size_t j = 0; j < lengthof(cases); j++) {
      Test_Flight t;
      Test_Launch(&t, i, .8f * Pm_Aircraft(i)->maxSpeed, 0.f, 1500.f);
      t.stats[STAT_AIRFRAME] = 50;

      // as steep a climb as each climbs well, and no steeper
      Vec3 direction = cases[j].direction;
      if (direction.z > 0.f) {
        const float climb = Minf(asinf(direction.z), .8f * asinf(t.aircraft->climbRate / t.aircraft->climbSpeed));
        direction = MakeVec3(cosf(climb), 0.f, sinf(climb));
      }

      t.controls.throttle = direction.z > 0.f ? 1.f : .9f;

      bool spun = false;
      for (int32_t k = 0; k < cases[j].seconds * 1000 / TEST_MSEC; k++) {
        Pm_FlyTowardInWind(t.aircraft, &t.pm.s, direction, Vec3_Zero(), &t.controls);
        Test_Step(&t);
        spun |= (t.pm.s.flags & PMF_SPINNING) != 0;
      }

      const Vec3 path = Vec3_Normalize(t.pm.s.velocity);
      const float off = Degrees(acosf(Clampf(Vec3_Dot(path, Vec3_Normalize(direction)), -1.f, 1.f)));

      Test_Report("%s, shaking, %s: %.1f degrees off after %d s, %.0f m%s\n", t.aircraft->name, cases[j].name, off,
                  cases[j].seconds, t.pm.s.origin.z, spun ? ", SPUN" : "");

      ck_assert(!spun);
      ck_assert(!(t.pm.s.flags & PMF_CRASHED));
      ck_assert_float_lt(off, 10.f);
      if (j < 2) {
        ck_assert_float_lt(fabsf(t.pm.s.origin.z - 1500.f), 200.f);
      }
    }
  }
} END_TEST

/**
 * @brief The red of a pilot's wounds is none while they are whole, plain from the first wound, and
 * deeper with each, its haze only once they have lost half the stick.
 */
START_TEST(check_Aces_WoundCurves) {

  ck_assert_float_eq(Cg_WoundVignette(0.f), 0.f);
  ck_assert_float_eq(Cg_WoundHaze(0.f), 0.f);

  ck_assert(Cg_WoundVignette(.02f) >= .15f);
  ck_assert(Cg_WoundVignette(1.f) <= .9f);
  ck_assert_float_eq(Cg_WoundHaze(.5f), 0.f);
  ck_assert(Cg_WoundHaze(1.f) > 0.f && Cg_WoundHaze(1.f) <= .3f);

  for (float w = .05f; w <= 1.f; w += .05f) {
    ck_assert(Cg_WoundVignette(w) > Cg_WoundVignette(w - .05f));
    ck_assert(Cg_WoundHaze(w) >= Cg_WoundHaze(w - .05f));
  }
} END_TEST

/**
 * @brief A whole engine throws no spatters of oil, and a damaged one throws them oftener and thicker the
 * worse it is damaged; rain lands on the goggles of who flies through it; the wind wipes the oil away faster the faster the aircraft flies; and a spatter lands, clings
 * and is wiped away until none is left.
 */
START_TEST(check_Aces_OilCurves) {

  ck_assert_float_eq(Cg_OilLeak(1.f), 0.f);
  ck_assert_float_eq(Cg_OilLeak(.98f), 0.f);
  ck_assert(Cg_OilLeak(.9f) > 0.f);
  ck_assert_float_eq(Cg_OilLeak(0.f), 1.f);

  for (float e = .95f; e >= 0.f; e -= .05f) {
    ck_assert(Cg_OilLeak(e) >= Cg_OilLeak(e + .05f));
    ck_assert(Cg_OilInterval(Cg_OilLeak(e)) <= Cg_OilInterval(Cg_OilLeak(e + .05f)));
    ck_assert(Cg_OilThickness(Cg_OilLeak(e)) >= Cg_OilThickness(Cg_OilLeak(e + .05f)));
  }

  // an engine throws none at rest or turning over
  ck_assert(!Cg_OilTurning(0.f));
  ck_assert(!Cg_OilTurning(.2f));
  ck_assert(Cg_OilTurning(.5f));

  // rain lands none in the dry, some on an aircraft at rest, and the more the harder it falls and the faster one flies
  ck_assert_float_eq(Cg_RainShower(0.f, 50.f), 0.f);
  ck_assert(Cg_RainShower(1.f, 0.f) > 0.f);

  for (float rain = .1f; rain <= 1.f; rain += .1f) {
    ck_assert(Cg_RainShower(rain, 40.f) > Cg_RainShower(rain - .1f, 40.f));
    ck_assert(Cg_RainShower(rain, 40.f) > Cg_RainShower(rain, 20.f));
    ck_assert(Cg_RainShower(rain, 200.f) < 60.f);
  }

  ck_assert_uint_lt(Cg_RainWipe(60.f), Cg_RainWipe(30.f));
  ck_assert_uint_le(Cg_RainWipe(0.f), 4500);
  ck_assert_uint_ge(Cg_RainWipe(200.f), 900);

  ck_assert_uint_ge(Cg_OilInterval(0.f), 8000);
  ck_assert_uint_le(Cg_OilInterval(1.f), 2000);

  ck_assert_uint_lt(Cg_OilWipe(60.f), Cg_OilWipe(30.f));
  ck_assert_uint_le(Cg_OilWipe(0.f), 5000);
  ck_assert_uint_ge(Cg_OilWipe(200.f), 1000);

  const uint32_t wipe = Cg_OilWipe(50.f);
  ck_assert_float_eq(Cg_OilAlpha(0, .8f, wipe), 0.f);

  float most = 0.f, previous = FLT_MAX;
  for (uint32_t t = 100; t < 100 + wipe; t += 50) {
    const float alpha = Cg_OilAlpha(t, .8f, wipe);
    ck_assert(alpha <= previous);
    most = Maxf(most, alpha);
    previous = alpha;
  }

  ck_assert(most > .75f && most <= .8f);
  ck_assert_float_eq(Cg_OilAlpha(100 + wipe, .8f, wipe), 0.f);
} END_TEST

/**
 * @brief The region of a spatter's painting that the view shows takes the view's shape, lies wholly
 * within the painting, is smaller the further the view is zoomed in, and narrows about its middle as
 * the wind runs the oil out.
 */
START_TEST(check_Aces_OilRegion) {

  // the paintings' size, as aces-data's goggles_oil.py paints them
  const int32_t w = 1280, h = 720;

  // unzoomed, at the painting's own shape, it is the whole of it
  CGameOilRegion r = Cg_OilRegion(w, h, w / (float) h, 1.f, .5f, .5f, 0.f);
  ck_assert_int_eq(r.x, 0);
  ck_assert_int_eq(r.y, 0);
  ck_assert_int_eq(r.w, w);
  ck_assert_int_eq(r.h, h);

  const float aspects[] = { 4.f / 3.f, 16.f / 10.f, 16.f / 9.f, 21.f / 9.f, 32.f / 9.f };
  const float zooms[] = { 1.f, 1.2f, 1.5f, 1.8f };
  const float places[] = { 0.f, .3f, .5f, 1.f };

  for (size_t i = 0; i < lengthof(aspects); i++) {
    for (size_t j = 0; j < lengthof(zooms); j++) {
      for (size_t k = 0; k < lengthof(places); k++) {
        for (float run = 0.f; run <= 1.f; run += .25f) {
          r = Cg_OilRegion(w, h, aspects[i], zooms[j], places[k], 1.f - places[k], run);

          ck_assert(r.x >= 0 && r.y >= 0);
          ck_assert(r.x + r.w <= w && r.y + r.h <= h);
          ck_assert(fabsf(r.w / (float) r.h - aspects[i]) < .02f);
        }

        const CGameOilRegion landed = Cg_OilRegion(w, h, aspects[i], zooms[j], places[k], .5f, 0.f);
        const CGameOilRegion run = Cg_OilRegion(w, h, aspects[i], zooms[j], places[k], .5f, 1.f);

        ck_assert_int_lt(run.w, landed.w);
        ck_assert(abs((run.x + run.w / 2) - (landed.x + landed.w / 2)) <= 1);
        ck_assert(abs((run.y + run.h / 2) - (landed.y + landed.h / 2)) <= 1);

        if (j) {
          const CGameOilRegion less = Cg_OilRegion(w, h, aspects[i], zooms[j - 1], places[k], .5f, 0.f);
          ck_assert_int_lt(landed.w, less.w);
        }
      }
    }
  }
} END_TEST

/**
 * @brief What a collision costs each of two aircraft, and what becomes of their momentum, by the parts
 * that met and how fast they closed: a touch costs nothing; a nose loses its propeller, and breaks a
 * wing or a tail that it meets; a struck cockpit loses its crewman; the fuselage holds, and breaks
 * the wing that strikes it, as Böhme's struck Boelcke's; and hard parts that crush, or any that meet
 * more nearly head on than across, destroy both.
 */
START_TEST(check_Aces_Collision) {

  const int32_t destroyedSoft = PM_LOSE_PILOT | PM_LOSE_ENGINE | PM_LOSE_STRUCTURE;
  const int32_t destroyedHard = PM_LOSE_PILOT | PM_LOSE_ENGINE | PM_LOSE_WINGS;

  const struct {
    PMoveCollisionPart a, b;
    float speed;
    int32_t lossA, lossB;
    PMoveCollisionContact contact;
  } cases[] = {
    // a touch, in formation or taxiing, breaks nothing, and the two rebound
    { PM_PART_WING, PM_PART_WING, 7.9f, 0, 0, PM_CONTACT_REBOUND },
    { PM_PART_NOSE, PM_PART_TAIL, 5.f, 0, 0, PM_CONTACT_REBOUND },
    { PM_PART_NOSE, PM_PART_PILOT, 2.f, 0, 0, PM_CONTACT_REBOUND },

    // a nose into a wing or a tail breaks it, and its propeller shatters: the struck aircraft breaks
    // up, and the other must glide down
    { PM_PART_NOSE, PM_PART_WING, 8.f, PM_LOSE_ENGINE, PM_LOSE_STRUCTURE, PM_CONTACT_TEAR },
    { PM_PART_NOSE, PM_PART_TAIL, 20.f, PM_LOSE_ENGINE, PM_LOSE_STRUCTURE, PM_CONTACT_TEAR },
    { PM_PART_TAIL, PM_PART_NOSE, 74.9f, PM_LOSE_STRUCTURE, PM_LOSE_ENGINE, PM_CONTACT_TEAR },

    // a wing into a wing, or into a tail, and each loses what was struck
    { PM_PART_WING, PM_PART_WING, 30.f, PM_LOSE_STRUCTURE, PM_LOSE_STRUCTURE, PM_CONTACT_TEAR },
    { PM_PART_WING, PM_PART_TAIL, 50.f, PM_LOSE_STRUCTURE, PM_LOSE_STRUCTURE, PM_CONTACT_TEAR },

    // the fuselage breaks the wing that strikes it, and holds: Boelcke's wing failed, and Böhme landed
    { PM_PART_FUSELAGE, PM_PART_WING, 10.f, 0, PM_LOSE_STRUCTURE, PM_CONTACT_TEAR },
    { PM_PART_FUSELAGE, PM_PART_TAIL, 60.f, 0, PM_LOSE_STRUCTURE, PM_CONTACT_TEAR },

    // a struck cockpit loses its crewman, whatever struck it
    { PM_PART_WING, PM_PART_PILOT, 15.f, PM_LOSE_STRUCTURE, PM_LOSE_PILOT, PM_CONTACT_TEAR },
    { PM_PART_NOSE, PM_PART_PILOT, 15.f, PM_LOSE_ENGINE, PM_LOSE_PILOT, PM_CONTACT_REBOUND },
    { PM_PART_TAIL, PM_PART_GUNNER, 20.f, PM_LOSE_STRUCTURE, PM_LOSE_GUNNER, PM_CONTACT_TEAR },

    // hard parts that do not crush rebound, a nose's propeller shattered
    { PM_PART_NOSE, PM_PART_NOSE, 24.9f, PM_LOSE_ENGINE, PM_LOSE_ENGINE, PM_CONTACT_REBOUND },
    { PM_PART_NOSE, PM_PART_FUSELAGE, 12.f, PM_LOSE_ENGINE, 0, PM_CONTACT_REBOUND },
    { PM_PART_FUSELAGE, PM_PART_FUSELAGE, 20.f, 0, 0, PM_CONTACT_REBOUND },

    // and that crush destroy both, and tangle
    { PM_PART_NOSE, PM_PART_NOSE, 25.f, destroyedHard, destroyedHard, PM_CONTACT_TANGLE },
    { PM_PART_FUSELAGE, PM_PART_PILOT, 40.f, destroyedHard, destroyedHard, PM_CONTACT_TANGLE },

    // more nearly head on than across, both are destroyed, whatever met
    { PM_PART_WING, PM_PART_WING, 75.f, destroyedSoft, destroyedSoft, PM_CONTACT_TANGLE },
    { PM_PART_NOSE, PM_PART_TAIL, 100.f, destroyedHard, destroyedSoft, PM_CONTACT_TANGLE },
    { PM_PART_FUSELAGE, PM_PART_WING, 90.f, destroyedHard, destroyedSoft, PM_CONTACT_TANGLE },
  };

  for (size_t i = 0; i < lengthof(cases); i++) {
    const int32_t lossA = Pm_CollisionLosses(cases[i].a, cases[i].b, cases[i].speed);
    const int32_t lossB = Pm_CollisionLosses(cases[i].b, cases[i].a, cases[i].speed);

    ck_assert_msg(lossA == cases[i].lossA && lossB == cases[i].lossB && Pm_CollisionContact(cases[i].a, cases[i].b, cases[i].speed) == cases[i].contact &&
                  Pm_CollisionContact(cases[i].b, cases[i].a, cases[i].speed) == cases[i].contact,
                  "case %zu: %d into %d at %.1f m/s costs %#x and %#x, contact %d", i, cases[i].a, cases[i].b, cases[i].speed,
                  lossA, lossB, Pm_CollisionContact(cases[i].a, cases[i].b, cases[i].speed));
  }
} END_TEST

/**
 * @return The first of the aircraft's hit boxes in the zone, or -1.
 */
static int32_t Test_ZoneBox(const PMoveAircraft *a, PMoveZone zone) {

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == zone) {
      return i;
    }
  }

  return -1;
}

/**
 * @return The airframe's widest hit box, its wings.
 */
static int32_t Test_WingsBox(const PMoveAircraft *a) {

  int32_t wings = -1;
  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == PM_ZONE_AIRFRAME) {
      if (wings < 0 || Box3_Size(a->hitBoxes[i]).y > Box3_Size(a->hitBoxes[wings]).y) {
        wings = i;
      }
    }
  }

  return wings;
}

/**
 * @brief The part a collision meets, by the box and the point: in every aircraft, its engine is its
 * nose, its cockpit its pilot's, its elevator and its tailplane the tail, and its wings' tips, and its
 * ailerons, a side's wings. On a Fokker Dr.I, the fuselage aft of the cockpit carries the tail, and
 * beneath the wings, abreast of the cockpit, is stiff; and an Albatros D.V's belly, under its pilot,
 * meeting another's upper left wing, as Böhme's met Boelcke's, breaks that wing and holds.
 */
START_TEST(check_Aces_CollisionPart) {

  int32_t structure;

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    for (int32_t j = 0; j < a->numHitBoxes; j++) {
      const Vec3 center = Box3_Center(a->hitBoxes[j]);
      const PMoveCollisionPart part = Pm_CollisionPart(a, j, center, &structure);

      switch (a->hitZones[j]) {
        case PM_ZONE_ENGINE:
          ck_assert_msg(part == PM_PART_NOSE && !structure, "%s's engine is part %d", a->name, part);
          break;
        case PM_ZONE_PILOT:
          ck_assert_msg(part == PM_PART_PILOT && !structure, "%s's pilot is part %d", a->name, part);
          break;
        case PM_ZONE_GUNNER:
        case PM_ZONE_GUNNER_1:
        case PM_ZONE_GUNNER_2:
          ck_assert_msg(part == PM_PART_GUNNER && !structure, "%s's gunner is part %d", a->name, part);
          break;
        case PM_ZONE_ELEVATOR:
        case PM_ZONE_RUDDER:
          ck_assert_msg(part == PM_PART_TAIL && structure == PM_LOST_TAIL, "%s's tail surface is part %d", a->name, part);
          break;
        case PM_ZONE_AILERONS:
          ck_assert_msg(part == PM_PART_WING && structure == (center.y > 0.f ? PM_LOST_WING_LEFT : PM_LOST_WING_RIGHT),
                        "%s's aileron is part %d, structure %d", a->name, part, structure);
          break;
        case PM_ZONE_AIRFRAME:
        case PM_ZONE_GAS:
          break;
      }
    }

    // the wings' tips, on their sides
    const int32_t wings = Test_WingsBox(a);
    ck_assert_int_ge(wings, 0);

    const Box3 w = a->hitBoxes[wings];
    const Vec3 middle = Box3_Center(w);

    ck_assert_int_eq(Pm_CollisionPart(a, wings, MakeVec3(middle.x, w.maxs.y - .1f, middle.z), &structure), PM_PART_WING);
    ck_assert_int_eq(structure, PM_LOST_WING_LEFT);
    ck_assert_int_eq(Pm_CollisionPart(a, wings, MakeVec3(middle.x, w.mins.y + .1f, middle.z), &structure), PM_PART_WING);
    ck_assert_int_eq(structure, PM_LOST_WING_RIGHT);
  }

  // a Dr.I's rear fuselage, aft of its pilot, carries its tail; abreast of the cockpit, beneath the
  // wings, it is stiff; and its tail aft of the elevator's leading edge is the tail
  ck_assert_int_ge(Pm_AircraftIndex("fokker-dr1"), 0);
  const PMoveAircraft *dr1 = Pm_Aircraft(Pm_AircraftIndex("fokker-dr1"));

  int32_t fuselage = -1;
  for (int32_t i = 0; i < dr1->numHitBoxes; i++) {
    if (dr1->hitZones[i] == PM_ZONE_AIRFRAME && i != Test_WingsBox(dr1)) {
      fuselage = i;
    }
  }
  ck_assert_int_ge(fuselage, 0);

  ck_assert_int_eq(Pm_CollisionPart(dr1, fuselage, MakeVec3(-1.f, 0.f, 0.f), &structure), PM_PART_TAIL);
  ck_assert_int_eq(structure, PM_LOST_TAIL);
  ck_assert_int_eq(Pm_CollisionPart(dr1, fuselage, MakeVec3(-2.6f, .3f, 0.f), &structure), PM_PART_TAIL);
  ck_assert_int_eq(Pm_CollisionPart(dr1, fuselage, MakeVec3(1.5f, 0.f, -.4f), &structure), PM_PART_FUSELAGE);
  ck_assert_int_eq(structure, 0);

  // Böhme's belly, under his cockpit, meets Boelcke's upper left wing as they close at 10 m/s
  ck_assert_int_ge(Pm_AircraftIndex("albatros-d5"), 0);
  const PMoveAircraft *albatros = Pm_Aircraft(Pm_AircraftIndex("albatros-d5"));

  int32_t belly = -1;
  for (int32_t i = 0; i < albatros->numHitBoxes; i++) {
    if (albatros->hitZones[i] == PM_ZONE_AIRFRAME && i != Test_WingsBox(albatros)) {
      belly = i;
    }
  }
  ck_assert_int_ge(belly, 0);

  const PMoveCollisionPart bohme = Pm_CollisionPart(albatros, belly, MakeVec3(1.f, 0.f, -.4f), &structure);
  ck_assert_int_eq(bohme, PM_PART_FUSELAGE);

  const PMoveCollisionPart boelcke = Pm_CollisionPart(albatros, Test_WingsBox(albatros), MakeVec3(1.5f, 2.f, 1.2f), &structure);
  ck_assert_int_eq(boelcke, PM_PART_WING);
  ck_assert_int_eq(structure, PM_LOST_WING_LEFT);

  ck_assert_int_eq(Pm_CollisionLosses(bohme, boelcke, 10.f), 0);
  ck_assert_int_eq(Pm_CollisionLosses(boelcke, bohme, 10.f), PM_LOSE_STRUCTURE);

  // and had his nose met it, his propeller would have shattered, and he would have glided down
  const PMoveCollisionPart nose = Pm_CollisionPart(albatros, Test_ZoneBox(albatros, PM_ZONE_ENGINE), MakeVec3(2.5f, 0.f, -.3f), &structure);
  ck_assert_int_eq(Pm_CollisionLosses(nose, boelcke, 10.f), PM_LOSE_ENGINE);
  ck_assert_int_eq(Pm_CollisionLosses(boelcke, nose, 10.f), PM_LOSE_STRUCTURE);
} END_TEST

/**
 * @brief A hit box of a wing or a tail that has broken away is not there to hit, on its own side alone;
 * and nothing is gone from an airframe that holds, nor from its crew's places.
 */
START_TEST(check_Aces_HitBoxGone) {

  ck_assert_int_ge(Pm_AircraftIndex("albatros-d5"), 0);
  const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex("albatros-d5"));

  const int32_t wings = Test_WingsBox(a);
  ck_assert_int_ge(wings, 0);

  const Box3 w = a->hitBoxes[wings];
  const Vec3 middle = Box3_Center(w);
  const Vec3 left = MakeVec3(middle.x, w.maxs.y - .1f, middle.z);
  const Vec3 right = MakeVec3(middle.x, w.mins.y + .1f, middle.z);

  ck_assert(!Pm_HitBoxGone(a, wings, left, 0));
  ck_assert(Pm_HitBoxGone(a, wings, left, PM_LOST_WING_LEFT));
  ck_assert(!Pm_HitBoxGone(a, wings, right, PM_LOST_WING_LEFT));
  ck_assert(Pm_HitBoxGone(a, wings, right, PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT));

  const int32_t pilot = Test_ZoneBox(a, PM_ZONE_PILOT);
  ck_assert_int_ge(pilot, 0);
  ck_assert(!Pm_HitBoxGone(a, pilot, Box3_Center(a->hitBoxes[pilot]), PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT | PM_LOST_TAIL));

  const int32_t elevator = Test_ZoneBox(a, PM_ZONE_ELEVATOR);
  ck_assert_int_ge(elevator, 0);
  ck_assert(Pm_HitBoxGone(a, elevator, Box3_Center(a->hitBoxes[elevator]), PM_LOST_TAIL));
  ck_assert(!Pm_HitBoxGone(a, elevator, Box3_Center(a->hitBoxes[elevator]), PM_LOST_WING_LEFT));
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddDamageTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_Slump);
  tcase_add_test(tcase, check_Aces_Balloon);
  tcase_add_test(tcase, check_Aces_BalloonDamage);
  tcase_add_test(tcase, check_Aces_AirframeStructure);
  tcase_add_test(tcase, check_Aces_BalloonHaul);
  tcase_add_test(tcase, check_Aces_WreckFlies);
  tcase_add_test(tcase, check_Aces_LostSurfaces);
  tcase_add_test(tcase, check_Aces_BrokenUp);
  tcase_add_test(tcase, check_Aces_Shimmy);
  tcase_add_test(tcase, check_Aces_ShimmyBots);
  tcase_add_test(tcase, check_Aces_WoundCurves);
  tcase_add_test(tcase, check_Aces_OilCurves);
  tcase_add_test(tcase, check_Aces_OilRegion);
  tcase_add_test(tcase, check_Aces_Collision);
  tcase_add_test(tcase, check_Aces_CollisionPart);
  tcase_add_test(tcase, check_Aces_HitBoxGone);
}
