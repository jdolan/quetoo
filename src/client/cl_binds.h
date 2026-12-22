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

/**
 * @brief The binds the engine owns, ahead of the product's config. The client game binds the rest,
 * with `Cg_BindKeys`, once it has loaded.
 */
static const char *DEFAULT_BINDS =
    "bind f9 record\n"
    "bind f10 stop\n"
    "bind f11 \"r_screenshot view\"\n"
    "bind f12 r_screenshot\n"

    // a gamepad moves and looks; the client game binds its buttons
    "bindAxis gamepad leftx moveRight deadzone 0.15\n"
    "bindAxis gamepad lefty moveForward deadzone 0.15 invert 1\n"
    "bindAxis gamepad rightx lookYaw deadzone 0.1 curve 2\n"
    "bindAxis gamepad righty lookPitch deadzone 0.1 curve 2\n";

/**
 * @brief The binds that follow the product's config, so that they are guaranteed to work.
 */
static const char *CONSOLE_BINDS =
    "bind ` cl_toggleConsole\n"
    "bind f8 cl_toggleConsole\n";
