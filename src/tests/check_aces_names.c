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
#include "cg_aces_names.h"

/**
 * @file
 * @brief The pilots' names in the HUD's text, in the colors of friend and foe: the notify lines, the
 * chat, whom the camera follows, who speaks and who called a vote.
 */

/**
 * @return The text with the names tinted, in a buffer of the size.
 */
static const char *Test_TintNames(const char *text, const CGameNameTint *names, size_t count, size_t size) {

  static char out[MAX_STRING_CHARS];
  ck_assert_uint_le(size, sizeof(out));

  memset(out, 'x', sizeof(out));
  Cg_TintNames(text, names, count, out, size);

  return out;
}

/**
 * @brief A friend's name is blue and a foe's red, and the text after each takes the color it had.
 */
START_TEST(check_Aces_TintNames) {

  const CGameNameTint names[] = {
    { .name = "Bob", .color = ESC_COLOR_BLUE },
    { .name = "Al", .color = ESC_COLOR_RED },
  };

  ck_assert_str_eq(Test_TintNames("^7Bob was shot down by Al", names, 2, MAX_STRING_CHARS),
                   "^7^4Bob^7 was shot down by ^1Al^7");

  // a pilot's own colors are not drawn, and the color of the text before them is drawn after
  const CGameNameTint colored[] = {
    { .name = "^1B^2ob", .color = ESC_COLOR_BLUE },
    { .name = "^3Jay", .color = ESC_COLOR_RED },
  };

  ck_assert_str_eq(Test_TintNames("^7^1B^2ob joined", colored, 2, MAX_STRING_CHARS), "^7^4Bob^7 joined");
  ck_assert_str_eq(Test_TintNames("^2^3Jay called a vote", colored, 2, MAX_STRING_CHARS), "^2^1Jay^2 called a vote");

  // text with no color of its own before a name takes the default after it
  ck_assert_str_eq(Test_TintNames("Bob, Al", names, 2, MAX_STRING_CHARS), "^4Bob^7, ^1Al^7");

  // a name of no color is drawn in the text's, without its own
  const CGameNameTint neutral[] = {
    { .name = "^1Bob", .color = -1 },
  };

  ck_assert_str_eq(Test_TintNames("^7^1Bob joined", neutral, 1, MAX_STRING_CHARS), "^7Bob joined");
  ck_assert_str_eq(Test_TintNames("^2Bob^7: hello", neutral, 1, MAX_STRING_CHARS), "^2Bob^7: hello");

} END_TEST

/**
 * @brief A bot's name is found however its prefix is colored, as the server colors it by its team,
 * and the longest name that reads is found, not one that it begins with.
 */
START_TEST(check_Aces_TintNamesBots) {

  const CGameNameTint names[] = {
    { .name = "^0[^4BOT^0] ^7Baron", .color = ESC_COLOR_RED },
    { .name = "^0[^4BOT^0] ^7Baron 2", .color = ESC_COLOR_BLUE },
  };

  ck_assert_str_eq(Test_TintNames("^7^0[^1BOT^0] ^7Baron^2: hi", names, 2, MAX_STRING_CHARS),
                   "^7^1[BOT] Baron^7^2: hi");

  ck_assert_str_eq(Test_TintNames("^7^0[^4BOT^0] ^7Baron 2 was shot down by ^0[^4BOT^0] ^7Baron", names, 2, MAX_STRING_CHARS),
                   "^7^4[BOT] Baron 2^7 was shot down by ^1[BOT] Baron^7");

} END_TEST

/**
 * @brief A name is not found within a word, nor within an icon, nor where it does not read.
 */
START_TEST(check_Aces_TintNamesWords) {

  const CGameNameTint names[] = {
    { .name = "Al", .color = ESC_COLOR_RED },
    { .name = "death", .color = ESC_COLOR_RED },
    { .name = "", .color = ESC_COLOR_RED },
    { .name = NULL, .color = ESC_COLOR_RED },
  };

  ck_assert_str_eq(Test_TintNames("Also Al, Sal and Alan", names, 4, MAX_STRING_CHARS),
                   "Also ^1Al^7, Sal and Alan");

  ck_assert_str_eq(Test_TintNames("^7Al fell :death:", names, 4, MAX_STRING_CHARS), "^7^1Al^7 fell :death:");

  ck_assert_str_eq(Test_TintNames("A^1l", names, 4, MAX_STRING_CHARS), "^1Al^7");

  ck_assert_str_eq(Test_TintNames("", names, 4, MAX_STRING_CHARS), "");
  ck_assert_str_eq(Test_TintNames("no one", NULL, 0, MAX_STRING_CHARS), "no one");

} END_TEST

/**
 * @brief Text that does not fit is cut, and never within a color escape or a name.
 */
START_TEST(check_Aces_TintNamesCut) {

  const CGameNameTint names[] = {
    { .name = "Bob", .color = ESC_COLOR_BLUE },
  };

  ck_assert_str_eq(Test_TintNames("^7Bob joined", names, 1, 6), "^7");
  ck_assert_str_eq(Test_TintNames("^7Bob joined", names, 1, 9), "^7");
  ck_assert_str_eq(Test_TintNames("^7Bob joined", names, 1, 10), "^7^4Bob^7");
  ck_assert_str_eq(Test_TintNames("^7Bob joined", names, 1, 12), "^7^4Bob^7 j");
  ck_assert_str_eq(Test_TintNames("^7Bob joined", names, 1, 3), "^7");
  ck_assert_str_eq(Test_TintNames("^7Bob joined", names, 1, 2), "");
  ck_assert_str_eq(Test_TintNames("joined", names, 1, 1), "");

} END_TEST

/**
 * @see tests_aces.h
 */
void Test_AddNamesTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_TintNames);
  tcase_add_test(tcase, check_Aces_TintNamesBots);
  tcase_add_test(tcase, check_Aces_TintNamesWords);
  tcase_add_test(tcase, check_Aces_TintNamesCut);
}
