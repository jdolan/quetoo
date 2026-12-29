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

#include "common/installer.c"

Quetoo quetoo;

Cvar *buildNumber;
Cvar *version;

/**
 * @brief Setup fixture.
 */
void setup(void) {

  Mem_Init();
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {

  Mem_Shutdown();
}

/**
 * @return The object that `json` parses to, which the caller releases.
 */
static ident Test_ParseJSON(const char *json) {

  Data *data = $$(Data, dataWithConstMemory, (ident) json, strlen(json));
  JSONContext *context = $(alloc(JSONContext), init);

  ident object = $(context, objectFromData, data, 0);

  release(context);
  release(data);

  ck_assert_ptr_nonnull(object);
  return object;
}

/**
 * @return The tag of `release`, from the GitHub Releases API.
 */
static const char *Test_Tag(const Dictionary *release) {

  ck_assert_ptr_nonnull(release);

  const String *tag = $(release, objectForKeyPath, "tag_name");
  return tag->chars;
}

/**
 * @brief A listing of releases, newest first, as the GitHub Releases API returns it: the snapshot,
 * then each version's Quetoo and Aces releases, with an Aces draft and an Aces prerelease ahead.
 */
static const char *releases =
  "["
  "  { \"tag_name\": \"latest\", \"draft\": false, \"prerelease\": true },"
  "  { \"tag_name\": \"aces-v1.0.12\", \"draft\": true, \"prerelease\": false },"
  "  { \"tag_name\": \"aces-v1.0.11\", \"draft\": false, \"prerelease\": true },"
  "  { \"tag_name\": \"v1.0.11\", \"draft\": false, \"prerelease\": false },"
  "  { \"tag_name\": \"aces-v1.0.9\", \"draft\": false, \"prerelease\": false },"
  "  { \"tag_name\": \"aces-v1.0.10\", \"draft\": false, \"prerelease\": false },"
  "  { \"tag_name\": \"v1.0.10\", \"draft\": false, \"prerelease\": false }"
  "]";

START_TEST(check_Installer_CompareVersions) {

  ck_assert_int_gt(Installer_CompareVersions("1.0.10", "1.0.9", ""), 0);
  ck_assert_int_gt(Installer_CompareVersions("1.0.91", "1.0.9", ""), 0);
  ck_assert_int_lt(Installer_CompareVersions("1.0.9", "1.0.91", ""), 0);

  ck_assert_int_eq(Installer_CompareVersions("v1.0.9", "1.0.9", ""), 0);
  ck_assert_int_eq(Installer_CompareVersions("1.0.9", "v1.0.9", ""), 0);

  ck_assert_int_gt(Installer_CompareVersions("v1.1", "1.0.150", ""), 0);
  ck_assert_int_lt(Installer_CompareVersions("", "1.0.0", ""), 0);

  // a build that git describe names is past its release, and before the next
  ck_assert_int_gt(Installer_CompareVersions("v1.0.156-79-g97f5c743a", "v1.0.156", ""), 0);
  ck_assert_int_lt(Installer_CompareVersions("v1.0.156-79-g97f5c743a", "v1.0.157", ""), 0);
  ck_assert_int_lt(Installer_CompareVersions("v1.0.156-2-gabcdef0", "v1.0.156-79-g97f5c743a", ""), 0);

  // the product's prefix, on either side
  ck_assert_int_eq(Installer_CompareVersions("aces-v0.1.2", "0.1.2", "aces-"), 0);
  ck_assert_int_gt(Installer_CompareVersions("aces-v0.1.2-242-gd52aed7a4", "v0.1.2", "aces-"), 0);

} END_TEST

/**
 * @brief The versions out there: a build's own, as configure and CI name it with `git describe`
 * and release.yml with the tag's bare number, against the releases that it may be offered.
 */
START_TEST(check_Installer_IsUpdate) {

  // Quetoo's snapshot, past the release that it was built after
  ck_assert(!Installer_IsUpdate("v1.0.156", "v1.0.156-79-g97f5c743a", ""));
  ck_assert(Installer_IsUpdate("v1.0.157", "v1.0.156-79-g97f5c743a", ""));

  // Quetoo's snapshot as it was named from aces-v0.1.2 until --match: another product's tag
  ck_assert(!Installer_IsUpdate("v1.0.156", "aces-v0.1.2-79-g97f5c743a", ""));
  ck_assert(!Installer_IsUpdate("v1.0.157", "aces-v0.1.2-79-g97f5c743a", ""));

  // a Quetoo release
  ck_assert(!Installer_IsUpdate("v1.0.156", "1.0.156", ""));
  ck_assert(Installer_IsUpdate("v1.0.157", "1.0.156", ""));

  // an Aces build of CI's, against a release's tag, with its prefix and without it
  ck_assert(!Installer_IsUpdate("aces-v0.1.2", "aces-v0.1.2-242-gd52aed7a4", "aces-"));
  ck_assert(!Installer_IsUpdate("v0.1.2", "aces-v0.1.2-242-gd52aed7a4", "aces-"));
  ck_assert(Installer_IsUpdate("aces-v0.1.3", "aces-v0.1.2-242-gd52aed7a4", "aces-"));
  ck_assert(Installer_IsUpdate("v0.1.3", "aces-v0.1.2-242-gd52aed7a4", "aces-"));

  // an Aces release, as release.yml builds it
  ck_assert(!Installer_IsUpdate("aces-v0.1.2", "0.1.2", "aces-"));
  ck_assert(!Installer_IsUpdate("v0.1.2", "0.1.2", "aces-"));
  ck_assert(Installer_IsUpdate("aces-v0.1.3", "0.1.2", "aces-"));

  // a bare hash, as a build with no tag to describe has, names no release, and is offered none
  ck_assert(!Installer_IsUpdate("v0.1.3", "d52aed7a4", "aces-"));
  ck_assert(!Installer_IsUpdate("v1.0.157", "97f5c743a", ""));
  ck_assert(!Installer_IsUpdate("v1.0.157", "52aed7a4", ""));
  ck_assert(!Installer_IsUpdate("v1.0.157", "", ""));

} END_TEST

START_TEST(check_Installer_NewestRelease) {

  Array *array = Test_ParseJSON(releases);

  const Dictionary *aces = Installer_NewestRelease(array, "aces-");
  ck_assert_str_eq("aces-v1.0.10", Test_Tag(aces));

  const Dictionary *quetoo = Installer_NewestRelease(array, "v");
  ck_assert_str_eq("v1.0.11", Test_Tag(quetoo));

  ck_assert_ptr_null(Installer_NewestRelease(array, "other-"));

  release(array);

} END_TEST

START_TEST(check_Installer_NewestRelease_none) {

  Array *array = Test_ParseJSON("[]");

  ck_assert_ptr_null(Installer_NewestRelease(array, "aces-"));

  release(array);

  array = Test_ParseJSON("[ { \"tag_name\": \"aces-v1.0.0\", \"draft\": true } ]");

  ck_assert_ptr_null(Installer_NewestRelease(array, "aces-"));

  release(array);

} END_TEST

/**
 * @brief The product's installer reads the product's releases and data, and Quetoo's reads exactly
 * what it read before it had a product.
 */
START_TEST(check_Installer_product) {

  ck_assert_uint_ge(lengthof(installerGames), 1);

  char archives[MAX_STRING_CHARS] = "";
  for (size_t i = 0; i < lengthof(installerArchives); i++) {
    Str_Append(archives, i ? " " : "", sizeof(archives));
    Str_Append(archives, installerArchives[i], sizeof(archives));
  }

  if (!Str_Compare(PRODUCT, "quetoo")) {

    ck_assert_uint_eq(lengthof(installerGames), 2);
    ck_assert_str_eq(DEFAULT_GAME, installerGames[0]);
    ck_assert_str_eq("ctf", installerGames[1]);

    ck_assert_str_eq("", PRODUCT_RELEASE_PREFIX);
    ck_assert_str_eq("https://api.github.com/repos/jdolan/quetoo/releases/latest",
                     INSTALLER_RELEASES_URL "/latest");
    ck_assert_str_eq("https://quetoo-data.s3.amazonaws.com", INSTALLER_DATA_URL);
    ck_assert_str_eq("https://api.github.com/repos/jdolan/quetoo-data/releases/latest",
                     INSTALLER_DATA_RELEASE_URL);
    ck_assert_str_eq("quetoo-data.zip", archives);

  } else if (!Str_Compare(PRODUCT, "aces")) {

    ck_assert_uint_eq(lengthof(installerGames), 1);
    ck_assert_str_eq("aces", installerGames[0]);

    ck_assert_str_eq("aces-", PRODUCT_RELEASE_PREFIX);
    ck_assert_str_eq("https://api.github.com/repos/jdolan/quetoo/releases?per_page=100",
                     INSTALLER_RELEASES_LIST_URL);
    ck_assert_str_eq("https://wickedoldgames-aces-data.s3.amazonaws.com", INSTALLER_DATA_URL);
    ck_assert_str_eq("https://api.github.com/repos/jdolan/aces-data/releases/latest",
                     INSTALLER_DATA_RELEASE_URL);
    ck_assert_str_eq("aces-data-maps.zip aces-data.zip", archives);

  } else {
    ck_abort_msg("Unknown product %s", PRODUCT);
  }

} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_installer");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_Installer_CompareVersions);
  tcase_add_test(tcase, check_Installer_IsUpdate);
  tcase_add_test(tcase, check_Installer_NewestRelease);
  tcase_add_test(tcase, check_Installer_NewestRelease_none);
  tcase_add_test(tcase, check_Installer_product);

  Suite *suite = suite_create("check_installer");
  suite_add_tcase(suite, tcase);

  SRunner *runner = srunner_create(suite);
  srunner_run_all(runner, CK_VERBOSE);
  const int32_t failed = srunner_ntests_failed(runner);
  srunner_free(runner);

  Test_Shutdown();
  return failed;
}
