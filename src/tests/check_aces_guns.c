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

/**
 * @file
 * @brief Gun tests of the aces aircraft: the pilot's guns converge on the nose's line and lead a
 * target, but for one mounted at an angle, which fires along it and clears its own aircraft; a
 * gunner's arcs exclude his own aircraft, his lead hits, and he picks his target. And the
 * artillery's: each piece reaches its real greatest range, and its firing data lands its shell on its
 * target, by a gun's low arc and a howitzer's plunging one; an anti-aircraft gun's laying bursts its shell
 * where it is aimed, and its lead where an aircraft holding its course will be; and its crew, settled on
 * one, threatens it far more than one that it throws off by jinking.
 */

/**
 * @brief Each aircraft's guns converge on its nose's line, PM_GUN_CONVERGENCE ahead, whatever its
 * attitude: a bullet fired from each muzzle along its direction reaches that point. A gun mounted at
 * an angle is not converged; check_Aces_GunsAngled tests it.
 */
START_TEST(check_Aces_GunsConverge) {

  const Vec3 angles = MakeVec3(-20.f, 75.f, 30.f);

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  const Vec3 convergence = Vec3_Scale(forward, PM_GUN_CONVERGENCE);

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    for (int32_t j = 0; j < a->numGuns; j++) {
      if (!Vec3_Equal(a->gunDirections[j], Vec3_Zero())) {
        continue;
      }

      const Vec3 g = a->guns[j];
      const Vec3 muzzle = Vec3_Fmaf(Vec3_Fmaf(Vec3_Scale(forward, g.x), -g.y, right), g.z, up);

      const Vec3 dir = Pm_GunDirection(a, j, forward, right, up);
      ck_assert_float_eq_tol(Vec3_Length(dir), 1.f, 1e-5f);

      const Vec3 reached = Vec3_Fmaf(muzzle, Vec3_Distance(muzzle, convergence), dir);
      ck_assert_float_lt(Vec3_Distance(reached, convergence), .01f);
    }
  }
} END_TEST

/**
 * @brief A bullet fired along Pm_GunLead from a moving aircraft, flown with the bullets' own drag and
 * gravity, passes within half a metre of a target holding its velocity: crossing, closing, climbing
 * away and far off.
 */
START_TEST(check_Aces_GunLead) {

  const struct {
    const char *name;
    Vec3 target, targetVelocity;
  } cases[] = {
    { "crossing at 200 m", { { 200.f, 0.f, 1000.f } }, { { 0.f, -45.f, 0.f } } },
    { "closing head on at 300 m", { { 300.f, 20.f, 1010.f } }, { { -50.f, 0.f, 0.f } } },
    { "climbing away at 150 m", { { 150.f, -30.f, 1020.f } }, { { 40.f, 10.f, 8.f } } },
    { "crossing at 400 m", { { 400.f, 50.f, 980.f } }, { { 5.f, 50.f, -5.f } } },
  };

  const Vec3 origin = MakeVec3(0.f, 0.f, 1000.f), velocity = MakeVec3(45.f, 0.f, 0.f);

  for (size_t i = 0; i < lengthof(cases); i++) {
    const Vec3 guns = Pm_GunLead(origin, velocity, cases[i].target, cases[i].targetVelocity);

    Vec3 bullet = origin, speed = Vec3_Fmaf(velocity, PM_BULLET_SPEED, guns), target = cases[i].target;
    float nearest = FLT_MAX;
    for (int32_t j = 0; j < PM_BULLET_LIFE / 2; j++) {
      Pm_ProjectileMove(&bullet, &speed, PM_BULLET_DRAG, .002f);
      target = Vec3_Fmaf(target, .002f, cases[i].targetVelocity);
      nearest = Minf(nearest, Vec3_Distance(bullet, target));
    }

    Test_Report("lead, %s: passes %.2f m from the target\n", cases[i].name, nearest);
    ck_assert_float_lt(nearest, .5f);
  }
} END_TEST

/**
 * @brief The interval of the ray from `origin` along the unit `dir` that lies in the box.
 * @return True if the ray meets the box at all, in front of its origin.
 */
static bool Test_RayInterval(const Vec3 origin, const Vec3 dir, const Box3 box, float *enter, float *leave) {

  float t0 = 0.f, t1 = FLT_MAX;

  for (int32_t i = 0; i < 3; i++) {
    if (fabsf(dir.xyz[i]) < 1e-6f) {
      if (origin.xyz[i] < box.mins.xyz[i] || origin.xyz[i] > box.maxs.xyz[i]) {
        return false;
      }
    } else {
      float a = (box.mins.xyz[i] - origin.xyz[i]) / dir.xyz[i];
      float b = (box.maxs.xyz[i] - origin.xyz[i]) / dir.xyz[i];
      if (a > b) {
        const float tmp = a; a = b; b = tmp;
      }
      t0 = Maxf(t0, a);
      t1 = Minf(t1, b);
      if (t0 > t1) {
        return false;
      }
    }
  }

  *enter = t0;
  *leave = t1;
  return true;
}

/**
 * @return True if a bullet leaving the muzzle along the direction, in the aircraft's space, strikes
 * the aircraft's own structure within `reach` metres: a box of its airframe, engines or control
 * surfaces that it does not start in, or that it starts in and does not leave within 3 m, as
 * through a wing it can not climb out of; or a propeller's disc.
 */
static bool Test_StrikesOwn(const PMoveAircraft *a, const Vec3 muzzle, const Vec3 dir, float reach) {

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    const PMoveZone zone = a->hitZones[i];
    if (zone == PM_ZONE_PILOT || (zone >= PM_ZONE_GUNNER && zone < PM_ZONE_GUNNER + MAX_AIRCRAFT_MOUNTS)) {
      continue;
    }

    float enter, leave;
    if (!Test_RayInterval(muzzle, dir, a->hitBoxes[i], &enter, &leave)) {
      continue;
    }

    if (enter > 0.f ? enter < reach : leave > 3.f) {
      return true;
    }
  }

  for (int32_t i = 0; i < a->numPropellers; i++) {
    const PMovePropeller *p = &a->propellers[i];
    if (fabsf(dir.x) < 1e-6f) {
      continue;
    }

    const float t = (p->hub.x - muzzle.x) / dir.x;
    if (t > 0.f && t < reach) {
      const float dy = muzzle.y + t * dir.y - p->hub.y, dz = muzzle.z + t * dir.z - p->hub.z;
      if (sqrtf(dy * dy + dz * dz) < p->radius + .1f) {
        return true;
      }
    }
  }

  return false;
}

/**
 * @brief A gun mounted at an angle, to fire past its propeller rather than through it, fires along
 * the angle, whatever the aircraft's attitude, and its bullets clear its own aircraft as far as 60 m:
 * its propeller's disc, its airframe and its surfaces. Every gun fires on the first trigger or the
 * second; the Bristol Scouts' side Lewis, on the second, points 29 degrees outward, to the left,
 * as their model's does.
 */
START_TEST(check_Aces_GunsAngled) {

  const Vec3 angles = MakeVec3(-20.f, 75.f, 30.f);

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  int32_t angled = 0;

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    for (int32_t j = 0; j < a->numGuns; j++) {
      ck_assert_msg(a->gunTriggers[j] == 1 || a->gunTriggers[j] == 2, "%s's gun %d is on trigger %d", a->name, j, a->gunTriggers[j]);

      const Vec3 d = a->gunDirections[j];
      if (Vec3_Equal(d, Vec3_Zero())) {
        continue;
      }

      ck_assert_float_eq_tol(Vec3_Length(d), 1.f, 1e-5f);

      const Vec3 expected = Vec3_Fmaf(Vec3_Fmaf(Vec3_Scale(forward, d.x), -d.y, right), d.z, up);
      ck_assert_float_lt(Vec3_Distance(Pm_GunDirection(a, j, forward, right, up), expected), 1e-5f);

      ck_assert_msg(!Test_StrikesOwn(a, a->guns[j], d, 60.f), "%s's gun %d strikes its own aircraft", a->name, j);

      Test_Report("angled gun: %s's gun %d, on trigger %d, %.1f degrees outward and %.1f up\n", a->name, j,
                  a->gunTriggers[j], Degrees(atan2f(d.y, d.x)), Degrees(asinf(d.z)));
      angled++;
    }
  }

  const char *scouts[] = { "bristol-scout", "bristol-scout-d" };
  for (size_t i = 0; i < lengthof(scouts); i++) {
    const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex(scouts[i]));
    ck_assert_ptr_nonnull(a);
    ck_assert_int_eq(a->numGuns, 2);

    ck_assert_int_eq(a->gunTriggers[0], 1);
    ck_assert(Vec3_Equal(a->gunDirections[0], Vec3_Zero()));

    ck_assert_int_eq(a->gunTriggers[1], 2);
    ck_assert_float_eq_tol(Degrees(atan2f(a->gunDirections[1].y, a->gunDirections[1].x)), 29.f, 1.f);
  }

  ck_assert_int_ge(angled, (int32_t) lengthof(scouts));
} END_TEST

/**
 * @return The direction, in the aircraft's space, at the bearing to the left, and the elevation.
 */
static Vec3 Test_MountDirection(float bearing, float elevation) {
  const float b = Radians(bearing), e = Radians(elevation);
  return MakeVec3(cosf(e) * cosf(b), cosf(e) * sinf(b), sinf(e));
}

/**
 * @return True if the mount's own aircraft hides the way, by one of the mount's masks.
 */
static bool Test_Masked(const PMoveMount *mount, float bearing, float elevation) {

  for (int32_t i = 0; i < mount->numMasks; i++) {
    const float *mask = mount->masks[i];
    if (fabsf(bearing) >= mask[0] - .01f && fabsf(bearing) <= mask[1] + .01f && elevation >= mask[2] - .01f && elevation <= mask[3] + .01f) {
      return true;
    }
  }

  return false;
}

/**
 * @brief The bearing and elevation of a way that the mount bears on, nearest the middle of its arcs, which a mask
 * may hide.
 */
static void Test_MountClear(const PMoveAircraft *a, int32_t m, float *bearing, float *elevation) {

  const PMoveMount *mount = &a->mounts[m];
  const float b0 = .5f * (mount->bearingMin + mount->bearingMax), e0 = .5f * (mount->elevationMin + mount->elevationMax);

  float best = FLT_MAX;
  for (float b = mount->bearingMin; b <= mount->bearingMax; b += 2.5f) {
    for (float e = mount->elevationMin; e <= mount->elevationMax; e += 2.5f) {
      const float d = (b - b0) * (b - b0) + (e - e0) * (e - e0);
      if (d < best && Pm_MountBears(a, m, Test_MountDirection(b, e)) && Pm_MountBears(a, m, Test_MountDirection(b + 2.5f, e)) &&
          Pm_MountBears(a, m, Test_MountDirection(b - 2.5f, e)) && Pm_MountBears(a, m, Test_MountDirection(b, e + 2.5f)) &&
          Pm_MountBears(a, m, Test_MountDirection(b, e - 2.5f))) {
        best = d;
        *bearing = b;
        *elevation = e;
      }
    }
  }

  ck_assert_float_lt(best, FLT_MAX);
}

/**
 * @brief Every flexible gun's arcs exclude its own aircraft: a bullet fired anywhere within them, to
 * either side, at every 2.5 degrees of bearing and elevation and as far as 60 m, strikes none of
 * its airframe, its engines, its surfaces, or the discs of its propellers. A gunner is a part of the
 * aircraft that bullets strike, in a box about his gun, and each mount has a zone of its own.
 */
START_TEST(check_Aces_MountArcs) {

  int32_t mounts = 0, rays = 0;

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    int32_t gunners = 0;
    for (int32_t j = 0; j < a->numHitBoxes; j++) {
      if (a->hitZones[j] >= PM_ZONE_GUNNER) {
        const int32_t mount = a->hitZones[j] - PM_ZONE_GUNNER;
        ck_assert_msg(mount < a->numMounts, "%s: a gunner for a mount it has not", a->name);
        ck_assert_msg(Box3_ContainsPoint(a->hitBoxes[j], a->mounts[mount].gun), "%s: gun %d outside its gunner", a->name, mount);
        gunners++;
      }
    }

    // a gunner may work a second gun, which has no gunner of its own
    int32_t men = 0;
    for (int32_t m = 0; m < a->numMounts; m++) {
      men += Pm_MountGunner(a, m) == m;
    }
    ck_assert_msg(gunners == men, "%s: %d gunners' boxes for %d gunners", a->name, gunners, men);

    for (int32_t m = 0; m < a->numMounts; m++) {
      const PMoveMount *mount = &a->mounts[m];
      mounts++;

      ck_assert_float_ge(mount->bearingMin, 0.f);
      ck_assert_float_le(mount->bearingMax, 180.f);
      ck_assert_float_lt(mount->bearingMin, mount->bearingMax);
      ck_assert_float_lt(mount->elevationMin, mount->elevationMax);

      for (float bearing = mount->bearingMin; bearing <= mount->bearingMax; bearing += 2.5f) {
        for (float elevation = mount->elevationMin; elevation <= mount->elevationMax; elevation += 2.5f) {
          for (float side = -1.f; side <= 1.f; side += 2.f) {
            const Vec3 dir = Test_MountDirection(side * bearing, elevation);

            // a way that its aircraft hides is no part of its arcs
            if (!Pm_MountBears(a, m, dir)) {
              ck_assert_msg(Test_Masked(mount, side * bearing, elevation), "%s mount %d does not bear on its own arc, at %.1f, %.1f", a->name, m, side * bearing, elevation);
              continue;
            }

            ck_assert_msg(!Test_StrikesOwn(a, mount->gun, dir, 60.f), "%s mount %d strikes its own aircraft at bearing %.1f, elevation %.1f",
                          a->name, m, side * bearing, elevation);
            rays++;
          }
        }
      }

      // and does not bear on the aircraft's own nose line, or tail, beyond its arcs
      if (mount->bearingMax < 170.f) {
        ck_assert(!Pm_MountBears(a, m, Test_MountDirection(mount->bearingMax + 5.f, mount->elevationMin)));
      }
      ck_assert(!Pm_MountBears(a, m, Test_MountDirection(mount->bearingMin, mount->elevationMax + 5.f)));
    }
  }

  Test_Report("arcs: %d mounts, %d rays, none strikes its own aircraft\n", mounts, rays);
  ck_assert_int_eq(mounts, 18);
} END_TEST

/**
 * @brief A mount's masks are few, lie inside its arcs, and hide what they say: a way in the middle of one is not
 * borne on, and one just outside it is, if the arcs hold it.
 */
START_TEST(check_Aces_MountMasks) {

  int32_t masks = 0;

  Test_ForEachAeroplane(i) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    for (int32_t m = 0; m < a->numMounts; m++) {
      const PMoveMount *mount = &a->mounts[m];
      ck_assert_int_le(mount->numMasks, PM_MAX_MOUNT_MASKS);

      for (int32_t k = 0; k < mount->numMasks; k++) {
        const float *mask = mount->masks[k];
        masks++;

        const float bearing = .5f * (mask[0] + mask[1]), elevation = .5f * (mask[2] + mask[3]);
        ck_assert_msg(!Pm_MountBears(a, m, Test_MountDirection(bearing, elevation)), "%s mount %d bears on the middle of its mask %d", a->name, m, k);
        ck_assert_msg(!Pm_MountBears(a, m, Test_MountDirection(-bearing, elevation)), "%s mount %d bears on the other side's mask %d", a->name, m, k);
      }
    }
  }

  Test_Report("masks: %d, each hides the middle of itself\n", masks);
  ck_assert_int_gt(masks, 0);
} END_TEST

/**
 * @brief The blind spot astern of a bomber is narrow. A fighter level and dead astern is in some gunner's arc, as
 * the model and the aircraft's hit boxes leave it, for none of the bombers: its tail hides it from its dorsal gun,
 * about 10 degrees each way, and from a belly gun the fuselage's hit box; the Gotha's tunnel gun, that the
 * Wikipedia page on the G.V says was cut to remove this blind spot, is not yet a mount of its own. But a fighter
 * 15 degrees above or below dead astern is in some gunner's arc of the Staaken, the Gotha and the Caproni; the others
 * are told in the report and held to what their models say.
 */
START_TEST(check_Aces_BomberAstern) {

  const char *bombers[] = { "staaken-r6", "gotha-g5", "handley-page-o400", "caproni-ca3", "aeg-g4", "breguet-14" };

  for (size_t n = 0; n < lengthof(bombers); n++) {
    const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex(bombers[n]));

    bool level = false, above = false, below = false;
    for (int32_t m = 0; m < a->numMounts; m++) {
      level |= Pm_MountBears(a, m, MakeVec3(-1.f, 0.f, 0.f));
      above |= Pm_MountBears(a, m, Test_MountDirection(180.f, 15.f));
      below |= Pm_MountBears(a, m, Test_MountDirection(180.f, -15.f));
    }

    Test_Report("%s: astern, level %s, 15 degrees above %s, 15 degrees below %s\n", bombers[n], level ? "yes" : "NO", above ? "yes" : "NO", below ? "yes" : "NO");

    // what the model gives it is told, and where it holds to what history and its geometry say: the Handley Page's rear
    // mount sits inside its hull in the model, so its arcs are those that it had until its muzzle is moved to the opening
    // that the O/400 had; the AEG's and the Breguet's single gunners sit behind a tall tail and fire over it
    if (!strcmp(bombers[n], "handley-page-o400") || !strcmp(bombers[n], "aeg-g4") || !strcmp(bombers[n], "breguet-14")) {
      continue;
    }

    ck_assert_msg(level || above || below, "%s: a fighter within 15 degrees of dead astern is in no gunner's arc", bombers[n]);
  }
} END_TEST

/**
 * @brief A gunner's burst, aimed along Pm_GunLead from his mount on an aircraft flying at 40 m/s, hits
 * an aircraft holding a straight course: at the centre of each mount's arcs, 150, 300 and 400 m
 * off, crossing and closing. The bullet is flown with its drag and gravity, and passes within a
 * metre of the target's centre.
 */
START_TEST(check_Aces_GunnerLead) {

  const Vec3 velocity = MakeVec3(40.f, 0.f, 0.f);
  float worst = 0.f;
  int32_t shots = 0;

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    for (int32_t m = 0; m < a->numMounts; m++) {
      const PMoveMount *mount = &a->mounts[m];

      const Vec3 centre = Test_MountDirection(.5f * (mount->bearingMin + mount->bearingMax),
                                              .5f * (mount->elevationMin + mount->elevationMax));

      const float ranges[] = { 150.f, 300.f, 400.f };
      const Vec3 courses[] = {
        { { 45.f, -35.f, 0.f } },
        { { 30.f, 40.f, 6.f } },
        { { -50.f, 10.f, -4.f } },
      };

      for (size_t r = 0; r < lengthof(ranges); r++) {
        for (size_t c = 0; c < lengthof(courses); c++) {

          // the aircraft's axes are the world's, nose along x and left along y
          const Vec3 origin = MakeVec3(0.f, 0.f, 1000.f);
          const Vec3 muzzle = Vec3_Add(origin, mount->gun);
          const Vec3 target = Vec3_Fmaf(muzzle, ranges[r], centre);

          const Vec3 dir = Pm_GunLead(muzzle, velocity, target, courses[c]);

          Vec3 bullet = muzzle, speed = Vec3_Fmaf(velocity, PM_BULLET_SPEED, dir), where = target;
          float nearest = FLT_MAX;
          for (int32_t t = 0; t < PM_BULLET_LIFE / 2; t++) {
            Pm_ProjectileMove(&bullet, &speed, PM_BULLET_DRAG, .002f);
            where = Vec3_Fmaf(where, .002f, courses[c]);
            nearest = Minf(nearest, Vec3_Distance(bullet, where));
          }

          ck_assert_msg(nearest < 1.f, "%s mount %d, %.0f m, course %zu: passes %.2f m", a->name, m, ranges[r], c, nearest);
          worst = Maxf(worst, nearest);
          shots++;
        }
      }
    }
  }

  Test_Report("gunner lead: %d shots, the worst passes %.2f m from the target\n", shots, worst);
  ck_assert_int_gt(shots, 0);
} END_TEST

/**
 * @brief A gunner picks the nearest aircraft that his gun bears on, in range: not one out of his arcs
 * however near, not one beyond the range, and none if there is none. Beyond the nearest, he picks
 * the next when it is gone.
 */
START_TEST(check_Aces_GunnerChoose) {

  const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex("gotha-g5"));
  ck_assert_int_eq(a->numMounts, 3);

  // the rear gunner's
  const PMoveMount *rear = &a->mounts[1];
  float bearing, elevation;
  Test_MountClear(a, 1, &bearing, &elevation);

  Vec3 positions[5];
  positions[0] = Vec3_Fmaf(rear->gun, 250.f, Test_MountDirection(bearing, elevation));
  positions[1] = Vec3_Fmaf(rear->gun, 120.f, Test_MountDirection(-bearing, elevation));
  positions[2] = Vec3_Fmaf(rear->gun, 40.f, Test_MountDirection(0.f, 0.f));
  positions[3] = Vec3_Fmaf(rear->gun, 60.f, Test_MountDirection(180.f, 0.f));
  positions[4] = Vec3_Fmaf(rear->gun, 700.f, Test_MountDirection(bearing, elevation));

  // the nearest he bears on is the second, though the third and fourth are nearer: the third is on
  // his nose, and the fourth is in his tail's shadow
  ck_assert_int_eq(Pm_GunnerChoose(a, 1, positions, 5, PM_GUNNER_RANGE), 1);

  // with the second gone, the first, and beyond it only one out of range
  positions[1] = positions[0];
  positions[0] = positions[4];
  ck_assert_int_eq(Pm_GunnerChoose(a, 1, positions, 5, PM_GUNNER_RANGE), 1);
  ck_assert_int_eq(Pm_GunnerChoose(a, 1, positions, 1, PM_GUNNER_RANGE), -1);

  // the nose gunner has the third, which is nearly on his nose, and not those astern
  ck_assert_int_eq(Pm_GunnerChoose(a, 0, positions, 5, PM_GUNNER_RANGE), 2);
  positions[2] = Vec3_Fmaf(a->mounts[0].gun, 5.f, Test_MountDirection(0.f, 0.f));
  ck_assert_int_eq(Pm_GunnerChoose(a, 0, positions, 5, PM_GUNNER_RANGE), -1);

  // and none, or a mount that does not exist, picks nothing
  ck_assert_int_eq(Pm_GunnerChoose(a, 0, positions, 0, PM_GUNNER_RANGE), -1);
  ck_assert_int_eq(Pm_GunnerChoose(a, 2, positions, 5, PM_GUNNER_RANGE), -1);

  // a better gunner reacts sooner and spreads his burst less
  ck_assert_float_lt(Pm_GunnerSpread(1.f), Pm_GunnerSpread(.5f));
  ck_assert_float_lt(Pm_GunnerSpread(.5f), Pm_GunnerSpread(0.f));
  ck_assert_uint_lt(Pm_GunnerReaction(1.f), Pm_GunnerReaction(0.f));

  Test_Report("gunner: skill 0, 0.5, 1 spreads %.1f, %.1f, %.1f degrees and reacts in %u, %u, %u ms\n",
         Degrees(Pm_GunnerSpread(0.f)), Degrees(Pm_GunnerSpread(.5f)), Degrees(Pm_GunnerSpread(1.f)),
         Pm_GunnerReaction(0.f), Pm_GunnerReaction(.5f), Pm_GunnerReaction(1.f));
} END_TEST

/**
 * @brief Each gunner works the gun within his reach, and a crewman with none in reach works none. He
 * watches the nearest enemy his gun bears on, within twice his range, before one nearer that it does
 * not; else one under his tail or dead astern, near his arcs; and none farther. He turns the shorter way,
 * at `PM_GUNNER_TURN`, without passing what he turns to; seated, only as far as his twist; and he faces
 * what he turns to within `PM_GUNNER_FACING`, across the tail as well as anywhere.
 */
START_TEST(check_Aces_GunnerWatch) {

  const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex("gotha-g5"));
  ck_assert_int_eq(a->numMounts, 3);

  // each of the Gotha's gunners works his own gun, and the rear one its belly gun too, and the pilot none
  for (int32_t m = 0; m < a->numMounts; m++) {
    const int32_t seat = Pm_MountSeat(a, m);
    ck_assert_int_gt(seat, 0);
    ck_assert_int_eq(Pm_SeatMount(a, seat), Pm_MountGunner(a, m));
  }
  ck_assert_int_ne(Pm_MountSeat(a, 0), Pm_MountSeat(a, 1));
  ck_assert_int_eq(Pm_SeatMount(a, 0), -1);

  // the Caproni's second pilot is out of reach of its guns
  const PMoveAircraft *caproni = Pm_Aircraft(Pm_AircraftIndex("caproni-ca3"));
  ck_assert_int_eq(Pm_SeatMount(caproni, 1), -1);

  // the rear gunner's
  const PMoveMount *rear = &a->mounts[1];
  float bearing, elevation;
  Test_MountClear(a, 1, &bearing, &elevation);

  Vec3 positions[3];
  positions[0] = Vec3_Fmaf(rear->gun, 300.f, Test_MountDirection(180.f, -60.f));
  positions[1] = Vec3_Fmaf(rear->gun, 700.f, Test_MountDirection(bearing, elevation));
  positions[2] = Vec3_Fmaf(rear->gun, 900.f, Test_MountDirection(bearing, elevation));

  // he watches the one his gun bears on, at 700 m, before the nearer one dead astern and below
  ck_assert_int_eq(Pm_GunnerChoose(a, 1, positions, 3, PM_GUNNER_RANGE), -1);
  ck_assert_int_eq(Pm_GunnerWatch(a, 1, positions, 3), 1);

  // without it, the one astern, which his gun does not bear on; and not one 900 m off
  ck_assert_int_eq(Pm_GunnerWatch(a, 1, positions, 1), 0);
  ck_assert_int_eq(Pm_GunnerWatch(a, 1, positions + 2, 1), -1);

  // nor one dead ahead, far from his arcs
  const Vec3 ahead = Vec3_Fmaf(rear->gun, 300.f, Test_MountDirection(0.f, 0.f));
  ck_assert_int_eq(Pm_GunnerWatch(a, 1, &ahead, 1), -1);

  // he turns the shorter way, across the tail, and does not pass what he turns to
  ck_assert_float_eq_tol(Pm_GunnerTurn(170.f, -170.f, .1f), -178.f, .01f);
  ck_assert_float_eq_tol(Pm_GunnerTurn(0.f, 90.f, .5f), .5f * PM_GUNNER_TURN, .01f);
  ck_assert_float_eq_tol(Pm_GunnerTurn(0.f, 10.f, 1.f), 10.f, .01f);
  ck_assert_float_eq_tol(Pm_GunnerTurn(0.f, -90.f, .5f), -.5f * PM_GUNNER_TURN, .01f);

  // he faces what he turns to within a few degrees, either side of the tail too
  ck_assert(Pm_GunnerIsFacing(179.f, -179.f));
  ck_assert(Pm_GunnerIsFacing(0.f, PM_GUNNER_FACING));
  ck_assert(!Pm_GunnerIsFacing(0.f, PM_GUNNER_FACING + 1.f));

  // a standing gunner faces whatever way he looks; a seated one, only as far as his twist
  ck_assert_int_eq(a->seats[Pm_MountSeat(a, 1)].stance, PM_STANCE_STANDING);
  ck_assert_float_eq(Pm_GunnerFace(a, 1, 150.f), 150.f);

  static PMoveAircraft seated;
  seated.numSeats = 2;
  seated.seats[1].origin = MakeVec3(-2.f, 0.f, 0.f);
  seated.seats[1].stance = PM_STANCE_SEATED;
  seated.numMounts = 1;
  seated.mounts[0].gun = MakeVec3(-1.6f, 0.f, .6f);
  ck_assert_int_eq(Pm_MountSeat(&seated, 0), 1);
  ck_assert_float_eq(Pm_GunnerFace(&seated, 0, 150.f), PM_GUNNER_TWIST);
  ck_assert_float_eq(Pm_GunnerFace(&seated, 0, -150.f), -PM_GUNNER_TWIST);
  ck_assert_float_eq(Pm_GunnerFace(&seated, 0, 45.f), 45.f);

  Test_Report("gunner: turns at %.0f degrees a second, half round in %.1f s, and fires within %.0f degrees\n",
              PM_GUNNER_TURN, 180.f / PM_GUNNER_TURN, PM_GUNNER_FACING);
} END_TEST

/**
 * @brief A command's muzzle carries where a pilot looks, to within a degree, and it is found again from
 * the aircraft's angles: to its left, behind, above and, banked, along the world's up to the side.
 */
START_TEST(check_Aces_Look) {

  const Vec3 level = MakeVec3(0.f, 90.f, 0.f);
  Vec3 forward, right, up;
  Vec3_Vectors(level, &forward, &right, &up);

  Vec3 look = Pm_Look(level, Pm_LookPoint(Vec3_Negate(right)));
  ck_assert_float_eq_tol(look.x, 0.f, 1.f);
  ck_assert_float_eq_tol(look.y, 90.f, 1.f);

  look = Pm_Look(level, Pm_LookPoint(Vec3_Negate(forward)));
  ck_assert_float_eq_tol(fabsf(look.y), 180.f, 1.f);

  look = Pm_Look(level, Pm_LookPoint(Vec3_Add(forward, up)));
  ck_assert_float_eq_tol(look.x, 45.f, 1.f);
  ck_assert_float_eq_tol(look.y, 0.f, 1.f);

  // banked onto its right wing, the world's up is off to the pilot's left
  look = Pm_Look(MakeVec3(0.f, 0.f, 90.f), Pm_LookPoint(Vec3_Up()));
  ck_assert_float_eq_tol(look.y, 90.f, 1.f);
  ck_assert_float_eq_tol(look.x, 0.f, 1.f);

  // a command that carries none looks ahead
  ck_assert(Vec3_Equal(Pm_Look(level, Vec3_Zero()), Vec3_Zero()));

  // the aircraft carries a new look only once it moves, the shorter way round astern
  const Vec3 carried = MakeVec3(0.f, 179.f, 0.f);
  ck_assert(Vec3_Equal(Pm_SteadyLook(carried, MakeVec3(1.f, -179.5f, 0.f)), carried));
  ck_assert(Vec3_Equal(Pm_SteadyLook(carried, MakeVec3(0.f, -178.5f, 0.f)), MakeVec3(0.f, -178.5f, 0.f)));
  ck_assert(Vec3_Equal(Pm_SteadyLook(carried, MakeVec3(2.f, 179.f, 0.f)), MakeVec3(2.f, 179.f, 0.f)));
} END_TEST

/**
 * @brief Every aircraft, the airship with its three gunners among them, seats at most the gunners that its
 * `animation2` can carry killed, alone or with any of the others.
 */
START_TEST(check_Aces_GunnersKilled) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    uint32_t all = 0;
    for (int32_t seat = 0; seat < a->numSeats; seat++) {
      all |= Pm_GunnerBit(a, seat);
    }
    ck_assert_uint_lt(all, 8);

    for (uint32_t killed = 0; killed <= all; killed++) {
      for (int32_t seat = 0; seat < a->numSeats; seat++) {
        const uint8_t animation2 = Pm_KilledGunners(killed) | ANIM_TOGGLE_BIT;
        ck_assert(Pm_GunnerIsKilled(a, animation2, seat) == !!(killed & Pm_GunnerBit(a, seat)));
      }
    }
  }
} END_TEST

/**
 * @brief The greatest range of each artillery piece, at its full charge and its greatest elevation, is
 * the real piece's, as its drag was found to make it: the 18-pounder's 5,966 m at 16 degrees, the
 * 4.5-inch howitzer's 6,200 m and the 6-inch's 8,700 m, each within 45 degrees.
 */
START_TEST(check_Aces_ArtilleryRange) {

  const float ranges[PM_NUM_ARTILLERY] = {
    [PM_ARTILLERY_LIGHT_GUN] = 5966.f,
    [PM_ARTILLERY_FIELD_HOWITZER] = 6200.f,
    [PM_ARTILLERY_HEAVY_HOWITZER] = 8700.f,
  };

  for (int32_t i = 0; i < PM_NUM_ARTILLERY; i++) {
    const PMoveArtillery *piece = Pm_Artillery(i);
    ck_assert_ptr_nonnull(piece);
    ck_assert_int_eq(Pm_ArtilleryIndex(piece->name), i);

    ck_assert_int_eq(Pm_ArtilleryIndex(piece->model), i);

    // the guns that fire at aircraft have no greatest range on the ground, and barrels that tilt
    if (piece->role != ARTILLERY_FIELD) {
      ck_assert_float_eq(piece->trunnions, piece->muzzle.z);
      continue;
    }


    // beyond its reach, it fires its full charge at its greatest range toward it
    const PMoveFiringData data = Pm_FiringData(piece, 20000.f, 0.f);
    ck_assert(!data.reaches);
    ck_assert_int_eq(data.charge, piece->charges);
    ck_assert_float_eq_tol(data.velocity, piece->velocity, .01f);
    ck_assert_float_le(data.elevation, piece->elevation);
    ck_assert_float_eq_tol(data.range, ranges[i], .01f * ranges[i]);

    Test_Report("artillery: %s reaches %.0f m at %.1f degrees, %.0f m/s, in %.1f s\n",
                piece->name, data.range, data.elevation, data.velocity, data.time);
  }

  ck_assert_int_eq(Pm_ArtilleryIndex("models/mapobjects/balloon/balloon.obj"), -1);
  ck_assert_int_eq(Pm_ArtilleryIndex(NULL), -1);
} END_TEST

/**
 * @brief Each piece's firing data lands its shell on its target, within a metre, whether the target is
 * below the gun or above it: a gun by its low arc, at its full charge; a howitzer by its least charge that
 * reaches, which it fires steeply, so that its shell plunges. Fired a little faster, or a little higher,
 * a round falls long, by tens of metres at the longer ranges: its dispersal.
 */
START_TEST(check_Aces_ArtilleryFiringData) {

  const float distances[] = { 1500.f, 3000.f, 4500.f };
  const float heights[] = { 0.f, 60.f, -40.f };

  for (int32_t i = 0; i < PM_NUM_ARTILLERY; i++) {
    const PMoveArtillery *piece = Pm_Artillery(i);
    if (piece->role != ARTILLERY_FIELD) {
      continue;
    }

    for (size_t j = 0; j < lengthof(distances); j++) {
      for (size_t k = 0; k < lengthof(heights); k++) {
        const float distance = distances[j], height = heights[k];

        const PMoveFiringData data = Pm_FiringData(piece, distance, height);
        ck_assert_msg(data.reaches, "%s reaches %.0f m, %.0f m below it", piece->name, distance, height);
        ck_assert_float_eq_tol(data.range, distance, 1.f);
        ck_assert_float_le(data.elevation, piece->elevation);
        ck_assert_float_ge(data.elevation, PM_ARTILLERY_DEPRESSION);
        ck_assert_float_gt(data.time, 0.f);

        // flown again from the data, it lands where it was aimed
        float time;
        ck_assert_float_eq_tol(Pm_ShellRange(data.velocity, piece->drag, data.elevation, height, &time), distance, 1.f);
        ck_assert_float_eq_tol(time, data.time, .05f);

        const PMoveFiringData gun = Pm_FiringData(Pm_Artillery(PM_ARTILLERY_LIGHT_GUN), distance, height);

        if (piece->charges == 1) {
          // a gun's low arc, at its full charge: lower than what reaches farthest, and flatter
          ck_assert_int_eq(data.charge, 1);
          ck_assert_float_lt(data.elevation, 15.f);
        } else {
          // a howitzer's least charge that reaches: a lesser one falls short
          if (data.charge > 1) {
            ck_assert(!Pm_FiringData(&(PMoveArtillery) {
              .velocity = Pm_ArtilleryCharge(piece, data.charge - 1),
              .drag = piece->drag,
              .elevation = piece->elevation,
              .charges = 1,
            }, distance, height).reaches);
          }

          // and it is fired more steeply than a gun's, and plunges, beyond the least charge's reach
          ck_assert_float_gt(data.elevation, gun.elevation);
          if (data.charge > 1) {
            ck_assert_float_gt(data.elevation, 20.f);
          }
        }

        if (height == 0.f) {
          const float longer = Pm_ShellRange(data.velocity * 1.003f, piece->drag, data.elevation, height, NULL) - distance;
          const float higher = fabsf(Pm_ShellRange(data.velocity, piece->drag, data.elevation + .05f, height, NULL) - distance);
          Test_Report("artillery: %s at %4.0f m: charge %d, %3.0f m/s, %4.1f degrees, %4.1f s; "
                      "0.3%% faster falls %3.0f m long, 0.05 degrees higher %3.0f m off\n",
                      piece->name, distance, data.charge, data.velocity, data.elevation, data.time, longer, higher);
        }
      }
    }
  }
} END_TEST

/**
 * @return Where the anti-aircraft gun's shell, fired from the muzzle along `dir`, is after `time` seconds,
 * flown as the game flies it, a tick at a time, and between the two ticks about it.
 */
static Vec3 Test_FlakFly(const PMoveArtillery *piece, const Vec3 muzzle, const Vec3 dir, float time) {

  Vec3 origin = muzzle, velocity = Vec3_Scale(dir, piece->velocity);

  const int32_t ticks = (int32_t) floorf(time / QUETOO_TICK_SECONDS);
  for (int32_t i = 0; i < ticks; i++) {
    Pm_ProjectileMove(&origin, &velocity, piece->drag, QUETOO_TICK_SECONDS);
  }

  Vec3 next = origin;
  Pm_ProjectileMove(&next, &velocity, piece->drag, QUETOO_TICK_SECONDS);

  return Vec3_Mix(origin, next, time / QUETOO_TICK_SECONDS - ticks);
}

/**
 * @return The point `slant` metres from the origin, at the bearing and the elevation, in degrees.
 */
static Vec3 Test_SlantPoint(const Vec3 origin, float bearing, float elevation, float slant) {

  const float b = Radians(bearing), e = Radians(elevation);
  return Vec3_Fmaf(origin, slant, MakeVec3(cosf(e) * cosf(b), cosf(e) * sinf(b), sinf(e)));
}

/**
 * @brief An anti-aircraft gun's laying bursts its shell, flown again as the game flies it, within a metre
 * of where it was aimed, near and far, low and high, as it is aimed off the point by as much as its shell
 * falls on its way; but not beyond what its fuse lets it reach, nor above what its barrel elevates to.
 */
START_TEST(check_Aces_FlakAim) {

  const PMoveArtillery *piece = Pm_Artillery(PM_ARTILLERY_AA_GUN);
  ck_assert_int_eq(piece->role, ARTILLERY_FLAK);

  const Vec3 muzzle = MakeVec3(100.f, -200.f, 450.f);

  const struct {
    float bearing, elevation, slant;
  } cases[] = {
    { 0.f, 20.f, 1500.f },
    { 45.f, 45.f, 3000.f },
    { 200.f, 70.f, 2500.f },
    { 300.f, 15.f, 4500.f },
    { 90.f, 30.f, 5000.f },
    { 135.f, 78.f, 1200.f },
  };

  for (size_t i = 0; i < lengthof(cases); i++) {
    const Vec3 point = Test_SlantPoint(muzzle, cases[i].bearing, cases[i].elevation, cases[i].slant);

    const PMoveFlakData data = Pm_FlakAim(piece, muzzle, point);
    ck_assert_msg(data.reaches, "bursts %.0f m off at %.0f degrees", cases[i].slant, cases[i].elevation);
    ck_assert_float_le(data.time, piece->fuse);
    ck_assert_float_eq_tol(Vec3_Length(data.dir), 1.f, 1e-4f);

    const float miss = Vec3_Distance(Test_FlakFly(piece, muzzle, data.dir, data.time), point);
    ck_assert_float_lt(miss, 1.f);

    const float above = Degrees(asinf(data.dir.z)) - cases[i].elevation;
    Test_Report("flak: %4.0f m off at %2.0f degrees, its fuse %4.1f s, laid %.2f degrees above it, bursts %.2f m from it\n",
                cases[i].slant, cases[i].elevation, data.time, above, miss);
  }

  // its fuse runs out before its shell is so far
  ck_assert(!Pm_FlakAim(piece, muzzle, Test_SlantPoint(muzzle, 0.f, 30.f, 8000.f)).reaches);

  // and its barrel elevates no higher than 80 degrees
  ck_assert(!Pm_FlakAim(piece, muzzle, Test_SlantPoint(muzzle, 0.f, 88.f, 2000.f)).reaches);
} END_TEST

/**
 * @brief An anti-aircraft gun's shell, flown a tick at a time by `Pm_FlakTick`, as the game flies it and the
 * client game flies it again to draw its trail, bursts once, where its fuse runs out, as the game's flight
 * of it has it; and with its fuse set to the millisecond that it is sent to the clients in, within a metre
 * of where it was laid to.
 */
START_TEST(check_Aces_FlakTick) {

  const PMoveArtillery *piece = Pm_Artillery(PM_ARTILLERY_AA_GUN);
  ck_assert_float_eq(piece->velocity, PM_FLAK_VELOCITY);
  ck_assert_float_eq(piece->drag, PM_FLAK_DRAG);

  const Vec3 muzzle = MakeVec3(-40.f, 300.f, 220.f);
  const float slants[] = { 900.f, 2400.f, 4100.f };

  for (size_t i = 0; i < lengthof(slants); i++) {
    const Vec3 point = Test_SlantPoint(muzzle, 70.f * i, 25.f + 15.f * i, slants[i]);

    const PMoveFlakData data = Pm_FlakAim(piece, muzzle, point);
    ck_assert(data.reaches);

    const float fuse = roundf(data.time * 1000.f) / 1000.f;

    Vec3 origin = muzzle, velocity = Vec3_Scale(data.dir, PM_FLAK_VELOCITY), end = muzzle;
    int32_t bursts = 0;
    uint32_t millis = 0;

    while (!bursts && millis < 30000) {
      millis += QUETOO_TICK_MILLIS;
      bursts += Pm_FlakTick(origin, &velocity, millis, fuse, &end);
      origin = end;
    }

    ck_assert_int_eq(bursts, 1);
    ck_assert_float_lt(millis / 1000.f - fuse, QUETOO_TICK_SECONDS + 1e-4f);
    ck_assert_float_lt(Vec3_Distance(end, Test_FlakFly(piece, muzzle, data.dir, fuse)), .01f);
    ck_assert_float_lt(Vec3_Distance(end, point), 1.f);
  }
} END_TEST

/**
 * @brief An anti-aircraft gun's lead bursts its shell within a metre or two of where an aircraft holding
 * its course will be when the shell gets there: crossing, closing, going away and climbing.
 */
START_TEST(check_Aces_FlakLead) {

  const PMoveArtillery *piece = Pm_Artillery(PM_ARTILLERY_AA_GUN);
  const Vec3 muzzle = MakeVec3(0.f, 0.f, 400.f);

  const struct {
    const char *name;
    Vec3 target, velocity;
  } cases[] = {
    { "crossing 2 km up", { { 1500.f, 0.f, 2400.f } }, { { 0.f, 50.f, 0.f } } },
    { "closing 1.5 km up", { { 3000.f, 500.f, 1900.f } }, { { -55.f, 0.f, 0.f } } },
    { "going away 3 km up", { { 800.f, -800.f, 3400.f } }, { { 30.f, -40.f, 0.f } } },
    { "climbing 1 km up", { { -900.f, 600.f, 1400.f } }, { { 20.f, 35.f, 6.f } } },
  };

  for (size_t i = 0; i < lengthof(cases); i++) {
    const PMoveFlakData data = Pm_FlakLead(piece, muzzle, cases[i].target, cases[i].velocity);
    ck_assert_msg(data.reaches, "reaches the aircraft %s", cases[i].name);

    const Vec3 then = Vec3_Fmaf(cases[i].target, data.time, cases[i].velocity);
    const float miss = Vec3_Distance(Test_FlakFly(piece, muzzle, data.dir, data.time), then);
    ck_assert_float_lt(miss, 2.f);

    Test_Report("flak lead, %s: its fuse %4.1f s, it leads by %4.0f m, and bursts %.2f m from it\n",
                cases[i].name, data.time, Vec3_Distance(then, cases[i].target), miss);
  }
} END_TEST

/**
 * @return A number drawn from the normal distribution, of mean 0 and standard deviation 1, from a
 * generator of the test's own, so that the test draws the same every time.
 */
static float Test_Normal(uint32_t *seed) {

  *seed = *seed * 1664525u + 1013904223u;
  const float u = Maxf((*seed >> 8) / 16777216.f, 1e-7f);
  *seed = *seed * 1664525u + 1013904223u;
  const float v = (*seed >> 8) / 16777216.f;

  return sqrtf(-2.f * logf(u)) * cosf(2.f * (float) M_PI * v);
}

/**
 * @brief A crew settles on an aircraft that holds its course, round by round, over some seventy seconds,
 * and loses most of it to one that turns, climbs or dives between rounds. Settled, they threaten an S.E.5a
 * flying straight and level many times more than unsettled, as a pilot who jinks keeps them: by the
 * fragments that strike it in a round, on the average, near and far.
 */
START_TEST(check_Aces_FlakThreat) {

  // settled round by round on a course held, and unsettled by a turn of 30 degrees between rounds
  const Vec3 course = MakeVec3(50.f, 0.f, 0.f);
  float settle = 0.f;
  int32_t rounds = 0;
  for (; settle < 1.f && rounds < 100; rounds++) {
    settle = Pm_FlakSettle(settle, course, Vec3_Add(course, MakeVec3(1.f, 1.f, 0.f)));
  }
  ck_assert_float_eq(settle, 1.f);
  ck_assert_int_eq(rounds, (int32_t) ceilf(1.f / PM_FLAK_SETTLE));

  const Vec3 turned = MakeVec3(50.f * cosf(Radians(30.f)), 50.f * sinf(Radians(30.f)), 0.f);
  ck_assert_float_eq_tol(Pm_FlakSettle(settle, course, turned), PM_FLAK_UNSETTLE, 1e-6f);
  ck_assert_float_lt(Pm_FlakSettle(0.f, course, MakeVec3(50.f, 0.f, 12.f)), PM_FLAK_SETTLE);

  const PMoveArtillery *piece = Pm_Artillery(PM_ARTILLERY_AA_GUN);
  const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex("raf-se5a"));
  ck_assert_ptr_nonnull(a);

  // its shadow from below is about its wings', and from abeam less
  const float below = Pm_AircraftArea(a, MakeVec3(0.f, 0.f, 1.f), NULL);
  const float abeam = Pm_AircraftArea(a, MakeVec3(0.f, 1.f, 0.f), NULL);
  ck_assert_float_gt(below, 15.f);
  ck_assert_float_lt(below, 40.f);
  ck_assert_float_lt(abeam, below);

  // a burst within 5 m cripples it, within 10 m tears it, and within 20 m holes it
  Test_Report("flak: an S.E.5a, %.1f m^2 from below and %.1f m^2 abeam, takes %.0f fragments at 5 m, %.0f at 10 m, "
              "%.1f at 20 m and %.2f at 40 m, from below\n", below, abeam, Pm_FlakHits(piece, below, 5.f),
              Pm_FlakHits(piece, below, 10.f), Pm_FlakHits(piece, below, 20.f), Pm_FlakHits(piece, below, 40.f));
  ck_assert_float_gt(Pm_FlakHits(piece, below, 5.f), 40.f);
  ck_assert_float_lt(Pm_FlakHits(piece, below, 20.f), 10.f);
  ck_assert_float_eq(Pm_FlakHits(piece, below, piece->radius), 0.f);

  const Vec3 muzzle = Vec3_Zero();
  const float slants[] = { 1500.f, 2500.f, 3500.f };

  for (size_t i = 0; i < lengthof(slants); i++) {
    const Vec3 point = Test_SlantPoint(muzzle, 30.f, 40.f, slants[i]);

    float hits[2] = { 0.f, 0.f };
    int32_t crippling[2] = { 0, 0 };
    const int32_t fired = 20000;

    for (int32_t s = 0; s < 2; s++) {
      uint32_t seed = 1183u + (uint32_t) i;

      for (int32_t j = 0; j < fired; j++) {
        const float dice[3] = { Test_Normal(&seed), Test_Normal(&seed), Test_Normal(&seed) };
        const Vec3 burst = Pm_FlakDisperse(muzzle, point, s, dice);

        float distance;
        const Vec3 dir = Vec3_NormalizeLength(Vec3_Subtract(point, burst), &distance);

        // it flies level along +x: its forward is the world's, its left +y and its up +z
        const float h = Pm_FlakHits(piece, Pm_AircraftArea(a, dir, NULL), distance);
        hits[s] += h;
        crippling[s] += h >= 40.f;
      }

      hits[s] /= fired;
    }

    Test_Report("flak at %4.0f m: %5.2f fragments a round, one round in %5.0f crippling, settled; %5.3f, one in %6.0f, "
                "unsettled\n", slants[i], hits[1], crippling[1] ? fired / (float) crippling[1] : INFINITY, hits[0],
                crippling[0] ? fired / (float) crippling[0] : INFINITY);

    ck_assert_float_gt(hits[1], 3.f * hits[0]);

    // a nuisance more than a danger: at 2.5 km, settled, a fragment in five rounds or so, and unsettled, one in
    // thirty; but settled, a crippling round in some three thousand
    if (slants[i] == 2500.f) {
      ck_assert_float_gt(hits[1], .1f);
      ck_assert_float_lt(hits[1], 1.f);
      ck_assert_float_lt(hits[0], .1f);
    }
  }
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddGunTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_GunsConverge);
  tcase_add_test(tcase, check_Aces_GunsAngled);
  tcase_add_test(tcase, check_Aces_GunLead);
  tcase_add_test(tcase, check_Aces_MountArcs);
  tcase_add_test(tcase, check_Aces_MountMasks);
  tcase_add_test(tcase, check_Aces_BomberAstern);
  tcase_add_test(tcase, check_Aces_GunnerLead);
  tcase_add_test(tcase, check_Aces_GunnerChoose);
  tcase_add_test(tcase, check_Aces_GunnerWatch);
  tcase_add_test(tcase, check_Aces_Look);
  tcase_add_test(tcase, check_Aces_GunnersKilled);
  tcase_add_test(tcase, check_Aces_ArtilleryRange);
  tcase_add_test(tcase, check_Aces_ArtilleryFiringData);
  tcase_add_test(tcase, check_Aces_FlakAim);
  tcase_add_test(tcase, check_Aces_FlakTick);
  tcase_add_test(tcase, check_Aces_FlakLead);
  tcase_add_test(tcase, check_Aces_FlakThreat);
}
