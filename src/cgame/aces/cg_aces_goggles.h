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

#include "shared/shared.h"

/**
 * @file
 * @brief What the pilot sees their flight through: the red of their wounds, which deepens with each
 * and never lifts while they fly, and the oil that a hurt engine throws onto their goggles, which the
 * wind wipes away. `GogglesView` draws them by these curves, which use nothing of the client game's,
 * so that `check_aces` links them.
 */

/**
 * @brief The width and the height, in pixels, of a painting of oil as `Cg_OilSpatter` paints it, a
 * zoomed-in region of which is drawn over the whole view.
 */
#define CG_OIL_WIDTH 960
#define CG_OIL_HEIGHT 540

/**
 * @brief The layers of oil, each painted on its own, which land on the goggles each on its own, so
 * that what is on them at any moment is a mix of their own: a film of it that the wind smears, with
 * the streaks it draws out; splashes of drops, where the engine threw a gout of it; and a spray of
 * drops and a fine mist of it everywhere.
 */
typedef enum {
  CG_OIL_FILM,
  CG_OIL_SPLASH,
  CG_OIL_SPRAY,
  CG_OIL_LAYERS
} CGameOilLayer;

/**
 * @brief A region of a painting of oil, in its pixels, from its top left.
 */
typedef struct {
  int32_t x, y, w, h;
} CGameOilRegion;

/**
 * @param wound How badly the pilot is wounded, from 0, unhurt, to 1, dead: the share of the stick and
 * the rudder that their wounds have taken from them.
 * @return The alpha, from 0 to 1, at which the red of their wounds is drawn about the edges of the
 * view: none while they are unhurt, plainly from the first wound, and more heavily as their wounds
 * take more of the stick from them.
 */
float Cg_WoundVignette(float wound);

/**
 * @param wound As `Cg_WoundVignette`.
 * @return The alpha, from 0 to 1, of the red haze over the whole view, which a grievous wound adds:
 * none until they have lost half of the stick, and a little more as they lose the rest.
 */
float Cg_WoundHaze(float wound);

/**
 * @param engine The engine's health, from 0 to 1.
 * @return How badly the engine leaks oil, from 0, not at all, to 1: none while it is whole or nearly,
 * and the worse the more it is hurt.
 */
float Cg_OilLeak(float engine);

/**
 * @param leak How badly the engine leaks, as `Cg_OilLeak`.
 * @return The mean time, in milliseconds, between the spatters of oil that the engine throws onto the
 * pilot's goggles: some seconds while it leaks a little, and half of one as it leaks its worst.
 */
uint32_t Cg_OilInterval(float leak);

/**
 * @param leak How badly the engine leaks, as `Cg_OilLeak`.
 * @return How thickly, as the alpha it lands at, a spatter of oil coats the goggles.
 */
float Cg_OilThickness(float leak);

/**
 * @param speed The speed of the air past the aircraft, in metres per second.
 * @return The time, in milliseconds, in which the wind wipes a spatter of oil away: a second or so at
 * speed, and longer in the slipstream alone.
 */
uint32_t Cg_OilWipe(float speed);

/**
 * @param elapsed The milliseconds since the spatter landed.
 * @param thickness How thickly it landed, as `Cg_OilThickness`.
 * @param wipe The milliseconds that the wind takes to wipe it away, as `Cg_OilWipe`.
 * @return The alpha at which the spatter is drawn: it lands at once, clings a moment, and is wiped
 * away, until none is left.
 */
float Cg_OilAlpha(uint32_t elapsed, float thickness, uint32_t wipe);

/**
 * @brief Paints a layer of oil, of the seed's own pattern, into the pixels: castor oil and burnt oil,
 * amber, brown and black, smeared by the wind, or in drops drawn out away from the middle of the
 * view, thicker toward its foot, where the engine throws it from.
 * @param pixels The pixels, `width` by `height`, four bytes each, red, green, blue and alpha, in rows
 * of `pitch` bytes.
 */
void Cg_OilSpatter(uint8_t *pixels, int32_t width, int32_t height, int32_t pitch, CGameOilLayer layer, uint32_t seed);

/**
 * @param width The painting's width, in pixels.
 * @param height Its height.
 * @param aspect The view's width over its height, which the region takes, so that the drops are
 * round however wide the view is.
 * @param zoom How far the view is zoomed in on the painting: at 1, it shows as much of it as its
 * shape allows, and at 2, half as wide a region.
 * @param x Where the region lies across the painting, from 0, at its left, to 1, at its right.
 * @param y Where it lies down the painting, from 0, at its top, to 1, at its foot.
 * @param run How far the wind has run the oil, from 0, as it lands, to 1, as the last of it is
 * wiped away: the region narrows about its middle, so that the oil runs out from the middle of the
 * view as it thins.
 * @return The region of the painting that the view shows of a spatter.
 */
CGameOilRegion Cg_OilRegion(int32_t width, int32_t height, float aspect, float zoom, float x, float y, float run);
