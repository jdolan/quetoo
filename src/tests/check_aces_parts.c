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

#include <Objectively/Data.h>
#include <Objectively/JSONContext.h>

#include "cg_aces_flare.h"
#include "cg_aces_windsock.h"
#include "cg_parts.h"

/**
 * @file
 * @brief Parts tests of the aces aircraft: the control surfaces, wheels and structures that an
 * aircraft.json gives, read and posed as the client game draws them, and the fragments that they fall
 * as; the windsock's physics; and the signal flare's sputter and smoke.
 */

/**
 * @return Where a point of the windsock's segment, in its model's coordinates, is as the sock is posed,
 * in the coordinates of its frame, which points along x.
 */
static Vec3 Test_WindsockPoint(const CGameWindsock *sock, int32_t segment, const Vec3 point) {

  Vec3 axes[3], translation;
  Cg_WindsockFrame(sock, segment, axes, &translation);

  return Vec3_Add(translation, Vec3_Add(Vec3_Add(Vec3_Scale(axes[0], point.x), Vec3_Scale(axes[1], point.y)),
                                        Vec3_Scale(axes[2], point.z)));
}

/**
 * @return The windsock's tail, the middle of its last segment's end, as the sock is posed.
 */
static Vec3 Test_WindsockTail(const CGameWindsock *sock) {
  return Test_WindsockPoint(sock, CG_WINDSOCK_SEGMENTS - 1, MakeVec3(CG_WINDSOCK_TAIL, 0.f, CG_WINDSOCK_HEIGHT));
}

/**
 * @brief Moves the windsock through a steady wind, in steps of a frame, for the seconds.
 */
static void Test_WindsockBlow(CGameWindsock *sock, const Vec3 wind, float seconds) {
  for (float t = 0.f; t < seconds; t += 1.f / 60.f) {
    Cg_WindsockUpdate(sock, wind, 1.f / 60.f);
  }
}

/**
 * @return A wind of the speed, in metres per second, that blows toward the yaw, in degrees.
 */
static Vec3 Test_Wind(float speed, float yaw) {
  return MakeVec3(speed * cosf(Radians(yaw)), speed * sinf(Radians(yaw)), 0.f);
}

/**
 * @brief The windsock's joints, in a steady wind: in calm air each hangs limp, and together they hang the
 * tail down; as the wind rises they fill one after another, the mouth's first, never falling back as it
 * rises, and each is straight at its own speed, the last at 15 knots.
 */
START_TEST(check_Aces_WindsockFills) {

  float limp = 0.f;
  for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
    ck_assert(Cg_WindsockDroop(j, 0.f) > 0.f);
    limp += Cg_WindsockDroop(j, 0.f);
  }
  ck_assert(limp > 90.f);

  for (float speed = 0.f; speed < 14.f; speed += .05f) {
    for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
      const float droop = Cg_WindsockDroop(j, speed);
      ck_assert(droop <= Cg_WindsockDroop(j, speed - .05f) + 1e-4f);
      ck_assert(droop >= 0.f && droop <= Cg_WindsockDroop(j, 0.f));

      // the joints fill in order: none is fuller than the one before it
      if (j > 0) {
        const float filled = 1.f - droop / Cg_WindsockDroop(j, 0.f);
        const float before = 1.f - Cg_WindsockDroop(j - 1, speed) / Cg_WindsockDroop(j - 1, 0.f);
        ck_assert(filled <= before + 1e-4f);
      }
    }
  }

  // each straight at 5, 7.5, 10, 12.5 and 15 knots
  for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
    const float knots = 5.f + 2.5f * j;
    ck_assert_float_eq_tol(Cg_WindsockDroop(j, knots * .5144f + .01f), 0.f, 1e-4f);
    ck_assert(Cg_WindsockDroop(j, knots * .5144f - .5f) > 0.f);
  }
  ck_assert_float_eq_tol(Cg_WindsockDroop(CG_WINDSOCK_JOINTS - 1, CG_WINDSOCK_FULL), 0.f, 1e-4f);

  // in a light air the mouth's joint has risen, and the tail's three still hang
  ck_assert(Cg_WindsockDroop(0, 2.f) < .5f * Cg_WindsockDroop(0, 0.f));
  for (int32_t j = 2; j < CG_WINDSOCK_JOINTS; j++) {
    ck_assert_float_eq(Cg_WindsockDroop(j, 2.f), Cg_WindsockDroop(j, 0.f));
  }

} END_TEST

/**
 * @brief A windsock in calm air hangs limp from its frame, its tail below it, and nothing moves it; its
 * segments stay joined at their hinges however it hangs; in a full wind it stands straight out.
 */
START_TEST(check_Aces_WindsockHangs) {

  CGameWindsock sock;
  Cg_WindsockInit(&sock, Vec3_Zero(), 30.f, 1.f);

  ck_assert_float_eq(sock.yaw, 30.f);

  const Vec3 tail = Test_WindsockTail(&sock);
  ck_assert(tail.z < CG_WINDSOCK_HEIGHT - 2.f);
  ck_assert(tail.x < 2.5f);

  // the mouth is held by the frame, and does not move
  Vec3 axes[3], translation;
  Cg_WindsockFrame(&sock, 0, axes, &translation);
  ck_assert(Vec3_Equal(translation, Vec3_Zero()));
  ck_assert(Vec3_Equal(axes[0], MakeVec3(1.f, 0.f, 0.f)));

  // nothing moves it in a calm
  Test_WindsockBlow(&sock, Vec3_Zero(), 10.f);
  ck_assert_float_eq(sock.yaw, 30.f);
  ck_assert(Vec3_Distance(Test_WindsockTail(&sock), tail) < 1e-4f);

  // each segment's hinge is where the segment before it leaves it, as it hangs and as it fills
  const float hinges[CG_WINDSOCK_JOINTS][2] = CG_WINDSOCK_HINGES;
  for (float speed = 0.f; speed <= 12.f; speed += 3.f) {
    Cg_WindsockInit(&sock, Test_Wind(speed, 0.f), 0.f, 2.f);
    Test_WindsockBlow(&sock, Test_Wind(speed, 0.f), 1.3f);
    for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
      const Vec3 hinge = MakeVec3(hinges[j][0], 0.f, hinges[j][1]);
      ck_assert(Vec3_Distance(Test_WindsockPoint(&sock, j, hinge), Test_WindsockPoint(&sock, j + 1, hinge)) < 1e-4f);
    }
  }

  // in a full wind it stands straight out, its tail as high as its mouth, the flutter aside
  Cg_WindsockInit(&sock, Test_Wind(9.f, 0.f), 0.f, 0.f);
  Test_WindsockBlow(&sock, Test_Wind(9.f, 0.f), 5.f);
  ck_assert_float_eq_tol(Test_WindsockTail(&sock).z, CG_WINDSOCK_HEIGHT, .02f);
  ck_assert(Test_WindsockTail(&sock).x > CG_WINDSOCK_TAIL - .05f);

} END_TEST

/**
 * @brief A windsock turns downwind, whichever way the wind comes from, even from straight behind it,
 * and swings a little past and settles, as fabric does, not as a needle; and the joints follow the air
 * in the sock, filling within a second or two, not at once, and fall back as it goes.
 */
START_TEST(check_Aces_WindsockTurns) {

  CGameWindsock sock;
  Cg_WindsockInit(&sock, Test_Wind(6.f, 0.f), 0.f, 0.f);

  // a wind from abeam: it turns, not at once, and swings past before it settles
  float most = 0.f;
  for (int32_t i = 0; i < 60 * 20; i++) {
    Cg_WindsockUpdate(&sock, Test_Wind(6.f, 90.f), 1.f / 60.f);
    most = Maxf(most, sock.yaw);
    if (i == 11) {
      ck_assert(sock.yaw > 1.f && sock.yaw < 30.f);
    }
  }
  ck_assert(most > 91.f && most < 110.f);
  ck_assert_float_eq_tol(sock.yaw, 90.f, 1.f);

  // from straight behind it: it does not balance there, but comes round, across the wrap
  Test_WindsockBlow(&sock, Test_Wind(6.f, -90.f), 20.f);
  ck_assert_float_eq_tol(sock.yaw, -90.f, 1.f);
  Test_WindsockBlow(&sock, Test_Wind(6.f, 170.f), 20.f);
  ck_assert(fabsf(sock.yaw - 170.f) < 1.f || fabsf(sock.yaw + 190.f) < 1.f);

  // a breeze turns it more slowly than a gale
  CGameWindsock breeze, gale;
  Cg_WindsockInit(&breeze, Test_Wind(2.f, 0.f), 0.f, 0.f);
  Cg_WindsockInit(&gale, Test_Wind(9.f, 0.f), 0.f, 0.f);
  Test_WindsockBlow(&breeze, Test_Wind(2.f, 60.f), .5f);
  Test_WindsockBlow(&gale, Test_Wind(9.f, 60.f), .5f);
  ck_assert(breeze.yaw < gale.yaw);

  // a calm sock that a full wind strikes: it rises over a second or two, and falls back as the wind dies
  Cg_WindsockInit(&sock, Vec3_Zero(), 0.f, 0.f);
  Test_WindsockBlow(&sock, Test_Wind(8.f, 0.f), .1f);
  ck_assert(sock.droop[0] > .6f * Cg_WindsockDroop(0, 0.f));
  ck_assert(Test_WindsockTail(&sock).z < CG_WINDSOCK_HEIGHT - 1.f);
  Test_WindsockBlow(&sock, Test_Wind(8.f, 0.f), 8.f);
  for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
    ck_assert(sock.droop[j] < 1.f);
  }
  Test_WindsockBlow(&sock, Vec3_Zero(), .25f);
  ck_assert(sock.droop[CG_WINDSOCK_JOINTS - 1] < .5f * Cg_WindsockDroop(CG_WINDSOCK_JOINTS - 1, 0.f));
  Test_WindsockBlow(&sock, Vec3_Zero(), 10.f);
  for (int32_t j = 0; j < CG_WINDSOCK_JOINTS; j++) {
    ck_assert_float_eq_tol(sock.droop[j], Cg_WindsockDroop(j, 0.f), .5f);
  }

  // in a moderate wind the mouth's joints are filled and the tail's still droops
  Cg_WindsockInit(&sock, Test_Wind(5.f, 0.f), 0.f, 0.f);
  Test_WindsockBlow(&sock, Test_Wind(5.f, 0.f), 5.f);
  ck_assert(sock.droop[0] < 1.f && sock.droop[1] < 1.f);
  ck_assert(sock.droop[CG_WINDSOCK_JOINTS - 1] > .5f * Cg_WindsockDroop(CG_WINDSOCK_JOINTS - 1, 0.f));

  // gusts: it fills and empties with them
  float low = 90.f, high = 0.f;
  for (float t = 0.f; t < 30.f; t += 1.f / 60.f) {
    const float speed = 5.f + 2.f * sinf(2.f * (float) M_PI * t / 7.f);
    Cg_WindsockUpdate(&sock, Test_Wind(speed, 0.f), 1.f / 60.f);
    if (t > 10.f) {
      low = Minf(low, sock.droop[3]);
      high = Maxf(high, sock.droop[3]);
    }
  }
  ck_assert(high - low > 3.f);

  // a long hitch is flown through for no more than half a second
  CGameWindsock hitch, half;
  Cg_WindsockInit(&hitch, Vec3_Zero(), 0.f, 0.f);
  Cg_WindsockInit(&half, Vec3_Zero(), 0.f, 0.f);
  Cg_WindsockUpdate(&hitch, Test_Wind(8.f, 90.f), 30.f);
  Cg_WindsockUpdate(&half, Test_Wind(8.f, 90.f), .5f);
  ck_assert(memcmp(&hitch, &half, sizeof(hitch)) == 0);
  ck_assert(hitch.droop[CG_WINDSOCK_JOINTS - 1] > 1.f);

} END_TEST

/**
 * @brief Reads parts from JSON text, as the client game reads them from a model's aircraft.json.
 */
static bool Test_ReadParts(const char *text, CGameParts *parts, char *error, size_t size) {

  JSONContext *context = $(alloc(JSONContext), init);
  Data *data = $$(Data, dataWithConstMemory, (ident) text, strlen(text));

  PMoveReader reader = { .path = "test" };
  bool read = false;

  ident root = $(context, objectFromData, data, 0);
  if (root && $((Object *) root, isKindOfClass, _Dictionary())) {
    read = Cg_ReadParts(&reader, root, parts);
  } else if (root) {
    Pm_ReadError(&reader, "must hold an object");
  } else {
    const Error *e = $(context->errors, firstObject);
    Pm_ReadError(&reader, "%s", e->message->chars);
  }

  snprintf(error, size, "%s", reader.error);

  release(root);
  release(data);
  release(context);

  return read;
}

/**
 * @brief The SPAD's parts, and a part nested in another, as an aircraft.json has them.
 */
static const char *Test_PartsConfig =
  "{ \"parts\": [\n"
  "  { \"name\": \"rudder\", \"model\": \"rudder.obj\", \"driver\": \"rudder\", \"pivot\": [-2.4206, 0, 0.6311],\n"
  "    \"axis\": [0, 0, 1], \"travel\": [[-1, -15], [1, 15]] },\n"
  "  { \"name\": \"elevator\", \"model\": \"elevator.obj\", \"driver\": \"elevator\", \"pivot\": [-2.3156, 0, 0.5031],\n"
  "    \"axis\": [0, 1, 0], \"travel\": [[-1, -15], [1, 15]] },\n"
  "  { \"name\": \"aileron-left\", \"model\": \"aileron-left.obj\", \"driver\": \"aileron\", \"pivot\": [1.3044, 2.965, 0.9091],\n"
  "    \"axis\": [0, 1, 0], \"travel\": [[-0.75, 15], [0, 0], [0.75, -15]] },\n"
  "  { \"name\": \"aileron-right\", \"model\": \"aileron-right.obj\", \"driver\": \"aileron\", \"pivot\": [1.3044, -2.965, 0.9091],\n"
  "    \"axis\": [0, 1, 0], \"travel\": [[-0.75, -15], [0, 0], [0.75, 15]] },\n"
  "  // a part that only turns the part nested in it\n"
  "  { \"name\": \"warp\", \"driver\": \"aileron\", \"pivot\": [0, 0, 0], \"axis\": [1, 0, 0], \"travel\": [[-1, -1], [1, 1]],\n"
  "    \"parts\": [\n"
  "      { \"name\": \"warp-tip\", \"model\": \"warp-tip.obj\", \"driver\": \"aileron\", \"pivot\": [0, 3, 0], \"axis\": [0, 0, 2],\n"
  "        \"travel\": [[-1, -2], [1, 2]] }\n"
  "    ] },\n"
  "  // the wheels, which no control turns, and a pair that is canted, as acwheels.py writes them\n"
  "  { \"name\": \"wheels\", \"model\": \"wheels.obj\", \"driver\": \"wheels\", \"pivot\": [1.97, 0, -1.125],\n"
  "    \"axis\": [0, 1, 0], \"radius\": 0.3544 },\n"
  "  { \"name\": \"wheels-2\", \"model\": \"wheels-2.obj\", \"driver\": \"wheels\", \"pivot\": [2.5, 1, -1],\n"
  "    \"axis\": [0, 0.99863, -0.0523], \"radius\": 0.32 }\n"
  "] }\n";

/**
 * @brief One part, `{ "parts": [ { ... } ] }`, for the cases that are refused.
 */
#define Test_Part(fields) "{ \"parts\": [ { " fields " } ] }"
#define Test_Rudder "\"name\": \"a\", \"driver\": \"rudder\", \"pivot\": [0, 0, 0], \"axis\": [0, 0, 1]"
#define Test_Wheels "\"name\": \"a\", \"driver\": \"wheels\", \"pivot\": [0, 0, 0]"

/**
 * @return Where the part's model's point is in the world, for an entity at the origin and angles.
 */
static Vec3 Test_PartPoint(const Vec3 point, const Vec3 origin, const Vec3 angles) {

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  return Vec3_Add(origin, Vec3_Add(Vec3_Add(Vec3_Scale(forward, point.x), Vec3_Scale(right, -point.y)), Vec3_Scale(up, point.z)));
}

/**
 * @brief Parts give each one's model, driver, hinge and travel, and a part nests in another.
 * Anything else is refused, and says where.
 */
START_TEST(check_Aces_PartsConfig) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];

  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));
  ck_assert_int_eq(parts.numParts, 8);

  const CGamePart *elevator = &parts.parts[1];
  ck_assert_str_eq(elevator->name, "elevator");
  ck_assert_str_eq(elevator->model, "elevator.obj");
  ck_assert_int_eq(elevator->driver, CG_DEFLECTION_ELEVATOR);
  ck_assert_float_eq_tol(elevator->pivot.x, -2.3156f, 1e-5f);
  ck_assert_float_eq_tol(elevator->pivot.z, .5031f, 1e-5f);
  ck_assert_float_eq_tol(elevator->axis.y, 1.f, 1e-5f);
  ck_assert_int_eq(elevator->parent, -1);

  ck_assert_int_eq(parts.parts[3].driver, CG_DEFLECTION_AILERON);
  ck_assert_int_eq(parts.parts[3].numTable, 3);

  ck_assert_str_eq(parts.parts[4].model, "");
  ck_assert_int_eq(parts.parts[5].parent, 4);
  ck_assert_float_eq_tol(parts.parts[5].axis.z, 1.f, 1e-5f);                // normalized

  // the wheels have a radius and no table, and an axle that points to the left wing
  ck_assert(!elevator->wheels);
  ck_assert(parts.parts[6].wheels);
  ck_assert_str_eq(parts.parts[6].model, "wheels.obj");
  ck_assert_int_eq(parts.parts[6].numTable, 0);
  ck_assert_float_eq_tol(parts.parts[6].radius, .3544f, 1e-5f);
  ck_assert_float_eq_tol(parts.parts[6].pivot.x, 1.97f, 1e-5f);
  ck_assert_float_eq_tol(parts.parts[7].axis.y, .99863f, 1e-4f);
  ck_assert_float_eq_tol(Vec3_Length(parts.parts[7].axis), 1.f, 1e-5f);

  // an empty file has no parts
  ck_assert(Test_ReadParts("{}", &parts, error, sizeof(error)));
  ck_assert_int_eq(parts.numParts, 0);

  const char *invalid[] = {
    Test_Part("\"name\": \"a\", \"driver\": \"flaps\", \"pivot\": [0, 0, 0], \"axis\": [0, 0, 1], \"travel\": [[-1, -1], [1, 1]]"),
    Test_Part("\"name\": \"a\", \"driver\": \"rudder\", \"pivot\": [0, 0], \"axis\": [0, 0, 1], \"travel\": [[-1, -1], [1, 1]]"),
    Test_Part("\"name\": \"a\", \"driver\": \"rudder\", \"pivot\": [0, 0, 0], \"axis\": [0, 0, 0], \"travel\": [[-1, -1], [1, 1]]"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1]]"),
    Test_Part(Test_Rudder ", \"travel\": [[1, -1], [-1, 1]]"),
    Test_Part(Test_Rudder ", \"travel\": []"),
    Test_Part(Test_Rudder),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], \"parts\": {}"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], \"color\": \"red\""),
    "{ \"parts\": [ { \"name\": \"a\" ",
    ("{ \"parts\": [ { " Test_Rudder ", \"travel\": [[-1, -1], [1, 1]] }, "       // a name twice
     "{ " Test_Rudder ", \"travel\": [[-1, -1], [1, 1]] } ] }"),
    "\"part\"",
    "{ \"parts\": \"a\" }",

    // the wheels: no travel, a radius of metres, and an axle toward the left wing
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0]"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": 0"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": -0.3"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": 30"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": \"big\""),
    Test_Part(Test_Wheels ", \"axis\": [0, -1, 0], \"radius\": 0.3"),
    Test_Part(Test_Wheels ", \"axis\": [1, 0, 0], \"radius\": 0.3"),
    Test_Part(Test_Wheels ", \"axis\": [0, 1, 0], \"radius\": 0.3, \"travel\": [[-1, -1], [1, 1]]"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], \"radius\": 0.3"),
  };

  for (size_t i = 0; i < lengthof(invalid); i++) {
    ck_assert_msg(!Test_ReadParts(invalid[i], &parts, error, sizeof(error)), "%s", invalid[i]);
    ck_assert_msg(strstr(error, "parts") || strstr(error, "line ") || strstr(error, "object"), "%s", error);
  }
} END_TEST

/**
 * @brief The structures, as `acbreak.py` writes them, and the surfaces and wheels that hang on them.
 */
static const char *Test_BreakConfig =
  "{ \"parts\": [\n"
  "  { \"name\": \"wing-left\", \"model\": \"wing-left.obj\", \"break\": \"left\", \"pivot\": [1, 3, 0.5], \"rest\": 0.6, \"radius\": 3.5,\n"
  "    \"parts\": [\n"
  "      { \"name\": \"aileron-left\", \"model\": \"aileron-left.obj\", \"driver\": \"aileron\", \"pivot\": [1.3, 2.9, 0.9],\n"
  "        \"axis\": [0, 1, 0], \"travel\": [[-1, 15], [1, -15]] },\n"
  "      { \"name\": \"wheels-left\", \"model\": \"wheels-left.obj\", \"driver\": \"wheels\", \"pivot\": [1.9, 0, -1.1],\n"
  "        \"axis\": [0, 1, 0], \"radius\": 0.35 }\n"
  "    ] },\n"
  "  { \"name\": \"wing-right\", \"model\": \"wing-right.obj\", \"break\": \"right\", \"pivot\": [1, -3, 0.5], \"rest\": 0.6, \"radius\": 3.5 },\n"
  "  { \"name\": \"tail\", \"model\": \"tail.obj\", \"break\": \"tail\", \"pivot\": [-2.2, 0, 0.4], \"rest\": 0.4, \"radius\": 1.5,\n"
  "    \"parts\": [\n"
  "      { \"name\": \"elevator\", \"model\": \"elevator.obj\", \"driver\": \"elevator\", \"pivot\": [-2.3, 0, 0.5],\n"
  "        \"axis\": [0, 1, 0], \"travel\": [[-1, -15], [1, 15]] }\n"
  "    ] }\n"
  "] }\n";

#define Test_Structure "\"name\": \"a\", \"model\": \"a.obj\", \"pivot\": [0, 0, 0]"

/**
 * @brief A structure is a part with a break, a pivot at its centre of mass, a rest and a radius, and
 * the surfaces and wheels that hang on it nest in it. Anything else is refused.
 */
START_TEST(check_Aces_BreakConfig) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];

  ck_assert_msg(Test_ReadParts(Test_BreakConfig, &parts, error, sizeof(error)), "%s", error);
  ck_assert_int_eq(parts.numParts, 6);

  ck_assert_int_eq(parts.parts[0].structure, CG_BREAK_LEFT);
  ck_assert_int_eq(parts.parts[3].structure, CG_BREAK_RIGHT);
  ck_assert_int_eq(parts.parts[4].structure, CG_BREAK_TAIL);
  ck_assert_str_eq(parts.parts[0].model, "wing-left.obj");
  ck_assert_float_eq_tol(parts.parts[0].pivot.y, 3.f, 1e-5f);
  ck_assert_float_eq_tol(parts.parts[0].rest, .6f, 1e-5f);
  ck_assert_float_eq_tol(parts.parts[0].radius, 3.5f, 1e-5f);
  ck_assert(!parts.parts[0].wheels);

  ck_assert_int_eq(parts.parts[1].parent, 0);
  ck_assert_int_eq(parts.parts[2].parent, 0);
  ck_assert_int_eq(parts.parts[5].parent, 4);
  ck_assert_int_eq(parts.parts[1].structure, CG_BREAK_NONE);

  const char *invalid[] = {
    Test_Part(Test_Structure ", \"break\": \"up\", \"rest\": 1, \"radius\": 1"),
    Test_Part("\"name\": \"a\", \"break\": \"left\", \"pivot\": [0, 0, 0], \"rest\": 1, \"radius\": 1"),
    Test_Part("\"name\": \"a\", \"model\": \"a.obj\", \"break\": \"left\", \"rest\": 1, \"radius\": 1"),
    Test_Part(Test_Structure ", \"break\": \"left\", \"radius\": 1"),
    Test_Part(Test_Structure ", \"break\": \"left\", \"rest\": 1"),
    Test_Part(Test_Structure ", \"break\": \"left\", \"rest\": -1, \"radius\": 1"),
    Test_Part(Test_Structure ", \"break\": \"left\", \"rest\": 1, \"radius\": 1, \"driver\": \"rudder\""),
    Test_Part(Test_Structure ", \"break\": \"left\", \"rest\": 1, \"radius\": 1, \"axis\": [0, 0, 1]"),
    ("{ \"parts\": [ { " Test_Structure ", \"break\": \"left\", \"rest\": 1, \"radius\": 1 }, "       // a structure twice
     "{ \"name\": \"b\", \"model\": \"b.obj\", \"pivot\": [0, 0, 0], \"break\": \"left\", \"rest\": 1, \"radius\": 1 } ] }"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], \"rest\": 1"),
    Test_Part(Test_Rudder ", \"travel\": [[-1, -1], [1, 1]], "                                       // a structure nested
              "\"parts\": [ { " Test_Structure ", \"break\": \"left\", \"rest\": 1, \"radius\": 1 } ]"),
  };

  for (size_t i = 0; i < lengthof(invalid); i++) {
    ck_assert_msg(!Test_ReadParts(invalid[i], &parts, error, sizeof(error)), "%s", invalid[i]);
    ck_assert_msg(strstr(error, "parts") || strstr(error, "line ") || strstr(error, "object"), "%s", error);
  }
} END_TEST

/**
 * @brief A structure turns nothing, so what hangs on it is posed as if it were not there; and a piece that
 * separates carries its parts rigidly: placed at the aircraft's own frame, its pivot where it was, they
 * are exactly where the aircraft drew them, and turned about the pivot they keep their places in it.
 */
START_TEST(check_Aces_PieceRigid) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_BreakConfig, &parts, error, sizeof(error)));

  const float deflections[CG_NUM_DEFLECTIONS] = { .3f, -.6f, .2f };
  const Vec3 origin = MakeVec3(10.f, -20.f, 300.f), angles = MakeVec3(-12.f, 70.f, 35.f);

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);
  const Vec3 left = Vec3_Negate(right);

  const CGamePart *wing = &parts.parts[0];
  const Vec3 pivot = Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(origin, wing->pivot.x, forward), wing->pivot.y, left), wing->pivot.z, up);

  // a turn about an axis through the pivot, of the whole piece
  const Vec3 axis = Vec3_Normalize(MakeVec3(1.f, 2.f, -1.f));
  const float radians = Radians(77.f);
  const Vec3 turned[3] = {
    Vec3_RotateAxis(forward, axis, radians), Vec3_RotateAxis(left, axis, radians), Vec3_RotateAxis(up, axis, radians),
  };

  for (int32_t i = 1; i < parts.numParts; i++) {
    if (parts.parts[i].parent != 0) {
      continue;
    }

    // the part, drawn on the aircraft
    Vec3 o, a;
    Cg_PartPose(&parts, i, deflections, NULL, origin, angles, &o, &a);

    // and as the piece carries it
    Vec3 axes[3], translation;
    Cg_PartFrame(&parts, i, deflections, NULL, axes, &translation);
    translation = Vec3_Subtract(translation, wing->pivot);

    Vec3 po, pa;
    Cg_PartPlace(axes, translation, forward, left, up, pivot, &po, &pa);
    ck_assert_float_eq_tol(Vec3_Distance(o, po), 0.f, 1e-4f);

    Vec3 f1, r1, u1, f2, r2, u2;
    Vec3_Vectors(a, &f1, &r1, &u1);
    Vec3_Vectors(pa, &f2, &r2, &u2);
    ck_assert_float_eq_tol(Vec3_Dot(f1, f2), 1.f, 1e-4f);
    ck_assert_float_eq_tol(Vec3_Dot(u1, u2), 1.f, 1e-4f);

    // turned about the pivot, it is where the rigid turn of its offset from the pivot puts it, and
    // turned as the piece is
    Vec3 to, ta;
    Cg_PartPlace(axes, translation, turned[0], turned[1], turned[2], pivot, &to, &ta);

    const Vec3 offset = Vec3_Subtract(o, pivot);
    ck_assert_float_eq_tol(Vec3_Distance(to, Vec3_Add(pivot, Vec3_RotateAxis(offset, axis, radians))), 0.f, 1e-3f);

    Vec3 f3, r3, u3;
    Vec3_Vectors(ta, &f3, &r3, &u3);
    ck_assert_float_eq_tol(Vec3_Dot(f3, Vec3_RotateAxis(f1, axis, radians)), 1.f, 1e-4f);
    ck_assert_float_eq_tol(Vec3_Dot(u3, Vec3_RotateAxis(u1, axis, radians)), 1.f, 1e-4f);
  }
} END_TEST

/**
 * @brief A part's degrees are its table's, linear between its entries and held beyond them.
 */
START_TEST(check_Aces_PartDegrees) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const CGamePart *elevator = &parts.parts[1], *left = &parts.parts[2], *right = &parts.parts[3];

  ck_assert_float_eq_tol(Cg_PartDegrees(elevator, 0.f), 0.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(elevator, .5f), 7.5f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(elevator, -1.f), -15.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(elevator, 3.f), 15.f, 1e-5f);

  // an aileron's travel is full at three quarters of the stick, and opposite on the other wing
  ck_assert_float_eq_tol(Cg_PartDegrees(right, .375f), 7.5f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(right, 1.f), 15.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(left, 1.f), -15.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_PartDegrees(left, -.375f), 7.5f, 1e-5f);
} END_TEST

/**
 * @brief Each surface turns about its hinge, the right way: at a stick aft the elevator's trailing
 * edge rises and its hinge stays where it is; at a stick right the right aileron's trailing edge
 * rises and the left's falls; at a right rudder the rudder's trailing edge goes right. An aircraft
 * flown at any attitude carries its surfaces with it.
 */
START_TEST(check_Aces_PartPose) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const Vec3 attitudes[] = {
    Vec3_Zero(), MakeVec3(-20.f, 130.f, 35.f), MakeVec3(80.f, -40.f, 170.f), MakeVec3(0.f, 0.f, 180.f)
  };
  const Vec3 origin = MakeVec3(100.f, -50.f, 300.f);

  // a trailing edge point of each: 0.3 m aft of its hinge
  const Vec3 aft[] = {
    [0] = MakeVec3(-2.4206f - .3f, 0.f, .6311f),                    // the rudder
    [1] = MakeVec3(-2.3156f - .3f, 0.f, .5031f),                    // the elevator
    [2] = MakeVec3(1.3044f - .3f, 2.965f, .9091f),                  // the left aileron
    [3] = MakeVec3(1.3044f - .3f, -2.965f, .9091f),                 // the right aileron
  };

  for (size_t a = 0; a < lengthof(attitudes); a++) {
    Vec3 forward, right, up;
    Vec3_Vectors(attitudes[a], &forward, &right, &up);

    for (int32_t i = 0; i < 4; i++) {
      const CGamePart *part = &parts.parts[i];

      float rest[CG_NUM_DEFLECTIONS] = { 0.f }, full[CG_NUM_DEFLECTIONS] = { 0.f };
      full[part->driver] = 1.f;

      Vec3 o, r;
      Cg_PartPose(&parts, i, rest, NULL, origin, attitudes[a], &o, &r);
      const Vec3 neutral = Test_PartPoint(aft[i], o, r);
      ck_assert_float_lt(Vec3_Distance(neutral, Test_PartPoint(aft[i], origin, attitudes[a])), 1e-3f);

      Cg_PartPose(&parts, i, full, NULL, origin, attitudes[a], &o, &r);
      const Vec3 deflected = Test_PartPoint(aft[i], o, r);

      // the hinge stays put, and the point swings 0.3 m about it, through its travel
      const Vec3 hinge = Test_PartPoint(MakeVec3(part->pivot.x, part->pivot.y, part->pivot.z), o, r);
      ck_assert_float_lt(Vec3_Distance(hinge, Test_PartPoint(part->pivot, origin, attitudes[a])), 1e-3f);

      const float radians = Radians(fabsf(Cg_PartDegrees(part, 1.f)));
      ck_assert_float_eq_tol(Vec3_Distance(deflected, neutral), 2.f * .3f * sinf(radians / 2.f), 1e-3f);

      const Vec3 moved = Vec3_Subtract(deflected, neutral);
      switch (i) {
        case 0:
          ck_assert_float_gt(Vec3_Dot(moved, right), .05f);         // to the right
          break;
        case 1:
        case 3:
          ck_assert_float_gt(Vec3_Dot(moved, up), .05f);            // up
          break;
        case 2:
          ck_assert_float_lt(Vec3_Dot(moved, up), -.05f);           // down
          break;
      }

      // and the other way, the other way
      float opposite[CG_NUM_DEFLECTIONS] = { 0.f };
      opposite[part->driver] = -1.f;
      Cg_PartPose(&parts, i, opposite, NULL, origin, attitudes[a], &o, &r);
      const Vec3 back = Vec3_Subtract(Test_PartPoint(aft[i], o, r), neutral);
      ck_assert_float_lt(Vec3_Dot(back, moved), 0.f);
    }
  }
} END_TEST

/**
 * @brief A part nested in another is turned about its own hinge, and then the parent's: its point
 * lands where the two turns, in that order, put it.
 */
START_TEST(check_Aces_PartPoseNested) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const float deflections[CG_NUM_DEFLECTIONS] = { 0.f, 1.f, 0.f };
  const Vec3 point = MakeVec3(1.f, 4.f, 0.f);

  Vec3 o, r;
  Cg_PartPose(&parts, 5, deflections, NULL, Vec3_Zero(), Vec3_Zero(), &o, &r);
  const Vec3 got = Test_PartPoint(point, o, r);

  // the tip's own turn, 2 degrees about the vertical through (0, 3, 0), and then the parent's,
  // 1 degree about the x axis through the origin
  const float a = Radians(2.f), b = Radians(1.f);
  Vec3 p = MakeVec3(point.x, point.y - 3.f, point.z);
  p = MakeVec3(p.x * cosf(a) - p.y * sinf(a), p.x * sinf(a) + p.y * cosf(a), p.z);
  p.y += 3.f;
  p = MakeVec3(p.x, p.y * cosf(b) - p.z * sinf(b), p.y * sinf(b) + p.z * cosf(b));

  ck_assert_float_lt(Vec3_Distance(got, p), 1e-4f);

  // the part that only turns another has no model, but poses the same
  Cg_PartPose(&parts, 4, deflections, NULL, Vec3_Zero(), Vec3_Zero(), &o, &r);
  const Vec3 turned = Test_PartPoint(point, o, r);
  ck_assert_float_lt(Vec3_Distance(turned, MakeVec3(1.f, 4.f * cosf(b), 4.f * sinf(b))), 1e-4f);
} END_TEST

/**
 * @brief The wheels turn by the distance rolled over their radius: a metre of a tyre of half a metre's
 * radius is two radians, forward turns them right-handed about an axle that points to the left wing, and
 * backward the other way.
 */
START_TEST(check_Aces_WheelDegrees) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const CGamePart *wheels = &parts.parts[6];

  ck_assert_float_eq_tol(Cg_WheelDegrees(wheels, 0.f), 0.f, 1e-5f);
  ck_assert_float_eq_tol(Cg_WheelDegrees(wheels, .3544f), Degrees(1.f), 1e-3f);
  ck_assert_float_eq_tol(Cg_WheelDegrees(wheels, 2.f * (float) M_PI * .3544f), 360.f, 1e-2f);
  ck_assert_float_eq_tol(Cg_WheelDegrees(wheels, -.3544f), -Degrees(1.f), 1e-3f);

  // a smaller tyre turns further for the same distance
  ck_assert_float_gt(Cg_WheelDegrees(&parts.parts[7], 1.f), Cg_WheelDegrees(wheels, 1.f));
} END_TEST

/**
 * @brief The wheels, turned by the distance rolled, stay on their axle and carry the tyre over the ground:
 * the hub does not move, and the tyre's lowest point, rolled forward a quarter turn, is the point that
 * was at the back. They stand still without rolls, and an aircraft flown at any attitude carries them
 * with it. Wheels that are canted turn about their own axle.
 */
START_TEST(check_Aces_PartPoseWheels) {

  CGameParts parts;
  char error[MAX_STRING_CHARS];
  ck_assert(Test_ReadParts(Test_PartsConfig, &parts, error, sizeof(error)));

  const Vec3 attitudes[] = { Vec3_Zero(), MakeVec3(-20.f, 130.f, 35.f), MakeVec3(80.f, -40.f, 170.f) };
  const Vec3 origin = MakeVec3(100.f, -50.f, 300.f);

  for (size_t a = 0; a < lengthof(attitudes); a++) {
    for (int32_t i = 6; i < 8; i++) {
      const CGamePart *part = &parts.parts[i];

      const Vec3 hub = part->pivot;
      const Vec3 bottom = Vec3_Fmaf(hub, -part->radius, MakeVec3(0.f, 0.f, 1.f));

      float rolls[CG_MAX_PARTS] = { 0.f };
      Vec3 o, r;

      // standing still, or without rolls, the wheels are where the airframe has them
      Cg_PartPose(&parts, i, NULL, NULL, origin, attitudes[a], &o, &r);
      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a])), 1e-3f);

      Cg_PartPose(&parts, i, NULL, rolls, origin, attitudes[a], &o, &r);
      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a])), 1e-3f);

      // a quarter turn forward: the hub stays, and the lowest point of the tyre goes to the rear
      rolls[i] = 90.f;
      Cg_PartPose(&parts, i, NULL, rolls, origin, attitudes[a], &o, &r);

      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(hub, o, r), Test_PartPoint(hub, origin, attitudes[a])), 1e-3f);

      Vec3 forward, right, up;
      Vec3_Vectors(attitudes[a], &forward, &right, &up);

      const Vec3 moved = Vec3_Subtract(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a]));
      const float tyre = Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(hub, o, r));
      ck_assert_float_eq_tol(tyre, part->radius, 1e-3f);

      // forward over the ground, the tyre's bottom swings to the rear, and its rear to the top
      ck_assert_float_lt(Vec3_Dot(moved, forward), -.5f * part->radius);

      // the other wheels' rolls do not turn it
      float others[CG_MAX_PARTS] = { 0.f };
      others[i == 6 ? 7 : 6] = 90.f;
      Cg_PartPose(&parts, i, NULL, others, origin, attitudes[a], &o, &r);
      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a])), 1e-3f);

      // and a full turn is the wheel where it was
      rolls[i] = 360.f;
      Cg_PartPose(&parts, i, NULL, rolls, origin, attitudes[a], &o, &r);
      ck_assert_float_lt(Vec3_Distance(Test_PartPoint(bottom, o, r), Test_PartPoint(bottom, origin, attitudes[a])), 1e-3f);
    }
  }

  // the canted wheel turns about its own axle: a point on its tyre keeps its distance from the hub,
  // along the axle too, and goes round it
  const CGamePart *canted = &parts.parts[7];
  const Vec3 point = Vec3_Add(canted->pivot, Vec3_Scale(Vec3_Cross(canted->axis, MakeVec3(1.f, 0.f, 0.f)), .3f));

  float rolls[CG_MAX_PARTS] = { 0.f };
  rolls[7] = 37.f;

  Vec3 o, r;
  Cg_PartPose(&parts, 7, NULL, rolls, Vec3_Zero(), Vec3_Zero(), &o, &r);
  const Vec3 turned = Test_PartPoint(point, o, r);

  ck_assert_float_eq_tol(Vec3_Distance(turned, canted->pivot), Vec3_Distance(point, canted->pivot), 1e-4f);
  ck_assert_float_eq_tol(Vec3_Dot(Vec3_Subtract(turned, canted->pivot), canted->axis), 0.f, 1e-4f);
  ck_assert_float_gt(Vec3_Distance(turned, point), .05f);
} END_TEST

/**
 * @brief A surface eases to the deflection it is flown at, in a few frames, by no more than the
 * stick can move, and not past it.
 */
START_TEST(check_Aces_SmoothDeflection) {

  float d = 0.f;
  for (int32_t i = 0; i < 1000; i++) {
    const float next = Cg_SmoothDeflection(d, 1.f, .01f);
    ck_assert_float_ge(next, d);
    ck_assert_float_le(next, 1.f);
    ck_assert_float_le(next - d, 6.f * .01f + 1e-6f);
    d = next;
  }
  ck_assert_float_eq_tol(d, 1.f, 1e-4f);

  // from one stop to the other takes about a third of a second, as quickly as the stick may move
  d = -1.f;
  int32_t frames = 0;
  while (d < .99f && frames < 1000) {
    d = Cg_SmoothDeflection(d, 1.f, .01f);
    frames++;
  }
  ck_assert_int_ge(frames, 33);
  ck_assert_int_le(frames, 50);

  // a long frame does not overshoot
  ck_assert_float_le(Cg_SmoothDeflection(0.f, .2f, 10.f), .2f);
  ck_assert_float_eq(Cg_SmoothDeflection(.4f, .4f, .02f), .4f);
} END_TEST

/**
 * @brief The ground that the fragment tests throw fragments onto: its normal, and a terrace, the
 * height of its top and where its face rises, on x, or none.
 */
static Vec3 testSlope;
static float testTerraceHeight, testTerraceX;

/**
 * @return The height of the test's ground at the point: a plane through the origin, of `testSlope`'s
 * normal, and the terrace's top beyond its face.
 */
static float Test_GroundHeight(const Vec3 p) {

  const float plane = -(testSlope.x * p.x + testSlope.y * p.y) / testSlope.z;

  return p.x >= testTerraceX ? Maxf(plane, testTerraceHeight) : plane;
}

/**
 * @brief Traces a point through the test's ground, as the collision model does: it stops where it
 * enters, on the face it enters by, and starts solid within it.
 */
static CollisionTrace Test_TraceGroundPoint(const Vec3 start, const Vec3 end) {

  CollisionTrace tr = { .fraction = 1.f, .end = end };

  if (start.z < Test_GroundHeight(start)) {
    tr.startSolid = tr.allSolid = true;
    tr.fraction = 0.f;
    tr.end = start;
    return tr;
  }

  const float length = Vec3_Distance(start, end);
  const int32_t steps = Maxi(1, (int32_t) ceilf(length / .002f));

  Vec3 previous = start;
  for (int32_t i = 1; i <= steps; i++) {
    const float t = (float) i / steps;
    const Vec3 p = Vec3_Mix(start, end, t);

    if (p.z < Test_GroundHeight(p)) {
      tr.fraction = (float) (i - 1) / steps;
      tr.end = previous;

      // entered through the terrace's face, or from above
      if (previous.x < testTerraceX && p.x >= testTerraceX && previous.z >= Test_GroundHeight(previous) &&
          p.z < testTerraceHeight && previous.z < testTerraceHeight) {
        tr.plane.normal = MakeVec3(-1.f, 0.f, 0.f);
      } else {
        tr.plane.normal = testSlope;
      }
      tr.plane.dist = Vec3_Dot(tr.plane.normal, tr.end);
      return tr;
    }

    previous = p;
  }

  return tr;
}

/**
 * @brief Readies a fragment the size of a fighter's wing cell, its middle off its box's middle, as a
 * piece's is, falling and tumbling from `origin` at `velocity`, over the plane of the normal.
 */
static void Test_Fragment(CGameFragment *f, const Vec3 origin, const Vec3 velocity, const Vec3 spin, const Vec3 slope) {

  memset(f, 0, sizeof(*f));

  f->origin = origin;
  f->velocity = velocity;
  f->spin = spin;
  f->axes[0] = MakeVec3(1.f, 0.f, 0.f);
  f->axes[1] = MakeVec3(0.f, 1.f, 0.f);
  f->axes[2] = MakeVec3(0.f, 0.f, 1.f);
  f->bounds = MakeBox3(MakeVec3(-.9f, -2.1f, -.7f), MakeVec3(.9f, 1.8f, 1.1f));
  f->descent = 30.f;

  testSlope = Vec3_Normalize(slope);
  testTerraceHeight = -FLT_MAX;
  testTerraceX = FLT_MAX;
}

/**
 * @brief Moves the fragment for the seconds, in frames of the period, as the client game moves it.
 * @return The number of times it struck the ground harder than a bounce.
 */
static int32_t Test_MoveFragment(CGameFragment *f, float seconds, float frame) {

  int32_t bounces = 0;
  for (float t = 0.f; t < seconds; t += frame) {
    Cg_MoveFragment(f, Vec3_Zero(), frame, Test_TraceGroundPoint);
    bounces += f->impactSpeed > 2.f;
  }

  return bounces;
}

/**
 * @return How far the fragment's lowest corner is above the test's plane, along its normal.
 */
static float Test_FragmentClearance(const CGameFragment *f) {
  return Vec3_Dot(f->origin, testSlope) - Cg_FragmentDepth(f->bounds, f->axes, testSlope);
}

/**
 * @return How nearly the fragment lies flat on the test's plane: the most that one of its axes lies
 * along the normal, 1 for flat.
 */
static float Test_FragmentFlat(const CGameFragment *f) {

  float flat = 0.f;
  for (int32_t j = 0; j < 3; j++) {
    flat = Maxf(flat, fabsf(Vec3_Dot(f->axes[j], testSlope)));
  }

  return flat;
}

/**
 * @brief A fragment that falls, tumbling, onto level ground, at any frame rate, strikes it, comes to
 * rest, and settles flat on it, its lowest corner on the ground: not above it, as pieces once lay,
 * floating, where the ground was found from their middles before they fell, nor in it.
 */
START_TEST(check_Aces_FragmentRestsOnGround) {

  const float frames[] = { 1.f / 144.f, 1.f / 60.f, 1.f / 20.f };

  for (size_t i = 0; i < lengthof(frames); i++) {
    for (int32_t j = 0; j < 8; j++) {
      CGameFragment f;
      Test_Fragment(&f, MakeVec3(0.f, 0.f, 12.f + j), MakeVec3(4.f * j - 10.f, 3.f, -2.f),
                    MakeVec3(3.f - j, 1.f + .5f * j, 4.f), Vec3_Up());

      const int32_t bounces = Test_MoveFragment(&f, 20.f, frames[i]);

      Test_Report("a fragment thrown at %.0f m/s, at %.0f fps: %d bounces, rests %.1f m from where it fell, "
                  "its lowest corner %.4f m up, %.4f flat\n", 4.f * j - 10.f, 1.f / frames[i], bounces,
                  hypotf(f.origin.x, f.origin.y), Test_FragmentClearance(&f), Test_FragmentFlat(&f));

      ck_assert(f.resting);
      ck_assert_float_eq(f.settled, 1.f);
      ck_assert_float_lt(fabsf(Test_FragmentClearance(&f)), .005f);
      ck_assert_float_gt(Test_FragmentFlat(&f), .999f);
      ck_assert_int_ge(bounces, 1);
    }
  }
} END_TEST

/**
 * @brief A fragment that comes to rest on a slope lies flat on the slope, tilted to it, its lowest
 * corner on it.
 */
START_TEST(check_Aces_FragmentRestsOnSlope) {

  for (int32_t j = 0; j < 6; j++) {
    CGameFragment f;
    Test_Fragment(&f, MakeVec3(0.f, 0.f, 10.f), MakeVec3(2.f * j, -3.f, 0.f), MakeVec3(2.f, -1.f * j, 3.f),
                  MakeVec3(.1f + .03f * j, -.05f, 1.f));

    Test_MoveFragment(&f, 20.f, 1.f / 60.f);

    Test_Report("a fragment on a slope of %.1f degrees rests with its lowest corner %.4f m from it, %.4f flat to it\n",
                Degrees(acosf(testSlope.z)), Test_FragmentClearance(&f), Test_FragmentFlat(&f));

    ck_assert(f.resting);
    ck_assert_float_lt(fabsf(Test_FragmentClearance(&f)), .005f);
    ck_assert_float_gt(Test_FragmentFlat(&f), .999f);
  }
} END_TEST

/**
 * @brief A fragment thrown along the ground at a crash's speed bounces, skids and cartwheels some way
 * along it before it rests: a wing thrown off at 30 m/s goes tens of metres, not one, and not hundreds.
 */
START_TEST(check_Aces_FragmentSkids) {

  CGameFragment f;
  Test_Fragment(&f, MakeVec3(0.f, 0.f, 3.f), MakeVec3(30.f, 0.f, -4.f), MakeVec3(0.f, 6.f, 2.f), Vec3_Up());

  float highest = 0.f;
  bool struck = false;
  int32_t bounces = 0;
  float tumbled = 0.f;

  for (float t = 0.f; t < 20.f; t += 1.f / 60.f) {
    const Vec3 up = f.axes[2];
    Cg_MoveFragment(&f, Vec3_Zero(), 1.f / 60.f, Test_TraceGroundPoint);
    tumbled += acosf(Clampf(Vec3_Dot(up, f.axes[2]), -1.f, 1.f));

    if (f.impactSpeed > 2.f) {
      bounces++;
      struck = true;
    }
    if (struck) {
      highest = Maxf(highest, Test_FragmentClearance(&f));
    }
  }

  const float distance = f.origin.x;

  Test_Report("a fragment thrown along the ground at 30 m/s bounces %d times, as high as %.2f m, tumbles %.0f degrees, "
              "and rests %.1f m on\n", bounces, highest, Degrees(tumbled), distance);

  ck_assert(f.resting);
  ck_assert_int_ge(bounces, 2);
  ck_assert_float_gt(highest, .2f);
  ck_assert_float_gt(Degrees(tumbled), 180.f);
  ck_assert_float_gt(distance, 10.f);
  ck_assert_float_lt(distance, 120.f);
} END_TEST

/**
 * @brief A fragment thrown at a terrace rests on the ground where it comes down, the terrace's top or the
 * ground before it, not at the height of ground found elsewhere: a piece once took the height of the
 * ground where it was reckoned to drift to, and lay in the air above lower ground.
 */
START_TEST(check_Aces_FragmentRestsWhereItLands) {

  for (int32_t j = 0; j < 6; j++) {
    CGameFragment f;
    Test_Fragment(&f, MakeVec3(0.f, 0.f, 4.f), MakeVec3(4.f + 4.f * j, 0.f, 6.f), MakeVec3(1.f, 4.f, -2.f), Vec3_Up());

    testTerraceX = 15.f;
    testTerraceHeight = 3.f;

    Test_MoveFragment(&f, 20.f, 1.f / 60.f);

    const float ground = Test_GroundHeight(f.origin);
    const float lowest = f.origin.z - Cg_FragmentDepth(f.bounds, f.axes, Vec3_Up());

    Test_Report("a fragment thrown at a terrace at %.0f m/s rests %.1f m on, its lowest corner %.3f m up, on ground %.1f m up\n",
                4.f + 4.f * j, f.origin.x, lowest, ground);

    ck_assert(f.resting);
    ck_assert_float_lt(fabsf(lowest - ground), .01f);
  }
} END_TEST

/**
 * @brief A wing that comes down on its tip topples, and lies on its skin or its edge, and a propeller on its rim, and
 * lies flat: each once stood there, as a post does.
 */
START_TEST(check_Aces_FragmentTopples) {

  for (int32_t j = 0; j < 8; j++) {
    CGameFragment f;
    Test_Fragment(&f, MakeVec3(0.f, 0.f, 6.f), Vec3_Zero(), Vec3_Zero(), Vec3_Up());

    // as long as a biplane's wing, along its own second axis, and dropped with its tip down
    f.bounds = MakeBox3(MakeVec3(-.8f, -2.f, -.7f), MakeVec3(.8f, 2.f, .7f));
    f.axes[0] = MakeVec3(1.f, 0.f, 0.f);
    f.axes[1] = MakeVec3(0.f, sinf(.02f * j), -cosf(.02f * j));
    f.axes[2] = Vec3_Cross(f.axes[0], f.axes[1]);

    Test_MoveFragment(&f, 20.f, 1.f / 60.f);

    const float lowest = f.origin.z - Cg_FragmentDepth(f.bounds, f.axes, Vec3_Up());
    Test_Report("a wing dropped on its tip, %.0f degrees off, lies %.2f from level, its lowest corner %.3f m up\n",
                Degrees(.02f * j), fabsf(f.axes[1].z), lowest);

    ck_assert(f.resting);
    ck_assert_float_lt(fabsf(f.axes[1].z), .01f);
    ck_assert_float_lt(fabsf(lowest), .01f);

    // and a propeller, dropped on its rim, which is as wide as it is high, and thin
    Test_Fragment(&f, MakeVec3(0.f, 0.f, 6.f), Vec3_Zero(), MakeVec3(.02f * j, 0.f, 0.f), Vec3_Up());
    f.bounds = MakeBox3(MakeVec3(-.1f, -1.2f, -1.2f), MakeVec3(.1f, 1.2f, 1.2f));

    Test_MoveFragment(&f, 20.f, 1.f / 60.f);

    ck_assert(f.resting);
    ck_assert_float_gt(fabsf(f.axes[0].z), .99f);
  }
} END_TEST

/**
 * @brief Adds a flat rectangle, `size` across, about the middle, to the solid, as a wing's skin is.
 */
static void Test_SolidSkin(CGameSolid *solid, const Vec3 middle, const Vec2 size) {

  const Vec3 x = MakeVec3(.5f * size.x, 0.f, 0.f), y = MakeVec3(0.f, .5f * size.y, 0.f);
  const Vec3 a = Vec3_Subtract(Vec3_Subtract(middle, x), y), b = Vec3_Subtract(Vec3_Add(middle, x), y);
  const Vec3 c = Vec3_Add(Vec3_Add(middle, x), y), d = Vec3_Add(Vec3_Subtract(middle, x), y);

  Cg_SolidTriangle(solid, a, b, c);
  Cg_SolidTriangle(solid, a, c, d);
}

/**
 * @brief The box that a biplane's wings lie on is that of their skins, not of the wires that hang below them: they
 * once lay nearly a metre up, on their wires. What has no wires keeps its box, and so does what has no surface.
 */
START_TEST(check_Aces_SolidLeavesWiresOut) {

  // two wings, 1.4 m apart, and wires 4 mm across, from their struts to 0.9 m below the lower
  const Box3 bounds = MakeBox3(MakeVec3(-.7f, 0.f, -.9f), MakeVec3(.7f, 4.f, 1.4f));

  CGameSolid wing = { .bounds = bounds };
  for (int32_t i = 0; i < 2; i++) {
    Test_SolidSkin(&wing, MakeVec3(0.f, 2.f, 1.4f * i), MakeVec2(1.4f, 4.f));
    Test_SolidSkin(&wing, MakeVec3(0.f, 2.f, 1.4f * i), MakeVec2(1.4f, 4.f));
  }
  for (int32_t i = 0; i < 8; i++) {
    const float x = -.7f + .2f * i;
    Cg_SolidTriangle(&wing, MakeVec3(x, 3.f, 0.f), MakeVec3(x, 0.f, -.9f), MakeVec3(x, .012f, -.9f));
  }

  const Box3 box = Cg_SolidBounds(&wing);
  Test_Report("a wing with wires to %.2f m below it lies on a box to %.3f m below it\n", -bounds.mins.z, -box.mins.z);

  ck_assert_float_lt(fabsf(box.mins.z), .03f);
  ck_assert_float_lt(fabsf(box.maxs.z - 1.4f), .03f);
  ck_assert_float_lt(fabsf(box.mins.x + .7f), .03f);
  ck_assert_float_lt(fabsf(box.maxs.x - .7f), .03f);
  ck_assert_float_lt(fabsf(box.maxs.y - 4.f), .05f);

  // a plate with no thickness, whose box has none
  const Box3 flat = MakeBox3(MakeVec3(-1.f, -1.f, 0.f), MakeVec3(1.f, 1.f, 0.f));
  CGameSolid plate = { .bounds = flat };
  Test_SolidSkin(&plate, Vec3_Zero(), MakeVec2(2.f, 2.f));

  ck_assert(Vec3_Equal(Cg_SolidBounds(&plate).mins, flat.mins));
  ck_assert(Vec3_Equal(Cg_SolidBounds(&plate).maxs, flat.maxs));

  const CGameSolid nothing = { .bounds = bounds };

  ck_assert(Vec3_Equal(Cg_SolidBounds(&nothing).mins, bounds.mins));
  ck_assert(Vec3_Equal(Cg_SolidBounds(&nothing).maxs, bounds.maxs));
} END_TEST

/**
 * @brief A fragment that comes apart high up falls all the way to the ground, seeking it only now and
 * then until it nears it, and rests on it; and one whose middle begins in the ground, as one thrown
 * from where an aircraft dug in may, climbs out of it, and rests on it too, not in it, nor frozen
 * where it began.
 */
START_TEST(check_Aces_FragmentFallsAndClimbs) {

  CGameFragment f;
  Test_Fragment(&f, MakeVec3(0.f, 0.f, 1500.f), MakeVec3(40.f, 0.f, 0.f), MakeVec3(1.f, 5.f, 0.f), Vec3_Up());
  testTerraceX = 200.f;
  testTerraceHeight = 12.f;

  Test_MoveFragment(&f, 180.f, 1.f / 60.f);

  const float ground = Test_GroundHeight(f.origin);
  const float lowest = f.origin.z - Cg_FragmentDepth(f.bounds, f.axes, Vec3_Up());

  Test_Report("a fragment that comes apart 1500 m up rests %.0f m on, its lowest corner %.3f m up, on ground %.1f m up\n",
              f.origin.x, lowest, ground);

  ck_assert(f.resting);
  ck_assert_float_lt(fabsf(lowest - ground), .01f);

  Test_Fragment(&f, MakeVec3(0.f, 0.f, -.4f), MakeVec3(5.f, 0.f, 2.f), MakeVec3(0.f, 3.f, 0.f), Vec3_Up());

  Test_MoveFragment(&f, 20.f, 1.f / 60.f);

  Test_Report("a fragment whose middle began in the ground rests with its lowest corner %.4f m up\n", Test_FragmentClearance(&f));

  ck_assert(f.resting);
  ck_assert_float_lt(fabsf(Test_FragmentClearance(&f)), .005f);
  ck_assert_float_gt(f.origin.z, 0.f);
} END_TEST

/**
 * @brief A fragment that comes apart high up, however it was flung, soon falls at its descent through
 * the air, and the air carries it: in a wind, it drifts with the wind, at any frame rate.
 */
START_TEST(check_Aces_FragmentFallsWithTheWind) {

  const float frames[] = { 1.f / 30.f, 1.f / 60.f, 1.f / 144.f };
  const Vec3 winds[] = { Vec3_Zero(), MakeVec3(12.f, -5.f, 0.f) };

  for (size_t i = 0; i < lengthof(frames); i++) {
    for (size_t j = 0; j < lengthof(winds); j++) {

      CGameFragment f;
      Test_Fragment(&f, MakeVec3(0.f, 0.f, 3000.f), MakeVec3(-40.f, 25.f, 15.f), MakeVec3(1.f, 5.f, 0.f), Vec3_Up());

      const int32_t steps = (int32_t) (20.f / frames[i]);
      for (int32_t k = 0; k < steps; k++) {
        Cg_MoveFragment(&f, winds[j], frames[i], Test_TraceGroundPoint);
      }

      const Vec3 air = Vec3_Subtract(f.velocity, winds[j]);

      Test_Report("a fragment flung in a wind of %.0f m/s, at %.0f fps, falls at %.2f m/s, of its descent of %.0f, "
                  "and drifts %.3f m/s from the wind\n", Vec3_Length(winds[j]), 1.f / frames[i], -f.velocity.z,
                  f.descent, Vec2_Length(Vec3_XY(air)));

      ck_assert(!f.resting);
      ck_assert_float_lt(fabsf(-f.velocity.z - f.descent), .5f);
      ck_assert_float_lt(Vec2_Length(Vec3_XY(air)), .5f);
    }
  }
} END_TEST

/**
 * @brief A flare's brightness sputters about 1, between .4 and 1.6, all of that range in a minute; it
 * eases from one sputter to the next rather than jumping, a millisecond at a time; and each flare
 * sputters its own way, by its number.
 */
START_TEST(check_Aces_FlareSputters) {

  const uint32_t start = 5000, end = 65000;

  float least = FLT_MAX, most = -FLT_MAX, leap = 0.f, apart = 0.f;
  float previous = Cg_FlareBrightness(start, 3);

  for (uint32_t time = start + 1; time < end; time++) {
    const float brightness = Cg_FlareBrightness(time, 3);

    least = Minf(least, brightness);
    most = Maxf(most, brightness);
    leap = Maxf(leap, fabsf(brightness - previous));
    apart += fabsf(brightness - Cg_FlareBrightness(time, 4));

    previous = brightness;
  }

  apart /= end - start - 1;

  Test_Report("a flare's brightness in a minute: %.2f to %.2f, changing by %.3f at the most in a millisecond; "
              "another's differs from it by %.2f on the average\n", least, most, leap, apart);

  ck_assert_float_ge(least, .4f);
  ck_assert_float_le(most, 1.6f);
  ck_assert_float_lt(least, .7f);
  ck_assert_float_gt(most, 1.3f);
  ck_assert_float_lt(leap, .05f);
  ck_assert_float_gt(apart, .1f);
} END_TEST

/**
 * @brief A flare that falls lays its smoke along its path at any frame rate: each puff within its own
 * CG_FLARE_TRAIL_SPACING of the path, one to each, and none lost between frames, so that its trail
 * ends within a spacing of it.
 */
START_TEST(check_Aces_FlareTrail) {

  const float frames[] = { 1.f / 30.f, 1.f / 60.f, 1.f / 144.f, 1.f / 500.f };

  const Vec3 start = MakeVec3(10.f, -20.f, 800.f);
  const Vec3 velocity = MakeVec3(3.f, 1.f, -9.f);

  for (size_t i = 0; i < lengthof(frames); i++) {

    Vec3 trail = start, origin = start;
    int32_t laid = 0, misplaced = 0;

    const int32_t steps = (int32_t) (10.f / frames[i]);
    for (int32_t k = 1; k <= steps; k++) {

      origin = Vec3_Fmaf(start, k * frames[i], velocity);

      Vec3 puffs[CG_FLARE_TRAIL_PUFFS];
      const int32_t count = Cg_FlareTrail(&trail, origin, puffs);

      for (int32_t j = 0; j < count; j++, laid++) {
        const float along = Vec3_Distance(start, puffs[j]);
        misplaced += along < laid * CG_FLARE_TRAIL_SPACING - .001f || along > (laid + 1) * CG_FLARE_TRAIL_SPACING + .001f;
      }
    }

    const float path = Vec3_Distance(start, origin);
    const int32_t spacings = (int32_t) (path / CG_FLARE_TRAIL_SPACING);

    Test_Report("a flare that falls %.1f m, at %.0f fps, lays %d puffs of its %d spacings, %d of them misplaced, "
                "and its trail ends %.3f m behind it\n", path, 1.f / frames[i], laid, spacings, misplaced,
                Vec3_Distance(trail, origin));

    ck_assert_int_ge(laid, spacings - 1);
    ck_assert_int_le(laid, spacings);
    ck_assert_int_eq(misplaced, 0);
    ck_assert_float_lt(Vec3_Distance(trail, origin), CG_FLARE_TRAIL_SPACING);
  }
} END_TEST

/**
 * @brief A flare that leaps, as one first seen far from where its trail began, lays CG_FLARE_TRAIL_PUFFS
 * at the most, along the start of its leap, and its trail begins again where it is, not part of the
 * way; one that leaps no more than the most lays them all, and its trail goes on from the last; and one
 * that has hardly moved lays none, and its trail stays where it was.
 */
START_TEST(check_Aces_FlareTrailLeaps) {

  Vec3 puffs[CG_FLARE_TRAIL_PUFFS];

  Vec3 trail = Vec3_Zero();
  const Vec3 there = MakeVec3(300.f, 0.f, 400.2f);

  int32_t count = Cg_FlareTrail(&trail, there, puffs);

  ck_assert_int_eq(count, CG_FLARE_TRAIL_PUFFS);
  ck_assert_float_lt(Vec3_Distance(trail, there), .0001f);

  const Vec3 dir = Vec3_Normalize(there);
  for (int32_t i = 0; i < count; i++) {
    ck_assert_float_lt(Vec3_Length(Vec3_Cross(puffs[i], dir)), .001f);
    ck_assert_float_le(Vec3_Length(puffs[i]), CG_FLARE_TRAIL_PUFFS * CG_FLARE_TRAIL_SPACING + .001f);
  }

  const Vec3 near = Vec3_Fmaf(there, .5f * CG_FLARE_TRAIL_SPACING, Vec3_Up());
  count = Cg_FlareTrail(&trail, near, puffs);

  ck_assert_int_eq(count, 0);
  ck_assert_float_lt(Vec3_Distance(trail, there), .0001f);

  trail = Vec3_Zero();
  const Vec3 most = MakeVec3(0.f, (CG_FLARE_TRAIL_PUFFS + .5f) * CG_FLARE_TRAIL_SPACING, 0.f);
  count = Cg_FlareTrail(&trail, most, puffs);

  ck_assert_int_eq(count, CG_FLARE_TRAIL_PUFFS);
  ck_assert_float_lt(fabsf(trail.y - CG_FLARE_TRAIL_PUFFS * CG_FLARE_TRAIL_SPACING), .0001f);
} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddPartsTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_FragmentRestsOnGround);
  tcase_add_test(tcase, check_Aces_FragmentFallsAndClimbs);
  tcase_add_test(tcase, check_Aces_FragmentTopples);
  tcase_add_test(tcase, check_Aces_SolidLeavesWiresOut);
  tcase_add_test(tcase, check_Aces_FragmentRestsOnSlope);
  tcase_add_test(tcase, check_Aces_FragmentSkids);
  tcase_add_test(tcase, check_Aces_FragmentRestsWhereItLands);
  tcase_add_test(tcase, check_Aces_FragmentFallsWithTheWind);

  tcase_add_test(tcase, check_Aces_FlareSputters);
  tcase_add_test(tcase, check_Aces_FlareTrail);
  tcase_add_test(tcase, check_Aces_FlareTrailLeaps);

  tcase_add_test(tcase, check_Aces_PartsConfig);
  tcase_add_test(tcase, check_Aces_PartDegrees);
  tcase_add_test(tcase, check_Aces_PartPose);
  tcase_add_test(tcase, check_Aces_PartPoseNested);
  tcase_add_test(tcase, check_Aces_WheelDegrees);
  tcase_add_test(tcase, check_Aces_PartPoseWheels);
  tcase_add_test(tcase, check_Aces_SmoothDeflection);
  tcase_add_test(tcase, check_Aces_WindsockFills);
  tcase_add_test(tcase, check_Aces_WindsockHangs);
  tcase_add_test(tcase, check_Aces_WindsockTurns);
  tcase_add_test(tcase, check_Aces_BreakConfig);
  tcase_add_test(tcase, check_Aces_PieceRigid);
}
