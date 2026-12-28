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
 * @brief Tests of what an aircraft carries, its loadout and its bombs, and of the gunners who fire from it.
 */

/**
 * @brief The loadout that the respawn menu sets clamps: a tank is never empty and never more than
 * full, and the bombs are none, for 0, or one of the aircraft's loads, its first for a load it has not.
 * The aircraft weighs what its load does, by the type of its bombs.
 */
START_TEST(loadout_clamps)
  {
    int32_t index = -1;
    Test_ForEachAeroplane(i) {
      if (Pm_Aircraft(i)->numBombLoads > 3) {
        index = i;
        break;
      }
    }
    ck_assert_int_ge(index, 0);

    const PMoveAircraft *a = Pm_Aircraft(index);
    const int16_t full = (int16_t) lroundf(a->fuel * 10.f);

    GameClient *cl = Test_Client(0, NULL, NULL);
    gameAircraft[0].index = index;

    // no setting: a full tank and the first load
    G_InitInventory_Aces(cl);
    ck_assert_int_eq(full, cl->inventory[AMMO_FUEL]);
    ck_assert_int_eq(a->bombLoads[0].count, cl->inventory[AMMO_BOMBS]);
    ck_assert_ptr_eq(a->bombLoads[0].bomb, gameAircraft[0].bomb);

    char last[8];
    Str_Format(last, sizeof(last), "%d", a->numBombLoads);

    const struct {
      const char *fuel, *bombLoad;
      int16_t expectFuel;
      int32_t expectLoad;
    } cases[] = {
      { "50", "2", (int16_t) lroundf(a->fuel * 5.f), 1 },
      { "75", last, (int16_t) lroundf(a->fuel * 7.5f), a->numBombLoads - 1 },
      { "0", "0", (int16_t) lroundf(a->fuel * .1f), -1 },
      { "-20", "-1", (int16_t) lroundf(a->fuel * .1f), 0 },
      { "100", "99999", full, 0 },
      { "250", "none", full, 0 },
      { "99999999999999999999", "99999999999999999999", full, 0 },
      { "-99999999999999999999", "-99999999999999999999", (int16_t) lroundf(a->fuel * .1f), 0 },
    };

    for (size_t i = 0; i < lengthof(cases); i++) {
      memset(cl->persistent.userInfo, 0, sizeof(cl->persistent.userInfo));
      ck_assert(InfoString_Set(cl->persistent.userInfo, "fuel", cases[i].fuel));
      ck_assert(InfoString_Set(cl->persistent.userInfo, "bombLoad", cases[i].bombLoad));

      G_InitInventory_Aces(cl);
      ck_assert_msg(cl->inventory[AMMO_FUEL] == cases[i].expectFuel, "fuel %s: %d, not %d", cases[i].fuel,
                    cl->inventory[AMMO_FUEL], cases[i].expectFuel);

      const PMoveBombLoad *load = cases[i].expectLoad < 0 ? NULL : &a->bombLoads[cases[i].expectLoad];
      ck_assert_msg(cl->inventory[AMMO_BOMBS] == (load ? load->count : 0), "bombLoad %s: %d bombs, not %d",
                    cases[i].bombLoad, cl->inventory[AMMO_BOMBS], load ? load->count : 0);
      ck_assert_ptr_eq(gameAircraft[0].bomb, load ? load->bomb : NULL);
    }

    // it weighs its bombs by their type: a load of one type weighs as much more as its bombs do
    for (int32_t i = 0; i < a->numBombLoads; i++) {
      char value[8];
      Str_Format(value, sizeof(value), "%d", i + 1);
      ck_assert(InfoString_Set(cl->persistent.userInfo, "bombLoad", value));

      G_InitInventory_Aces(cl);
      G_WriteAircraftStats(cl);

      const PMoveBombLoad *load = &a->bombLoads[i];
      const float fuel = cl->inventory[AMMO_FUEL] / 10.f;
      const float empty = Pm_AircraftMass(a, fuel, cl->inventory[AMMO_BULLETS], 0.f);
      ck_assert_int_eq(cl->ps.stats[STAT_MASS], (int16_t) lroundf(empty + load->count * load->bomb->mass));
    }

    // a bot sets none, whatever its settings say
    struct GameAi bot;
    cl->ai = &bot;
    G_InitInventory_Aces(cl);
    ck_assert_int_eq(full, cl->inventory[AMMO_FUEL]);
    ck_assert_int_eq(a->bombLoads[0].count, cl->inventory[AMMO_BOMBS]);
  }
END_TEST

/**
 * @brief The stats name what brings an aircraft down as a pilot would.
 */
START_TEST(weapons_have_their_own_names)
  {
    ck_assert_str_eq(G_WeaponName_Aces(MOD_MACHINEGUN), "Machine gun");
    ck_assert_str_eq(G_WeaponName_Aces(MOD_FIREBALL), "Fire");
    ck_assert_str_eq(G_WeaponName_Aces(MOD_FALLING), "Crash");
    ck_assert_str_eq(G_WeaponName_Aces(MOD_EXPLOSIVE | MOD_FRIENDLY_FIRE), "Explosion");
  }
END_TEST

/**
 * @brief A bomb is reckoned to fall as a dropped one falls, from beneath the fuselage: ahead along the
 * aircraft's track, by about its speed for the time it falls, a little less for its drag, onto the ground
 * beneath that. Over nothing, it strikes nothing.
 */
START_TEST(bomb_impact)
  {
    gi.Trace = Test_TraceGround;

    GameClient *cl = Test_Client(0, NULL, NULL);
    testEntities[0].s.origin = MakeVec3(100.f, 200.f, 400.f);
    cl->angles = Vec3_Zero();
    cl->ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);

    Vec3 impact;
    ck_assert(G_BombImpact(cl, &impact));

    const float fall = sqrtf(2.f * 399.3f / PM_GRAVITY);
    ck_assert_float_eq_tol(impact.z, 0.f, .01f);
    ck_assert_float_eq_tol(impact.y, 200.f, .01f);
    ck_assert(impact.x > 100.5f + .85f * 40.f * fall);
    ck_assert(impact.x < 100.5f + 1.05f * 40.f * fall);

    // and a faster one throws it further
    cl->ps.pmState.velocity = MakeVec3(60.f, 0.f, 0.f);

    Vec3 further;
    ck_assert(G_BombImpact(cl, &further));
    ck_assert(further.x > impact.x + 15.f * fall);

    gi.Trace = Test_OpenTrace;
    ck_assert(!G_BombImpact(cl, &impact));
  }
END_TEST

/**
 * @brief The second trigger fires the Bristol Scout's side Lewis, and not its first, along the angle
 * that it is mounted at, 29 degrees to the left, from the bullets that the first shares: as fast as
 * the Lewis fires, and not once they are gone. Let go, it fires no more.
 */
START_TEST(second_trigger_fires_the_side_lewis)
  {
    gi.LinkEntity = Test_LinkEntity;
    gi.WriteByte = Test_WriteByte;
    gi.WriteShort = Test_WriteShort;
    gi.WritePosition = Test_WritePosition;
    gi.Multicast = Test_Multicast;

    GameClient *cl = Test_Client(0, NULL, NULL);
    GameAircraftState *s = &gameAircraft[0];
    memset(s, 0, sizeof(*s));

    s->index = Pm_AircraftIndex("bristol-scout");
    ck_assert_int_ge(s->index, 0);

    const PMoveAircraft *a = Pm_Aircraft(s->index);
    ck_assert_int_eq(a->numGuns, 2);
    ck_assert_int_eq(a->gunTriggers[1], 2);

    // level, nose along x, at rest, so that a bullet's velocity is its own along the gun
    cl->entity->s.origin = MakeVec3(0.f, 0.f, 1000.f);
    cl->angles = Vec3_Zero();
    cl->ps.pmState.velocity = Vec3_Zero();
    cl->inventory[AMMO_BULLETS] = 2;
    cl->buttons = BUTTON_ATTACK2;
    cl->latchedButtons = 0;

    gameLevel.time = 10000;
    testNumAllocatedEntities = 0;

    G_FireGuns(cl);
    ck_assert_int_eq(1, cl->inventory[AMMO_BULLETS]);
    ck_assert_int_eq(1, testNumAllocatedEntities);

    const GameEntity *bullet = &testAllocatedEntities[0];
    const Vec3 dir = Vec3_Normalize(bullet->velocity);
    ck_assert_float_eq_tol(Degrees(atan2f(dir.y, dir.x)), 29.3f, 1.f);
    ck_assert_float_lt(fabsf(Degrees(asinf(dir.z))), 2.f);

    // from its own muzzle, on the left of the cockpit
    ck_assert(Vec3_Equal(bullet->s.origin, Vec3_Add(cl->entity->s.origin, a->guns[1])));

    // not again until the Lewis's interval has passed
    G_FireGuns(cl);
    ck_assert_int_eq(1, cl->inventory[AMMO_BULLETS]);

    gameLevel.time += a->gunTypes[1]->interval;
    G_FireGuns(cl);
    ck_assert_int_eq(0, cl->inventory[AMMO_BULLETS]);
    ck_assert_int_eq(2, testNumAllocatedEntities);

    // none, with the bullets gone
    gameLevel.time += a->gunTypes[1]->interval;
    G_FireGuns(cl);
    ck_assert_int_eq(2, testNumAllocatedEntities);

    // nor, let go
    cl->inventory[AMMO_BULLETS] = 10;
    cl->buttons = 0;
    gameLevel.time += a->gunTypes[1]->interval;
    G_FireGuns(cl);
    ck_assert_int_eq(10, cl->inventory[AMMO_BULLETS]);
    ck_assert_int_eq(2, testNumAllocatedEntities);
  }
END_TEST

/**
 * @brief A press of the release drops a stick of the pilot's salvo, a bomb each 150 ms, and a press while
 * it falls adds none; the next stick may follow 500 ms after the last bomb, and stops when the bombs run
 * out; and a salvo that is no 1, 2, 4 or 8 reads as the one below it.
 */
START_TEST(bomb_salvo)
  {
    gi.LinkEntity = Test_LinkEntity;

    GameClient *cl = Test_Client(0, "salvo", "4");
    GameAircraftState *s = &gameAircraft[0];
    memset(s, 0, sizeof(*s));

    cl->inventory[AMMO_BOMBS] = 6;
    gameLevel.time = 10000;

    cl->latchedButtons |= BUTTON_ATTACK3;
    G_DropBomb(cl, s);
    ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 5);
    ck_assert_int_eq(s->salvo, 3);

    for (int32_t i = 0; i < 3; i++) {
      gameLevel.time += 150;
      cl->latchedButtons |= BUTTON_ATTACK3;
      G_DropBomb(cl, s);
    }
    ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 2);
    ck_assert_int_eq(s->salvo, 0);

    // too soon after the stick, a press does nothing
    gameLevel.time += 150;
    cl->latchedButtons |= BUTTON_ATTACK3;
    G_DropBomb(cl, s);
    ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 2);

    // then a stick of four from the two that are left
    gameLevel.time += 500;
    cl->latchedButtons |= BUTTON_ATTACK3;
    for (int32_t i = 0; i < 4; i++) {
      G_DropBomb(cl, s);
      gameLevel.time += 150;
    }
    ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 0);
    ck_assert_int_eq(s->salvo, 0);

    // a salvo of 6 is a salvo of 4, and of 100, 8
    ck_assert(InfoString_Set(cl->persistent.userInfo, "salvo", "6"));
    cl->inventory[AMMO_BOMBS] = 20;
    gameLevel.time += 1000;
    cl->latchedButtons |= BUTTON_ATTACK3;
    G_DropBomb(cl, s);
    ck_assert_int_eq(s->salvo, 3);

    s->salvo = 0;
    ck_assert(InfoString_Set(cl->persistent.userInfo, "salvo", "100"));
    gameLevel.time += 1000;
    cl->latchedButtons |= BUTTON_ATTACK3;
    G_DropBomb(cl, s);
    ck_assert_int_eq(s->salvo, 7);
  }
END_TEST

/**
 * @brief A bomb falls as the type of its aircraft's load, which its entity carries to its blast and to
 * the client's model of it; and the bombs of an aircraft armed with none are the first type's.
 */
START_TEST(bomb_carries_its_type)
  {
    gi.LinkEntity = Test_LinkEntity;

    GameClient *cl = Test_Client(0, NULL, NULL);
    GameAircraftState *s = &gameAircraft[0];
    memset(s, 0, sizeof(*s));

    const PMoveBomb *types[] = { NULL, Pm_FindBomb("112lb"), Pm_FindBomb("1650lb") };

    for (size_t i = 0; i < lengthof(types); i++) {
      s->bomb = types[i];
      cl->inventory[AMMO_BOMBS] = 1;
      gameLevel.time += 1000;

      cl->latchedButtons |= BUTTON_ATTACK3;
      G_DropBomb(cl, s);
      ck_assert_int_eq(cl->inventory[AMMO_BOMBS], 0);

      const GameEntity *bomb = &testAllocatedEntities[(testNumAllocatedEntities - 1) % lengthof(testAllocatedEntities)];
      ck_assert(bomb->s.effects & EF_BOMB);
      ck_assert_ptr_eq(Pm_Bomb((int32_t) bomb->s.data), types[i] ?: Pm_Bomb(0));
    }
  }
END_TEST

/**
 * @brief A lake, 50 metres deep, over the ground at z = 0: a trace that liquid stops ends at its surface.
 */
#define TEST_LAKE 50.f

static CollisionTrace Test_TraceLake(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  if ((contents & CONTENTS_MASK_LIQUID) && start.z >= TEST_LAKE && end.z < TEST_LAKE) {
    const float fraction = (start.z - TEST_LAKE) / (start.z - end.z);
    return (CollisionTrace) { .fraction = fraction, .end = Vec3_Mix(start, end, fraction), .contents = CONTENTS_WATER };
  }

  return Test_TraceGround(start, end, bounds, skip, contents);
}

static int32_t Test_LakeContents(const Vec3 point) {
  return point.z < TEST_LAKE ? CONTENTS_WATER : CONTENTS_NONE;
}

static int32_t Test_DryContents(const Vec3 point) {
  return CONTENTS_NONE;
}

/**
 * @brief The last byte and the last position written to the clients.
 */
static int32_t lastByte;
static Vec3 lastPosition;

static void Test_WriteLastByte(const int32_t c) {
  lastByte = c;
}

static void Test_WriteLastPosition(const Vec3 pos) {
  lastPosition = pos;
}

/**
 * @brief A bomb that falls into a lake bursts at its surface, not on its bed, and tells the clients that it
 * throws up no earth, as one that falls on the ground does; and it is reckoned to strike where it bursts.
 */
START_TEST(bomb_bursts_on_water)
  {
    gi.LinkEntity = Test_LinkEntity;
    gi.WriteByte = Test_WriteLastByte;
    gi.WritePosition = Test_WriteLastPosition;
    gi.Multicast = Test_Multicast;

    const struct {
      CollisionTrace (*Trace)(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents);
      int32_t (*PointContents)(const Vec3 point);
      float surface;
      bool earth;
    } falls[] = {
      { Test_TraceLake, Test_LakeContents, TEST_LAKE, false },
      { Test_TraceGround, Test_DryContents, 0.f, true },
    };

    for (size_t i = 0; i < lengthof(falls); i++) {
      gi.Trace = falls[i].Trace;
      gi.PointContents = falls[i].PointContents;

      GameClient *cl = Test_Client(0, NULL, NULL);
      testEntities[0].s.origin = MakeVec3(0.f, 0.f, 300.f);
      cl->angles = Vec3_Zero();
      cl->ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
      cl->inventory[AMMO_BOMBS] = 1;

      GameAircraftState *s = &gameAircraft[0];
      memset(s, 0, sizeof(*s));

      Vec3 impact;
      ck_assert(G_BombImpact(cl, &impact));
      ck_assert_float_eq_tol(impact.z, falls[i].surface, .01f);

      gameLevel.time += 1000;
      cl->latchedButtons |= BUTTON_ATTACK3;
      G_DropBomb(cl, s);

      lastByte = -1;
      for (int32_t j = 0; j < 1000 && lastByte == -1; j++) {
        gameLevel.time += QUETOO_TICK_MILLIS;
        Test_RunThinks();
      }

      ck_assert_int_eq(lastByte, falls[i].earth);
      ck_assert_float_eq_tol(lastPosition.z, falls[i].surface, .01f);
      ck_assert_float_eq_tol(lastPosition.x, impact.x, 2.f);
    }
  }
END_TEST

/**
 * @return A way that the aircraft's first gun bears on well within its arcs, the aircraft flying level
 * along x, so that its space is the world's.
 */
static Vec3 Test_GunnerDirection(const PMoveAircraft *a) {

  Vec3 dir = Vec3_Zero();
  bool found = false;
  for (int32_t yaw = 180; yaw < 540 && !found; yaw += 15) {
    for (int32_t pitch = -45; pitch <= 45 && !found; pitch += 15) {
      found = true;
      for (int32_t j = 0; j < 5 && found; j++) {
        const float dy = j == 1 ? 10.f : j == 2 ? -10.f : 0.f, dp = j == 3 ? 10.f : j == 4 ? -10.f : 0.f;
        Vec3 d;
        Vec3_Vectors(MakeVec3(pitch + dp, yaw + dy, 0.f), &d, NULL, NULL);
        found = Pm_MountBears(a, 0, d);
        if (j == 0) {
          dir = d;
        }
      }
    }
  }
  ck_assert(found);

  return dir;
}

/**
 * @brief A gunner with no enemy aircraft to engage fires on an enemy balloon that his gun bears on, in
 * range: one in the air, and not his own team's; and he leaves it for an enemy aircraft.
 */
START_TEST(gunner_engages_balloons_when_free) {

  gameLevel.teams = true;

  int32_t index = -1;
  for (int32_t i = 0; i < Pm_NumAircraft() && index < 0; i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->numMounts && a->mounts[0].gunType) {
      index = i;
    }
  }
  ck_assert_int_ge(index, 0);
  const PMoveAircraft *a = Pm_Aircraft(index);

  GameBalloon *b = Test_SpawnBalloon("{ \"classname\" \"func_balloon\" \"height\" \"500\" }", &gameTeamList[TEAM_BLUE]);

  const Vec3 dir = Test_GunnerDirection(a);

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Fmaf(testBalloonEntity.s.origin, -200.f, dir), MakeVec3(40.f, 0.f, 0.f));
  gameAircraft[0].index = index;
  gameAircraft[0].gunners[0] = (GameGunner) { .health = PM_GUNNER_HEALTH, .rounds = a->mounts[0].gunType->drum };
  const GameGunner *g = &gameAircraft[0].gunners[0];

  // he sees it, and takes a moment to react to it
  gameLevel.time = 10000;
  G_RunGunners(cl);
  ck_assert_ptr_eq(g->target, &testBalloonEntity);
  ck_assert_int_eq(g->burst.rounds, 0);

  // then, turned to face it, opens fire, and follows it through his burst
  for (int32_t i = 0; i < 2000 / QUETOO_TICK_MILLIS && !g->burst.rounds; i++) {
    gameLevel.time += QUETOO_TICK_MILLIS;
    G_RunGunners(cl);
  }
  ck_assert_int_gt(g->burst.rounds, 0);

  gameAircraft[0].gunners[0].nextFire = gameLevel.time + 1000;
  G_RunGunners(cl);
  ck_assert_int_gt(g->burst.rounds, 0);
  ck_assert_ptr_eq(g->target, &testBalloonEntity);

  // until it is alight
  b->state = G_BALLOON_BURNING;
  G_RunGunners(cl);
  ck_assert_int_eq(g->burst.rounds, 0);
  ck_assert_ptr_null(g->target);

  // his own team's he leaves be
  b->state = G_BALLOON_HANGING;
  b->team = &gameTeamList[TEAM_RED];
  gameAircraft[0].gunners[0].restTime = 0;
  G_RunGunners(cl);
  ck_assert_ptr_null(g->target);

  // and an enemy aircraft, though further off, comes first
  b->team = &gameTeamList[TEAM_BLUE];
  const GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], Vec3_Fmaf(cl->entity->s.origin, 300.f, dir), Vec3_Zero());
  gameAircraft[1].index = index;
  G_RunGunners(cl);
  ck_assert_ptr_eq(g->target, enemy->entity);
} END_TEST

/**
 * @brief A gunner fires only the way he faces: one who has reacted to his target, but faces the nose,
 * holds his fire until he has turned to it, at `PM_GUNNER_TURN`.
 */
START_TEST(gunner_faces_before_he_fires) {

  gameLevel.teams = true;

  int32_t index = -1;
  for (int32_t i = 0; i < Pm_NumAircraft() && index < 0; i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->numMounts && a->mounts[0].gunType && Pm_MountSeat(a, 0) != -1 &&
        a->seats[Pm_MountSeat(a, 0)].stance == PM_STANCE_STANDING) {
      index = i;
    }
  }
  ck_assert_int_ge(index, 0);
  const PMoveAircraft *a = Pm_Aircraft(index);

  Test_SpawnBalloon("{ \"classname\" \"func_balloon\" \"height\" \"500\" }", &gameTeamList[TEAM_BLUE]);

  const Vec3 dir = Test_GunnerDirection(a);
  const float face = Pm_GunnerFace(a, 0, Pm_Bearing(dir));
  ck_assert_float_gt(fabsf(face), 2.f * PM_GUNNER_FACING);

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Fmaf(testBalloonEntity.s.origin, -200.f, dir), MakeVec3(40.f, 0.f, 0.f));
  gameAircraft[0].index = index;

  // he has reacted to it already, but faces the nose
  gameAircraft[0].gunners[0] = (GameGunner) {
    .health = PM_GUNNER_HEALTH,
    .rounds = a->mounts[0].gunType->drum,
    .target = &testBalloonEntity,
  };
  const GameGunner *g = &gameAircraft[0].gunners[0];

  gameLevel.time = 10000;
  for (int32_t i = 0; i < 4000 / QUETOO_TICK_MILLIS && !g->burst.rounds; i++) {
    gameLevel.time += QUETOO_TICK_MILLIS;
    G_RunGunners(cl);
  }

  // he opens fire facing it, and not before he could have turned to it
  ck_assert_int_gt(g->burst.rounds, 0);
  ck_assert(Pm_GunnerIsFacing(g->yaw, face));

  const float turn = 1000.f * (fabsf(face) - PM_GUNNER_FACING) / PM_GUNNER_TURN;
  ck_assert_float_ge(gameLevel.time - 10000.f, turn - QUETOO_TICK_MILLIS);
} END_TEST

/**
 * @brief A gunner fires what is in his drum, and then what is left for another, and no more: his gun is
 * silent, though his target is still before it.
 */
START_TEST(gunner_runs_out_of_rounds) {

  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WriteShort = Test_WriteShort;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;

  gameLevel.teams = true;

  int32_t index = -1;
  for (int32_t i = 0; i < Pm_NumAircraft() && index < 0; i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);
    if (a->numMounts && a->mounts[0].gunType) {
      index = i;
    }
  }
  ck_assert_int_ge(index, 0);
  const PMoveAircraft *a = Pm_Aircraft(index);

  Test_SpawnBalloon("{ \"classname\" \"func_balloon\" \"height\" \"500\" }", &gameTeamList[TEAM_BLUE]);

  const Vec3 origin = Vec3_Fmaf(testBalloonEntity.s.origin, -200.f, Test_GunnerDirection(a));
  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], origin, Vec3_Zero());
  gameAircraft[0].index = index;
  gameAircraft[0].gunners[0] = (GameGunner) { .health = PM_GUNNER_HEALTH, .rounds = 3, .spare = 5 };
  const GameGunner *g = &gameAircraft[0].gunners[0];

  gameLevel.time = 10000;

  int32_t fired = 0;
  uint32_t changed = 0, last = 0;
  for (int32_t i = 0; i < 60000 / QUETOO_TICK_MILLIS; i++) {
    gameLevel.time += QUETOO_TICK_MILLIS;

    const int32_t left = g->rounds + g->spare;
    G_RunGunners(cl);

    if (g->rounds + g->spare < left) {
      ck_assert_int_eq(left - 1, g->rounds + g->spare);
      fired++;
      last = gameLevel.time;
    }

    if (fired == 3 && !changed) {
      changed = gameLevel.time;
      ck_assert_int_eq(5, g->rounds);
      ck_assert_int_eq(0, g->spare);
    } else if (fired == 4) {
      ck_assert_uint_ge(last, changed + a->mounts[0].gunType->reload);
    }
  }

  ck_assert_int_eq(8, fired);
  ck_assert_int_eq(0, g->rounds);
  ck_assert_int_eq(0, g->burst.rounds);
  ck_assert_ptr_null(g->target);
} END_TEST

/**
 * @brief A gunner with a second gun within his reach, as a bomber's in its belly, is one man: he serves the gun that
 * bears, one at a time, from one supply of rounds, and with him dead neither fires.
 */
START_TEST(gunner_serves_two_guns) {

  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WriteShort = Test_WriteShort;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;
  gi.Trace = Test_OpenTrace;

  gameLevel.teams = true;

  // the Gotha, whose rear gunner is given a gun that fires down and back
  const int32_t index = Pm_AircraftIndex("gotha-g5");
  ck_assert_int_ge(index, 0);
  PMoveAircraft *a = (PMoveAircraft *) Pm_Aircraft(index);

  a->numMounts = 3;
  a->mounts[2] = (PMoveMount) {
    .gunType = a->mounts[1].gunType,
    .gun = Vec3_Fmaf(a->seats[2].origin, -.4f, Vec3_Up()),
    .bearingMin = 120.f, .bearingMax = 180.f, .elevationMin = -80.f, .elevationMax = -30.f,
  };

  ck_assert_int_eq(0, Pm_MountGunner(a, 0));
  ck_assert_int_eq(1, Pm_MountGunner(a, 1));
  ck_assert_int_eq(1, Pm_MountGunner(a, 2));

  // one out of his reach is his only if it names his seat
  a->mounts[2].gun = Vec3_Fmaf(a->seats[2].origin, -1.1f, Vec3_Up());
  ck_assert_int_eq(-1, Pm_MountSeat(a, 2));
  a->mounts[2].seat = 2;
  ck_assert_int_eq(2, Pm_MountSeat(a, 2));
  ck_assert_int_eq(1, Pm_MountGunner(a, 2));

  GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], MakeVec3(0.f, 0.f, 3000.f), Vec3_Zero());
  gameAircraft[0].index = index;

  // an enemy behind, above, and then below
  const Vec3 behind[] = { MakeVec3(-150.f, 0.f, 80.f), MakeVec3(-100.f, 0.f, -120.f) };

  for (int32_t k = 0; k < 2; k++) {
    Test_Flier(1, &gameTeamList[TEAM_BLUE], Vec3_Add(cl->entity->s.origin, behind[k]), Vec3_Zero());
    gameAircraft[1].index = index;

    memset(gameAircraft[0].gunners, 0, sizeof(gameAircraft[0].gunners));
    GameGunner *g = &gameAircraft[0].gunners[1];
    *g = (GameGunner) { .health = PM_GUNNER_HEALTH, .rounds = 20, .spare = 0, .mount = 1 };

    gameLevel.time = 10000;
    int32_t fired = 0;

    for (int32_t i = 0; i < 20000 / QUETOO_TICK_MILLIS; i++) {
      gameLevel.time += QUETOO_TICK_MILLIS;

      const int32_t left = g->rounds;
      G_RunGunners(cl);
      if (g->rounds < left) {
        ck_assert_int_eq(left - 1, g->rounds);
        ck_assert_int_eq(k ? 2 : 1, g->mount);
        fired++;
      }
    }

    ck_assert_int_eq(20, fired);
    ck_assert_int_eq(0, gameAircraft[0].gunners[2].burst.rounds);

    // killed, he serves neither
    *g = (GameGunner) { .rounds = 20, .mount = 1 };
    for (int32_t i = 0; i < 5000 / QUETOO_TICK_MILLIS; i++) {
      gameLevel.time += QUETOO_TICK_MILLIS;
      G_RunGunners(cl);
    }
    ck_assert_int_eq(20, g->rounds);
  }
} END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameWeaponTests(TCase *tcase) {

  tcase_add_test(tcase, loadout_clamps);
  tcase_add_test(tcase, weapons_have_their_own_names);
  tcase_add_test(tcase, second_trigger_fires_the_side_lewis);
  tcase_add_test(tcase, bomb_salvo);
  tcase_add_test(tcase, bomb_carries_its_type);
  tcase_add_test(tcase, bomb_bursts_on_water);
  tcase_add_test(tcase, gunner_engages_balloons_when_free);
  tcase_add_test(tcase, gunner_faces_before_he_fires);
  tcase_add_test(tcase, gunner_runs_out_of_rounds);
  tcase_add_test(tcase, gunner_serves_two_guns);
  tcase_add_test(tcase, bomb_impact);
}
