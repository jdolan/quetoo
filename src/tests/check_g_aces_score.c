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
 * @brief Tests of who is credited with downing whom, and of what a flight's end scores.
 */

/**
 * @brief A gunner killed in flight is carried as a death in the pilot's legs' sequence, each of the two
 * gunners' on his own, and the pilot's torso sits on.
 */
START_TEST(gunner_killed_in_flight_dies)
  {
    const int32_t gotha = Pm_AircraftIndex("gotha-g5");
    const PMoveAircraft *a = Pm_Aircraft(gotha);

    GameClient *cl = Test_Client(0, NULL, NULL);
    cl->entity->s.model1 = MODEL_CLIENT;
    cl->entity->s.animation1 = ANIM_TORSO_STAND1;
    gameAircraft[0].index = gotha;
    gameAircraft[0].gunners[0].health = gameAircraft[0].gunners[1].health = PM_GUNNER_HEALTH;

    G_ClientAnimation_Aces(cl);
    ck_assert_int_eq(cl->entity->s.AIRCRAFT_GUNNERS, ANIM_LEGS_IDLECR);

    // the rear gunner is killed: his death rides in the legs, and the pilot sits on
    gameAircraft[0].gunners[1].health = 0.f;
    G_ClientAnimation_Aces(cl);
    ck_assert(Pm_GunnerIsKilled(a, cl->entity->s.AIRCRAFT_GUNNERS, Pm_MountSeat(a, 1)));
    ck_assert(!Pm_GunnerIsKilled(a, cl->entity->s.AIRCRAFT_GUNNERS, Pm_MountSeat(a, 0)));
    ck_assert(G_IsAnimation(cl, ANIM_TORSO_STAND1));

    gameAircraft[0].gunners[0].health = 0.f;
    G_ClientAnimation_Aces(cl);
    ck_assert(Pm_GunnerIsKilled(a, cl->entity->s.AIRCRAFT_GUNNERS, Pm_MountSeat(a, 0)));
    ck_assert(Pm_GunnerIsKilled(a, cl->entity->s.AIRCRAFT_GUNNERS, Pm_MountSeat(a, 1)));

    cl->entity->s.model1 = 0;
  }
END_TEST

/**
 * @brief The pilot who did the most damage to the aircraft, if it was over `G_KILL_DAMAGE`, is credited with
 * downing it, though another struck the blow; and with none done enough, the one who struck it is, if anyone.
 */
START_TEST(kill_credit_goes_to_the_most_damage)
  {
    GameClient *victim = Test_Client(0, NULL, NULL);
    Test_Client(1, NULL, NULL);
    Test_Client(2, NULL, NULL);

    ck_assert_ptr_eq(&testEntities[2], G_ClientKiller_Aces(victim, &testEntities[2], 0));

    gameAircraft[0].damage[1] = 50.f;
    gameAircraft[0].damage[2] = 10.f;
    ck_assert_ptr_eq(&testEntities[1], G_ClientKiller_Aces(victim, &testEntities[2], 0));

    // the victim's own damage to itself is no credit
    gameAircraft[0].damage[0] = 500.f;
    ck_assert_ptr_eq(&testEntities[1], G_ClientKiller_Aces(victim, &testEntities[2], 0));

    // and a pilot who has left is none's, nor is a pilot who did it too little
    testEntities[1].inUse = false;
    ck_assert_ptr_null(G_ClientKiller_Aces(victim, NULL, 0));

    gameAircraft[0].damage[2] = 60.f;
    ck_assert_ptr_eq(&testEntities[2], G_ClientKiller_Aces(victim, NULL, 0));
  }
END_TEST

/**
 * @brief A pilot is credited with a downing by more than 40 points of damage, whichever of the damage that the
 * aircraft took was the most, and not by less, nor by 40; many pilots' damage that is each less is none's.
 */
START_TEST(kill_credit_needs_more_than_forty_damage)
  {
    GameClient *victim = Test_Client(0, NULL, NULL);
    Test_Client(1, NULL, NULL);
    Test_Client(2, NULL, NULL);

    gameAircraft[0].damage[1] = G_KILL_DAMAGE;
    ck_assert_ptr_null(G_ClientKiller_Aces(victim, NULL, MOD_FALLING));

    gameAircraft[0].damage[1] = G_KILL_DAMAGE + .5f;
    ck_assert_ptr_eq(&testEntities[1], G_ClientKiller_Aces(victim, NULL, MOD_FALLING));

    // two who did it 30 each, a hundred together, did it none of them enough
    gameAircraft[0].damage[1] = gameAircraft[0].damage[2] = 30.f;
    ck_assert_ptr_null(G_ClientKiller_Aces(victim, NULL, MOD_FALLING));

    // and the one who did it the most is credited, though the others did it enough too
    gameAircraft[0].damage[1] = 45.f;
    gameAircraft[0].damage[2] = 80.f;
    ck_assert_ptr_eq(&testEntities[2], G_ClientKiller_Aces(victim, NULL, MOD_FALLING));
  }
END_TEST

/**
 * @brief The common game's obituary, which aces defers to for what no aircraft suffers.
 */
static void Test_FormatObituaryCommon(const GameClient *cl, const GameEntity *attacker, uint32_t mod, char *obituary, size_t size) {
  Str_Copy(obituary, "common", size);
}

/**
 * @brief The text of the obituary of a pilot whose aircraft was brought down, as `G_FormatObituary_Aces` tells it.
 */
static const char *Test_Obituary(const GameClient *cl, const GameEntity *attacker, uint32_t mod) {

  static char obituary[MAX_PRINT_MSG];
  G_FormatObituary_Aces(cl, attacker, mod, obituary, sizeof(obituary));

  // plain: no icon, which the common game's are written with, between colons
  ck_assert_ptr_null(strchr(obituary, ':'));

  return obituary;
}

/**
 * @brief An aircraft that a pilot is credited with downing was shot down by them, however it fell: by guns, a crash after
 * the damage, a collision, fire or a bomb; or destroyed on the ground, where it stood; and their own team's is a team kill.
 * With no pilot credited it crashed, collided with the aircraft or balloon that it last met, burned, was blown up, or
 * was abandoned; and what no aircraft suffers is the common game's.
 */
START_TEST(obituary_is_plain_and_tells_how_the_aircraft_fell)
  {
    gamePrevious.FormatObituary = Test_FormatObituaryCommon;
    gameLevel.teams = true;
    gameLevel.time = 100000;

    GameClient *udet = Test_Client(0, NULL, NULL), *bishop = Test_Client(1, NULL, NULL);
    Str_Copy(udet->persistent.netName, "Udet", sizeof(udet->persistent.netName));
    Str_Copy(bishop->persistent.netName, "Bishop", sizeof(bishop->persistent.netName));
    udet->persistent.team = &gameTeamList[TEAM_BLUE];
    bishop->persistent.team = &gameTeamList[TEAM_RED];

    GameEntity *shooter = &testEntities[1];
    GameEntity world = { 0 };

    // credited: shot down, whatever dealt the blow, and even a crash
    for (uint32_t mod = 0; mod < 5; mod++) {
      const uint32_t mods[] = { MOD_MACHINEGUN, MOD_FALLING, MOD_FIREBALL, MOD_EXPLOSIVE, MOD_SUICIDE };
      ck_assert_str_eq(Test_Obituary(udet, shooter, mods[mod]), "Udet was shot down by Bishop");
    }

    ck_assert_str_eq(Test_Obituary(udet, shooter, MOD_MACHINEGUN | MOD_FRIENDLY_FIRE),
                     "Udet was shot down by Bishop (^1TEAMKILL^7)");

    // a pilot who is struck where they stand is destroyed there; one that crashed, though on the ground at last, was shot down
    udet->ps.pmState.flags |= PMF_ON_GROUND;
    ck_assert_str_eq(Test_Obituary(udet, shooter, MOD_MACHINEGUN), "Udet was destroyed on the ground by Bishop");
    ck_assert_str_eq(Test_Obituary(udet, shooter, MOD_FALLING), "Udet was shot down by Bishop");
    udet->ps.pmState.flags |= PMF_CRASHED;
    ck_assert_str_eq(Test_Obituary(udet, shooter, MOD_EXPLOSIVE), "Udet was shot down by Bishop");
    udet->ps.pmState.flags &= ~(PMF_ON_GROUND | PMF_CRASHED);

    // not credited: it was what it was
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_FALLING), "Udet crashed");
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_FIREBALL), "Udet went down in flames");
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_EXPLOSIVE), "Udet was killed in an explosion");
    ck_assert_str_eq(Test_Obituary(udet, udet->entity, MOD_SUICIDE), "Udet abandoned the aircraft");
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_TRIGGER_HURT), "common");

    // a collision, told by what it was with, for as long as what it broke away falls
    gameAircraft[0].collision.with = shooter;
    gameAircraft[0].collision.time = gameLevel.time - 1000;
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_FALLING), "Udet collided with Bishop");
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_FIREBALL), "Udet collided with Bishop");
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_SUICIDE), "Udet abandoned the aircraft");

    // and if they had done it the damage, it was a shoot down
    ck_assert_str_eq(Test_Obituary(udet, shooter, MOD_FALLING), "Udet was shot down by Bishop");

    gameAircraft[0].collision.time = gameLevel.time - G_COLLISION_FATAL - 1;
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_FALLING), "Udet crashed");

    gameAircraft[0].collision.time = gameLevel.time - 1000;
    shooter->inUse = false;
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_FALLING), "Udet collided with another aircraft");
    shooter->inUse = true;

    GameBalloon *balloon = Test_SpawnBalloon("{ \"classname\" \"func_balloon_team2\" \"height\" \"1500\" }", &gameTeamList[TEAM_BLUE]);
    gameAircraft[0].collision.with = balloon->ent;
    ck_assert_str_eq(Test_Obituary(udet, &world, MOD_FALLING), "Udet flew into a balloon");
  }
END_TEST

/**
 * @brief The killer scores a kill's points and a frag, and every other pilot who damaged the aircraft
 * an assist's.
 */
START_TEST(kill_and_assist_credit)
  {
    GameClient *victim = Test_Client(0, NULL, NULL);
    GameClient *killer = Test_Client(1, NULL, NULL);
    GameClient *helper = Test_Client(2, NULL, NULL);
    GameClient *bystander = Test_Client(3, NULL, NULL);

    gameAircraft[0].damage[1] = 30.f;
    gameAircraft[0].damage[2] = 10.f;

    G_ClientScoreKill_Aces(victim, &testEntities[1], 0);

    ck_assert_int_eq(1, killer->persistent.frags);
    ck_assert_int_eq(G_KILL_POINTS, killer->persistent.score);
    ck_assert_int_eq(0, killer->persistent.assists);

    ck_assert_int_eq(0, helper->persistent.frags);
    ck_assert_int_eq(G_ASSIST_POINTS, helper->persistent.score);
    ck_assert_int_eq(1, helper->persistent.assists);

    ck_assert_int_eq(0, bystander->persistent.score);
    ck_assert_int_eq(0, bystander->persistent.assists);
    ck_assert_int_eq(0, victim->persistent.score);
  }
END_TEST

/**
 * @brief A pilot whose fire struck their own teammate earns no assist for an enemy's downing them.
 */
START_TEST(no_assist_against_a_teammate)
  {
    gameLevel.teams = true;

    GameClient *victim = Test_Client(0, NULL, NULL), *friendly = Test_Client(1, NULL, NULL);
    GameClient *killer = Test_Client(2, NULL, NULL), *helper = Test_Client(3, NULL, NULL);

    victim->persistent.team = friendly->persistent.team = &gameTeamList[TEAM_RED];
    killer->persistent.team = helper->persistent.team = &gameTeamList[TEAM_BLUE];

    gameAircraft[0].damage[1] = 10.f;
    gameAircraft[0].damage[2] = 30.f;
    gameAircraft[0].damage[3] = 10.f;

    G_ClientScoreKill_Aces(victim, &testEntities[2], 0);

    ck_assert_int_eq(G_KILL_POINTS, killer->persistent.score);
    ck_assert_int_eq(1, helper->persistent.assists);
    ck_assert_int_eq(0, friendly->persistent.assists);
    ck_assert_int_eq(0, friendly->persistent.score);
  }
END_TEST

/**
 * @brief Downing a teammate costs the pilot what a kill earns, and earns the others nothing; and a
 * pilot who is the cause of their own death scores as the game's default does.
 */
START_TEST(kill_credit_team_and_self)
  {
    gameLevel.teams = true;

    GameClient *victim = Test_Client(0, NULL, NULL);
    GameClient *friendly = Test_Client(1, NULL, NULL);
    GameClient *helper = Test_Client(2, NULL, NULL);

    victim->persistent.team = friendly->persistent.team = &gameTeamList[TEAM_RED];
    helper->persistent.team = &gameTeamList[TEAM_BLUE];

    gameAircraft[0].damage[2] = 10.f;

    G_ClientScoreKill_Aces(victim, &testEntities[1], 0);

    ck_assert_int_eq(-1, friendly->persistent.frags);
    ck_assert_int_eq(-G_KILL_POINTS, friendly->persistent.score);
    ck_assert_int_eq(0, helper->persistent.score);
    ck_assert_int_eq(0, helper->persistent.assists);

    // a suicide, and a death with no killer at all, are the previous hook's to score
    G_ClientScoreKill_Aces(victim, &testEntities[0], 0);
    ck_assert_int_eq(-1, victim->persistent.frags);

    G_ClientScoreKill_Aces(victim, NULL, 0);
    ck_assert_int_eq(-1, victim->persistent.frags);
  }
END_TEST

static GameResult posted[TEST_CLIENTS * 2];
static size_t numPosted, posts;

static void Test_PostResults(const GameResult *results, size_t resultsLen) {

  ck_assert_uint_le(resultsLen, lengthof(posted));
  memcpy(posted, results, resultsLen * sizeof(*results));

  numPosted = resultsLen;
  posts++;
}

static void Test_NoClientHook(GameClient *cl) {
}

/**
 * @brief A match's results are its human pilots', once: those in it as it ends, and those who left it, or went to
 * spectate, before. A bot has none, nor has one who never flew, or has no guid, and the next match starts with none.
 */
START_TEST(results_are_posted_once)
  {
    gi.PostResults = Test_PostResults;
    gamePrevious.ClientWillDisconnect = Test_NoClientHook;
    gamePrevious.ClientWillResetStats = Test_NoClientHook;
    posts = 0;

    Str_Copy(gameLevel.name, "cappy", sizeof(gameLevel.name));
    Str_Copy(gameTeamList[TEAM_BLUE].name, "Entente", sizeof(gameTeamList[TEAM_BLUE].name));

    G_ClearResults();

    static const char *const pilots[TEST_CLIENTS] = { "Hawker", "Udet", "Idle", "Leaver", "Nobody" };
    for (int32_t i = 0; i < TEST_CLIENTS; i++) {
      GameClient *cl = Test_Client(i, NULL, NULL);
      cl->persistent.team = &gameTeamList[TEAM_BLUE];
      Str_Copy(cl->persistent.netName, pilots[i], sizeof(cl->persistent.netName));
      if (i != 4) {
        Str_Copy(cl->persistent.guid, pilots[i], sizeof(cl->persistent.guid));
      }
      if (i != 2) {
        cl->persistent.flightTime = 61500;
      }
    }

    GameAi ai = { 0 };
    testClients[1].ai = &ai;

    testClients[0].persistent.score = 17;
    testClients[0].persistent.objectives = 4;
    testClients[0].persistent.frags = 2;
    testClients[0].persistent.assists = 3;
    testClients[0].persistent.deaths = 1;

    // one leaves the match, and one goes to spectate and comes back to fly again
    G_ClientWillDisconnect_Aces(&testClients[3]);
    testClients[3].inUse = false;

    G_ClientWillResetStats_Aces(&testClients[0]);
    testClients[0].persistent.score = 5;

    G_PostResults();
    ck_assert_uint_eq(posts, 1);
    ck_assert_uint_eq(numPosted, 3);
    ck_assert_str_eq(posted[0].player, "Leaver");

    const GameResult *r = &posted[1];
    ck_assert_str_eq(r->player, "Hawker");
    ck_assert_str_eq(r->playerGuid, "Hawker");
    ck_assert_str_eq(r->level, "cappy");
    ck_assert_str_eq(r->team, "Entente");
    ck_assert_int_eq(r->points, 17);
    ck_assert_int_eq(r->objectives, 4);
    ck_assert_int_eq(r->frags, 2);
    ck_assert_int_eq(r->assists, 3);
    ck_assert_int_eq(r->deaths, 1);
    ck_assert_int_eq(r->duration, 61);

    ck_assert_str_eq(posted[2].player, "Hawker");
    ck_assert_int_eq(posted[2].points, 5);

    // through the intermission, no more are sent, and one who leaves it adds none to the next match
    G_PostResults();
    G_ClientWillDisconnect_Aces(&testClients[0]);
    testClients[0].inUse = false;
    ck_assert_uint_eq(posts, 1);

    G_ClearResults();
    G_PostResults();
    ck_assert_uint_eq(posts, 2);
    ck_assert_uint_eq(numPosted, 0);
  }
END_TEST

/**
 * @brief A balloon, or anything else destroyed, scores by the damage done it as a piece does: its points to
 * the enemy pilot who did it the most damage, an assist's to the other enemies who damaged it, nothing to its
 * own team's, and nothing to anyone if no pilot damaged it; and destroyed by its own team alone, a team
 * kill's cost to the one who did it.
 */
START_TEST(destruction_scores_by_damage)
  {
    GameClient *a = Test_Client(0, NULL, NULL), *b = Test_Client(1, NULL, NULL), *c = Test_Client(2, NULL, NULL);
    a->persistent.team = b->persistent.team = &gameTeamList[TEAM_RED];
    c->persistent.team = &gameTeamList[TEAM_BLUE];
    gameLevel.teams = true;
    gi.BroadcastPrint = Test_BroadcastPrint;

    float damage[MAX_CLIENTS] = { 0.f };
    bool own;

    ck_assert_ptr_null(G_ScoreDestruction(damage, &gameTeamList[TEAM_BLUE], 3, NULL, &own));

    damage[0] = 40.f;
    damage[1] = 90.f;
    damage[2] = 10.f;

    ck_assert_ptr_eq(G_ScoreDestruction(damage, &gameTeamList[TEAM_BLUE], 5, c, &own), b);
    ck_assert(!own);
    ck_assert_int_eq(b->persistent.score, 5);
    ck_assert_int_eq(a->persistent.score, G_ASSIST_POINTS);
    ck_assert_int_eq(c->persistent.score, 0); // its own team's damage, and blow, earn nothing, and cost nothing

    // the most damage, if it is its own team's, is not credited, and does not take the enemy's credit
    damage[2] = 500.f;
    ck_assert_ptr_eq(G_ScoreDestruction(damage, &gameTeamList[TEAM_BLUE], 5, c, &own), b);
    ck_assert_int_eq(b->persistent.score, 10);
    ck_assert_int_eq(c->persistent.score, 0);

    // destroyed by its own team alone, it costs the one who dealt the blow a team kill's points
    memset(damage, 0, sizeof(damage));
    damage[2] = 500.f;
    ck_assert_ptr_eq(G_ScoreDestruction(damage, &gameTeamList[TEAM_BLUE], 5, c, &own), c);
    ck_assert(own);
    ck_assert_int_eq(c->persistent.score, -G_KILL_POINTS);

    // and a thing of no team's is any pilot's to destroy
    memset(damage, 0, sizeof(damage));
    damage[2] = 1.f;
    ck_assert_ptr_eq(G_ScoreDestruction(damage, NULL, 3, c, &own), c);
    ck_assert(!own);
    ck_assert_int_eq(c->persistent.score, -G_KILL_POINTS + 3);
  }
END_TEST

/**
 * @brief A kind of prop for the tests of what the kinds share: a table of them, and their `Think`.
 */
typedef struct {
  GameProp;
  int32_t extra;
} TestProp;

static void Test_PropThink(GameEntity *ent) {
}

/**
 * @brief The props that may be destroyed are found, and made room for, alike, by the entity that is theirs and by the
 * `Think` that marks their kind: the first entry that no live entity of that kind holds is a new one's, whole, and an
 * entry of the entity's own is cleared; an entry of a freed entity, or of one that is another kind's, is free.
 */
START_TEST(props_are_found_and_made_room_for_alike)
  {
    static GameEntity entities[4];
    memset(entities, 0, sizeof(entities));

    for (int32_t i = 0; i < 4; i++) {
      entities[i].inUse = true;
      entities[i].Think = Test_PropThink;
    }

    TestProp props[3];
    memset(props, 0, sizeof(props));
    GameProp *table = (GameProp *) props;

    for (int32_t i = 0; i < 3; i++) {
      GameProp *slot = G_Prop_Slot(table, sizeof(*props), 3, &entities[i], Test_PropThink);
      ck_assert_ptr_eq(slot, (GameProp *) &props[i]);
      slot->ent = &entities[i];
    }

    // the table is full
    ck_assert_ptr_null(G_Prop_Slot(table, sizeof(*props), 3, &entities[3], Test_PropThink));

    // an entity's prop is found by it, if it is of the kind, and is none if it has not one
    ck_assert_ptr_eq(G_Prop_Find(table, sizeof(*props), 3, &entities[1], Test_PropThink), (GameProp *) &props[1]);
    ck_assert_ptr_null(G_Prop_Find(table, sizeof(*props), 3, &entities[3], Test_PropThink));

    entities[1].Think = NULL;
    ck_assert_ptr_null(G_Prop_Find(table, sizeof(*props), 3, &entities[1], Test_PropThink));
    entities[1].Think = Test_PropThink;

    // an entry of the entity's own is cleared, the whole of it, and is its again
    props[1].points = 5;
    props[1].extra = 7;
    ck_assert_ptr_eq(G_Prop_Slot(table, sizeof(*props), 3, &entities[1], Test_PropThink), (GameProp *) &props[1]);
    ck_assert_ptr_null(props[1].ent);
    ck_assert_int_eq(props[1].points, 0);
    ck_assert_int_eq(props[1].extra, 0);
    ck_assert_ptr_eq(props[0].ent, &entities[0]);
    props[1].ent = &entities[1];

    // the entries of a freed entity, and of one of another kind, are free
    entities[2].inUse = false;
    ck_assert_ptr_eq(G_Prop_Slot(table, sizeof(*props), 3, &entities[3], Test_PropThink), (GameProp *) &props[2]);

    entities[0].Think = NULL;
    ck_assert_ptr_eq(G_Prop_Slot(table, sizeof(*props), 3, &entities[3], Test_PropThink), (GameProp *) &props[0]);
  }
END_TEST

/**
 * @brief The props that may be destroyed tell of it alike: an enemy's is "an enemy" one, and one of no team's "a", and the
 * pilot who did the most damage is credited; destroyed by its own team alone, it is their own team's, and costs them.
 */
START_TEST(props_tell_of_their_destruction_alike)
  {
    GameClient *red = Test_Client(0, NULL, NULL), *blue = Test_Client(1, NULL, NULL);
    red->persistent.team = &gameTeamList[TEAM_RED];
    blue->persistent.team = &gameTeamList[TEAM_BLUE];
    gameLevel.teams = true;
    gi.BroadcastPrint = Test_BroadcastPrint;

    GameProp prop;
    memset(&prop, 0, sizeof(prop));
    prop.team = &gameTeamList[TEAM_BLUE];
    prop.points = 3;
    prop.damage[0] = 50.f;

    G_Prop_Score(&prop, blue, "destroyed", "lorry", "");
    ck_assert_str_eq(testBroadcast, va("%s destroyed an enemy lorry\n", red->persistent.netName));
    ck_assert_int_eq(red->persistent.score, 3);

    prop.team = NULL;
    G_Prop_Score(&prop, NULL, "burned", "balloon", "");
    ck_assert_str_eq(testBroadcast, va("%s burned a balloon\n", red->persistent.netName));
    ck_assert_int_eq(red->persistent.score, 6);

    // its own team's alone: the blow costs them a team kill's, and the place is told
    memset(prop.damage, 0, sizeof(prop.damage));
    prop.team = &gameTeamList[TEAM_BLUE];
    G_Prop_Score(&prop, blue, "destroyed", "Camel", " on the ground");
    ck_assert_str_eq(testBroadcast, va("%s destroyed their own team's Camel on the ground\n", blue->persistent.netName));
    ck_assert_int_eq(blue->persistent.score, -G_KILL_POINTS);
  }
END_TEST

static void Test_NoStats(GameClient *cl) {
}

/**
 * @brief The numbers and the name of the debrief that was last sent.
 */
static int32_t debriefed[8], numDebriefed;
static char debriefedAt[MAX_QPATH];

static void Test_WriteDebrief(const int32_t c) {
  if (numDebriefed < (int32_t) lengthof(debriefed)) {
    debriefed[numDebriefed++] = c;
  }
}

static void Test_WriteDebriefString(const char *s) {
  Str_Copy(debriefedAt, s, sizeof(debriefedAt));
}

static void Test_UnicastDebrief(const GameClient *cl, const bool reliable) {
  ck_assert(reliable);
}

/**
 * @brief A flight that ends at a field of the pilot's team scores 2, elsewhere on their ground 1, and on the
 * enemy's or in no man's land takes them prisoner; one of less than 2 minutes counts for nothing.
 */
START_TEST(landing_scores_where_it_ends)
  {
    const int32_t armed = Test_ArmedAircraft();
    Test_CloudBot(0, &gameTeamList[TEAM_RED], armed, Vec3_Zero());
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.LoadFile = Test_LoadGround;
    gi.FreeFile = Test_FreeGround;
    Str_Copy(gameLevel.name, "fixture", sizeof(gameLevel.name));
    gameNumAerodromes = 0;

    // chart_bounds runs from -8000 to 8000: the west is team 1's, the east team 2's, and between them no man's land
    for (int32_t row = 0; row < 512; row++) {
      for (int32_t col = 0; col < 512; col++) {
        testGround[row * 512 + col] = col < 240 ? 1 : col < 272 ? 0 : 2;
      }
    }

    GameClient *cl = &testClients[0];
    cl->persistent.score = 0;
    cl->persistent.captured = 0;
    gameAircraft[0].sortie.flightTime = 1000;

    cl->entity->s.origin = MakeVec3(-4000.f, 0.f, 0.f);
    cl->persistent.flightTime = 1000 + 119999;
    ck_assert(!G_ScoreLanding(cl));
    ck_assert_int_eq(cl->persistent.score, 0);

    cl->persistent.flightTime = 1000 + 120000;
    ck_assert(G_ScoreLanding(cl));
    ck_assert_int_eq(cl->persistent.score, 1);

    static GameEntity field;
    field.absBounds = MakeBox3(MakeVec3(-4100.f, -100.f, 0.f), MakeVec3(-3900.f, 100.f, 10.f));
    gameAerodromes[0] = (GameAerodrome) { .entity = &field, .team = &gameTeamList[TEAM_RED] };
    gameNumAerodromes = 1;
    ck_assert(G_ScoreLanding(cl));
    ck_assert_int_eq(cl->persistent.score, 3);

    // the enemy's field is no home: it lies on whatever ground it does
    gameAerodromes[0].team = &gameTeamList[TEAM_BLUE];
    ck_assert(G_ScoreLanding(cl));
    ck_assert_int_eq(cl->persistent.score, 4);

    for (int32_t i = 0; i < 2; i++) {
      cl->entity->s.origin = MakeVec3(i ? 4000.f : 0.f, 3000.f, 0.f);
      ck_assert(G_ScoreLanding(cl));
    }
    ck_assert_int_eq(cl->persistent.score, 4);
    ck_assert_int_eq(cl->persistent.captured, 2);

    // beyond the chart, nothing is known
    cl->entity->s.origin = MakeVec3(9000.f, 0.f, 0.f);
    ck_assert(!G_ScoreLanding(cl));
    ck_assert_int_eq(testGroundLoads, 1);

    gameNumAerodromes = 0;
  }
END_TEST

/**
 * @brief A pilot who finishes a flight leaves their aircraft, but not their team: they are on the scoreboard,
 * with their score, their health and no death, until they choose their next aircraft. One who still flies, or
 * rolls too fast, dies of it; and one who has finished already can not.
 */
START_TEST(finished_flight_keeps_its_pilot)
  {
    gi.ClientPrint = Test_ClientPrint;
    gi.BroadcastPrint = Test_BroadcastPrint;
    gi.LinkEntity = Test_LinkEntity;
    gi.WriteByte = Test_WriteDebrief;
    gi.WriteShort = Test_WriteDebrief;
    gi.WriteLong = Test_WriteDebrief;
    gi.WriteString = Test_WriteDebriefString;
    gi.Unicast = Test_UnicastDebrief;
    gamePrevious.WriteStats = Test_NoStats;
    gameLevel.teams = true;
    numDebriefed = 0;

    GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
    GameEntity *ent = cl->entity;

    ent->health = 80;
    ent->solid = SOLID_BOX;
    ent->s.model1 = MODEL_CLIENT;
    ent->takeDamage = true;

    // they had scored before this flight, which was of 3 minutes, and shot down two
    cl->persistent.score = 7;
    cl->persistent.frags = 3;
    cl->persistent.assists = 2;
    cl->persistent.objectives = 5;
    cl->persistent.flightTime = 60000 + 180000;
    cl->persistent.deaths = 0;
    gameAircraft[0].sortie.flightTime = 60000;
    gameAircraft[0].sortie.score = 4;
    gameAircraft[0].sortie.kills = 1;
    gameAircraft[0].sortie.assists = 2;
    gameAircraft[0].sortie.objectives = 5;

    static GameEntity field;
    field.absBounds = MakeBox3(MakeVec3(-100.f, -100.f, 0.f), MakeVec3(100.f, 100.f, 10.f));
    gameAerodromes[0] = (GameAerodrome) { .entity = &field, .team = &gameTeamList[TEAM_RED] };
    Str_Copy(gameAerodromes[0].name, "Vert Galant", sizeof(gameAerodromes[0].name));
    gameNumAerodromes = 1;

    // in the air, and on the ground at 40 km/h, it is as `kill`, but one who has lost points in it gains none
    cl->persistent.score = 2;
    cl->ps.pmState.flags = 0;
    G_FinishFlight(cl);
    ck_assert_int_eq(cl->persistent.score, 2);
    cl->persistent.score = 7;

    for (int32_t i = 0; i < 2; i++) {
      cl->ps.pmState.flags = i ? PMF_ON_GROUND : 0;
      cl->ps.pmState.velocity = MakeVec3(i ? 40.f / 3.6f : 0.f, 0.f, 0.f);

      testNumKills = 0;
      G_FinishFlight(cl);
      ck_assert_int_eq(testNumKills, 1);
      ck_assert(!G_IsBetweenFlights(cl));
      ck_assert_int_eq(numDebriefed, 0);

      // it forfeits the 3 points of this flight, and none of those before it
      ck_assert_int_eq(cl->persistent.score, 4);
      cl->persistent.score = 7;
    }

    // on the ground, at 25 km/h
    cl->ps.pmState.flags = PMF_ON_GROUND;
    cl->ps.pmState.velocity = MakeVec3(25.f / 3.6f, 0.f, 0.f);
    G_FinishFlight(cl);
    ck_assert_int_eq(testNumKills, 1);
    ck_assert(G_IsBetweenFlights(cl));
    ck_assert(!G_IsFlying(cl));
    ck_assert(!cl->persistent.spectator);
    ck_assert_ptr_eq(cl->persistent.team, &gameTeamList[TEAM_RED]);
    ck_assert_int_eq(cl->persistent.score, 9);
    ck_assert_int_eq(cl->persistent.deaths, 0);
    ck_assert(cl->showScores);

    // they are told of this flight alone, its landing's 2 points with it
    const int32_t debrief[] = { SV_CMD_DEBRIEF, FLIGHT_HOME, 180000, 5, 0, 2, 0, false };
    ck_assert_int_eq(numDebriefed, (int32_t) lengthof(debrief));
    ck_assert_mem_eq(debriefed, debrief, sizeof(debrief));
    ck_assert_str_eq(debriefedAt, "Vert Galant");

    // no aircraft is left to see, to strike or to shoot
    ck_assert_int_eq(ent->s.model1, 0);
    ck_assert_int_eq(ent->solid, SOLID_NOT);
    ck_assert(!ent->takeDamage);

    // their health tells the client game that they did not die
    G_WriteStats_Aces(cl);
    ck_assert_int_eq(cl->ps.stats[STAT_HEALTH], 80);

    G_FinishFlight(cl);
    ck_assert_str_eq(testClientPrinted, "You are not flying\n");
    ck_assert_int_eq(numDebriefed, (int32_t) lengthof(debrief));

    gameNumAerodromes = 0;
  }
END_TEST

/**
 * @brief The tail of the `ClientWillDisconnect` chain.
 */
static void Test_WillDisconnect(GameClient *cl) {
}

/**
 * @brief A pilot who leaves takes the credit for what they damaged with them, whatever it was, so that whoever has
 * their number next is credited with none of it.
 */
START_TEST(leaver_takes_their_credit)
  {
    gamePrevious.ClientWillDisconnect = Test_WillDisconnect;

    GameClient *cl = Test_Flier(1, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());

    gameAircraft[0].damage[1] = gameAerodromes[2].damage[1] = gameBalloons[3].damage[1] = gameGroundGuns[4].damage[1] = 50.f;
    gameParkedAircraft[5].damage[1] = gameVehicles[6].damage[1] = 50.f;
    gameAerodromes[2].damage[0] = gameVehicles[6].damage[0] = 20.f;

    G_ClientWillDisconnect_Aces(cl);

    ck_assert_float_eq(gameAircraft[0].damage[1], 0.f);
    ck_assert_float_eq(gameAerodromes[2].damage[1], 0.f);
    ck_assert_float_eq(gameBalloons[3].damage[1], 0.f);
    ck_assert_float_eq(gameGroundGuns[4].damage[1], 0.f);
    ck_assert_float_eq(gameParkedAircraft[5].damage[1], 0.f);
    ck_assert_float_eq(gameVehicles[6].damage[1], 0.f);
    ck_assert_float_eq(gameAerodromes[2].damage[0], 20.f);
    ck_assert_float_eq(gameVehicles[6].damage[0], 20.f);
  }
END_TEST

/**
 * @brief The tail of the `ClientWillThink` chain.
 */
static void Test_WillThink(GameClient *cl, const PMoveCmd *cmd) {
}

/**
 * @brief A player who dies is told of their flight, and of who shot them down. With a single life, they are told
 * that it was their last, and do not fly again, though the bots do; without, they do as ever.
 */
START_TEST(single_life_is_flown_once)
  {
    gi.WriteByte = Test_WriteDebrief;
    gi.WriteShort = Test_WriteDebrief;
    gi.WriteLong = Test_WriteDebrief;
    gi.WriteString = Test_WriteDebriefString;
    gi.Unicast = Test_UnicastDebrief;
    gamePrevious.ClientWillThink = Test_WillThink;
    gameLevel.teams = true;
    gameLevel.time = 200000;

    GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], Vec3_Zero(), Vec3_Zero());
    GameClient *enemy = Test_Flier(1, &gameTeamList[TEAM_BLUE], Vec3_Zero(), Vec3_Zero());
    Str_Copy(enemy->persistent.netName, "Voss", sizeof(enemy->persistent.netName));

    cl->persistent.frags = 1;
    cl->persistent.flightTime = 90000;
    cl->entity->dead = enemy->entity->dead = true;
    cl->respawnTime = enemy->respawnTime = gameLevel.time;

    // of their own doing, and with lives to spare: Fly takes them back up
    numDebriefed = 0;
    G_Debrief(cl, FLIGHT_KILLED);
    const int32_t crash[] = { SV_CMD_DEBRIEF, FLIGHT_KILLED, 90000, 0, 0, 1, 0, false };
    ck_assert_int_eq(numDebriefed, (int32_t) lengthof(crash));
    ck_assert_mem_eq(debriefed, crash, sizeof(crash));
    ck_assert_str_eq(debriefedAt, "");

    const PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };
    gameAircraft[0].respawn = true;
    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_uint_eq(cl->respawnTime, gameLevel.time);
    ck_assert(cl->latchedButtons & BUTTON_ATTACK);

    // shot down, in their only life
    gameLevel.singleLife = true;
    gameAircraft[0].damage[1] = 50.f;
    cl->latchedButtons = 0;
    numDebriefed = 0;
    G_Debrief(cl, FLIGHT_KILLED);
    ck_assert_int_eq(debriefed[lengthof(crash) - 1], true);
    ck_assert_str_eq(debriefedAt, "Voss");

    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_uint_eq(cl->respawnTime, UINT32_MAX);
    ck_assert(!(cl->latchedButtons & BUTTON_ATTACK));

    // the bot who fell with them flies again
    static GameAi ai;
    enemy->ai = &ai;
    G_ClientWillThink_Aces(enemy, &cmd);
    ck_assert_uint_eq(enemy->respawnTime, gameLevel.time);
  }
END_TEST

/**
 * @brief The worldspawn of a level that has no chart.
 */
static const Entity *Test_NoChart(const Entity *entity, const char *key) {
  return &testNoKeys;
}

/**
 * @brief A player who flies past the edge of the chart is told to turn back, again and again until they do. A bot is
 * not, nor is anyone on a level that has no chart.
 */
START_TEST(player_off_the_chart_is_told_until_they_return)
  {
    gi.Worldspawn = Test_NoWorldspawn;
    gi.EntityValue = Test_ChartBounds;
    gamePrevious.ClientWillThink = Test_WillThink;
    gameLevel.time = 200000;
    testClientCenterPrints = 0;

    // chart_bounds runs from -8000 to 8000
    GameClient *cl = Test_Flier(0, &gameTeamList[TEAM_RED], MakeVec3(7999.f, -7999.f, 500.f), Vec3_Zero());
    const PMoveCmd cmd = { .msec = QUETOO_TICK_MILLIS };

    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_int_eq(testClientCenterPrints, 0);

    // within three seconds of crossing, and again before each print is gone from the screen
    cl->entity->s.origin.x = 8001.f;
    const uint32_t crossed = gameLevel.time;
    for (; gameLevel.time < crossed + 9000; gameLevel.time += QUETOO_TICK_MILLIS) {
      G_ClientWillThink_Aces(cl, &cmd);
      ck_assert_int_ge(testClientCenterPrints, (int32_t) ((gameLevel.time - crossed) / 3000));
    }
    ck_assert_int_le(testClientCenterPrints, 4);

    // back over the edge, dead beyond it, and a bot there
    const int32_t told = testClientCenterPrints;
    cl->entity->s.origin.x = 7999.f;
    gameLevel.time += 3000;
    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_int_eq(testClientCenterPrints, told);

    cl->entity->s.origin.y = -8001.f;
    cl->entity->dead = true;
    gameLevel.time += 3000;
    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_int_eq(testClientCenterPrints, told);

    static GameAi ai;
    cl->entity->dead = false;
    cl->ai = &ai;
    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_int_eq(testClientCenterPrints, told);

    // the player again, and then with no chart
    cl->ai = NULL;
    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_int_eq(testClientCenterPrints, told + 1);

    gi.EntityValue = Test_NoChart;
    gameLevel.time += 3000;
    G_ClientWillThink_Aces(cl, &cmd);
    ck_assert_int_eq(testClientCenterPrints, told + 1);
  }
END_TEST

/**
 * @see tests_g_aces.h
 */
void Test_AddGameScoreTests(TCase *tcase) {

  tcase_add_test(tcase, kill_credit_goes_to_the_most_damage);
  tcase_add_test(tcase, kill_credit_needs_more_than_forty_damage);
  tcase_add_test(tcase, obituary_is_plain_and_tells_how_the_aircraft_fell);
  tcase_add_test(tcase, gunner_killed_in_flight_dies);
  tcase_add_test(tcase, kill_and_assist_credit);
  tcase_add_test(tcase, no_assist_against_a_teammate);
  tcase_add_test(tcase, kill_credit_team_and_self);
  tcase_add_test(tcase, results_are_posted_once);
  tcase_add_test(tcase, destruction_scores_by_damage);
  tcase_add_test(tcase, props_are_found_and_made_room_for_alike);
  tcase_add_test(tcase, props_tell_of_their_destruction_alike);
  tcase_add_test(tcase, landing_scores_where_it_ends);
  tcase_add_test(tcase, finished_flight_keeps_its_pilot);
  tcase_add_test(tcase, single_life_is_flown_once);
  tcase_add_test(tcase, player_off_the_chart_is_told_until_they_return);
  tcase_add_test(tcase, leaver_takes_their_credit);
}
