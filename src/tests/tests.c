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
 * @see tests.h
 */
void Test_WriteFile(const char *path, const char *content) {

  File *file = Fs_OpenWrite(path);
  ck_assert_msg(file != NULL, "Failed to open %s for writing", path);

  Fs_Print(file, "%s", content);
  Fs_Close(file);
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

  // a test keeps to a home of its own, beside it, and never reads or writes the user's own: their
  // log, their config and their downloads are left alone, unless the test gives its own -w
  static char home[MAX_OS_PATH];
  static char *args[64];

  bool given = false;
  int32_t count = 0;

  for (int32_t i = 0; i < argc && count < (int32_t) lengthof(args) - 2; i++) {
    if (!Str_Compare(argv[i], "-w") || !Str_Compare(argv[i], "--wpath")) {
      given = true;
    }
    args[count++] = argv[i];
  }

  if (!given) {
    char *cwd = SDL_GetCurrentDirectory();
    Str_Format(home, sizeof(home), "%stest-home", cwd ? cwd : "./");
    SDL_free(cwd);

    SDL_CreateDirectory(home);

    args[count++] = "-w";
    args[count++] = home;
  }

  Com_Init(count, args);
}

/**
 * @brief Shuts down testing facilities.
 */
void Test_Shutdown(void) {

}
