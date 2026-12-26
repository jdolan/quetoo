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

#include "cg_aces_units.h"

#define METERS_PER_MILE 1609.344f
#define METERS_PER_YARD .9144f
#define METERS_PER_FOOT .3048f
#define LITERS_PER_GALLON 4.54609f

/**
 * @see cg_aces_units.h
 */
const char *Cg_SpeedText(float speed, bool imperial) {
  return imperial ? va("%d mph", (int32_t) lroundf(speed * 3600.f / METERS_PER_MILE))
                  : va("%d km/h", (int32_t) lroundf(speed * 3.6f));
}

/**
 * @see cg_aces_units.h
 */
const char *Cg_HeightText(float height, bool imperial) {
  return imperial ? va("%d ft", (int32_t) lroundf(height / METERS_PER_FOOT))
                  : va("%d m", (int32_t) lroundf(height));
}

/**
 * @see cg_aces_units.h
 */
const char *Cg_DistanceText(float distance, bool imperial) {

  if (imperial) {
    return distance < METERS_PER_MILE * .5f ? va("%d yd", (int32_t) lroundf(distance / METERS_PER_YARD))
                                            : va("%.1f mi", distance / METERS_PER_MILE);
  }

  return distance < 1000.f ? va("%d m", (int32_t) lroundf(distance)) : va("%.1f km", distance / 1000.f);
}

/**
 * @see cg_aces_units.h
 */
const char *Cg_FuelText(float fuel, bool imperial) {
  return imperial ? va("%d gal", (int32_t) (fuel / LITERS_PER_GALLON)) : va("%d L", (int32_t) fuel);
}

/**
 * @see cg_aces_units.h
 */
const char *Cg_TemperatureText(float temperature, bool imperial) {
  return imperial ? va("%d\u00b0F", (int32_t) lroundf(temperature * 1.8f + 32.f))
                  : va("%d\u00b0C", (int32_t) lroundf(temperature));
}
