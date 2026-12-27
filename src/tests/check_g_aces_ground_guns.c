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
 * @brief Tests of what fires from the ground: the artillery, the machine gun nests, the anti-aircraft guns and the
 * searchlights.
 */

/**
 * @return The level's only artillery piece, a field gun of the team, scoring the points, whole.
 */
static GameGroundGun *Test_Artillery(const GameTeam *team, int32_t points) {

  gi.LinkEntity = Test_LinkEntity;
  gi.WriteByte = Test_WriteByte;
  gi.WritePosition = Test_WritePosition;
  gi.Multicast = Test_Multicast;
  gi.SetConfigString = Test_SetConfigString;
  gi.BroadcastPrint = Test_BroadcastPrint;

  testConfigStrings = 0;
  testFriendlyFire.value = 0.f;
  gameLevel.teams = true;

  memset(&testPieceEntity, 0, sizeof(testPieceEntity));
  testPieceEntity.inUse = true;
  testPieceEntity.takeDamage = true;

  memset(gameGroundGuns, 0, sizeof(gameGroundGuns));
  gameNumGroundGuns = 1;

  GameGroundGun *a = &gameGroundGuns[0];
  a->ent = &testPieceEntity;
  a->piece = Pm_Artillery(PM_ARTILLERY_LIGHT_GUN);
  a->team = team;
  a->points = points;
  a->rate = a->piece->rate;
  a->firing = true;

  testPieceEntity.health = testPieceEntity.maxHealth = a->piece->health;

  return a;
}

/**
 * @brief A machine gun's crew swing it as a mount swung by hand goes: no faster than its limit, slow to start
 * and to stop, and without passing the lead.
 */
START_TEST(nest_swings_at_the_rate_its_mount_allows)
  {
    GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_RED], 3);
    GameEntity *ent = a->ent;

    ent->s.angles.y = 0.f;
    a->yawRate = a->elevation = a->elevationRate = 0.f;
    gameLevel.time = 10000;
    ent->timestamp = gameLevel.time;

    // a lead at right angles to the barrel: the first tick turns it hardly at all, for it must take up its swing
    const Vec3 lead = MakeVec3(0.f, 1.f, 0.f);
    float previous = 0.f, most = 0.f;

    gameLevel.time += 50;
    G_Nest_Aim(a, lead);
    ck_assert_float_lt(ent->s.angles.y, 1.f);
    previous = ent->s.angles.y;

    for (int32_t i = 1; i < 20; i++) {
      gameLevel.time += 50;
      G_Nest_Aim(a, lead);
      most = Maxf(most, ent->s.angles.y - previous);
      previous = ent->s.angles.y;
    }

    // after a second, it has swung 40 degrees a second at most, and is the less for the start it took
    ck_assert_float_le(ent->s.angles.y, 40.f);
    ck_assert_float_gt(ent->s.angles.y, 15.f);
    ck_assert_float_le(most, 40.f * .05f + .01f);

    // and it comes to rest on the lead, and does not pass it
    float highest = 0.f;
    for (int32_t i = 0; i < 100; i++) {
      gameLevel.time += 50;
      G_Nest_Aim(a, lead);
      highest = Maxf(highest, ent->s.angles.y);
    }

    ck_assert_float_le(highest, 90.01f);
    ck_assert_float_ge(ent->s.angles.y, 89.f);
    ck_assert_float_le(fabsf(a->yawRate), 1.f);

    // the barrel rises to a lead above it, at the least of the elevation's limit
    a->elevation = 0.f;
    for (int32_t i = 0; i < 100; i++) {
      gameLevel.time += 50;
      G_Nest_Aim(a, Vec3_Normalize(MakeVec3(0.f, 1.f, 1.f)));
    }
    ck_assert_float_ge(a->elevation, 44.f);
    ck_assert_float_le(a->elevation, 45.01f);
    ck_assert_float_eq(a->ent->s.angles.x, -a->elevation);
  }
END_TEST

/**
 * @brief An aircraft that crosses close by outruns the gun, and one that crosses far off does not.
 */
START_TEST(nest_loses_an_aircraft_that_crosses_close)
  {
    static const float offsets[] = { 25.f, 300.f };
    float worst[2] = { 0.f, 0.f };

    for (int32_t n = 0; n < 2; n++) {
      GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_RED], 3);
      GameEntity *ent = a->ent;
      ent->s.origin = Vec3_Zero();
      a->yawRate = a->elevation = a->elevationRate = 0.f;

      // it flies past the nest, at 40 m/s, from 80 m of it on one side to 80 m on the other
      gameLevel.time = 10000;
      for (float t = -2.f; t <= 2.f; t += .05f) {
        const Vec3 aircraft = MakeVec3(40.f * t, offsets[n], 0.f);
        const Vec3 dir = Vec3_Normalize(aircraft);

        if (t == -2.f) {
          ent->s.angles.y = Degrees(atan2f(dir.y, dir.x));
          ent->timestamp = gameLevel.time;
        }

        gameLevel.time += 50;
        G_Nest_Aim(a, dir);

        const float off = Degrees(acosf(Clampf(Vec3_Dot(G_Nest_Barrel(a), dir), -1.f, 1.f)));
        worst[n] = Maxf(worst[n], off);
      }
    }

    // close by, it is swept away from the barrel by more than the crew lose an aircraft at, and far off it is not
    ck_assert_float_gt(worst[0], 30.f);
    ck_assert_float_lt(worst[1], 5.f);
  }
END_TEST

/**
 * @brief A piece fires at its target alone, again and again; or, if its target is of an entity team, at
 * each of the team's members in turn, from its target on, and around again.
 */
START_TEST(artillery_cycles_its_targets)
  {
    memset(testTargetEntities, 0, sizeof(testTargetEntities));

    GameEntity *a = &testTargetEntities[0], *b = &testTargetEntities[1], *c = &testTargetEntities[2];

    // alone, it is its only target
    const GameEntity *targets[G_MAX_ARTILLERY_TARGETS];
    ck_assert_int_eq(G_Artillery_Targets(b, targets, lengthof(targets)), 1);
    ck_assert_ptr_eq(targets[0], b);

    // chained, as G_InitEntityTeams chains a team: a, the master, then b, then c
    a->team = b->team = c->team = "line";
    a->teamMaster = b->teamMaster = c->teamMaster = a;
    a->teamNext = b;
    b->teamNext = c;
    b->flags = c->flags = FL_TEAM_SLAVE;

    ck_assert_int_eq(G_Artillery_Targets(b, targets, lengthof(targets)), 3);
    ck_assert_ptr_eq(targets[0], b);
    ck_assert_ptr_eq(targets[1], c);
    ck_assert_ptr_eq(targets[2], a);

    ck_assert_int_eq(G_Artillery_Targets(a, targets, lengthof(targets)), 3);
    ck_assert_ptr_eq(targets[0], a);
    ck_assert_ptr_eq(targets[1], b);
    ck_assert_ptr_eq(targets[2], c);

    // no more than it has room for
    ck_assert_int_eq(G_Artillery_Targets(c, targets, 2), 2);
    ck_assert_ptr_eq(targets[0], c);
    ck_assert_ptr_eq(targets[1], a);

    // and it fires at them in turn, round and round
    GameGroundGun *piece = Test_Artillery(NULL, 3);
    const int32_t count = G_Artillery_Targets(b, targets, lengthof(targets));
    for (int32_t i = 0; i < count; i++) {
      piece->targets[piece->numTargets++].ent = targets[i];
    }

    const GameEntity *order[] = { b, c, a, b, c, a, b };
    for (size_t i = 0; i < lengthof(order); i++) {
      ck_assert_ptr_eq(G_Artillery_NextTarget(piece)->ent, order[i]);
    }

    piece->numTargets = 0;
    ck_assert_ptr_null(G_Artillery_NextTarget(piece));
  }
END_TEST

/**
 * @brief An enemy piece is destroyed when its health is gone, by bullets or a blast, and scores once: its
 * points to the pilot who did it the most damage, and an assist's to another who damaged it. It is published
 * destroyed, takes no more damage, and scores no more.
 */
START_TEST(artillery_destroyed_scores_once)
  {
    GameClient *first = Test_Client(0, NULL, NULL), *second = Test_Client(1, NULL, NULL);
    first->persistent.team = second->persistent.team = &gameTeamList[TEAM_RED];

    GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_BLUE], 3);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[0], .damage = 150, .flags = DMG_BULLET });
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[1], .damage = 20, .flags = DMG_BULLET });
    ck_assert(!a->destroyed);
    ck_assert_int_eq(testPieceEntity.health, a->piece->health - 170);

    // the generic radius damage does not reach it: G_GroundGun_Blast does
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[0], .damage = 200, .flags = DMG_RADIUS });
    ck_assert(!a->destroyed);
    ck_assert_int_eq(testPieceEntity.health, a->piece->health - 170);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[0], .damage = 100, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert(!G_GroundGun_IsStanding(a));
    ck_assert(!testPieceEntity.takeDamage);
    ck_assert(testPieceEntity.s.effects & EF_CORPSE);
    ck_assert_int_eq(testConfigStrings, 1);

    ck_assert_int_eq(first->persistent.score, 3);
    ck_assert_int_eq(second->persistent.score, G_ASSIST_POINTS);
    ck_assert_int_eq(second->persistent.assists, 1);
    ck_assert_int_eq(gameTeamList[TEAM_RED].frags, 3 + G_ASSIST_POINTS);

    // destroyed, it scores no more
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[1], .damage = 500, .flags = DMG_BULLET });
    ck_assert_int_eq(first->persistent.score, 3);
    ck_assert_int_eq(second->persistent.score, G_ASSIST_POINTS);
    ck_assert_int_eq(testConfigStrings, 1);
  }
END_TEST

/**
 * @brief A piece scores its own `points`, as a mission author sets them, and its own team's fire does it
 * no damage, but as g_friendlyFire allows, which then costs a team kill's points.
 */
START_TEST(artillery_points_and_friendly_fire)
  {
    GameClient *red = Test_Client(0, NULL, NULL), *blue = Test_Client(1, NULL, NULL);
    red->persistent.team = &gameTeamList[TEAM_RED];
    blue->persistent.team = &gameTeamList[TEAM_BLUE];

    GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_BLUE], 12);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[1], .damage = 1000, .flags = DMG_BULLET });
    ck_assert(!a->destroyed);
    ck_assert_int_eq(testPieceEntity.health, a->piece->health);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[0], .damage = 1000, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert_int_eq(red->persistent.score, 12);
    ck_assert_int_eq(blue->persistent.score, 0);

    // with friendly fire, a piece of the pilot's own team can be destroyed, at a team kill's cost
    a = Test_Artillery(&gameTeamList[TEAM_BLUE], 12);
    testFriendlyFire.value = 1.f;

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[1], .damage = 1000, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert_int_eq(blue->persistent.score, -G_KILL_POINTS);
    ck_assert_int_eq(blue->persistent.frags, -1);

    // but an enemy who damaged it is credited, though its own team struck the blow
    a = Test_Artillery(&gameTeamList[TEAM_BLUE], 12);
    testFriendlyFire.value = 1.f;

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[0], .damage = 50, .flags = DMG_BULLET });
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[1], .damage = 1000, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert_int_eq(red->persistent.score, 24);
    ck_assert_int_eq(blue->persistent.score, -G_KILL_POINTS);
  }
END_TEST

/**
 * @brief Bullets from an enemy send the crew of the piece they strike under cover for a minute, and the
 * crews of their team's pieces within 40 m; a piece further off, their own team's bullets and a bomb's
 * blast scatter no one; and each strafing run keeps them down a minute longer.
 */
static GameEntity coverEntities[2];

START_TEST(artillery_cover)
  {
    GameClient *red = Test_Client(0, NULL, NULL), *blue = Test_Client(1, NULL, NULL);
    red->persistent.team = &gameTeamList[TEAM_RED];
    blue->persistent.team = &gameTeamList[TEAM_BLUE];

    GameGroundGun *a = Test_Artillery(&gameTeamList[TEAM_BLUE], 3);
    testPieceEntity.s.origin = Vec3_Zero();

    const Vec3 origins[] = { MakeVec3(25.f, 0.f, 0.f), MakeVec3(200.f, 0.f, 0.f) };
    for (int32_t i = 0; i < 2; i++) {
      memset(&coverEntities[i], 0, sizeof(coverEntities[i]));
      coverEntities[i].inUse = true;
      coverEntities[i].s.origin = origins[i];
      gameGroundGuns[1 + i] = *a;
      gameGroundGuns[1 + i].ent = &coverEntities[i];
    }
    gameNumGroundGuns = 3;

    GameGroundGun *near = &gameGroundGuns[1], *far = &gameGroundGuns[2];

    gameLevel.time = 10000;

    // a bomb's blast reaches it by G_GroundGun_Blast, and scatters no one here
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[0], .damage = 10, .flags = DMG_RADIUS });
    ck_assert(!G_GroundGun_IsUnderCover(a));

    // nor do their own team's bullets
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[1], .damage = 10, .flags = DMG_BULLET });
    ck_assert(!G_GroundGun_IsUnderCover(a));

    // an enemy's do, and the crew beside them
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[0], .damage = 10, .flags = DMG_BULLET });
    ck_assert(G_GroundGun_IsUnderCover(a));
    ck_assert(G_GroundGun_IsUnderCover(near));
    ck_assert(!G_GroundGun_IsUnderCover(far));
    ck_assert(!a->destroyed);

    // for a minute after the last
    gameLevel.time = 50000;
    G_GroundGun_Damage(a, &(GameDamage) { .attacker = &testEntities[0], .damage = 10, .flags = DMG_BULLET });

    gameLevel.time = 100000;
    ck_assert(G_GroundGun_IsUnderCover(a));

    gameLevel.time = 110000;
    ck_assert(!G_GroundGun_IsUnderCover(a));
    ck_assert(!G_GroundGun_IsUnderCover(near));

    gameNumGroundGuns = 0;
  }
END_TEST

/**
 * @brief An anti-aircraft gun stands as an artillery piece does, and is one: of its team, with its keys or
 * its piece's, published by its role, and scored and destroyed alike.
 */
START_TEST(aaa_stands_as_artillery)
  {
    gameLevel.teams = true;
    testConfigStrings = 0;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team2\" \"name\" \"Flak\" \"points\" \"4\" }", G_func_flak,
                                     &gameTeamList[TEAM_BLUE]);

    ck_assert_ptr_eq(G_GroundGun(&testPieceEntity), a);
    ck_assert_int_eq(a->piece->role, ARTILLERY_FLAK);
    ck_assert_ptr_eq(a->team, &gameTeamList[TEAM_BLUE]);
    ck_assert_str_eq(a->name, "Flak");
    ck_assert_int_eq(a->points, 4);
    ck_assert_float_eq(a->rate, 15.f);
    ck_assert_float_eq(a->range, 4000.f);
    ck_assert_int_eq(testPieceEntity.health, 250);
    ck_assert_int_eq(testPieceEntity.solid, SOLID_BOX);
    ck_assert(a->firing);

    // its keys, and START_OFF
    a = Test_SpawnGun("{ \"classname\" \"func_flak\" \"rate\" \"20\" \"range\" \"2500\" \"health\" \"400\" \"spawnflags\" \"1\" }",
                      G_func_flak, NULL);
    ck_assert_ptr_null(a->team);
    ck_assert_float_eq(a->rate, 20.f);
    ck_assert_float_eq(a->range, 2500.f);
    ck_assert(!a->firing);

    // destroyed, it scores as a piece does: its points to the enemy who did it the most damage
    GameClient *red = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
    a = Test_SpawnGun("{ \"classname\" \"func_flak_team2\" }", G_func_flak, &gameTeamList[TEAM_BLUE]);

    G_GroundGun_Damage(a, &(GameDamage) { .attacker = red->entity, .damage = 1000, .flags = DMG_BULLET });
    ck_assert(a->destroyed);
    ck_assert(!G_GroundGun_IsStanding(a));
    ck_assert_int_eq(red->persistent.score, 3);
  }
END_TEST

/**
 * @brief An anti-aircraft gun engages the enemy in the air within its range, beyond its nearest, and none
 * of its own team's, nor one on the ground; its crew lays on it for a few seconds before they fire, and
 * fires a shell on its fuse, leading it; and it engages nothing beyond its range.
 */
START_TEST(aaa_engages_the_enemy_in_the_air)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" \"range\" \"3000\" }", G_func_flak,
                                     &gameTeamList[TEAM_RED]);

    Test_Flier(0, &gameTeamList[TEAM_RED], MakeVec3(1500.f, 0.f, 1500.f), MakeVec3(50.f, 0.f, 0.f));
    GameClient *grounded = Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(1000.f, 0.f, 0.f), Vec3_Zero());
    grounded->ps.pmState.flags |= PMF_ON_GROUND;
    Test_Flier(2, &gameTeamList[TEAM_BLUE], MakeVec3(200.f, 0.f, 150.f), MakeVec3(50.f, 0.f, 0.f));
    GameClient *enemy = Test_Flier(3, &gameTeamList[TEAM_BLUE], MakeVec3(2000.f, 500.f, 1500.f), MakeVec3(0.f, 50.f, 0.f));

    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
    ck_assert_int_eq(testNumAllocatedEntities, 0);

    // it lays on it, and then fires
    ck_assert_uint_ge(a->nextFire, gameLevel.time + 2000);
    gameLevel.time = a->nextFire;
    G_Antiaircraft_Think(a);

    ck_assert_int_eq(testNumAllocatedEntities, 1);
    const GameEntity *shell = &testAllocatedEntities[0];
    ck_assert_ptr_eq(shell->owner, &testPieceEntity);
    ck_assert_ptr_nonnull(shell->Think);
    ck_assert_float_gt(shell->wait, 1.f);
    ck_assert_float_lt(shell->wait, a->piece->fuse);
    ck_assert_float_eq_tol(Vec3_Length(shell->velocity), a->piece->velocity, .1f);
    ck_assert_float_gt(shell->velocity.z, 0.f);
    ck_assert_uint_gt(a->nextFire, gameLevel.time + 3000);

    // the gun turned toward it
    ck_assert_float_gt(testPieceEntity.s.angles.y, 0.f);

    // beyond its range, it engages nothing
    enemy->entity->s.origin = MakeVec3(5000.f, 0.f, 1500.f);
    gameLevel.time = a->nextFire;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_null(a->aircraft);
    ck_assert_int_eq(testNumAllocatedEntities, 1);

    // and a gun of no team's engages any aircraft
    a = Test_SpawnGun("{ \"classname\" \"func_flak\" }", G_func_flak, NULL);
    enemy->entity->s.origin = MakeVec3(3500.f, 0.f, 1500.f);
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, testClients[0].entity);
  }
END_TEST

/**
 * @brief No gun on the ground engages an aircraft of a flight that only passes by.
 */
START_TEST(aaa_lets_a_passing_flight_by)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" \"range\" \"3000\" }", G_func_flak,
                                     &gameTeamList[TEAM_RED]);
    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(1500.f, 0.f, 1500.f), MakeVec3(0.f, 20.f, 0.f));
    static GameAi bot;
    enemy->ai = &bot;

    GameInfoFlight *flight = &gameScenario.flights[0];
    flight->crews[0] = enemy;
    flight->count = 1;
    gameScenario.numFlights = 1;

    flight->passing = true;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_null(a->aircraft);

    // one that does not pass by, they engage
    flight->passing = false;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
  }
END_TEST

/**
 * @brief An anti-aircraft gun's crew holds their fire while an aircraft of their own team's is within 400 m
 * of the enemy they engage, as their bursts would fall among them, and fires once it is clear.
 */
START_TEST(aaa_holds_fire_near_its_own)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" \"range\" \"3000\" }", G_func_flak,
                                     &gameTeamList[TEAM_RED]);

    const Vec3 origin = MakeVec3(2000.f, 500.f, 1500.f);
    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], origin, MakeVec3(0.f, 50.f, 0.f));
    GameClient *friendly = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Add(origin, MakeVec3(0.f, -300.f, 0.f)),
                                      MakeVec3(0.f, 50.f, 0.f));

    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);

    // laid, it would fire, but its own are on the enemy's tail
    gameLevel.time = a->nextFire;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
    ck_assert_int_eq(testNumAllocatedEntities, 0);

    // clear of it, it fires at once
    friendly->entity->s.origin = Vec3_Add(origin, MakeVec3(0.f, -1200.f, 0.f));
    G_Antiaircraft_Think(a);
    ck_assert_int_eq(testNumAllocatedEntities, 1);
  }
END_TEST

/**
 * @brief An anti-aircraft gun sees an aircraft by day as far as it reaches, and at night as far as the
 * moon lights it, or farther if it burns.
 */
START_TEST(aaa_sees_by_the_light)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" }", G_func_flak, &gameTeamList[TEAM_RED]);
    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(1500.f, 0.f, 1500.f), MakeVec3(0.f, 50.f, 0.f));

    testLight = 0.f;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_null(a->aircraft);

    gameAircraft[enemy->ps.client].fire = true;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);

    gameAircraft[enemy->ps.client].fire = false;
    testLight = 1.f;
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
  }
END_TEST

/**
 * @brief Runs a searchlight for the seconds, as the aircraft flies by.
 * @return The share of the time that its beam was on the aircraft.
 */
static float Test_Searchlight(GameClient *cl, float seconds) {

  int32_t lit = 0, ticks = (int32_t) (seconds * 20.f);

  for (int32_t i = 0; i < ticks; i++) {
    gameLevel.time += 50;
    cl->entity->s.origin = Vec3_Fmaf(cl->entity->s.origin, .05f, cl->ps.pmState.velocity);
    testPieceEntity.Think(&testPieceEntity);
    lit += G_SearchlightLit(cl);
  }

  return lit / (float) ticks;
}

/**
 * @brief By night a searchlight finds an enemy aircraft that its crew hear, and holds it as it flies by, so that a gun
 * sees it as by day; it lights none of its own team's, and by day it is out.
 */
START_TEST(searchlight_finds_and_holds)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;
    gi.EntityValue = Entity_Value;
    gi.Trace = Test_OpenTrace;
    gi.LinkEntity = Test_LinkEntity;
    gi.ModelIndex = Test_ModelIndex;
    gi.Warn = Test_Warn;

    List *defs = Entity_LoadAll("{ \"classname\" \"misc_searchlight_team1\" }");
    const Entity *def = defs->head->element;

    const Vec3 start = MakeVec3(1500.f, -2500.f, 2000.f), velocity = MakeVec3(0.f, 45.f, 0.f);

    for (int32_t own = 0; own <= 1; own++) {
      for (int32_t day = 0; day <= 1; day++) {
        G_ClearSearchlights();

        memset(&testPieceEntity, 0, sizeof(testPieceEntity));
        testPieceEntity.inUse = true;
        testPieceEntity.def = def;
        G_misc_searchlight(&testPieceEntity, &gameTeamList[TEAM_RED]);

        GameClient *cl = Test_Flier(1, &gameTeamList[own ? TEAM_RED : TEAM_BLUE], start, velocity);
        gameAircraft[cl->ps.client].litTime = 0;
        testLight = day ? 1.f : 0.f;

        const float found = Test_Searchlight(cl, 45.f), held = Test_Searchlight(cl, 30.f);

        if (own || day) {
          ck_assert_float_eq(found + held, 0.f);
        } else {
          ck_assert_float_gt(found, 0.f);
          ck_assert_float_gt(held, .9f);
        }

        ck_assert_int_eq(testPieceEntity.s.trail, day ? TRAIL_NONE : TRAIL_SEARCHLIGHT);
      }
    }

    G_ClearSearchlights();
    Entity_Free(defs->head->element);
    release(defs);
  }
END_TEST

/**
 * @brief A gun's fire damages an aircraft of its own team's as g_friendlyFire allows, and every other
 * aircraft, and every aircraft in a game without teams, wholly.
 */
START_TEST(aaa_spares_its_own)
  {
    gameLevel.teams = true;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_flak_team1\" }", G_func_flak, &gameTeamList[TEAM_RED]);
    GameClient *red = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
    GameClient *blue = Test_Flier(1, &gameTeamList[TEAM_BLUE], Vec3_Zero(), Vec3_Zero());

    testFriendlyFire.value = 0.f;
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(a->ent, red->entity), 0.f);
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(a->ent, blue->entity), 1.f);

    testFriendlyFire.value = .5f;
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(a->ent, red->entity), .5f);

    gameLevel.teams = false;
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(a->ent, red->entity), 1.f);

    // what is no gun's fire is not its to spare
    gameLevel.teams = true;
    ck_assert_float_eq(G_Antiaircraft_FriendlyFire(blue->entity, red->entity), 1.f);
  }
END_TEST

/**
 * @brief Thinks the gun until it rests, at the times it asks to, and no more than `most` times.
 * @return The rounds it fired.
 */
static int32_t Test_ThinkUntilRest(GameGroundGun *a, int32_t most) {

  const int32_t fired = testNumAllocatedEntities;

  for (int32_t i = 0; i < most; i++) {
    gameLevel.time = Maxi(gameLevel.time, testPieceEntity.nextThink);
    G_Antiaircraft_Think(a);

    if (!a->burst.rounds) {
      break;
    }
  }

  return testNumAllocatedEntities - fired;
}

/**
 * @brief Puts the crew's error in the burst that has just begun at nothing, and their view of the target's speed
 * right, which they draw at random, so that the burst's rounds go where the lead sends them: the test is of what
 * the gun does with the burst, not of what they miss by.
 */
static void Test_PinBurst(GameGroundGun *a) {
  a->burst.errorRight = a->burst.errorUp = 0.f;
  a->burst.leadScale = 1.f;
}

/**
 * @brief A burst's error turns its aim to the right and upward of whichever way it points, abeam as well as
 * astern: about the aircraft's own axes, a gunner who fired abeam would have had no error but his error up.
 */
START_TEST(burst_errs_whichever_way_it_points)
  {
    const Vec3 dirs[] = {
      MakeVec3(-1.f, 0.f, 0.f), MakeVec3(0.f, 1.f, 0.f), MakeVec3(0.f, -1.f, 0.f), MakeVec3(-.6f, .6f, .5f),
    };

    for (size_t i = 0; i < lengthof(dirs); i++) {
      const Vec3 dir = Vec3_Normalize(dirs[i]);

      const Vec3 right = G_TurnedDir(dir, .05f, 0.f), up = G_TurnedDir(dir, 0.f, .05f);
      ck_assert_float_eq_tol(acosf(Vec3_Dot(dir, right)), .05f, .001f);
      ck_assert_float_eq_tol(acosf(Vec3_Dot(dir, up)), .05f, .001f);
      ck_assert_float_eq_tol(right.z, dir.z, .001f);
      ck_assert_float_gt(up.z, dir.z);
    }
  }
END_TEST

/**
 * @brief The trace of ground that lies at a height of nothing.
 */
static CollisionTrace Test_GroundTrace(const Vec3 start, const Vec3 end, const Box3 bounds, const GameEntity *skip, int32_t contents) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };
  if (start.z > 0.f && end.z < 0.f) {
    tr.fraction = start.z / (start.z - end.z);
    tr.end = Vec3_Mix(start, end, tr.fraction);
  }

  return tr;
}

/**
 * @brief A machine gun nest near the front, with no aircraft to fire at, fires bursts across it at ground level,
 * and one that stands far behind it does not; nor do its bullets harm the enemy's guns.
 */
START_TEST(machine_gun_nest_fires_across_the_front)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest,
                                     &gameTeamList[TEAM_RED]);

    gi.Trace = Test_GroundTrace;
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.LoadFile = Test_LoadGround;
    gi.FreeFile = Test_FreeGround;
    Str_Copy(gameLevel.name, "test", sizeof(gameLevel.name));

    // the enemy's ground begins 500 m to the east
    for (int32_t i = 0; i < (int32_t) sizeof(testGround); i++) {
      testGround[i] = i % 512 < 240 ? 1 : i % 512 < 272 ? 0 : 2;
    }

    int32_t bursts = 0;
    const int32_t fired = testNumAllocatedEntities;

    for (int32_t i = 0; i < 4000 && bursts < 3; i++) {
      gameLevel.time = Maxi(gameLevel.time + 1, testPieceEntity.nextThink);

      const bool sweeping = a->sweeping;
      const int32_t rounds = testNumAllocatedEntities;
      G_Antiaircraft_Think(a);

      if (sweeping && testNumAllocatedEntities > rounds) {
        const GameEntity *bullet = &testAllocatedEntities[(testNumAllocatedEntities - 1) % lengthof(testAllocatedEntities)];
        const Vec3 dir = Vec3_Normalize(bullet->velocity);
        ck_assert_float_gt(dir.x, .7f);
        ck_assert_float_lt(fabsf(dir.z), .1f);
      }

      bursts += sweeping && !a->sweeping;
    }

    ck_assert_int_eq(bursts, 3);
    ck_assert_int_ge(testNumAllocatedEntities - fired, 30);

    // one whose enemy is 4 km off keeps quiet
    a = Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest, &gameTeamList[TEAM_RED]);
    gi.Trace = Test_GroundTrace;
    gi.EntityValue = Test_ChartBounds;
    testPieceEntity.s.origin = MakeVec3(-3500.f, 0.f, 0.f);

    for (int32_t i = 0; i < 1000; i++) {
      gameLevel.time = Maxi(gameLevel.time + 1, testPieceEntity.nextThink);
      G_Antiaircraft_Think(a);
      ck_assert(!a->sweeping);
    }

    // and a nest's bullets do the enemy's guns no harm
    const int16_t health = testPieceEntity.health;
    GameDamage dmg = { .target = &testPieceEntity, .attacker = &testPieceEntity, .damage = 10, .flags = DMG_BULLET };
    G_GroundGun_Damage(a, &dmg);
    ck_assert_int_eq(testPieceEntity.health, health);
    ck_assert_uint_eq(a->coverTime, 0);
  }
END_TEST

/**
 * @brief A machine gun nest is a gun on the ground of its own role: its crew takes a moment to open fire on
 * an enemy that they have just seen, then fires a burst of bullets at it, each an aircraft gun's, at their
 * rate, and rests; they load a fresh belt when theirs is spent; and they hold their fire when one of their
 * own team's flies into the line of fire.
 */
START_TEST(machine_gun_nest_fires_bursts)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest,
                                     &gameTeamList[TEAM_RED]);

    ck_assert_int_eq(a->piece->role, ARTILLERY_MACHINE_GUN);
    ck_assert_float_eq(a->range, 700.f);
    ck_assert_float_eq(a->rate, 500.f);
    ck_assert_int_eq(a->rounds, 250);
    ck_assert_int_eq(testPieceEntity.health, 150);

    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(300.f, 0.f, 150.f), MakeVec3(0.f, 50.f, 0.f));

    // it sees the enemy, and takes a moment to open fire
    G_Antiaircraft_Think(a);
    ck_assert_ptr_eq(a->aircraft, enemy->entity);
    ck_assert_int_eq(a->burst.rounds, 0);
    ck_assert_uint_gt(testPieceEntity.nextThink, gameLevel.time);

    // its crew swing their gun onto it as they take that moment, and open fire
    for (int32_t i = 0; i < 100 && !a->burst.rounds; i++) {
      gameLevel.time = testPieceEntity.nextThink;
      G_Antiaircraft_Think(a);
    }

    const int32_t burst = a->burst.rounds;
    ck_assert_int_ge(burst, 10);
    ck_assert_int_le(burst, 25);
    Test_PinBurst(a);

    // it fires the burst at its rate, an aircraft gun's bullets, and rests
    const uint32_t opened = gameLevel.time;
    ck_assert_int_eq(Test_ThinkUntilRest(a, 100), burst);
    ck_assert_int_eq(a->rounds, 250 - burst);
    ck_assert_uint_ge(gameLevel.time - opened, (uint32_t) ((burst - 1) * 60000.f / a->rate) - 1);
    ck_assert_uint_ge(a->restTime, gameLevel.time + 1000);

    const GameEntity *bullet = &testAllocatedEntities[(testNumAllocatedEntities - 1) % lengthof(testAllocatedEntities)];
    ck_assert_ptr_eq(bullet->owner, &testPieceEntity);
    ck_assert_float_eq_tol(Vec3_Length(bullet->velocity), PM_BULLET_SPEED, .1f);
    ck_assert_int_eq(bullet->damage, 10);

    // its belt spent, its crew loads another
    a->rounds = 3;
    gameLevel.time = a->restTime;
    G_Antiaircraft_Think(a);
    ck_assert_int_gt(a->burst.rounds, 0);
    Test_PinBurst(a);
    ck_assert_int_eq(Test_ThinkUntilRest(a, 100), 3);
    ck_assert_int_eq(a->rounds, 250);
    ck_assert_uint_ge(a->restTime, gameLevel.time + a->piece->reload);

    // one of their own in the line of fire, they hold it
    Test_Flier(0, &gameTeamList[TEAM_RED], MakeVec3(150.f, 0.f, 75.f), MakeVec3(0.f, 50.f, 0.f));

    gameLevel.time = a->restTime;
    G_Antiaircraft_Think(a);
    ck_assert_int_gt(a->burst.rounds, 0);
    Test_PinBurst(a);
    ck_assert_int_eq(Test_ThinkUntilRest(a, 100), 0);
  }
END_TEST

/**
 * @brief A bot with nothing else to do, far off, in the sky: a red fighter alone, at 4 km, that makes out a sign
 * within the range of one, and flies on.
 */
static GameAiPilot *Test_SignWatcher(const Vec3 origin) {

  GameAiPilot *p = Test_FlightBot(0, &gameTeamList[TEAM_RED], Test_ArmedAircraft(), origin);
  p->flying = p->departed = true;
  testClients[0].ps.pmState.velocity = MakeVec3(40.f, 0.f, 0.f);
  gameAircraft[0].elevator = gameAircraft[0].ailerons = gameAircraft[0].rudder = 1.f;

  return p;
}

/**
 * @brief Steps the bot's decision, with the level clock at the time.
 */
static void Test_WatcherDecides(uint32_t time) {

  PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
  gameLevel.time = time;
  G_Ai_PrepareCommand_Aces(&testClients[0], &cmd);
}

/**
 * @brief A machine gun nest that fires at an aircraft shows the bots where, as its tracers do, to every team's:
 * a bot with nothing else to do, a few kilometres off, sets out for it. The bursts that it fires across the lines
 * at ground level, which are no one's fight, show them nothing.
 */
START_TEST(machine_gun_nest_fire_is_a_sign_only_at_an_aircraft)
  {
    gameLevel.teams = true;
    gameLevel.time = 10000;

    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest_team1\" }", G_func_machine_gun_nest,
                                     &gameTeamList[TEAM_RED]);

    gi.Trace = Test_GroundTrace;
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.Bsp = Test_NoBsp;
    gi.LoadFile = Test_LoadGround;
    gi.FreeFile = Test_FreeGround;
    Str_Copy(gameLevel.name, "test", sizeof(gameLevel.name));

    // the enemy's ground begins 500 m to the east, and the nest fires bursts across the front
    for (int32_t i = 0; i < (int32_t) sizeof(testGround); i++) {
      testGround[i] = i % 512 < 240 ? 1 : i % 512 < 272 ? 0 : 2;
    }

    GameAiPilot *p = Test_SignWatcher(MakeVec3(0.f, 4000.f, 1000.f));
    gi.Trace = Test_GroundTrace;

    int32_t bursts = 0;

    for (int32_t i = 0; i < 4000 && bursts < 3; i++) {
      gameLevel.time = Maxi(gameLevel.time + 1, testPieceEntity.nextThink);

      const bool sweeping = a->sweeping;
      G_Antiaircraft_Think(a);

      bursts += sweeping && !a->sweeping;

      // and the bot, near enough to make out a sign of it, sees none
      if (sweeping && i % 10 == 0) {
        Test_WatcherDecides(gameLevel.time);
        ck_assert(!p->signing);
      }
    }

    ck_assert_int_eq(bursts, 3);

    // but at an aircraft, its crew fire a burst, and it is a sign
    Test_Flier(1, &gameTeamList[TEAM_BLUE], MakeVec3(300.f, 0.f, 150.f), MakeVec3(0.f, 50.f, 0.f));
    testClients[1].ps.pmState.velocity = MakeVec3(0.f, 5.f, 0.f);
    gameAircraft[1].index = Pm_AircraftIndex("fokker-d7");
    a->sweeping = false;
    a->burst.rounds = 0;
    a->restTime = 0;

    for (int32_t i = 0; i < 200 && !p->signing; i++) {
      gameLevel.time = Maxi(gameLevel.time + 1, testPieceEntity.nextThink);
      G_Antiaircraft_Think(a);

      if (i % 10 == 0) {
        Test_WatcherDecides(gameLevel.time);
      }
    }

    ck_assert(p->signing);
    ck_assert_float_eq_tol(p->sign.x, 300.f, 100.f);
  }
END_TEST

/**
 * @brief The common game's obituary, which aces defers to for every death that no gun on the ground dealt.
 */
static void Test_FormatObituary(const GameClient *cl, const GameEntity *attacker, uint32_t mod, char *obituary, size_t size) {
  Str_Copy(obituary, "common", size);
}

/**
 * @brief A pilot whom a gun on the ground killed is told of by the gun, by what it is for, and whose, or by
 * its name: one that flew into a field piece's barrage, or that it shelled on the ground; one that flak,
 * "Archie", brought down; one that a machine gun cut down; one whom their own team's guns killed; and one
 * that an enemy pilot had shot up, who is credited with the death, as finished by the gun. A death whose
 * blow was no gun's is the common game's.
 */
START_TEST(artillery_obituary)
  {
    gamePrevious.FormatObituary = Test_FormatObituary;
    gameLevel.teams = true;

    GameTeam *entente = &gameTeamList[TEAM_RED], *central = &gameTeamList[TEAM_BLUE];
    Str_Copy(entente->name, "Entente", sizeof(entente->name));
    Str_Copy(central->name, "Central Powers", sizeof(central->name));

    GameClient *udet = Test_Client(0, NULL, NULL), *bishop = Test_Client(1, NULL, NULL);
    Str_Copy(udet->persistent.netName, "Udet", sizeof(udet->persistent.netName));
    Str_Copy(bishop->persistent.netName, "Bishop", sizeof(bishop->persistent.netName));
    udet->persistent.team = central;
    bishop->persistent.team = entente;

    char obituary[MAX_PRINT_MSG];

    gameAircraft[0].blow = &testEntities[1];
    G_FormatObituary_Aces(udet, &testEntities[1], MOD_MACHINEGUN, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "common");

    // the Entente's field gun
    GameGroundGun *a = Test_SpawnGun("{ \"classname\" \"func_artillery_team1\" }", G_func_artillery, entente);
    gameAircraft[0].blow = gameAircraft[1].blow = &testPieceEntity;

    G_FormatObituary_Aces(udet, &testPieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Udet flew into a barrage from an Entente field gun :explosive:");

    udet->ps.pmState.flags |= PMF_ON_GROUND;
    G_FormatObituary_Aces(udet, &testPieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Udet was shelled on the ground by an Entente field gun :explosive:");
    udet->ps.pmState.flags &= ~PMF_ON_GROUND;

    G_FormatObituary_Aces(udet, &testEntities[1], MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Udet, shot up by Bishop, was finished by an Entente field gun :explosive:");

    Str_Copy(a->name, "Chuignes battery", sizeof(a->name));
    G_FormatObituary_Aces(udet, &testPieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Udet flew into a barrage from the Chuignes battery :explosive:");

    G_FormatObituary_Aces(bishop, &testPieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop flew into a barrage from their own team's Chuignes battery :explosive:");

    // the Central Powers' anti-aircraft gun
    Test_SpawnGun("{ \"classname\" \"func_flak_team2\" }", G_func_flak, central);

    G_FormatObituary_Aces(bishop, &testPieceEntity, MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop was brought down by Archie, a Central Powers anti-aircraft gun :explosive:");

    G_FormatObituary_Aces(bishop, &testEntities[0], MOD_EXPLOSIVE, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop, shot up by Udet, was finished by Archie, a Central Powers anti-aircraft gun :explosive:");

    // a machine gun of no team's
    Test_SpawnGun("{ \"classname\" \"func_machine_gun_nest\" }", G_func_machine_gun_nest, NULL);

    G_FormatObituary_Aces(bishop, &testPieceEntity, MOD_MACHINEGUN, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop was cut down by a machine gun :machinegun:");

    bishop->ps.pmState.flags |= PMF_ON_GROUND;
    G_FormatObituary_Aces(bishop, &testPieceEntity, MOD_MACHINEGUN, obituary, sizeof(obituary));
    ck_assert_str_eq(obituary, "Bishop was cut down on the ground by a machine gun :machinegun:");
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameGroundGunTests(TCase *tcase) {

  tcase_add_test(tcase, artillery_cycles_its_targets);
  tcase_add_test(tcase, nest_swings_at_the_rate_its_mount_allows);
  tcase_add_test(tcase, nest_loses_an_aircraft_that_crosses_close);
  tcase_add_test(tcase, artillery_destroyed_scores_once);
  tcase_add_test(tcase, artillery_points_and_friendly_fire);
  tcase_add_test(tcase, artillery_cover);
  tcase_add_test(tcase, aaa_stands_as_artillery);
  tcase_add_test(tcase, aaa_engages_the_enemy_in_the_air);
  tcase_add_test(tcase, aaa_holds_fire_near_its_own);
  tcase_add_test(tcase, aaa_lets_a_passing_flight_by);
  tcase_add_test(tcase, aaa_sees_by_the_light);
  tcase_add_test(tcase, searchlight_finds_and_holds);
  tcase_add_test(tcase, aaa_spares_its_own);
  tcase_add_test(tcase, burst_errs_whichever_way_it_points);
  tcase_add_test(tcase, machine_gun_nest_fires_bursts);
  tcase_add_test(tcase, machine_gun_nest_fire_is_a_sign_only_at_an_aircraft);
  tcase_add_test(tcase, machine_gun_nest_fires_across_the_front);
  tcase_add_test(tcase, artillery_obituary);
}
