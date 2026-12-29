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
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.
 */

#include "tests.h"

#include "net/net_message.h"
#include "game/common/bg_pmove.h"

Quetoo quetoo;

/**
 * @brief Setup fixture.
 */
void setup(void) {
  Mem_Init();
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {
  Mem_Shutdown();
}

/**
 * @brief Helper: populate every PMoveParams field with a distinct non-default
 * value so a round-trip can detect any dropped or mis-ordered field.
 */
static void Fill_TestParams(PMoveParams *p) {
  p->gravity = 750;
  // a byte no `PMovement` owns: what is under test is that the field reaches
  // the other side intact, not what it selects once it arrives
  p->movement = 200;
  p->accelGround = 11.f;       p->accelGroundSlick = 4.5f;
  p->accelAir = 3.f;           p->accelWater = 3.5f;
  p->accelSpectator = 2.75f;   p->accelLadder = 17.f;
  p->frictionGround = 6.5f;    p->frictionGroundSlick = 2.5f;
  p->frictionAir = 0.25f;      p->frictionWater = 2.25f;
  p->frictionSpectator = 2.6f; p->frictionLadder = 5.5f;
  p->speedGround = 310.f;      p->speedAir = 360.f;
  p->speedWater = 150.f;       p->speedLadder = 130.f;
  p->speedSpectator = 510.f;   p->speedStop = 110.f;
  p->speedJump = 280.f;        p->speedDucked = 145.f;
  p->speedDuckStand = 205.f;  p->speedWaterJump = 430.f;
  // every component distinct, so a dropped or transposed one shows, and every
  // one fractional, so a serializer that quantized the box to whole units - as
  // Net_WriteBounds does - would fail here rather than in someone's prediction
  p->bounds = (Box3) { .mins = { { -17.25f, -18.5f, -25.75f } },
                         .maxs = { {  19.25f,  20.5f,  37.75f } } };
  p->boundsDucked = (Box3) { .mins = { { -21.25f, -22.5f, -26.75f } },
                                .maxs = { {  23.25f,  24.5f,   7.75f } } };
  p->boundsDead = (Box3) { .mins = { { -27.25f, -28.5f, -29.75f } },
                              .maxs = { {  30.25f,  31.5f,  -3.25f } } };
}

/**
 * @brief Every server-tunable movement parameter must survive a player-state
 * delta round-trip so that client prediction reads identical values.
 */
START_TEST(check_PlayerState_Params_RoundTrip) {
  byte buffer[MAX_MSG_SIZE];
  MemBuf buf;
  Mem_InitBuffer(&buf, buffer, sizeof(buffer));

  PlayerState from;
  memset(&from, 0, sizeof(from));

  PlayerState to;
  memset(&to, 0, sizeof(to));
  Fill_TestParams(&to.pmState.params);

  Net_WriteDeltaPlayerState(&buf, &from, &to);
  buf.read = 0;

  PlayerState result;
  memset(&result, 0, sizeof(result));
  Net_ReadDeltaPlayerState(&buf, &from, &result);

  ck_assert_int_eq(result.pmState.params.gravity, to.pmState.params.gravity);
  ck_assert_int_eq(result.pmState.params.movement, to.pmState.params.movement);

  ck_assert_msg(memcmp(&result.pmState.params.accelGround, &to.pmState.params.accelGround,
                       sizeof(PMoveParams) - offsetof(PMoveParams, accelGround)) == 0,
                "PMoveParams (non-gravity) did not survive the round-trip");
} END_TEST

/**
 * @brief When the params are unchanged from the delta baseline, no params
 * payload should be written (delta compression must skip the block).
 */
START_TEST(check_PlayerState_Params_DeltaCompressed) {
  byte bufA[MAX_MSG_SIZE], bufB[MAX_MSG_SIZE];
  MemBuf equal, diff;
  Mem_InitBuffer(&equal, bufA, sizeof(bufA));
  Mem_InitBuffer(&diff, bufB, sizeof(bufB));

  PlayerState base;
  memset(&base, 0, sizeof(base));
  Fill_TestParams(&base.pmState.params);

  PlayerState zero;
  memset(&zero, 0, sizeof(zero));

  // identical params: no PS_PM_PARAMS payload
  Net_WriteDeltaPlayerState(&equal, &base, &base);
  // changed params: full PS_PM_PARAMS payload
  Net_WriteDeltaPlayerState(&diff, &zero, &base);

  ck_assert_msg(equal.size < diff.size,
                "unchanged params still wrote a payload (%zu vs %zu)",
                equal.size, diff.size);
} END_TEST

/**
 * @brief The movement is delta-compressed on its own bit: a change to it alone
 * must reach the client, and must not cost the whole parameter block.
 */
START_TEST(check_PlayerState_Movement_DeltaCompressed) {
  byte bufA[MAX_MSG_SIZE], bufB[MAX_MSG_SIZE];
  MemBuf movementOnly, unchanged;
  Mem_InitBuffer(&movementOnly, bufA, sizeof(bufA));
  Mem_InitBuffer(&unchanged, bufB, sizeof(bufB));

  PlayerState from;
  memset(&from, 0, sizeof(from));
  Fill_TestParams(&from.pmState.params);

  PlayerState to = from;
  to.pmState.params.movement = PM_MOVEMENT_QUAKE; // Fill_TestParams left it elsewhere

  Net_WriteDeltaPlayerState(&movementOnly, &from, &to);
  Net_WriteDeltaPlayerState(&unchanged, &from, &from);

  ck_assert_msg(movementOnly.size == unchanged.size + 1,
                "a movement change should cost one byte over no change (%zu vs %zu)",
                movementOnly.size, unchanged.size);

  movementOnly.read = 0;

  PlayerState result = from;
  Net_ReadDeltaPlayerState(&movementOnly, &from, &result);

  ck_assert_int_eq(result.pmState.params.movement, to.pmState.params.movement);
  ck_assert_int_eq(result.pmState.params.gravity, from.pmState.params.gravity);
} END_TEST

/**
 * @brief The angular velocity of a movement that carries its rotation from one move to the next
 * crosses the wire exactly, for client prediction to replay, and costs nothing while it is zero, as
 * it is for every movement that has none.
 */
START_TEST(check_PlayerState_AngularVelocity_DeltaCompressed) {
  byte bufA[MAX_MSG_SIZE], bufB[MAX_MSG_SIZE];
  MemBuf spinning, unchanged;
  Mem_InitBuffer(&spinning, bufA, sizeof(bufA));
  Mem_InitBuffer(&unchanged, bufB, sizeof(bufB));

  PlayerState from;
  memset(&from, 0, sizeof(from));

  PlayerState to = from;
  to.pmState.angularVelocity = MakeVec3(.125f, -2.75f, 3.0625f);

  Net_WriteDeltaPlayerState(&spinning, &from, &to);
  Net_WriteDeltaPlayerState(&unchanged, &from, &from);

  ck_assert_msg(spinning.size == unchanged.size + 3 * sizeof(float),
                "a change in the angular velocity should cost three floats over no change (%zu vs %zu)",
                spinning.size, unchanged.size);

  spinning.read = 0;

  PlayerState result = from;
  Net_ReadDeltaPlayerState(&spinning, &from, &result);

  ck_assert(Vec3_Equal(result.pmState.angularVelocity, to.pmState.angularVelocity));
  ck_assert(Vec3_Equal(result.pmState.velocity, from.pmState.velocity));
} END_TEST

/**
 * @brief Inventory deltas span all four mask blocks, including clearing high slots.
 */
START_TEST(check_PlayerState_Inventory_RoundTrip) {
  byte buffer[MAX_MSG_SIZE];
  MemBuf buf;
  Mem_InitBuffer(&buf, buffer, sizeof(buffer));
  PlayerState from = { 0 }, to = { 0 }, result;
  const int32_t slots[] = { 0, 63, 64, 127, 128, 191, 192, 255 };
  from.inventory[200] = 47;
  to = from;
  for (size_t i = 0; i < lengthof(slots); i++) {
    from.inventory[slots[i]] = 20;
    to.inventory[slots[i]] = i % 2 ? 0 : 300 + i;
  }
  Net_WriteDeltaPlayerState(&buf, &from, &to);
  Net_WriteByte(&buf, 99);
  Net_ReadDeltaPlayerState(&buf, &from, &result);
  ck_assert_mem_eq(result.inventory, to.inventory, sizeof(to.inventory));
  ck_assert_int_eq(Net_ReadByte(&buf), 99);
  ck_assert_uint_eq(buf.read, buf.size);
} END_TEST

START_TEST(check_PlayerState_Inventory_DeltaCompressed) {
  byte bufferA[MAX_MSG_SIZE], bufferB[MAX_MSG_SIZE];
  MemBuf unchanged, changed;
  Mem_InitBuffer(&unchanged, bufferA, sizeof(bufferA));
  Mem_InitBuffer(&changed, bufferB, sizeof(bufferB));
  PlayerState from = { 0 }, to = { 0 };
  from.inventory[255] = to.inventory[255] = 80;
  Net_WriteDeltaPlayerState(&unchanged, &from, &to);
  to.inventory[255] = 0;
  Net_WriteDeltaPlayerState(&changed, &from, &to);
  ck_assert_uint_eq(changed.size, unchanged.size + sizeof(int16_t));
} END_TEST

START_TEST(check_EntityState_Media_RoundTrip) {
  const uint16_t indices[] = { 255, 256, 1023, 0 };
  EntityState from = { .number = 1 };
  for (size_t i = 0; i < lengthof(indices); i++) {
    byte buffer[MAX_MSG_SIZE];
    MemBuf buf;
    Mem_InitBuffer(&buf, buffer, sizeof(buffer));
    EntityState to = from, result;
    to.model1 = to.model2 = to.model3 = to.model4 = to.sound = indices[i];
    Net_WriteDeltaEntity(&buf, &from, &to, true);
    const uint16_t number = Net_ReadShort(&buf);
    const uint32_t bits = Net_ReadEntityBits(&buf);
    Net_ReadDeltaEntity(&buf, &from, &result, number, bits);
    ck_assert_uint_eq(result.model1, indices[i]);
    ck_assert_uint_eq(result.model2, indices[i]);
    ck_assert_uint_eq(result.model3, indices[i]);
    ck_assert_uint_eq(result.model4, indices[i]);
    ck_assert_uint_eq(result.sound, indices[i]);
    ck_assert_uint_eq(buf.read, buf.size);
    from = to;
  }
} END_TEST

/**
 * @brief A game module's entity data crosses the network whole, and only when it changes.
 */
START_TEST(check_EntityState_Data_RoundTrip) {
  const uint32_t values[] = { 0x01020304, 0xffffffff, 0xffffffff, 0 };
  EntityState from = { .number = 1 };
  for (size_t i = 0; i < lengthof(values); i++) {
    byte buffer[MAX_MSG_SIZE];
    MemBuf buf;
    Mem_InitBuffer(&buf, buffer, sizeof(buffer));
    EntityState to = from, result;
    to.data = values[i];
    Net_WriteDeltaEntity(&buf, &from, &to, true);
    const uint16_t number = Net_ReadShort(&buf);
    const uint32_t bits = Net_ReadEntityBits(&buf);
    ck_assert_uint_eq(!!(bits & U_DATA), from.data != to.data);
    Net_ReadDeltaEntity(&buf, &from, &result, number, bits);
    ck_assert_uint_eq(result.data, values[i]);
    ck_assert_uint_eq(buf.read, buf.size);
    from = to;
  }
} END_TEST

/**
 * @brief An entity whose delta sets none of the high flags writes them in a short, and one that sets
 * any of them, as a game module's data, in two, `U_MORE` saying so; either reads back whole.
 */
START_TEST(check_EntityState_Bits) {
  const struct {
    uint32_t bits;
    size_t size;
  } cases[] = {
    { 0, 2 },
    { U_ORIGIN | U_STEP_OFFSET, 2 },
    { U_DATA, 4 },
    { U_ORIGIN | U_SPAWN_ID | U_DATA, 4 },
    { U_REMOVE, 2 },
  };
  for (size_t i = 0; i < lengthof(cases); i++) {
    byte buffer[MAX_MSG_SIZE];
    MemBuf buf;
    Mem_InitBuffer(&buf, buffer, sizeof(buffer));
    Net_WriteEntityBits(&buf, cases[i].bits);
    ck_assert_uint_eq(buf.size, cases[i].size);
    ck_assert_uint_eq(Net_ReadEntityBits(&buf), cases[i].bits);
    ck_assert_uint_eq(buf.read, buf.size);
  }
} END_TEST

/**
 * @brief An angle that is no number, infinite, or huge is written in range at once, not looped
 * into range, and a non-finite one is written as none.
 */
START_TEST(check_Angle_NonFinite) {
  const float angles[] = { NAN, INFINITY, -INFINITY, 1e9f, -1e9f, -1e-9f, 360.f, -360.f };
  for (size_t i = 0; i < lengthof(angles); i++) {
    byte buffer[MAX_MSG_SIZE];
    MemBuf buf;
    Mem_InitBuffer(&buf, buffer, sizeof(buffer));
    Net_WriteAngle(&buf, angles[i]);
    ck_assert_uint_eq(buf.size, 2);
    // the reader returns what a signed short holds, so an angle past 180 reads back negative
    float angle = Net_ReadAngle(&buf);
    if (angle < 0.f) {
      angle += 360.f;
    }
    ck_assert(angle >= 0.f && angle < 360.f);
    if (i < 3 || i >= 6) {
      ck_assert_float_eq(angle, 0.f);
    }
  }
} END_TEST

/**
 * @brief An entity's box goes in whole units, and the world's own, whose edges lie on the world's bounds,
 * is held to what 16 bits hold, and does not wrap to the opposite side.
 */
START_TEST(check_Bounds_WorldBounds) {
  const Box3 boxes[] = {
    { .mins = { { -16.f, -16.f, -24.f } }, .maxs = { { 16.f, 16.f, 32.f } } },
    { .mins = { { MIN_WORLD_COORD, MIN_WORLD_COORD, MIN_WORLD_COORD } },
      .maxs = { { MAX_WORLD_COORD, MAX_WORLD_COORD, MAX_WORLD_COORD } } },
  };
  for (size_t i = 0; i < lengthof(boxes); i++) {
    byte buffer[MAX_MSG_SIZE];
    MemBuf buf;
    Mem_InitBuffer(&buf, buffer, sizeof(buffer));
    Net_WriteBounds(&buf, boxes[i]);
    const Box3 bounds = Net_ReadBounds(&buf);
    for (int32_t j = 0; j < 3; j++) {
      ck_assert_float_eq(bounds.mins.xyz[j], Maxf(boxes[i].mins.xyz[j], INT16_MIN));
      ck_assert_float_eq(bounds.maxs.xyz[j], Minf(boxes[i].maxs.xyz[j], INT16_MAX));
    }
  }
} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_net_message");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_PlayerState_Params_RoundTrip);
  tcase_add_test(tcase, check_PlayerState_Params_DeltaCompressed);
  tcase_add_test(tcase, check_PlayerState_Movement_DeltaCompressed);
  tcase_add_test(tcase, check_PlayerState_AngularVelocity_DeltaCompressed);
  tcase_add_test(tcase, check_PlayerState_Inventory_RoundTrip);
  tcase_add_test(tcase, check_PlayerState_Inventory_DeltaCompressed);
  tcase_add_test(tcase, check_EntityState_Media_RoundTrip);
  tcase_add_test(tcase, check_EntityState_Data_RoundTrip);
  tcase_add_test(tcase, check_EntityState_Bits);
  tcase_add_test(tcase, check_Angle_NonFinite);
  tcase_add_test(tcase, check_Bounds_WorldBounds);

  Suite *suite = suite_create("check_net_message");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
