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

#include "cg_aces_units.h"

/**
 * @file
 * @brief The measures that the player reads, in metric and in imperial units.
 */

/**
 * @brief Each measure is converted, and named by its unit.
 */
START_TEST(check_Aces_Units) {

  ck_assert_str_eq(Cg_SpeedText(50.f, false), "180 km/h");
  ck_assert_str_eq(Cg_SpeedText(50.f, true), "112 mph");

  ck_assert_str_eq(Cg_HeightText(3000.f, false), "3000 m");
  ck_assert_str_eq(Cg_HeightText(3000.f, true), "9843 ft");
  ck_assert_str_eq(Cg_HeightText(-10.f, true), "-33 ft");

  ck_assert_str_eq(Cg_FuelText(100.f, false), "100 L");
  ck_assert_str_eq(Cg_FuelText(100.f, true), "21 gal");

  ck_assert_str_eq(Cg_TemperatureText(100.f, false), "100\u00b0C");
  ck_assert_str_eq(Cg_TemperatureText(100.f, true), "212\u00b0F");

} END_TEST

/**
 * @brief A distance takes the larger unit from where the smaller has too many digits to read at a glance.
 */
START_TEST(check_Aces_UnitsDistance) {

  ck_assert_str_eq(Cg_DistanceText(999.f, false), "999 m");
  ck_assert_str_eq(Cg_DistanceText(1000.f, false), "1.0 km");

  ck_assert_str_eq(Cg_DistanceText(100.f, true), "109 yd");
  ck_assert_str_eq(Cg_DistanceText(800.f, true), "875 yd");
  ck_assert_str_eq(Cg_DistanceText(805.f, true), "0.5 mi");
  ck_assert_str_eq(Cg_DistanceText(1609.344f, true), "1.0 mi");

} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddUnitsTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_Units);
  tcase_add_test(tcase, check_Aces_UnitsDistance);
}
