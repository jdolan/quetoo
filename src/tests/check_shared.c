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

#include <check.h>
#include <unistd.h>

#include "shared/shared.h"

START_TEST(check_Sound_Attenuation) {

  // the default scale is exactly 1, so Quetoo's sounds are as they always were
  ck_assert_float_eq(Sound_DistanceScale(0.f), 1.f);
  ck_assert_float_eq(Sound_DistanceScale(UNITS_PER_METRE), 1.f);
  ck_assert_float_eq(SOUND_REFERENCE_DISTANCE * Sound_DistanceScale(UNITS_PER_METRE), 256.f);
  ck_assert_float_eq(SOUND_MAX_DISTANCE * Sound_DistanceScale(UNITS_PER_METRE), 2048.f);

  // Quetoo: full within 256 units, half at 1152, silent at 2048
  ck_assert_float_eq(Sound_Attenuation(100.f, 256.f, 2048.f), 1.f);
  ck_assert_float_eq_tol(Sound_Attenuation(1152.f, 256.f, 2048.f), .5f, 1e-6f);
  ck_assert_float_eq(Sound_Attenuation(2048.f, 256.f, 2048.f), 0.f);
  ck_assert_float_eq(Sound_Attenuation(9999.f, 256.f, 2048.f), 0.f);

  // aces, a metre to a unit: the same 6.5 m, 29.3 m and 52 m
  const float scale = Sound_DistanceScale(1.f);
  const float ref = SOUND_REFERENCE_DISTANCE * scale, max = SOUND_MAX_DISTANCE * scale;

  ck_assert_float_eq_tol(ref, 6.502f, 1e-3f);
  ck_assert_float_eq_tol(max, 52.019f, 1e-3f);
  ck_assert_float_eq_tol(Sound_Attenuation(ref + (max - ref) * .5f, ref, max), .5f, 1e-6f);
  ck_assert_float_eq_tol((ref + max) * .5f, 29.26f, 1e-2f);

  // an aircraft 500 m away, which the old distances left at 0.86, is silent
  ck_assert_float_eq_tol(Sound_Attenuation(500.f, SOUND_REFERENCE_DISTANCE, SOUND_MAX_DISTANCE), .8638f, 1e-3f);
  ck_assert_float_eq(Sound_Attenuation(500.f, ref, max), 0.f);

  // and every distance is the same fraction of its range as in Quetoo's own world
  ck_assert_float_eq_tol(Sound_Attenuation(20.f * UNITS_PER_METRE, 256.f, 2048.f),
                         Sound_Attenuation(20.f, ref, max), 1e-5f);

} END_TEST

START_TEST(check_Sound_Ambient) {

  const SoundAmbient bed = {
    .volume = .5f, .ceiling = 100.f, .timed = true, .sunMin = -4.f, .sunMax = 100.f, .fade = 8.f, .rain = .25f, .snow = .1f
  };
  SoundAmbientListener l = { .elevation = 45.f };

  // by day, on the ground, in full
  ck_assert_float_eq_tol(Sound_AmbientGain(&bed, &l), .5f, 1e-6f);

  // fading out with height: gone by the ceiling, and quiet well before it
  l.height = 50.f;
  ck_assert_float_eq_tol(Sound_AmbientGain(&bed, &l), .25f, 1e-6f);
  l.height = 100.f;
  ck_assert_float_eq(Sound_AmbientGain(&bed, &l), 0.f);
  l.height = 400.f;
  ck_assert_float_eq(Sound_AmbientGain(&bed, &l), 0.f);
  l.height = 0.f;

  // its window: half at its edge, none below the fade
  l.elevation = -4.f;
  ck_assert_float_eq_tol(Sound_AmbientGain(&bed, &l), .25f, 1e-6f);
  l.elevation = -8.f;
  ck_assert_float_eq(Sound_AmbientGain(&bed, &l), 0.f);
  l.elevation = 0.f;
  ck_assert_float_eq_tol(Sound_AmbientGain(&bed, &l), .5f, 1e-6f);
  l.elevation = 45.f;

  // the weather: rain quiets it to its share, snow to its own, and the two together
  l.rain = 1.f;
  ck_assert_float_eq_tol(Sound_AmbientGain(&bed, &l), .125f, 1e-6f);
  l.rain = .5f;
  ck_assert_float_eq_tol(Sound_AmbientGain(&bed, &l), .5f * .625f, 1e-6f);
  l.rain = 0.f;
  l.snow = 1.f;
  ck_assert_float_eq_tol(Sound_AmbientGain(&bed, &l), .05f, 1e-6f);

  // the night is the other window, and no sound with no window is silent at any hour
  const SoundAmbient night = { .volume = 1.f, .timed = true, .sunMin = -90.f, .sunMax = 0.f, .fade = 8.f, .rain = 1.f, .snow = 1.f };
  l = (SoundAmbientListener) { .elevation = -30.f };
  ck_assert_float_eq_tol(Sound_AmbientGain(&night, &l), 1.f, 1e-6f);
  l.elevation = 0.f;
  ck_assert_float_eq_tol(Sound_AmbientGain(&night, &l), .5f, 1e-6f);
  l.elevation = 20.f;
  ck_assert_float_eq(Sound_AmbientGain(&night, &l), 0.f);

  const SoundAmbient always = { .volume = 1.f, .rain = 1.f, .snow = 1.f };
  l.elevation = -90.f;
  ck_assert_float_eq(Sound_AmbientGain(&always, &l), 1.f);

  // a placed sound is heard in full within a quarter of its radius and gone at it
  const SoundAmbient water = { .volume = .9f, .radius = 450.f, .rain = 1.f, .snow = 1.f };
  l = (SoundAmbientListener) { .distance = 100.f };
  ck_assert_float_eq_tol(Sound_AmbientGain(&water, &l), .9f, 1e-6f);
  l.distance = 450.f;
  ck_assert_float_eq(Sound_AmbientGain(&water, &l), 0.f);
  l.distance = 281.25f;
  ck_assert_float_eq_tol(Sound_AmbientGain(&water, &l), .45f, 1e-5f);

} END_TEST

START_TEST(check_StrIsEmoji) {

  ck_assert(StrIsEmoji(":smile:"));
  ck_assert(StrIsEmoji(":thumbs-up_2:"));
  ck_assert(!StrIsEmoji(":smile"));
  ck_assert(!StrIsEmoji("smile:"));
  ck_assert(!StrIsEmoji(":1st:"));
  ck_assert(!StrIsEmoji(NULL));

  // an unterminated escape at the end of a string must not read past its end, where this one finds
  // the colon that follows the string's terminator
  const char overrun[] = { ':', 'a', 'b', 'c', '\0', ':', '\0' };
  ck_assert(!StrIsEmoji(overrun));
} END_TEST

START_TEST(check_Str_HasToken) {
  ck_assert(Str_HasToken("dm ctf race", "dm"));
  ck_assert(Str_HasToken("dm ctf race", "ctf"));
  ck_assert(Str_HasToken("dm ctf race", "race"));
  ck_assert(Str_HasToken("  dm\tctf\n", "ctf"));
  ck_assert(!Str_HasToken("tdm", "dm"));
  ck_assert(!Str_HasToken("dm", "tdm"));
  ck_assert(!Str_HasToken("dm ctf", "dm ctf"));
  ck_assert(!Str_HasToken("dm ", ""));
  ck_assert(!Str_HasToken("", "dm"));
  ck_assert(!Str_HasToken(NULL, "dm"));
  ck_assert(!Str_HasToken("dm", NULL));
} END_TEST

START_TEST(check_Str_KeyModifiers) {
  int32_t mods;
  char out[32];

  ck_assert_str_eq(Str_ParseKeyModifiers("ctrl+alt+shift+x", &mods), "x");
  ck_assert_int_eq(mods, KEY_MOD_CTRL | KEY_MOD_ALT | KEY_MOD_SHIFT);
  Str_FormatKeyModifiers(mods, out, sizeof(out));
  ck_assert_str_eq(out, "ctrl+alt+shift+");

  // case and order do not matter, and the key keeps its own case
  ck_assert_str_eq(Str_ParseKeyModifiers("Shift+M", &mods), "M");
  ck_assert_int_eq(mods, KEY_MOD_SHIFT);
  ck_assert_str_eq(Str_ParseKeyModifiers("ALT+Shift+F1", &mods), "F1");
  Str_FormatKeyModifiers(mods, out, sizeof(out));
  ck_assert_str_eq(out, "alt+shift+");

  // a key whose name has a plus, or that is a plus, is not a modifier
  ck_assert_str_eq(Str_ParseKeyModifiers("Keypad +", &mods), "Keypad +");
  ck_assert_int_eq(mods, 0);
  ck_assert_str_eq(Str_ParseKeyModifiers("shift++", &mods), "+");
  ck_assert_int_eq(mods, KEY_MOD_SHIFT);
  ck_assert_str_eq(Str_ParseKeyModifiers("ctrl+", &mods), "");
  ck_assert_str_eq(Str_ParseKeyModifiers("=", &mods), "=");
  Str_FormatKeyModifiers(0, out, sizeof(out));
  ck_assert_str_eq(out, "");
} END_TEST

START_TEST(check_Parse_Token_overrun) {

  Parser parser = Parse_Init("\"abcdefghijklmnop\" next", PARSER_NO_COMMENTS);

  char token[8];
  memset(token, 'z', sizeof(token));

  ck_assert(Parse_Token(&parser, PARSE_DEFAULT | PARSE_ALLOW_OVERRUN, token, sizeof(token)));
  ck_assert_str_eq(token, "abcdefg");

  ck_assert(Parse_Token(&parser, PARSE_DEFAULT | PARSE_ALLOW_OVERRUN, token, sizeof(token)));
  ck_assert_str_eq(token, "next");

} END_TEST

START_TEST(check_InfoString_Get) {
  const char *info =
    "\\g_gameplayMode\\deathmatch"
    "\\g_movementMode\\quetoo"
    "\\sv_guid\\57491bc7-1480-41e0-836d-31bc08e1b2d5"
    "\\sv_map\\pits"
    "\\sv_maxClients\\16"
    "\\g_motd\\";

  char value[MAX_INFO_STRING_VALUE];

  ck_assert_int_eq(InfoString_Get(info, "sv_map", value, sizeof(value)), 4);
  ck_assert_str_eq(value, "pits");

  // a key whose name is a prefix of another must not match it
  ck_assert_int_eq(InfoString_Get(info, "sv_maxClients", value, sizeof(value)), 2);
  ck_assert_str_eq(value, "16");

  // a key present with an empty value is distinct from a key that is absent
  ck_assert_int_eq(InfoString_Get(info, "g_motd", value, sizeof(value)), 0);
  ck_assert_str_eq(value, "");

  ck_assert_int_eq(InfoString_Get(info, "sv_hostname", value, sizeof(value)), -1);
  ck_assert_str_eq(value, "");

  // the result is not invalidated by any number of later lookups
  char guid[MAX_INFO_STRING_VALUE];
  ck_assert_int_eq(InfoString_Get(info, "sv_guid", guid, sizeof(guid)), 36);
  InfoString_Get(info, "g_gameplayMode", value, sizeof(value));
  InfoString_Get(info, "g_movementMode", value, sizeof(value));
  InfoString_Get(info, "sv_maxClients", value, sizeof(value));
  ck_assert_str_eq(guid, "57491bc7-1480-41e0-836d-31bc08e1b2d5");

  // the value is truncated to the buffer, and always terminated
  char small[5];
  ck_assert_int_eq(InfoString_Get(info, "sv_guid", small, sizeof(small)), 4);
  ck_assert_str_eq(small, "5749");
} END_TEST

/**
 * @brief A path is copied without its extension, and one too long for the buffer is cut short to fit
 * rather than written past it: a map once named three models in one key, 122 characters, and its
 * client's stack was smashed loading them.
 */
START_TEST(check_StripExtension) {

  char out[MAX_QPATH];

  StripExtension("models/mapobjects/grass/grass1/grass1.obj", out, sizeof(out));
  ck_assert_str_eq(out, "models/mapobjects/grass/grass1/grass1");

  StripExtension("maps/edge", out, sizeof(out));
  ck_assert_str_eq(out, "maps/edge");

  char same[] = "maps/edge.bsp";
  StripExtension(same, same, sizeof(same));
  ck_assert_str_eq(same, "maps/edge");

  struct {
    char out[16];
    char guard[16];
  } small;
  memset(&small, 'g', sizeof(small));

  StripExtension("models/mapobjects/grass/grass1/grass1.obj models/mapobjects/grass/grass2/grass2.obj", small.out, sizeof(small.out));
  ck_assert_int_eq((int32_t) strlen(small.out), 15);
  for (size_t i = 0; i < sizeof(small.guard); i++) {
    ck_assert_int_eq(small.guard[i], 'g');
  }

  out[0] = 'x';
  StripExtension("maps/edge.bsp", out, 0);
  ck_assert_int_eq(out[0], 'x');
} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  TCase *tcase = tcase_create("check_shared");
  tcase_add_test(tcase, check_Sound_Attenuation);
  tcase_add_test(tcase, check_Sound_Ambient);
  tcase_add_test(tcase, check_StrIsEmoji);
  tcase_add_test(tcase, check_Str_HasToken);
  tcase_add_test(tcase, check_InfoString_Get);
  tcase_add_test(tcase, check_Str_KeyModifiers);
  tcase_add_test(tcase, check_Parse_Token_overrun);
  tcase_add_test(tcase, check_StripExtension);

  Suite *suite = suite_create("check_shared");
  suite_add_tcase(suite, tcase);

  SRunner *runner = srunner_create(suite);

  srunner_run_all(runner, CK_VERBOSE);
  int32_t failed = srunner_ntests_failed(runner);

  srunner_free(runner);
  return failed;
}