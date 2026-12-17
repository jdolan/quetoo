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

#pragma once

#include <check.h>

#include "common/common.h"

/**
 * @brief The game directory fixtures select, so that anything a test writes
 * lands in its own user directory rather than the player's.
 */
#define TEST_GAME "tests"

/**
 * @brief A cvar that a test stands in for one that its subsystem would have registered, and the
 * cvar it replaced.
 */
typedef struct {
  Cvar **variable;
  Cvar *previous;
  Cvar stub;
} TestCvarStub;

int Test_Run(Suite *suite);

/**
 * @brief Points the cvar at a stub of the given value, which the test may change through `stub`.
 */
void Test_StubCvar(TestCvarStub *stub, Cvar **variable, float value);

/**
 * @brief Points the cvar back at the one that `Test_StubCvar` replaced.
 */
void Test_RestoreCvar(TestCvarStub *stub);

void Test_Init(int32_t argc, char **argv);
void Test_Shutdown(void);
