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

#include "tests.h"

Quetoo quetoo;

/**
 * @brief Setup fixture.
 */
void setup(void) {

  Mem_Init();

  Fs_Init(FS_NONE);

  ck_assert(Fs_SetGame(TEST_GAME, NULL));

  Cmd_Init();

  Cvar_Init();
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {

  Cvar_Shutdown();

  Cmd_Shutdown();

  Fs_Shutdown();

  Mem_Shutdown();
}

START_TEST(check_Cvar_Get) {
  // check that we can create a variable and that its fields are populated correctly
  Cvar *var = Cvar_Add("var", "3.2", CVAR_ARCHIVE, __func__);

  ck_assert(var != NULL);
  ck_assert_str_eq(var->name, "var");
  ck_assert_str_eq(var->string, "3.2");
  ck_assert_msg(var->integer == 3, "var->integer was %d", var->integer);
  ck_assert_msg(var->value > 3.19 && var->value < 3.21, "var->value was %f", var->value);
  ck_assert_msg(var->flags == CVAR_ARCHIVE, "var->flags was %d", var->flags);
  ck_assert_str_eq(var->description, __func__);

  // check that a subsequent call for the same variable does not modify the value
  // but does modify all meta-data
  Cvar *varCopy = Cvar_Add("var", "0.5", CVAR_USER_INFO, "Some other description.");

  ck_assert(varCopy == var);
  ck_assert_str_eq(var->string, "3.2");
  ck_assert_msg(var->integer == 3, "var->integer was %d", var->integer);
  ck_assert_msg(var->value > 3.19 && var->value < 3.21, "var->value was %f", var->value);
  ck_assert_msg(var->flags == (CVAR_ARCHIVE | CVAR_USER_INFO), "var->flags was %d", var->flags);
  ck_assert_str_eq(var->description, "Some other description.");

  // modify the variable and inspect it for changes
  Cmd_ExecuteString("set var 1.4\n");

  ck_assert(var->modified);
  ck_assert_str_eq(var->string, "1.4");
  ck_assert_msg(var->value > 1.39 && var->value < 1.41, "var->value was %f", var->value);
  ck_assert_msg(var->integer == 1, "var->integer was %d", var->integer);

} END_TEST

START_TEST(check_Cvar_WriteAll) {
  Cvar *vars[32];
  File *file;

  // create a whole mess of variables
  for (uint32_t i = 0; i < lengthof(vars); i++) {
    vars[i] = Cvar_Add(va("var%02d", i), va("%d", i), CVAR_ARCHIVE, NULL);
    vars[i]->modified = false;
  }

  if ((file = Fs_OpenWrite(__func__))) {

    // flush them to a file
    Cvar_WriteAll(file);

    Fs_Close(file);

    if ((file = Fs_OpenRead(__func__))) {
      char line[MAX_STRING_CHARS];

      // each line in the file should correspond to a variable
      for (uint32_t i = 0; i < lengthof(vars); i++) {

        if (Fs_ReadLine(file, line, sizeof(line))) {
          ck_assert_str_eq(line, va("set var%02d \"%d\"", i, i));
        } else {
          ck_abort_msg("var%02d had no line", i);
        }
      }

      Fs_Close(file);
    } else {
      ck_abort_msg("Failed to open %s for reading", __func__);
    }
  } else {
    ck_abort_msg("Failed to open %s for writing", __func__);
  }

} END_TEST

/**
 * @brief A client game's default replaces the engine's: an untouched value follows it, a player's own
 * does not, and while at it the config does not save it, so that it can not follow the player into
 * another game. Restored, the engine's default is back, and saved as before.
 */
START_TEST(check_Cvar_SetDefault) {

  Cvar *untouched = Cvar_Add("untouched", "2048", CVAR_ARCHIVE, __func__);
  Cvar *chosen = Cvar_Add("chosen", "2048", CVAR_ARCHIVE, __func__);
  Cvar_SetString("chosen", "1000");

  ck_assert(Cvar_SetDefault("untouched", "256") == untouched);
  ck_assert(Cvar_SetDefault("chosen", "256") == chosen);
  ck_assert(Cvar_SetDefault("unregistered", "256") == NULL);

  ck_assert_str_eq(untouched->string, "256");
  ck_assert_str_eq(untouched->defaultString, "256");
  ck_assert_str_eq(chosen->string, "1000");
  ck_assert(untouched->flags & CVAR_MODULE_DEFAULT);

  File *file = Fs_OpenWrite(__func__);
  ck_assert(file);
  Cvar_WriteAll(file);
  Fs_Close(file);

  file = Fs_OpenRead(__func__);
  ck_assert(file);
  char line[MAX_STRING_CHARS];
  bool wroteUntouched = false, wroteChosen = false;
  while (Fs_ReadLine(file, line, sizeof(line))) {
    wroteUntouched |= !strncmp(line, "set untouched ", 14);
    wroteChosen |= !strcmp(line, "set chosen \"1000\"");
  }
  Fs_Close(file);

  ck_assert(!wroteUntouched);
  ck_assert(wroteChosen);

  Cvar_RestoreDefault("untouched", "2048");
  ck_assert_str_eq(untouched->string, "2048");
  ck_assert_str_eq(untouched->defaultString, "2048");
  ck_assert(!(untouched->flags & CVAR_MODULE_DEFAULT));

} END_TEST

/**
 * @brief A user info variable with no value is left out of the user info, which would otherwise end
 * in a backslash, and escape the quote that closes it on the connect command.
 */
START_TEST(check_Cvar_UserInfo) {

  Cvar_Add("skin", "enforcer/default", CVAR_USER_INFO, __func__);
  Cvar *team = Cvar_Add("team", "", CVAR_USER_INFO, __func__);

  char value[MAX_INFO_STRING_VALUE];

  const char *info = Cvar_UserInfo();
  ck_assert(!Str_Find(info, "team"));
  ck_assert(info[Str_Length(info) - 1] != '\\');
  InfoString_Get(info, "skin", value, sizeof(value));
  ck_assert_str_eq(value, "enforcer/default");

  Cvar_SetString(team->name, "Entente");
  InfoString_Get(Cvar_UserInfo(), "team", value, sizeof(value));
  ck_assert_str_eq(value, "Entente");

} END_TEST

/**
 * @brief Text from the network must not read a cvar: `rcon $rconPassword` would authenticate against itself.
 */
START_TEST(check_Cmd_TokenizeStringEx_expand) {

  Cvar_Add("secret", "hunter2", 0, NULL);

  Cmd_TokenizeStringEx("rcon $secret quit", true);
  ck_assert_str_eq(Cmd_Argv(1), "hunter2");

  Cmd_TokenizeStringEx("rcon $secret quit", false);
  ck_assert_str_eq(Cmd_Argv(1), "$secret");
  ck_assert_str_eq(Cmd_Argv(2), "quit");

} END_TEST

/**
 * @brief An oversized key or value, as a client may send, is cut to its buffer, and a duplicate key goes with the first.
 */
START_TEST(check_InfoString_hostile) {

  char big[1024];
  memset(big, 'k', sizeof(big));
  big[600] = '\0';

  char info[MAX_INFO_STRING_STRING];
  Str_Format(info, sizeof(info), "\\%s\\%.300s", big, big);

  char key[MAX_INFO_STRING_KEY], value[MAX_INFO_STRING_VALUE];
  InfoString_Next(info, key, value);
  ck_assert_int_eq(Str_Length(key), MAX_INFO_STRING_KEY - 1);
  ck_assert_int_eq(Str_Length(value), MAX_INFO_STRING_VALUE - 1);

  ck_assert(!InfoString_Delete(info, "ip"));

  strcpy(info, "\\ip\\\\ip\\6.6.6.6\\name\\x");
  ck_assert(InfoString_Delete(info, "ip"));
  ck_assert_str_eq(info, "\\name\\x");
  ck_assert_int_eq(InfoString_Get("\\ip\\\\ip\\6.6.6.6", "ip", value, sizeof(value)) >= 0, 1);

  // "\k\v" is four characters: with these the string would fill the buffer to its last byte, leaving no
  // room for the terminator
  memset(info, 'a', sizeof(info) - 4);
  info[sizeof(info) - 4] = '\0';
  ck_assert(!InfoString_Set(info, "k", "v"));

} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_cvar");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_Cvar_Get);
  tcase_add_test(tcase, check_Cvar_WriteAll);
  tcase_add_test(tcase, check_Cvar_SetDefault);
  tcase_add_test(tcase, check_Cvar_UserInfo);
  tcase_add_test(tcase, check_Cmd_TokenizeStringEx_expand);
  tcase_add_test(tcase, check_InfoString_hostile);

  Suite *suite = suite_create("check_cvar");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
