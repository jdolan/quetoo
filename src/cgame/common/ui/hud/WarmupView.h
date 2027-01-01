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

#include <ObjectivelyMVC/Text.h>

/**
 * @file
 * @brief The warmup of a match, and the countdown to its start.
 */

typedef struct WarmupView WarmupView;
typedef struct WarmupViewInterface WarmupViewInterface;

/**
 * @brief The warmup of a match, with how to get ready for it, and the countdown to its start
 * (`STAT_WARMUP`). Hidden otherwise.
 * @details It carries the class name `countdown` while it counts down, and as the match starts.
 * @extends Text
 */
struct WarmupView {

  /**
   * @brief The superclass.
   */
  Text text;

  /**
   * @brief The interface type.
   * @protected
   */
  WarmupViewInterface *interface[0];
};

struct WarmupViewInterface {

  /**
   * @brief The superclass interface.
   */
  TextInterface textInterface;
};

CGAME_EXPORT Class *_WarmupView(void);
