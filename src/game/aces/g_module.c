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

#include "g_local.h"

/**
 * @brief Aces reads a unit as a metre. A WW1 fighter cruises at 100 mph, 44.7 m/s.
 */
#define ACES_SPEED 44.7f

/**
 * @brief Earth's gravity, to the nearest metre per second squared, since gravity is an integer.
 */
#define ACES_GRAVITY 10

/**
 * @brief A Sopwith Camel: 5.7 m long, 8.5 m in span and 2.6 m high.
 */
static const Box3 ACES_BOUNDS = {
  .mins = { { -2.85f, -4.25f, -1.3f } },
  .maxs = { {  2.85f,  4.25f,  1.3f } }
};

static struct {
  GamePrepareMoveHook PrepareMove;
} previous;

static bool installed;

/**
 * @brief Moves the client at the size of a WW1 fighter. A spectator flies at its speed.
 */
static void G_PrepareMove_Aces(GameClient *cl, PMove *pm) {

  previous.PrepareMove(cl, pm);

  PMoveParams *params = &pm->s.params;

  params->gravity = ACES_GRAVITY;

  params->speedGround = ACES_SPEED;
  params->speedAir = ACES_SPEED;
  params->speedSpectator = ACES_SPEED;

  // friction acts on no less than the stop speed, which at its default of 100 outweighs all the
  // acceleration that a top speed of 44.7 allows; it keeps the default's proportion to top speed
  params->speedStop = ACES_SPEED * PM_SPEED_STOP / PM_SPEED_RUN;

  params->bounds = ACES_BOUNDS;
  params->boundsDucked = ACES_BOUNDS;
  params->boundsDead = ACES_BOUNDS;
}

/**
 * @brief An aircraft is seen at the angles it flies at, through any loop or roll.
 */
static void G_ClientWorldAngles_Aces(GameClient *cl) {
  cl->entity->s.angles = cl->angles;
}

/**
 * @brief Module initialization and hook registration.
 */
void G_Module_Init(void) {

  // G_Init runs on every server initialization, and the module is not always
  // unloaded in between, so installing twice would point previous at ourselves.
  if (!installed) {
    installed = true;

    previous.PrepareMove = G_PrepareMove;
    G_PrepareMove = G_PrepareMove_Aces;

    G_ClientWorldAngles = G_ClientWorldAngles_Aces;
  }
}

/**
 * @brief Module shutdown.
 */
void G_Module_Shutdown(void) {
}
