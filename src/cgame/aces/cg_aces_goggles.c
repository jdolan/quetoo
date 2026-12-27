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

#include "cg_aces_goggles.h"

/**
 * @brief The alpha of the red about the edges of the view at the first wound, and as the pilot dies;
 * and of the haze over the whole of it, from the wound at which it begins, at its thickest.
 */
#define CG_WOUND_VIGNETTE_MIN .2f
#define CG_WOUND_VIGNETTE_MAX .85f
#define CG_WOUND_HAZE_ONSET .5f
#define CG_WOUND_HAZE_MAX .25f

/**
 * @brief The engine's health below which it leaks oil, and at which it leaks its worst. A bullet
 * through it takes some hundredths of its health, so that one or two start it leaking, a little.
 */
#define CG_OIL_HEALTHY .97f
#define CG_OIL_WORST .25f

/**
 * @brief The raindrops that land on the goggles each second in a downpour at speed, the airspeed, in metres per
 * second, at which they land so, and the share of them that land with the aircraft at rest.
 */
#define CG_RAIN_SHOWER 45.f
#define CG_RAIN_SHOWER_SPEED 50.f
#define CG_RAIN_SHOWER_REST .15f

/**
 * @brief The air, in metres, that must pass the goggles to run the slowest raindrop off them, and the least and
 * the most milliseconds that it takes.
 */
#define CG_RAIN_WIPE_AIR 54.f
#define CG_RAIN_WIPE_MIN 900
#define CG_RAIN_WIPE_MAX 4500

/**
 * @brief The share of its rated speed, its speed at full throttle in level flight, that an engine must
 * turn at to throw any oil: one that has stopped, or only windmills, throws none.
 */
#define CG_OIL_TURNING .25f

/**
 * @brief The mean milliseconds between the spatters of an engine that leaks a little, and of one that
 * leaks its worst; and the thickness that each lands at. A spatter is one layer of oil, over a part
 * of the view, so that they land often, and no two alike.
 */
#define CG_OIL_INTERVAL_LEAST 8000.f
#define CG_OIL_INTERVAL_WORST 500.f
#define CG_OIL_THICKNESS_LEAST .5f
#define CG_OIL_THICKNESS_WORST .9f

/**
 * @brief The air, in metres, that must pass the goggles to wipe a spatter away, and the least and the
 * most milliseconds that it takes: the slipstream wipes it, slowly, where the aircraft is slow.
 */
#define CG_OIL_WIPE_AIR 60.f
#define CG_OIL_WIPE_MIN 1000
#define CG_OIL_WIPE_MAX 5000

/**
 * @brief The milliseconds a spatter takes to land.
 */
#define CG_OIL_LAND 60

/**
 * @brief How much further the view zooms in on a spatter as the wind runs it out, by the time the
 * last of it is wiped away.
 */
#define CG_OIL_RUN .15f

/**
 * @see cg_aces_goggles.h
 */
float Cg_WoundVignette(float wound) {

  if (wound <= 0.f) {
    return 0.f;
  }

  return Mixf(CG_WOUND_VIGNETTE_MIN, CG_WOUND_VIGNETTE_MAX, Clampf01(wound));
}

/**
 * @see cg_aces_goggles.h
 */
float Cg_WoundHaze(float wound) {

  const float t = Clampf01((wound - CG_WOUND_HAZE_ONSET) / (1.f - CG_WOUND_HAZE_ONSET));

  return CG_WOUND_HAZE_MAX * t * t * (3.f - 2.f * t);
}

/**
 * @see cg_aces_goggles.h
 */
float Cg_OilLeak(float engine) {
  return Clampf01((CG_OIL_HEALTHY - engine) / (CG_OIL_HEALTHY - CG_OIL_WORST));
}

/**
 * @see cg_aces_goggles.h
 */
bool Cg_OilTurning(float rpm) {
  return rpm > CG_OIL_TURNING;
}

/**
 * @see cg_aces_goggles.h
 */
float Cg_RainShower(float rain, float speed) {
  return CG_RAIN_SHOWER * Clampf01(rain) * Mixf(CG_RAIN_SHOWER_REST, 1.f, Clampf01(speed / CG_RAIN_SHOWER_SPEED));
}

/**
 * @see cg_aces_goggles.h
 */
uint32_t Cg_RainWipe(float speed) {

  const float wipe = 1000.f * CG_RAIN_WIPE_AIR / Maxf(speed, 1.f);

  return (uint32_t) Clampf(wipe, CG_RAIN_WIPE_MIN, CG_RAIN_WIPE_MAX);
}

/**
 * @see cg_aces_goggles.h
 */
uint32_t Cg_OilInterval(float leak) {
  return (uint32_t) lroundf(CG_OIL_INTERVAL_LEAST * powf(CG_OIL_INTERVAL_WORST / CG_OIL_INTERVAL_LEAST, Clampf01(leak)));
}

/**
 * @see cg_aces_goggles.h
 */
float Cg_OilThickness(float leak) {
  return Mixf(CG_OIL_THICKNESS_LEAST, CG_OIL_THICKNESS_WORST, Clampf01(leak));
}

/**
 * @see cg_aces_goggles.h
 */
uint32_t Cg_OilWipe(float speed) {

  const float wipe = 1000.f * CG_OIL_WIPE_AIR / Maxf(speed, 1.f);

  return (uint32_t) Clampf(wipe, CG_OIL_WIPE_MIN, CG_OIL_WIPE_MAX);
}

/**
 * @see cg_aces_goggles.h
 */
float Cg_OilAlpha(uint32_t elapsed, float thickness, uint32_t wipe) {

  if (elapsed < CG_OIL_LAND) {
    return thickness * elapsed / (float) CG_OIL_LAND;
  }

  const float t = (elapsed - CG_OIL_LAND) / (float) Maxi(wipe, 1);
  if (t >= 1.f) {
    return 0.f;
  }

  // it clings a moment, and goes, faster as the wind gets under it, until the last of it is gone
  return thickness * (1.f - t * t * (3.f - 2.f * t));
}

/**
 * @see cg_aces_goggles.h
 */
CGameOilRegion Cg_OilRegion(int32_t width, int32_t height, float aspect, float zoom, float x, float y, float run) {

  // the most of the painting that the view's shape allows, zoomed in on
  float w = width, h = height;
  if (aspect > w / h) {
    h = w / aspect;
  } else {
    w = h * aspect;
  }

  w /= Maxf(zoom, 1.f);
  h /= Maxf(zoom, 1.f);

  // it lies wholly within the painting as it lands, and narrows about its middle as the oil runs
  const float cx = .5f * w + Clampf01(x) * (width - w);
  const float cy = .5f * h + Clampf01(y) * (height - h);

  const float narrow = 1.f + CG_OIL_RUN * Clampf01(run);
  w /= narrow;
  h /= narrow;

  return (CGameOilRegion) {
    .x = (int32_t) lroundf(cx - .5f * w),
    .y = (int32_t) lroundf(cy - .5f * h),
    .w = Maxi(1, (int32_t) lroundf(w)),
    .h = Maxi(1, (int32_t) lroundf(h)),
  };
}
