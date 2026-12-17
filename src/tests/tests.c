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

#include "tests.h"

/**
 * @brief Runs the specified suite, returning the number of tests that failed.
 */
int32_t Test_Run(Suite *suite) {

  SRunner *runner = srunner_create(suite);

  srunner_run_all(runner, CK_VERBOSE);
  const int32_t failed = srunner_ntests_failed(runner);

  srunner_free(runner);
  return failed;
}

/**
 * @brief A floor at z = 0, and nothing else.
 */
CollisionTrace Test_TraceFloor(const Vec3 start, const Vec3 end, const Box3 bounds) {

  CollisionTrace trace = { .fraction = 1.f, .end = end };

  const float from = start.z + bounds.mins.z;
  const float to = end.z + bounds.mins.z;

  if (from < -.001f) {
    trace.startSolid = true;
    trace.allSolid = to < -.001f;
    trace.fraction = 0.f;
    trace.end = start;
    trace.plane.normal = Vec3_Up();
    trace.ent = TEST_GROUND_ENT;
  } else if (to < 0.f && to < from) {
    trace.fraction = from / (from - to);
    trace.end = Vec3_Mix(start, end, trace.fraction);
    trace.plane.normal = Vec3_Up();
    trace.ent = TEST_GROUND_ENT;
  }

  return trace;
}

/**
 * @brief Stands a cvar in for the one that a test's subsystem has not registered.
 */
void Test_StubCvar(TestCvarStub *stub, Cvar **variable, float value) {

  stub->variable = variable;
  stub->previous = *variable;
  stub->stub = (Cvar) { .integer = (int32_t) value, .value = value };

  *variable = &stub->stub;
}

/**
 * @brief Restores the cvar that a stub stood in for.
 */
void Test_RestoreCvar(TestCvarStub *stub) {

  *stub->variable = stub->previous;
}

/**
 * @brief Initializes testing facilities.
 */
void Test_Init(int32_t argc, char **argv) {

  memset(&quetoo, 0, sizeof(quetoo));

  Com_Init(argc, argv);
}

/**
 * @brief Shuts down testing facilities.
 */
void Test_Shutdown(void) {

}
