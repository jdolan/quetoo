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
 * @see tests_aces.h
 */
void Test_Report(const char *fmt, ...) {

  static int32_t verbose = -1;
  if (verbose < 0) {
    verbose = getenv("ACES_VERBOSE") != NULL;
  }

  if (verbose) {
    va_list args;
    va_start(args, fmt);
    vprintf(fmt, args);
    va_end(args);
  }
}

/**
 * @brief Open air: nothing to strike.
 */
static CollisionTrace Test_Trace(const Vec3 start, const Vec3 end, const Box3 bounds) {
  return (CollisionTrace) { .fraction = 1.f, .end = end };
}

/**
 * @brief The height of the water's surface, below which the world is water: none, until a test
 * floods it, and each launch drains it.
 */
static float water = -FLT_MAX;

/**
 * @see tests_aces.h
 */
void Test_Flood(float height) {
  water = height;
}

/**
 * @see tests_aces.h
 */
int32_t Test_PointContents(const Vec3 point) {
  return point.z < water ? CONTENTS_WATER : 0;
}

/**
 * @see tests_aces.h
 */
int32_t Test_BoxContents(const Box3 box) {
  return box.mins.z < water ? CONTENTS_WATER : 0;
}

/**
 * @see tests_aces.h
 */
void Test_Launch(Test_Flight *t, int32_t index, float speed, float pitch, float altitude) {

  memset(t, 0, sizeof(*t));

  t->aircraft = Pm_Aircraft(index);

  // the pilot has the magnetos on, as one who starts the engine, or flies one that arrives running
  t->stats[STAT_MAGNETOS] = 1;

  t->stats[STAT_AIRCRAFT] = index;
  t->stats[STAT_ENGINE_POWER] = 1000;
  t->stats[STAT_ELEVATOR] = 1000;
  t->stats[STAT_AILERONS] = 1000;
  t->stats[STAT_RUDDER] = 1000;
  t->stats[STAT_AIRFRAME] = 1000;
  t->stats[STAT_HEALTH] = (int16_t) PM_PILOT_HEALTH;

  t->pm.s.type = PM_NORMAL;
  t->pm.s.params.gravity = PM_GRAVITY;
  t->pm.s.origin = MakeVec3(0.f, 0.f, altitude);
  t->pm.s.viewAngles = MakeVec3(pitch, 0.f, 0.f);

  Vec3 forward;
  Vec3_Vectors(t->pm.s.viewAngles, &forward, NULL, NULL);
  t->pm.s.velocity = Vec3_Scale(forward, speed);

  t->pm.Trace = Test_Trace;
  t->pm.PointContents = Test_PointContents;
  t->pm.BoxContents = Test_BoxContents;
  t->pm.stats = t->stats;

  Test_Flood(-FLT_MAX);

  t->controls = (PMoveControls) {
    .throttle = 1.f,
    .radiator = 1.f,
    .mixture = Pm_IdealMixture(t->aircraft, altitude),
  };

  // it arrives with its engine running at the speed that its throttle settles it to
  t->rpm = Pm_EngineRpm(t->aircraft, true, Pm_EngineOutput(t->aircraft, &t->controls, altitude, 1.f), speed);
  t->stats[STAT_ENGINE_RPM] = (int16_t) lroundf(t->rpm);
}

/**
 * @see tests_aces.h
 */
void Test_Step(Test_Flight *t) {
  Test_StepFor(t, TEST_MSEC);
}

/**
 * @see tests_aces.h
 */
float Test_GearHeight(const PMoveAircraft *a, const Vec3 origin, const Vec3 angles) {

  Vec3 forward, right, up;
  Vec3_Vectors(angles, &forward, &right, &up);

  const Vec3 contacts[] = {
    MakeVec3(a->wheels.x, .5f * a->track, a->wheels.z),
    MakeVec3(a->wheels.x, -.5f * a->track, a->wheels.z),
    a->skid,
  };

  float height = FLT_MAX;
  for (size_t i = 0; i < lengthof(contacts); i++) {
    height = Minf(height, origin.z + contacts[i].x * forward.z - contacts[i].y * right.z + contacts[i].z * up.z);
  }

  return height;
}

/**
 * @see tests_aces.h
 */
void Test_StepFor(Test_Flight *t, uint8_t msec) {

  t->pm.cmd = (PMoveCmd) { .msec = msec, .buttons = t->buttons };
  Pm_EncodeControls(&t->controls, &t->pm.cmd);

  Pm_Move(&t->pm);

  float landing, scrape;
  t->mishaps |= Pm_Mishap(&landing, &scrape);
  t->landing = Maxf(t->landing, landing);
  t->scrape += scrape;

  // the game runs the engine after the move, which the move's load factor starves of fuel, and the
  // move reads its power and its speed as of the last frame
  const PMoveAircraft *a = t->aircraft;
  const float altitude = t->pm.s.origin.z;

  t->starved = Pm_FuelStarvation(a, t->starved, Pm_LoadFactor(), msec / 1000.f);

  const bool fed = Pm_StarvedFed(t->starved, t->stats[STAT_ENGINE_POWER] > 0);
  const bool running = Pm_Ignition(a, t->stats[STAT_MAGNETOS], t->buttons) && fed && Pm_MixtureEfficiency(a, &t->controls, altitude) > 0.f;

  const float power = running ? Pm_StarvedPower(t->starved) : 0.f;
  const float output = running ? Pm_EngineOutput(a, &t->controls, altitude, power) : 0.f;

  t->rpm = Pm_EngineSpool(a, t->rpm, running, output, Vec3_Length(t->pm.s.velocity), msec / 1000.f);
  t->stats[STAT_ENGINE_RPM] = (int16_t) lroundf(t->rpm);
  t->stats[STAT_ENGINE_POWER] = (int16_t) lroundf(power * 1000.f);
}

/**
 * @see tests_aces.h
 */
float Test_Speed(const Test_Flight *t) {
  return Vec3_Length(t->pm.s.velocity);
}

/**
 * @see tests_aces.h
 */
void Test_HoldWings(Test_Flight *t) {
  t->controls.aileron = Clampf(-.03f * t->pm.s.viewAngles.z, -1.f, 1.f);
}

/**
 * @see tests_aces.h
 */
void Test_HoldAltitude(Test_Flight *t, float altitude) {

  // an aircraft turns by inertia, which a pilot leads with the climb rate rather than the height, and
  // trims out the steady sink of with an integral
  const float error = altitude - t->pm.s.origin.z;
  t->trim = Clampf(t->trim + .006f * error * TEST_MSEC / 1000.f, -.5f, .5f);

  t->controls.elevator = Clampf(.03f * error - .08f * t->pm.s.velocity.z + t->trim, -1.f, 1.f);
  Test_HoldWings(t);
}

/**
 * @see tests_aces.h
 */
void Test_HoldSquare(Test_Flight *t) {

  // the right wing's rise above the horizon, which a roll to the right lowers when upright and raises
  // when inverted
  Vec3 right, up;
  Vec3_Vectors(t->pm.s.viewAngles, NULL, &right, &up);

  t->controls.aileron = Clampf(2.f * right.z * up.z, -1.f, 1.f);
}

/**
 * @see tests_aces.h
 */
void Test_HoldInverted(Test_Flight *t, float altitude) {

  // upside down, the stick pushed lifts the aircraft, and its trim, by the climb rate, finds the push
  // that holds it level, damped by the climb rate so that its load factor holds steady too
  const float dt = TEST_MSEC / 1000.f;
  const float error = altitude - t->pm.s.origin.z;
  t->trim = Clampf(t->trim + (.1f * t->pm.s.velocity.z - .01f * error) * dt, -1.f, 1.f);

  t->controls.elevator = Clampf(t->trim - .02f * error + .12f * t->pm.s.velocity.z, -1.f, 1.f);
  Test_HoldSquare(t);
}

/**
 * @see tests_aces.h
 */
void Test_HoldSpeed(Test_Flight *t, float speed) {

  const float dt = TEST_MSEC / 1000.f;

  const float error = Test_Speed(t) - speed;
  t->integral = Clampf(t->integral + error * dt, -20.f, 20.f);

  const float climb = Clampf(.03f * error + .01f * t->integral, -.3f, .6f);
  const float path = asinf(Clampf(t->pm.s.velocity.z / Maxf(Test_Speed(t), 1.f), -1.f, 1.f));

  t->trim = Clampf(t->trim + (climb - path) * dt, -1.f, 1.f);

  t->controls.elevator = Clampf(t->trim + 2.f * (climb - path), -1.f, 1.f);
  Test_HoldWings(t);
}

/**
 * @see tests_aces.h
 */
float Test_LoadFactor(const Test_Flight *t, const Vec3 previousVelocity) {

  const Vec3 acceleration = Vec3_Scale(Vec3_Subtract(t->pm.s.velocity, previousVelocity), 1000.f / TEST_MSEC);

  Vec3 up;
  Vec3_Vectors(t->pm.s.viewAngles, NULL, NULL, &up);

  return Vec3_Dot(Vec3_Add(acceleration, MakeVec3(0.f, 0.f, PM_GRAVITY)), up) / PM_GRAVITY;
}

/**
 * @see tests_aces.h
 */
void Test_Ground(Test_Flight *t, int32_t index, float speed) {

  Test_Launch(t, index, 0.f, 0.f, PM_STEP_HEIGHT + 2.f);

  t->pm.Trace = Test_TraceFloor;
  t->pm.bounds = t->aircraft->bounds;
  t->pm.s.params.bounds = t->aircraft->bounds;

  // arriving at a spawn point settles it on its wheels and tail skid, as the game does, where it
  // would otherwise start a hair above the ground, in flight
  t->pm.s.flags |= PMF_TIME_TELEPORT;
  const float throttle = t->controls.throttle;
  t->controls.throttle = 0.f;
  Test_Step(t);
  t->controls.throttle = throttle;

  Vec3 forward;
  Vec3_Vectors(t->pm.s.viewAngles, &forward, NULL, NULL);
  t->pm.s.velocity = Vec3_Scale(Vec3_Normalize(MakeVec3(forward.x, forward.y, 0.f)), speed);
}

/**
 * @see tests_aces.h
 */
float Test_NetSpin(const PMoveAircraft *a) {

  float spin = 0.f;
  for (int32_t i = 0; i < a->numPropellers; i++) {
    spin += a->propellers[i].spin;
  }

  return spin / a->numPropellers;
}

/**
 * @brief The L 30, which `Test_LoadAircraft` serves with the roster's when aces-data has none of its own: figures from
 * aces-data's own `zeppelin-l30/aircraft.json`, with no model, so that the airship's tests run before its model is in, and
 * on the aces-data that CI reads. Where aces-data has it, that is used.
 */
static const char testAirshipFile[] =
  "{\n"
  "  \"title\": \"Zeppelin L 30\",\n"
  "  \"nations\": [ \"germany\" ],\n"
  "  \"mass\": 42980,\n"
  "  \"emptyMass\": 36654,\n"
  "  \"crew\": 17,\n"
  "  \"bullets\": 5000,\n"
  "  \"bombLoads\": [\n"
  "    { \"bomb\": \"112lb\", \"count\": 48 }\n"
  "  ],\n"
  "  \"gasVolume\": 55200,\n"
  "  \"gasLift\": 1.16,\n"
  "  \"bounds\": { \"mins\": [-99, -11.95, -12.5], \"maxs\": [99, 11.95, 12.5] },\n"
  "  \"engine\": \"maybach-hslu\",\n"
  "  \"power\": 1074,\n"
  "  \"fuel\": 3200,\n"
  "  \"maxSpeed\": 28,\n"
  "  \"ceiling\": 3900,\n"
  "  \"vne\": 33,\n"
  "  \"rollRate\": 1,\n"
  "  \"pitchRate\": 1,\n"
  "  \"yawRate\": 1.8,\n"
  "  \"gLimit\": 2,\n"
  "  \"crashSpeed\": 5,\n"
  "  \"robustness\": 1,\n"
  "  \"wakes\": false,\n"
  "  \"propellers\": [\n"
  "    { \"model\": \"propeller\", \"hub\": [62, 0, -14.5], \"spin\": 1, \"radius\": 2.75 },\n"
  "    { \"model\": \"propeller\", \"hub\": [-8, 12.5, -13], \"spin\": 1, \"radius\": 2.75 },\n"
  "    { \"model\": \"propeller\", \"hub\": [-8, -12.5, -13], \"spin\": 1, \"radius\": 2.75 },\n"
  "    { \"model\": \"propeller\", \"hub\": [-62, 0, -14.5], \"spin\": 1, \"radius\": 2.75 },\n"
  "    { \"model\": \"propeller\", \"hub\": [-60, 9, -9], \"spin\": 1, \"radius\": 2.75 },\n"
  "    { \"model\": \"propeller\", \"hub\": [-60, -9, -9], \"spin\": 1, \"radius\": 2.75 }\n"
  "  ],\n"
  "  \"seats\": [\n"
  "    { \"origin\": [58, 0, -13.5] }\n"
  "  ],\n"
  "  \"hitBoxes\": [\n"
  "    { \"zone\": \"pilot\", \"mins\": [57, -0.5, -14.4], \"maxs\": [59, 0.5, -12.4] },\n"
  "    { \"zone\": \"engine\", \"mins\": [61, -1, -15.5], \"maxs\": [63, 1, -13.5] },\n"
  "    { \"zone\": \"engine\", \"mins\": [-9, 11.5, -14], \"maxs\": [-7, 13.5, -12] },\n"
  "    { \"zone\": \"engine\", \"mins\": [-9, -13.5, -14], \"maxs\": [-7, -11.5, -12] },\n"
  "    { \"zone\": \"engine\", \"mins\": [-63, -1, -15.5], \"maxs\": [-61, 1, -13.5] },\n"
  "    { \"zone\": \"engine\", \"mins\": [-61, 8, -10], \"maxs\": [-59, 10, -8] },\n"
  "    { \"zone\": \"engine\", \"mins\": [-61, -10, -10], \"maxs\": [-59, -8, -8] },\n"
  "    { \"zone\": \"elevator\", \"mins\": [-99, -12, -2], \"maxs\": [-80, 12, 2] },\n"
  "    { \"zone\": \"rudder\", \"mins\": [-99, -2, 2], \"maxs\": [-80, 2, 12.5] },\n"
  "    { \"zone\": \"gas\", \"mins\": [-99, -11.95, -11.95], \"maxs\": [99, 11.95, 11.95] }\n"
  "  ]\n"
  "}\n";

static const char testAirshipEngineFile[] =
  "{\n"
  "  \"title\": \"Maybach HSLu\",\n"
  "  \"type\": \"inline\",\n"
  "  \"rpm\": 1400,\n"
  "  \"rpmMax\": 1500,\n"
  "  \"temperatureMin\": 60,\n"
  "  \"temperatureMax\": 85,\n"
  "  \"autoMixture\": true,\n"
  "  \"heat\": 1.5,\n"
  "  \"cooling\": 0.00856,\n"
  "  \"airflow\": 1.92,\n"
  "  \"fuelBurn\": 0.42,\n"
  "  \"sound\": {\n"
  "    \"running\": { \"sample\": \"aircraft/spad-s7/running\", \"offset\": 0, \"factor\": 0.00066, \"min\": 0, \"max\": 2 },\n"
  "    \"idle\": { \"sample\": \"aircraft/spad-s7/slowrunning\", \"offset\": 0, \"factor\": 0.0006, \"min\": 0.4, \"max\": 3 },\n"
  "    \"crossing\": 1000\n"
  "  }\n"
  "}\n";

#define TEST_AIRSHIP_PATH "models/aircraft/zeppelin-l30/aircraft.json"
#define TEST_AIRSHIP_ENGINE_PATH "engines/maybach-hslu.json"

/**
 * @brief The file's contents, from aces-data if it has it, else the test's own for the L 30.
 */
static int64_t Test_LoadFile(const char *filename, void **buffer) {

  const int64_t length = Fs_Load(filename, buffer);
  if (length >= 0) {
    return length;
  }

  const char *own = !strcmp(filename, TEST_AIRSHIP_PATH) ? testAirshipFile : !strcmp(filename, TEST_AIRSHIP_ENGINE_PATH) ? testAirshipEngineFile : NULL;
  if (own) {
    *buffer = (void *) own;
    return (int64_t) strlen(own);
  }

  return length;
}

static void Test_FreeFile(void *buffer) {

  if (buffer != testAirshipFile && buffer != testAirshipEngineFile) {
    Fs_Free(buffer);
  }
}

typedef struct {
  FsEnumerator func;
  void *data;
  bool found;
} Test_Enumeration;

static void Test_Enumerate_found(const char *path, void *data) {

  Test_Enumeration *e = data;

  if (e->func) {
    e->func(path, e->data);
  }

  // the L 30 is found by its own name
  if (strstr(path, "zeppelin-l30")) {
    e->found = true;
  }
}

/**
 * @brief Enumerates aces-data's files, and the L 30's, which it lacks.
 */
static void Test_EnumerateFiles(const char *pattern, FsEnumerator func, void *data) {

  Test_Enumeration e = { .func = func, .data = data };
  Fs_Enumerate(pattern, Test_Enumerate_found, &e);

  if (!e.found) {
    if (!strcmp(pattern, "models/aircraft/*")) {
      func("models/aircraft/zeppelin-l30", data);
    } else if (!strcmp(pattern, TEST_AIRSHIP_PATH)) {
      func(TEST_AIRSHIP_PATH, data);
    }
  }
}

/**
 * @see tests_aces.h
 */
bool Test_LoadAircraft(const char *data) {

  Mem_Init();
  Fs_Init(FS_NONE);
  Fs_AddToSearchPath(data);

  const PMoveFiles files = {
    .LoadFile = Test_LoadFile,
    .FreeFile = Test_FreeFile,
    .EnumerateFiles = Test_EnumerateFiles,
    .Warn = Com_Warn_,
  };

  static char found[MAX_AIRCRAFT][MAX_QPATH];
  const int32_t count = Pm_EnumerateAircraft(&files, found);

  const char *names[MAX_AIRCRAFT];
  for (int32_t i = 0; i < count; i++) {
    names[i] = found[i];
  }

  return count > 0 && Pm_LoadAircraft(names, count, &files, NULL) == count;
}
