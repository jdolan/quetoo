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
#include "collision/collision.h"

Quetoo quetoo;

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

START_TEST(check_Entity_ToInfoString) {

  const Entity entity = {
    .key = "classname",
    .string = "light",
    .next = &(Entity) {
      .key = "color",
      .string = "1 1 0",
      .next = &(Entity) {
        .key = "origin",
        .string = "128 256 512"
      }
    }
  };

  char *str = Entity_ToInfoString(&entity);

  char value[MAX_INFO_STRING_VALUE];

  ck_assert_int_eq(InfoString_Get(str, "classname", value, sizeof(value)), 5);
  ck_assert_str_eq(value, "light");

  ck_assert_int_eq(InfoString_Get(str, "color", value, sizeof(value)), 5);
  ck_assert_str_eq(value, "1 1 0");

  ck_assert_int_eq(InfoString_Get(str, "origin", value, sizeof(value)), 11);
  ck_assert_str_eq(value, "128 256 512");

  ck_assert_int_eq(InfoString_Get(str, "nope", value, sizeof(value)), -1);
  ck_assert_str_eq(value, "");

} END_TEST

START_TEST(check_Entity_LoadAll_longValue) {

  char value[MAX_BSP_ENTITY_VALUE * 2];
  memset(value, 'x', sizeof(value) - 1);
  value[sizeof(value) - 1] = '\0';

  const char *format = "{\n\tname first\n\tai \"%s\"\n}\n{\n\tname second\n\tai \"Gork\"\n}\n";
  const size_t len = strlen(format) + strlen(value) + 1;
  char *string = malloc(len);
  ck_assert_ptr_nonnull(string);
  snprintf(string, len, format, value);

  List *entities = Entity_LoadAll(string);
  free(string);

  ck_assert_int_eq(entities->count, 2);

  const Entity *first = entities->head->element;
  const Entity *second = entities->head->next->element;

  ck_assert_str_eq(Entity_Value(first, "name")->string, "first");
  ck_assert_str_eq(Entity_Value(first, "ai")->string, value);

  ck_assert_str_eq(Entity_Value(second, "name")->string, "second");
  ck_assert_str_eq(Entity_Value(second, "ai")->string, "Gork");

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(entities);

} END_TEST

/**
 * @brief A value with spaces is read when it is quoted, as a roster's `name "Guynemer XIII"`.
 */
START_TEST(check_Entity_LoadAll_quotedSpaces) {

  List *entities = Entity_LoadAll("{\n\tname \"Guynemer XIII\"\n\tskin pilot/default\n}\n{\n\tname second\n}\n");

  ck_assert_int_eq(entities->count, 2);

  const Entity *first = entities->head->element;
  const Entity *second = entities->head->next->element;

  ck_assert_str_eq(Entity_Value(first, "name")->string, "Guynemer XIII");
  ck_assert_str_eq(Entity_Value(first, "skin")->string, "pilot/default");
  ck_assert_str_eq(Entity_Value(second, "name")->string, "second");

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(entities);

} END_TEST

/**
 * @brief A value with spaces that is not quoted shifts the pairs after it by one, until a brace is
 * read as a value. That is reported, and the brace still ends the entity, so that the entities after
 * it are not lost to it.
 */
START_TEST(check_Entity_LoadAll_unquotedSpaces) {

  List *entities = Entity_LoadAll("{\n\tname Guynemer XIII\n\tskin pilot/default\n}\n"
                                  "{\n\tname second\n}\n{\n\tname third\n}\n");

  ck_assert_int_eq(entities->count, 3);

  const Entity *first = entities->head->element;
  const Entity *second = entities->head->next->element;
  const Entity *third = entities->head->next->next->element;

  ck_assert_str_eq(Entity_Value(first, "name")->string, "Guynemer");
  ck_assert_str_eq(Entity_Value(second, "name")->string, "second");
  ck_assert_str_eq(Entity_Value(third, "name")->string, "third");

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(entities);

} END_TEST

/**
 * @brief An entity that is not closed ends where the next begins, and the next is read whole.
 */
START_TEST(check_Entity_LoadAll_unclosed) {

  List *entities = Entity_LoadAll("{\n\tname first\n\tskin\n{\n\tname second\n}\n");

  ck_assert_int_eq(entities->count, 2);

  ck_assert_str_eq(Entity_Value(entities->head->element, "name")->string, "first");
  ck_assert_str_eq(Entity_Value(entities->head->next->element, "name")->string, "second");

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(entities);

} END_TEST

START_TEST(check_Entity_LoadAll_longKey) {

  char key[301];
  memset(key, 'k', sizeof(key) - 1);
  key[sizeof(key) - 1] = '\0';

  const char *format = "{\n\tname first\n\t\"%s\" value\n}\n{\n\tname second\n}\n";
  const size_t len = strlen(format) + strlen(key) + 1;
  char *string = malloc(len);
  ck_assert_ptr_nonnull(string);
  snprintf(string, len, format, key);

  List *entities = Entity_LoadAll(string);
  free(string);

  ck_assert_int_eq(entities->count, 2);

  const Entity *first = entities->head->element;
  const Entity *second = entities->head->next->element;

  ck_assert_str_eq(Entity_Value(first, "name")->string, "first");
  ck_assert_str_eq(Entity_Value(first, key)->string, "value");
  ck_assert_str_eq(Entity_Value(second, "name")->string, "second");

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(entities);

} END_TEST

START_TEST(check_Entity_FromInfoString) {

  const char *info = "classname\\light\\color\\1 1 0\\origin\\128 256 512";

  Entity *entity = Entity_FromInfoString(info);

  ck_assert_str_eq(Entity_Value(entity, "classname")->string, "light");
  ck_assert_str_eq(Entity_Value(entity, "color")->string, "1 1 0");
  ck_assert_str_eq(Entity_Value(entity, "origin")->string, "128 256 512");

  Mem_FreeTag(MEM_TAG_COLLISION);

} END_TEST

/**
 * @brief A map's entities, as `Entity_LoadAll` reads them: a worldspawn, two aerodromes with brushes,
 * their spawn points, and two balloons and a landmark with no identity but their class.
 */
static const char *const mapEntities =
  "{ \"classname\" \"worldspawn\" \"message\" \"Cappy\" \"sky\" \"miramar\" }\n"
  "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Bertangles\" \"targetname\" \"bertangles\" \"model\" \"*1\" }\n"
  "{ \"classname\" \"func_aerodrome_team2\" \"name\" \"Cappy\" \"targetname\" \"cappy\" \"model\" \"*2\" }\n"
  "{ \"classname\" \"info_aircraft_spawn\" \"target\" \"bertangles\" \"origin\" \"0 0 0\" }\n"
  "{ \"classname\" \"info_aircraft_spawn\" \"target\" \"cappy\" \"origin\" \"100 0 0\" }\n"
  "{ \"classname\" \"misc_balloon_team1\" \"origin\" \"0 0 1500\" }\n"
  "{ \"classname\" \"misc_balloon_team2\" \"origin\" \"100 0 1500\" }\n"
  "{ \"classname\" \"info_landmark\" \"name\" \"Frise\" \"origin\" \"50 50 0\" }\n";

/**
 * @return The entity at the index of the list.
 */
static Entity *Test_EntityAt(const List *entities, size_t index) {

  const ListNode *node = entities->head;
  for (size_t i = 0; i < index && node; i++) {
    node = node->next;
  }

  ck_assert_ptr_nonnull(node);
  return node->element;
}

/**
 * @return The map's entities, overlaid with the overlay, and in `before` the map's own, in order.
 */
static List *Test_Overlay(const char *overlay, Entity **before, size_t count) {

  List *entities = Entity_LoadAll(mapEntities);
  ck_assert_int_eq(8, entities->count);

  for (size_t i = 0; i < count; i++) {
    before[i] = Test_EntityAt(entities, i);
  }

  Entity_Overlay(entities, overlay, "check_entity");
  return entities;
}

/**
 * @brief Frees the entities of a list, and the list.
 */
static void Test_FreeEntities(List *entities) {

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(entities);
}

/**
 * @brief The worldspawn's keys are set on the map's, by its class alone: those it names change or are
 * added, and the rest stand. Comments of each kind are read past, as in a map.
 */
START_TEST(check_Entity_Overlay_worldspawn) {

  Entity *before[8];
  List *entities = Test_Overlay(
    "// the scenario's title, season and time\n"
    "# a pound comment\n"
    "{\n"
    "  \"classname\" \"worldspawn\"\n"
    "  \"message\" \"The Somme, summer 1916\" /* a block comment */\n"
    "  \"season\" \"summer\"\n"
    "  \"time\" \"07:30\"\n"
    "}\n", before, 8);

  ck_assert_int_eq(8, entities->count);

  const Entity *worldspawn = Test_EntityAt(entities, 0);
  ck_assert_ptr_eq(before[0], worldspawn);

  ck_assert_str_eq("worldspawn", Entity_Value(worldspawn, "classname")->string);
  ck_assert_str_eq("The Somme, summer 1916", Entity_Value(worldspawn, "message")->string);
  ck_assert_str_eq("summer", Entity_Value(worldspawn, "season")->string);
  ck_assert_str_eq("07:30", Entity_Value(worldspawn, "time")->string);
  ck_assert_str_eq("miramar", Entity_Value(worldspawn, "sky")->string);

  Test_FreeEntities(entities);

} END_TEST

/**
 * @brief An entity with a name, or else a targetname, overrides the map's entities of its class and
 * identity in place: the keys it names change or are added, the rest stand, and no other entity, of
 * its class or another, changes. `remove` 0 removes nothing, and is not set.
 */
START_TEST(check_Entity_Overlay_override) {

  Entity *before[8];
  List *entities = Test_Overlay(
    "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Bertangles\" \"aircraft\" \"airco-dh2 nieuport-11\" }\n"
    "{ \"classname\" \"func_aerodrome_team2\" \"targetname\" \"cappy\" \"aircraft\" \"fokker-e3\" \"remove\" \"0\" }\n"
    "{ \"classname\" \"info_landmark\" \"name\" \"Frise\" \"origin\" \"60 60 0\" }\n", before, 8);

  ck_assert_int_eq(8, entities->count);

  for (size_t i = 0; i < 8; i++) {
    ck_assert_ptr_eq(before[i], Test_EntityAt(entities, i));
  }

  const Entity *bertangles = Test_EntityAt(entities, 1);
  ck_assert_str_eq("func_aerodrome_team1", Entity_Value(bertangles, "classname")->string);
  ck_assert_str_eq("airco-dh2 nieuport-11", Entity_Value(bertangles, "aircraft")->string);
  ck_assert_str_eq("bertangles", Entity_Value(bertangles, "targetname")->string);
  ck_assert_str_eq("*1", Entity_Value(bertangles, "model")->string);

  const Entity *cappy = Test_EntityAt(entities, 2);
  ck_assert_str_eq("fokker-e3", Entity_Value(cappy, "aircraft")->string);
  ck_assert_str_eq("Cappy", Entity_Value(cappy, "name")->string);
  ck_assert_int_eq(0, Entity_Value(cappy, "remove")->parsed);

  const Entity *frise = Test_EntityAt(entities, 7);
  ck_assert(Vec3_Equal(MakeVec3(60.f, 60.f, 0.f), Entity_Value(frise, "origin")->vec3));

  // the worldspawn and the spawn points are as they were
  ck_assert_str_eq("Cappy", Entity_Value(Test_EntityAt(entities, 0), "message")->string);
  ck_assert_int_eq(0, Entity_Value(Test_EntityAt(entities, 3), "aircraft")->parsed);

  Test_FreeEntities(entities);

} END_TEST

/**
 * @brief An entity with no identity, or one that matches none of the map's, is added after the map's
 * own, which keep their places. One with no classname is ignored, and one that would need a brush, by
 * naming an inline model or being of a class that has one in the map, is refused.
 */
START_TEST(check_Entity_Overlay_add) {

  Entity *before[8];
  List *entities = Test_Overlay(
    "{ \"classname\" \"misc_balloon_team1\" \"origin\" \"200 0 1500\" }\n"
    "{ \"classname\" \"info_landmark\" \"name\" \"Bray\" \"origin\" \"300 0 0\" }\n"
    "{ \"origin\" \"0 0 0\" }\n"
    "{ \"classname\" \"func_wall\" \"model\" \"*1\" }\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Vert-Galant\" \"targetname\" \"vert_galant\" }\n",
    before, 8);

  ck_assert_int_eq(10, entities->count);

  for (size_t i = 0; i < 8; i++) {
    ck_assert_ptr_eq(before[i], Test_EntityAt(entities, i));
  }

  const Entity *balloon = Test_EntityAt(entities, 8);
  ck_assert_str_eq("misc_balloon_team1", Entity_Value(balloon, "classname")->string);
  ck_assert(Vec3_Equal(MakeVec3(200.f, 0.f, 1500.f), Entity_Value(balloon, "origin")->vec3));

  // the map's balloon of the same class is still there, as it was
  ck_assert(Vec3_Equal(MakeVec3(0.f, 0.f, 1500.f), Entity_Value(Test_EntityAt(entities, 5), "origin")->vec3));

  const Entity *bray = Test_EntityAt(entities, 9);
  ck_assert_str_eq("info_landmark", Entity_Value(bray, "classname")->string);
  ck_assert_str_eq("Bray", Entity_Value(bray, "name")->string);

  Test_FreeEntities(entities);

} END_TEST

/**
 * @brief An entity that removes empties the map's entities of its class and identity, or with no
 * identity, all of its class, to `info_null`s in their places, so that every entity keeps its index.
 * The worldspawn can not be removed.
 */
START_TEST(check_Entity_Overlay_remove) {

  Entity *before[8];
  List *entities = Test_Overlay(
    "{ \"classname\" \"func_aerodrome_team2\" \"name\" \"Cappy\" \"remove\" \"1\" }\n"
    "{ \"classname\" \"info_aircraft_spawn\" \"remove\" \"1\" }\n"
    "{ \"classname\" \"info_landmark\" \"name\" \"Bray\" \"remove\" \"1\" }\n"
    "{ \"classname\" \"worldspawn\" \"remove\" \"1\" }\n"
    "{ \"classname\" \"info_aircraft_spawn\" \"target\" \"bertangles\" \"origin\" \"0 50 0\" }\n",
    before, 8);

  ck_assert_int_eq(9, entities->count);

  for (size_t i = 0; i < 8; i++) {
    ck_assert_ptr_eq(before[i], Test_EntityAt(entities, i));
  }

  const size_t removed[] = { 2, 3, 4 };
  for (size_t i = 0; i < lengthof(removed); i++) {
    const Entity *entity = Test_EntityAt(entities, removed[i]);
    ck_assert_str_eq("info_null", Entity_Value(entity, "classname")->string);
    ck_assert_ptr_null(entity->next);
  }

  // the worldspawn, the other aerodrome, and the landmark that was not named, stand
  ck_assert_str_eq("worldspawn", Entity_Value(Test_EntityAt(entities, 0), "classname")->string);
  ck_assert_str_eq("Bertangles", Entity_Value(Test_EntityAt(entities, 1), "name")->string);
  ck_assert_str_eq("Frise", Entity_Value(Test_EntityAt(entities, 7), "name")->string);

  // the spawn point added after the removal of its class is the scenario's own
  const Entity *spawn = Test_EntityAt(entities, 8);
  ck_assert_str_eq("info_aircraft_spawn", Entity_Value(spawn, "classname")->string);
  ck_assert(Vec3_Equal(MakeVec3(0.f, 50.f, 0.f), Entity_Value(spawn, "origin")->vec3));

  Test_FreeEntities(entities);

} END_TEST

/**
 * @brief The entities as the editor edits them, with an overlay applied, as `Sv_SaveEditorScenario`
 * gives them to `Entity_WriteOverlay`: the map's, of which those the overlay removed are `NULL`; after
 * them, those it added; and room for `extra` more. The entities edited are those of `overlaid`.
 */
static const Entity **Test_Edit(const char *map, const char *overlay, List **entities, List **overlaid,
                                size_t extra, size_t *numEdited) {

  *entities = Entity_LoadAll(map);
  *overlaid = Entity_LoadAll(map);

  if (overlay) {
    Entity_Overlay(*overlaid, overlay, "check_entity");
  }

  *numEdited = (*overlaid)->count + extra;
  const Entity **edited = Mem_Malloc(*numEdited * sizeof(Entity *));

  size_t i = 0;
  for (const ListNode *node = (*overlaid)->head; node; node = node->next, i++) {
    const Entity *entity = node->element;

    bool removed = false;
    if (i < (*entities)->count) {
      const Entity *original = Test_EntityAt(*entities, i);
      removed = !Str_Compare("info_null", Entity_Value(entity, "classname")->string) && !entity->next &&
        Str_Compare("info_null", Entity_Value(original, "classname")->string);
    }

    edited[i] = removed ? NULL : entity;
  }

  return edited;
}

/**
 * @brief Frees what `Test_Edit` made.
 */
static void Test_FreeEdit(List *entities, List *overlaid, const Entity **edited) {

  Test_FreeEntities(entities);
  Test_FreeEntities(overlaid);

  Mem_Free(edited);
}

/**
 * @brief Writes the overlay of the edit, and asserts that it is written with the number of errors.
 * @return The overlay, which the caller frees.
 */
static char *Test_WriteOverlay(const List *entities, const Entity **edited, size_t numEdited, const char *overlay,
                               int32_t expectedErrors) {

  int32_t errors = -1;
  char *written = Entity_WriteOverlay(entities, edited, numEdited, overlay, "check_entity", &errors);

  ck_assert_ptr_nonnull(written);
  ck_assert_int_eq(expectedErrors, errors);

  return written;
}

/**
 * @brief With nothing edited, nothing is written; and a scenario, unedited, is written as it was,
 * byte for byte: its comments, its removals and additions, its entries' text, and their order, in
 * which the entries of different classes may come as they will.
 */
START_TEST(check_Entity_WriteOverlay_unedited) {

  List *entities, *overlaid;
  size_t numEdited;
  const Entity **edited = Test_Edit(mapEntities, NULL, &entities, &overlaid, 0, &numEdited);

  char *written = Test_WriteOverlay(entities, edited, numEdited, NULL, 0);
  ck_assert_str_eq("", written);

  Mem_Free(written);
  Test_FreeEdit(entities, overlaid, edited);

  const char *scenario =
    "// A scenario of the test map.\n"
    "//\n"
    "// Its header, which stays at the head of the file.\n"
    "\n"
    "{\n"
    "\t\"classname\" \"worldspawn\"\n"
    "\t\"season\" \"winter\"\n"
    "}\n"
    "\n"
    "{\n"
    "\t\"classname\" \"misc_balloon_team2\"\n"
    "\t\"remove\" \"1\"\n"
    "}\n"
    "\n"
    "{ \"classname\" \"info_landmark\" \"name\" \"Bray\" \"origin\" \"300 0 0\" }\n"
    "\n"
    "{\n"
    "\t\"classname\" \"func_aerodrome_team1\"\n"
    "\t\"targetname\" \"bertangles\"\n"
    "\t\"aircraft\" \"raf-se5a\" // the fighter of the autumn\n"
    "}\n"
    "\n"
    "// a balloon of its own\n"
    "{\n"
    "  \"classname\" \"misc_balloon_team2\"\n"
    "  \"origin\" \"300 0 1500\"\n"
    "}\n"
    "\n"
    "// the end\n";

  edited = Test_Edit(mapEntities, scenario, &entities, &overlaid, 0, &numEdited);

  ck_assert_ptr_null(edited[6]);
  ck_assert_str_eq("Bray", Entity_Value(edited[8], "name")->string);
  ck_assert_str_eq("misc_balloon_team2", Entity_Value(edited[9], "classname")->string);

  written = Test_WriteOverlay(entities, edited, numEdited, scenario, 0);
  ck_assert_str_eq(scenario, written);

  Mem_Free(written);
  Test_FreeEdit(entities, overlaid, edited);

} END_TEST

/**
 * @brief The worldspawn sets the keys that were edited, and an entity with an identity is overridden
 * by it: by the targetname, of an aerodrome that has a name too, so that it sets no name, which would
 * be its identity. A key that the edit takes away is set `""`. What is written reloads as edited.
 */
START_TEST(check_Entity_WriteOverlay_override) {

  List *entities, *overlaid;
  size_t numEdited;
  const Entity **edited = Test_Edit(mapEntities, NULL, &entities, &overlaid, 0, &numEdited);

  Entity_SetKeyValue((Entity *) edited[0], "season", ENTITY_STRING, "autumn");
  Entity_SetKeyValue((Entity *) edited[0], "sky", ENTITY_STRING, "");
  Entity_SetKeyValue((Entity *) edited[1], "aircraft", ENTITY_STRING, "raf-se5a sopwith-camel");
  Entity_SetKeyValue((Entity *) edited[7], "origin", ENTITY_STRING, "60 60 0");

  char *written = Test_WriteOverlay(entities, edited, numEdited, NULL, 0);

  ck_assert_str_eq(
    "{\n"
    "\t\"classname\" \"worldspawn\"\n"
    "\t\"sky\" \"\"\n"
    "\t\"season\" \"autumn\"\n"
    "}\n"
    "\n"
    "{\n"
    "\t\"classname\" \"func_aerodrome_team1\"\n"
    "\t\"targetname\" \"bertangles\"\n"
    "\t\"aircraft\" \"raf-se5a sopwith-camel\"\n"
    "}\n"
    "\n"
    "{\n"
    "\t\"classname\" \"info_landmark\"\n"
    "\t\"name\" \"Frise\"\n"
    "\t\"origin\" \"60 60 0\"\n"
    "}\n", written);

  List *reloaded = Test_Overlay(written, NULL, 0);
  ck_assert_int_eq(8, reloaded->count);
  ck_assert_str_eq("autumn", Entity_Value(Test_EntityAt(reloaded, 0), "season")->string);
  ck_assert_int_eq(0, Entity_Value(Test_EntityAt(reloaded, 0), "sky")->parsed);
  ck_assert_str_eq("raf-se5a sopwith-camel", Entity_Value(Test_EntityAt(reloaded, 1), "aircraft")->string);
  ck_assert_str_eq("Bertangles", Entity_Value(Test_EntityAt(reloaded, 1), "name")->string);
  ck_assert_int_eq(0, Entity_Value(Test_EntityAt(reloaded, 2), "aircraft")->parsed);
  ck_assert(Vec3_Equal(MakeVec3(60.f, 60.f, 0.f), Entity_Value(Test_EntityAt(reloaded, 7), "origin")->vec3));

  Test_FreeEntities(reloaded);
  Mem_Free(written);
  Test_FreeEdit(entities, overlaid, edited);

} END_TEST

/**
 * @brief Of a scenario that is edited, each entry that still applies keeps its place, the comments
 * above it, and its key order; one that is unchanged keeps its text, a comment in it too; the header
 * stays at the head, and the text after the last entry at the end. A key that is added is appended.
 */
START_TEST(check_Entity_WriteOverlay_keeps) {

  const char *scenario =
    "// A scenario of the test map.\n"
    "//\n"
    "// Its header, which stays at the head of the file.\n"
    "\n"
    "{\n"
    "\t\"classname\" \"worldspawn\"\n"
    "\t\"message\" \"The Somme, summer 1916\"\n"
    "\t\"season\" \"summer\"\n"
    "}\n"
    "\n"
    "// Bertangles keeps its fighters\n"
    "{\n"
    "\t\"classname\" \"func_aerodrome_team1\"\n"
    "\t\"targetname\" \"bertangles\"\n"
    "\t\"aircraft\" \"airco-dh2 nieuport-11\"\n"
    "}\n"
    "\n"
    "{\n"
    "\t\"classname\" \"func_aerodrome_team2\"\n"
    "\t\"targetname\" \"cappy\"\n"
    "\t\"aircraft\" \"fokker-e3\" // a comment in its block\n"
    "}\n"
    "\n"
    "// Frise is no more\n"
    "{\n"
    "\t\"classname\" \"info_landmark\"\n"
    "\t\"name\" \"Frise\"\n"
    "\t\"remove\" \"1\"\n"
    "}\n"
    "\n"
    "// the end\n";

  List *entities, *overlaid;
  size_t numEdited;
  const Entity **edited = Test_Edit(mapEntities, scenario, &entities, &overlaid, 0, &numEdited);

  ck_assert_ptr_null(edited[7]);

  Entity_SetKeyValue((Entity *) edited[0], "time", ENTITY_STRING, "07:30");
  Entity_SetKeyValue((Entity *) edited[1], "aircraft", ENTITY_STRING, "airco-dh2 nieuport-17");

  // and Frise is back, as the map has it
  edited[7] = Test_EntityAt(entities, 7);

  char *written = Test_WriteOverlay(entities, edited, numEdited, scenario, 0);

  ck_assert_str_eq(
    "// A scenario of the test map.\n"
    "//\n"
    "// Its header, which stays at the head of the file.\n"
    "\n"
    "{\n"
    "\t\"classname\" \"worldspawn\"\n"
    "\t\"message\" \"The Somme, summer 1916\"\n"
    "\t\"season\" \"summer\"\n"
    "\t\"time\" \"07:30\"\n"
    "}\n"
    "\n"
    "// Bertangles keeps its fighters\n"
    "{\n"
    "\t\"classname\" \"func_aerodrome_team1\"\n"
    "\t\"targetname\" \"bertangles\"\n"
    "\t\"aircraft\" \"airco-dh2 nieuport-17\"\n"
    "}\n"
    "\n"
    "{\n"
    "\t\"classname\" \"func_aerodrome_team2\"\n"
    "\t\"targetname\" \"cappy\"\n"
    "\t\"aircraft\" \"fokker-e3\" // a comment in its block\n"
    "}\n"
    "\n"
    "// the end\n", written);

  Mem_Free(written);
  Test_FreeEdit(entities, overlaid, edited);

} END_TEST

/**
 * @brief An entity that is removed is removed by its identity: an aerodrome, which has a brush, by
 * its targetname, and a landmark by its name.
 */
START_TEST(check_Entity_WriteOverlay_remove) {

  List *entities, *overlaid;
  size_t numEdited;
  const Entity **edited = Test_Edit(mapEntities, NULL, &entities, &overlaid, 0, &numEdited);

  edited[2] = NULL;
  edited[7] = NULL;

  char *written = Test_WriteOverlay(entities, edited, numEdited, NULL, 0);

  ck_assert_str_eq(
    "{\n"
    "\t\"classname\" \"func_aerodrome_team2\"\n"
    "\t\"targetname\" \"cappy\"\n"
    "\t\"remove\" \"1\"\n"
    "}\n"
    "\n"
    "{\n"
    "\t\"classname\" \"info_landmark\"\n"
    "\t\"name\" \"Frise\"\n"
    "\t\"remove\" \"1\"\n"
    "}\n", written);

  List *reloaded = Test_Overlay(written, NULL, 0);
  ck_assert_int_eq(8, reloaded->count);
  ck_assert_str_eq("info_null", Entity_Value(Test_EntityAt(reloaded, 2), "classname")->string);
  ck_assert_str_eq("info_null", Entity_Value(Test_EntityAt(reloaded, 7), "classname")->string);
  ck_assert_str_eq("func_aerodrome_team1", Entity_Value(Test_EntityAt(reloaded, 1), "classname")->string);

  Test_FreeEntities(reloaded);
  Mem_Free(written);
  Test_FreeEdit(entities, overlaid, edited);

} END_TEST

/**
 * @brief An entity added is written as it was edited. One with a brush can not be added, nor can one
 * that shares the identity of one of the map's, which it would override instead: each is warned of,
 * and counted.
 */
START_TEST(check_Entity_WriteOverlay_add) {

  List *entities, *overlaid;
  size_t numEdited;
  const Entity **edited = Test_Edit(mapEntities, NULL, &entities, &overlaid, 3, &numEdited);

  List *added = Entity_LoadAll(
    "{ \"classname\" \"misc_balloon_team1\" \"origin\" \"200 0 1500\" }\n"
    "{ \"classname\" \"info_landmark\" \"name\" \"Bray\" \"origin\" \"300 0 0\" }\n"
    "{ \"classname\" \"func_wall\" \"model\" \"*1\" }\n");

  edited[8] = Test_EntityAt(added, 0);
  edited[9] = Test_EntityAt(added, 1);

  char *written = Test_WriteOverlay(entities, edited, numEdited - 1, NULL, 0);

  ck_assert_str_eq(
    "{\n"
    "\t\"classname\" \"misc_balloon_team1\"\n"
    "\t\"origin\" \"200 0 1500\"\n"
    "}\n"
    "\n"
    "{\n"
    "\t\"classname\" \"info_landmark\"\n"
    "\t\"name\" \"Bray\"\n"
    "\t\"origin\" \"300 0 0\"\n"
    "}\n", written);

  List *reloaded = Test_Overlay(written, NULL, 0);
  ck_assert_int_eq(10, reloaded->count);
  ck_assert_str_eq("Bray", Entity_Value(Test_EntityAt(reloaded, 9), "name")->string);
  Test_FreeEntities(reloaded);
  Mem_Free(written);

  // the brush, and a landmark that would override Frise rather than be added
  edited[10] = Test_EntityAt(added, 2);
  Entity_SetKeyValue((Entity *) edited[9], "name", ENTITY_STRING, "Frise");

  written = Test_WriteOverlay(entities, edited, numEdited, NULL, 3);
  ck_assert_ptr_null(Str_Find(written, "func_wall"));
  Mem_Free(written);

  Test_FreeEntities(added);
  Test_FreeEdit(entities, overlaid, edited);

} END_TEST

/**
 * @brief An entity with neither name nor targetname can only be removed with every other of its class,
 * so moving one takes its class over from the map: the scenario removes the class, and adds back each
 * of it as edited, which reloads as edited.
 */
START_TEST(check_Entity_WriteOverlay_unnamed) {

  List *entities, *overlaid;
  size_t numEdited;
  const Entity **edited = Test_Edit(mapEntities, NULL, &entities, &overlaid, 0, &numEdited);

  Entity_SetKeyValue((Entity *) edited[3], "origin", ENTITY_STRING, "0 0 64");

  char *written = Test_WriteOverlay(entities, edited, numEdited, NULL, 0);

  ck_assert_str_eq(
    "{\n"
    "\t\"classname\" \"info_aircraft_spawn\"\n"
    "\t\"remove\" \"1\"\n"
    "}\n"
    "\n"
    "{\n"
    "\t\"classname\" \"info_aircraft_spawn\"\n"
    "\t\"origin\" \"0 0 64\"\n"
    "\t\"target\" \"bertangles\"\n"
    "}\n"
    "\n"
    "{\n"
    "\t\"classname\" \"info_aircraft_spawn\"\n"
    "\t\"origin\" \"100 0 0\"\n"
    "\t\"target\" \"cappy\"\n"
    "}\n", written);

  List *reloaded = Test_Overlay(written, NULL, 0);
  ck_assert_int_eq(10, reloaded->count);
  ck_assert_str_eq("info_null", Entity_Value(Test_EntityAt(reloaded, 3), "classname")->string);
  ck_assert_str_eq("info_null", Entity_Value(Test_EntityAt(reloaded, 4), "classname")->string);
  ck_assert(Vec3_Equal(MakeVec3(0.f, 0.f, 64.f), Entity_Value(Test_EntityAt(reloaded, 8), "origin")->vec3));
  ck_assert_str_eq("cappy", Entity_Value(Test_EntityAt(reloaded, 9), "target")->string);

  Test_FreeEntities(reloaded);
  Mem_Free(written);
  Test_FreeEdit(entities, overlaid, edited);

} END_TEST

/**
 * @brief The entries of a class apply in the order of their ranks, so a removal written now goes before
 * the additions of its class that were written before it, which would otherwise be removed with the
 * map's; the entries of other classes keep their places, and the comments above them.
 */
START_TEST(check_Entity_WriteOverlay_order) {

  const char *scenario =
    "// a balloon of the scenario's\n"
    "{\n"
    "\t\"classname\" \"misc_balloon_team1\"\n"
    "\t\"origin\" \"200 0 1500\"\n"
    "}\n"
    "\n"
    "// Bertangles\n"
    "{\n"
    "\t\"classname\" \"func_aerodrome_team1\"\n"
    "\t\"targetname\" \"bertangles\"\n"
    "\t\"aircraft\" \"raf-se5a\"\n"
    "}\n";

  List *entities, *overlaid;
  size_t numEdited;
  const Entity **edited = Test_Edit(mapEntities, scenario, &entities, &overlaid, 0, &numEdited);

  // the map's balloon is removed, which has no identity, and so is removed with its class
  edited[5] = NULL;

  char *written = Test_WriteOverlay(entities, edited, numEdited, scenario, 0);

  ck_assert_str_eq(
    "{\n"
    "\t\"classname\" \"misc_balloon_team1\"\n"
    "\t\"remove\" \"1\"\n"
    "}\n"
    "\n"
    "// Bertangles\n"
    "{\n"
    "\t\"classname\" \"func_aerodrome_team1\"\n"
    "\t\"targetname\" \"bertangles\"\n"
    "\t\"aircraft\" \"raf-se5a\"\n"
    "}\n"
    "\n"
    "// a balloon of the scenario's\n"
    "{\n"
    "\t\"classname\" \"misc_balloon_team1\"\n"
    "\t\"origin\" \"200 0 1500\"\n"
    "}\n", written);

  List *reloaded = Test_Overlay(written, NULL, 0);
  ck_assert_int_eq(9, reloaded->count);
  ck_assert_str_eq("info_null", Entity_Value(Test_EntityAt(reloaded, 5), "classname")->string);
  ck_assert(Vec3_Equal(MakeVec3(200.f, 0.f, 1500.f), Entity_Value(Test_EntityAt(reloaded, 8), "origin")->vec3));

  Test_FreeEntities(reloaded);
  Mem_Free(written);
  Test_FreeEdit(entities, overlaid, edited);

} END_TEST

/**
 * @brief An entity with a brush can be overridden, but not removed and added back, so an edit of its
 * name, which is its identity, is left out, and counted. So is an edit of one unnamed with a brush.
 */
START_TEST(check_Entity_WriteOverlay_brush) {

  const char *map =
    "{ \"classname\" \"worldspawn\" }\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"name\" \"Bertangles\" \"targetname\" \"bertangles\" \"model\" \"*1\" }\n"
    "{ \"classname\" \"func_wall\" \"model\" \"*2\" }\n"
    "{ \"classname\" \"func_wall\" \"model\" \"*3\" }\n";

  List *entities, *overlaid;
  size_t numEdited;
  const Entity **edited = Test_Edit(map, NULL, &entities, &overlaid, 0, &numEdited);

  Entity_SetKeyValue((Entity *) edited[1], "name", ENTITY_STRING, "Bertangles Field");
  Entity_SetKeyValue((Entity *) edited[2], "spawnflags", ENTITY_STRING, "1");

  char *written = Test_WriteOverlay(entities, edited, numEdited, NULL, 2);
  ck_assert_str_eq("", written);
  Mem_Free(written);

  // but every unnamed one of a class can be removed, by the class
  edited[1] = Test_EntityAt(entities, 1);
  edited[2] = NULL;
  edited[3] = NULL;

  written = Test_WriteOverlay(entities, edited, numEdited, NULL, 0);
  ck_assert_str_eq(
    "{\n"
    "\t\"classname\" \"func_wall\"\n"
    "\t\"remove\" \"1\"\n"
    "}\n", written);
  Mem_Free(written);

  // and not one alone, which is kept, and counted
  edited[3] = Test_EntityAt(overlaid, 3);

  written = Test_WriteOverlay(entities, edited, numEdited, NULL, 1);
  ck_assert_str_eq("", written);
  Mem_Free(written);

  Test_FreeEdit(entities, overlaid, edited);

} END_TEST

/**
 * @brief The entities that share an identity are overridden as one: an edit of all of them alike is one
 * entry, and an edit of one alone, which would reach the others too, is warned of, and counted.
 */
START_TEST(check_Entity_WriteOverlay_shared) {

  const char *map =
    "{ \"classname\" \"worldspawn\" }\n"
    "{ \"classname\" \"light\" \"targetname\" \"lamps\" \"origin\" \"0 0 0\" }\n"
    "{ \"classname\" \"light\" \"targetname\" \"lamps\" \"origin\" \"64 0 0\" }\n";

  List *entities, *overlaid;
  size_t numEdited;
  const Entity **edited = Test_Edit(map, NULL, &entities, &overlaid, 0, &numEdited);

  Entity_SetKeyValue((Entity *) edited[1], "color", ENTITY_STRING, "1 0 0");

  char *written = Test_WriteOverlay(entities, edited, numEdited, NULL, 1);
  Mem_Free(written);

  Entity_SetKeyValue((Entity *) edited[2], "color", ENTITY_STRING, "1 0 0");

  written = Test_WriteOverlay(entities, edited, numEdited, NULL, 0);
  ck_assert_str_eq(
    "{\n"
    "\t\"classname\" \"light\"\n"
    "\t\"targetname\" \"lamps\"\n"
    "\t\"color\" \"1 0 0\"\n"
    "}\n", written);
  Mem_Free(written);

  Test_FreeEdit(entities, overlaid, edited);

} END_TEST

/**
 * @brief Filesystem fixture, for the collision model, which reads its BSP and its scenarios from it.
 */
static void setupFilesystem(void) {
  Mem_Init();
  Fs_Init(FS_NONE);
  ck_assert(Fs_SetGame(TEST_GAME, NULL));
}

/**
 * @brief Filesystem teardown, which unloads the collision model and deletes the files the tests wrote.
 */
static void teardownFilesystem(void) {

  Cm_LoadModel(NULL, NULL);

  Fs_Delete("maps/check_entity.bsp");
  Fs_Delete("scenarios/check_entity/check-entity.ent");

  Fs_Shutdown();
  Mem_Shutdown();
}

/**
 * @brief Forward declaration of `Test_WriteFile`.
 */
static void Test_WriteFile(const char *path, const char *content);

/**
 * @brief A scenario's title is its worldspawn's message, as one plain line, which the vote and the
 * Create Server tile both show.
 */
START_TEST(check_Cm_ScenarioTitle) {

  Test_WriteFile("scenarios/check_entity/check-entity.ent",
    "{ \"classname\" \"info_landmark\" \"message\" \"not the worldspawn\" }\n"
    "{ \"classname\" \"worldspawn\" \"message\" \"^1The Somme, summer 1916\\nby nobody\" }\n");

  char title[MAX_QPATH];

  ck_assert(Cm_ScenarioTitle("maps/check_entity.bsp", "check-entity", title, sizeof(title)));
  ck_assert_str_eq("The Somme, summer 1916", title);

  // a scenario of that name that does not exist, and a name that is not a scenario's
  ck_assert(!Cm_ScenarioTitle("maps/check_entity.bsp", "missing", title, sizeof(title)));
  ck_assert(!Cm_ScenarioTitle("maps/check_entity.bsp", "../check-entity", title, sizeof(title)));

  Test_WriteFile("scenarios/check_entity/check-entity.ent", "{ \"classname\" \"worldspawn\" }\n");
  ck_assert(!Cm_ScenarioTitle("maps/check_entity.bsp", "check-entity", title, sizeof(title)));
  ck_assert_str_eq("", title);
}
END_TEST

/**
 * @brief Writes text to a file.
 */
static void Test_WriteFile(const char *path, const char *content) {

  File *file = Fs_OpenWrite(path);
  ck_assert_msg(file != NULL, "Failed to open %s for writing", path);

  Fs_Print(file, "%s", content);
  Fs_Close(file);
}

/**
 * @brief Writes a BSP of the map's entities, with nothing to collide with but a brush of the first
 * aerodrome's, its inline model `*1`, and an empty `*2` of the second's.
 */
static void Test_WriteBsp(const char *path) {

  BspFile bsp;
  memset(&bsp, 0, sizeof(bsp));

  bsp.entityString = (char *) mapEntities;
  bsp.entityStringSize = (int32_t) strlen(mapEntities) + 1;

  BspModel models[3];
  memset(models, 0, sizeof(models));
  for (int32_t i = 0; i < 3; i++) {
    models[i].entity = i;
  }

  bsp.models = models;
  bsp.numModels = lengthof(models);

  BspBrush brush;
  memset(&brush, 0, sizeof(brush));
  brush.entity = 1;
  brush.contents = CONTENTS_SOLID;

  bsp.brushes = &brush;
  bsp.numBrushes = 1;

  File *file = Fs_OpenWrite(path);
  ck_assert_ptr_nonnull(file);

  Bsp_Write(file, &bsp);
  Fs_Close(file);
}

/**
 * @brief A scenario's name resolves its entities file in its map's directory of `scenarios/`, so that
 * two maps may each have a scenario of the same name, and only a plain name is a scenario's.
 */
START_TEST(check_Cm_ScenarioPath) {

  char path[MAX_QPATH];

  ck_assert(Cm_ScenarioPath("maps/cappy.bsp", "summer-1916", path, sizeof(path)));
  ck_assert_str_eq("scenarios/cappy/summer-1916.ent", path);

  ck_assert(Cm_ScenarioPath("maps/edge.bsp", "summer-1916", path, sizeof(path)));
  ck_assert_str_eq("scenarios/edge/summer-1916.ent", path);

  ck_assert(!Cm_ScenarioPath("maps/cappy.bsp", NULL, path, sizeof(path)));
  ck_assert(!Cm_ScenarioPath("maps/cappy.bsp", "", path, sizeof(path)));
  ck_assert(!Cm_ScenarioPath("maps/cappy.bsp", "../summer-1916", path, sizeof(path)));
  ck_assert(!Cm_ScenarioPath("maps/cappy.bsp", "edge/summer-1916", path, sizeof(path)));
  ck_assert(!Cm_ScenarioPath("maps/cappy.bsp", "edge\\summer-1916", path, sizeof(path)));
  ck_assert(!Cm_ScenarioPath("maps/cappy.bsp", "summer 1916", path, sizeof(path)));

  ck_assert(!Cm_ScenarioPath(NULL, "summer-1916", path, sizeof(path)));
  ck_assert(!Cm_ScenarioPath("", "summer-1916", path, sizeof(path)));

  char small[24];
  ck_assert(!Cm_ScenarioPath("maps/cappy.bsp", "summer-1916", small, sizeof(small)));

} END_TEST

/**
 * @brief A scenario's name says its kind, which each list of scenarios asks: a sortie's, a campaign's and a part's
 * names begin so, and every other name, a player's own and the empty one of a map as it was built, is a
 * multiplayer match's.
 */
START_TEST(check_Cm_ScenarioKind) {

  ck_assert_int_eq(SCENARIO_PART, Cm_ScenarioKind("_guns"));
  ck_assert_int_eq(SCENARIO_SORTIE, Cm_ScenarioKind("sortie-template"));
  ck_assert_int_eq(SCENARIO_SORTIE, Cm_ScenarioKind("sortie-tmp"));
  ck_assert_int_eq(SCENARIO_CAMPAIGN, Cm_ScenarioKind("campaign-britain-1916-09"));
  ck_assert_int_eq(SCENARIO_MULTIPLAYER, Cm_ScenarioKind("multiplayer-summer-1918"));
  ck_assert_int_eq(SCENARIO_MULTIPLAYER, Cm_ScenarioKind("summer-1918"));
  ck_assert_int_eq(SCENARIO_MULTIPLAYER, Cm_ScenarioKind("sortie"));
  ck_assert_int_eq(SCENARIO_MULTIPLAYER, Cm_ScenarioKind(""));

} END_TEST

/**
 * @brief The server loads the map with the scenario its map list entry names, and announces the
 * scenario it loaded; a client, loading the map anew, overlays the scenario announced, and reads the
 * same entities as the server, the worldspawn's among them, which the client game reads for its fog
 * and the weather. The map's brushes and inline models still find their entities, which keep their
 * indices.
 */
START_TEST(check_Cm_LoadModel_scenario) {

  Test_WriteBsp("maps/check_entity.bsp");

  Test_WriteFile("scenarios/check_entity/check-entity.ent",
    "// a scenario of the test map\n"
    "{\n"
    "  \"classname\" \"worldspawn\"\n"
    "  \"message\" \"The Somme, autumn 1918\"\n"
    "  \"season\" \"autumn\"\n"
    "  \"fog_color\" \"0.6 0.6 0.65\"\n"
    "}\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"targetname\" \"bertangles\" \"aircraft\" \"raf-se5a\" }\n"
    "{ \"classname\" \"misc_balloon_team2\" \"remove\" \"1\" }\n"
    "{ \"classname\" \"info_landmark\" \"name\" \"Bray\" \"origin\" \"300 0 0\" }\n");

  // the server, with its map list entry's scenario
  List *mapList = Entity_LoadAll("{ \"name\" \"check_entity\" \"scenario\" \"check-entity\" }");
  const Entity *entry = mapList->head->element;

  Cm_LoadModel("maps/check_entity.bsp", Entity_Value(entry, "scenario")->string);

  const CollisionBsp *bsp = Cm_Bsp();
  ck_assert_str_eq("check-entity", bsp->scenario);
  ck_assert_int_eq(9, bsp->numEntities);

  ck_assert_ptr_eq(bsp->entities[0], Cm_Worldspawn());
  ck_assert_str_eq("The Somme, autumn 1918", Entity_Value(Cm_Worldspawn(), "message")->string);
  ck_assert_str_eq("autumn", Entity_Value(Cm_Worldspawn(), "season")->string);
  ck_assert_str_eq("miramar", Entity_Value(Cm_Worldspawn(), "sky")->string);

  ck_assert_ptr_eq(bsp->entities[1], bsp->models[1].entity);
  ck_assert_ptr_eq(bsp->entities[1], bsp->brushes[0].entity);
  ck_assert_str_eq("raf-se5a", Entity_Value(bsp->brushes[0].entity, "aircraft")->string);
  ck_assert_str_eq("info_null", Entity_Value(bsp->entities[6], "classname")->string);
  ck_assert_str_eq("Bray", Entity_Value(bsp->entities[8], "name")->string);

  char announced[MAX_QPATH];
  Str_Copy(announced, bsp->scenario, sizeof(announced));

  // its entities' keys and values, to compare with the client's
  char *serverEntities[9];
  for (int32_t i = 0; i < bsp->numEntities; i++) {
    serverEntities[i] = Entity_ToInfoString(bsp->entities[i]);
  }

  Entity_Free(mapList->head->element);
  release(mapList);

  // a client, in a process of its own, with the scenario the server announced
  Cm_LoadModel(NULL, NULL);
  ck_assert_int_eq(0, Cm_Bsp()->numEntities);
  ck_assert_str_eq("", Cm_Bsp()->scenario);

  Cm_LoadModel("maps/check_entity.bsp", announced);

  ck_assert_str_eq("check-entity", bsp->scenario);
  ck_assert_int_eq(9, bsp->numEntities);

  for (int32_t i = 0; i < bsp->numEntities; i++) {
    char *clientEntity = Entity_ToInfoString(bsp->entities[i]);
    ck_assert_str_eq(serverEntities[i], clientEntity);
  }

  // as the client game reads its fog, from the world model's collision BSP
  const Entity *worldspawn = bsp->entities[0];
  ck_assert(Vec3_Equal(MakeVec3(.6f, .6f, .65f), Entity_Value(worldspawn, "fog_color")->vec3));
  ck_assert_str_eq("autumn", Entity_Value(worldspawn, "season")->string);

} END_TEST

/**
 * @brief The scenario is hashed as it is loaded, as a manifest hashes its files, which the server
 * announces: a client whose copy differs, a stale one, say, by so much as a value, has another hash,
 * and one that failed to load has none, so that either is caught, though it has the scenario's name.
 */
START_TEST(check_Cm_LoadModel_scenarioHash) {

  Test_WriteBsp("maps/check_entity.bsp");

  const char *path = "scenarios/check_entity/check-entity.ent";

  Test_WriteFile(path,
    "{ \"classname\" \"worldspawn\" \"season\" \"autumn\" }\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"targetname\" \"bertangles\" \"aircraft\" \"raf-se5a\" }\n");

  // the server's
  Cm_LoadModel("maps/check_entity.bsp", "check-entity");

  char expected[MAX_QPATH];
  ck_assert(Manifest_HashFile(path, expected, sizeof(expected)));
  ck_assert_int_eq(32, Str_Length(expected));
  ck_assert_str_eq(expected, Cm_Bsp()->scenarioHash);

  char announced[MAX_QPATH];
  Str_Copy(announced, Cm_Bsp()->scenarioHash, sizeof(announced));

  // a client with the same scenario proves it
  Cm_LoadModel(NULL, NULL);
  ck_assert_str_eq("", Cm_Bsp()->scenarioHash);

  Cm_LoadModel("maps/check_entity.bsp", "check-entity");
  ck_assert_str_eq(announced, Cm_Bsp()->scenarioHash);

  // one with a stale copy, which differs by a value, has the scenario's name, but not its hash
  Test_WriteFile(path,
    "{ \"classname\" \"worldspawn\" \"season\" \"autumn\" }\n"
    "{ \"classname\" \"func_aerodrome_team1\" \"targetname\" \"bertangles\" \"aircraft\" \"sopwith-camel\" }\n");

  Cm_LoadModel("maps/check_entity.bsp", "check-entity");
  ck_assert_str_eq("check-entity", Cm_Bsp()->scenario);
  ck_assert_str_ne(announced, Cm_Bsp()->scenarioHash);
  ck_assert_int_eq(32, Str_Length(Cm_Bsp()->scenarioHash));

  // and one without it, none
  Fs_Delete(path);

  Cm_LoadModel("maps/check_entity.bsp", "check-entity");
  ck_assert_str_eq("", Cm_Bsp()->scenario);
  ck_assert_str_eq("", Cm_Bsp()->scenarioHash);

} END_TEST

/**
 * @brief Without a scenario, or with one that does not load, the map's entities are its own, and no
 * scenario is announced.
 */
START_TEST(check_Cm_LoadModel_noScenario) {

  Test_WriteBsp("maps/check_entity.bsp");

  const char *scenarios[] = { NULL, "", "check-entity-missing", "../check-entity" };

  for (size_t i = 0; i < lengthof(scenarios); i++) {

    Cm_LoadModel("maps/check_entity.bsp", scenarios[i]);

    const CollisionBsp *bsp = Cm_Bsp();
    ck_assert_str_eq("", bsp->scenario);
    ck_assert_str_eq("", bsp->scenarioHash);
    ck_assert_int_eq(8, bsp->numEntities);
    ck_assert_str_eq("Cappy", Entity_Value(Cm_Worldspawn(), "message")->string);
    ck_assert_int_eq(0, Entity_Value(bsp->entities[1], "aircraft")->parsed);
  }

} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  Suite *suite = suite_create("check_entity");

  {
    TCase *tcase = tcase_create("Entity_ToInfoString");
    tcase_add_checked_fixture(tcase, setup, teardown);
    tcase_add_test(tcase, check_Entity_ToInfoString);

    suite_add_tcase(suite, tcase);
  }

  {
    TCase *tcase = tcase_create("Entity_FromInfoString");
    tcase_add_checked_fixture(tcase, setup, teardown);
    tcase_add_test(tcase, check_Entity_FromInfoString);
    tcase_add_test(tcase, check_Entity_LoadAll_longValue);
    tcase_add_test(tcase, check_Entity_LoadAll_longKey);
    tcase_add_test(tcase, check_Entity_LoadAll_quotedSpaces);
    tcase_add_test(tcase, check_Entity_LoadAll_unquotedSpaces);
    tcase_add_test(tcase, check_Entity_LoadAll_unclosed);

    suite_add_tcase(suite, tcase);
  }

  {
    TCase *tcase = tcase_create("Entity_Overlay");
    tcase_add_checked_fixture(tcase, setup, teardown);
    tcase_add_test(tcase, check_Entity_Overlay_worldspawn);
    tcase_add_test(tcase, check_Entity_Overlay_override);
    tcase_add_test(tcase, check_Entity_Overlay_add);
    tcase_add_test(tcase, check_Entity_Overlay_remove);

    suite_add_tcase(suite, tcase);
  }

  {
    TCase *tcase = tcase_create("Entity_WriteOverlay");
    tcase_add_checked_fixture(tcase, setup, teardown);
    tcase_add_test(tcase, check_Entity_WriteOverlay_unedited);
    tcase_add_test(tcase, check_Entity_WriteOverlay_override);
    tcase_add_test(tcase, check_Entity_WriteOverlay_keeps);
    tcase_add_test(tcase, check_Entity_WriteOverlay_remove);
    tcase_add_test(tcase, check_Entity_WriteOverlay_add);
    tcase_add_test(tcase, check_Entity_WriteOverlay_unnamed);
    tcase_add_test(tcase, check_Entity_WriteOverlay_order);
    tcase_add_test(tcase, check_Entity_WriteOverlay_brush);
    tcase_add_test(tcase, check_Entity_WriteOverlay_shared);

    suite_add_tcase(suite, tcase);
  }

  {
    TCase *tcase = tcase_create("Cm_LoadModel");
    tcase_add_checked_fixture(tcase, setupFilesystem, teardownFilesystem);
    tcase_add_test(tcase, check_Cm_ScenarioPath);
    tcase_add_test(tcase, check_Cm_ScenarioKind);
    tcase_add_test(tcase, check_Cm_ScenarioTitle);
    tcase_add_test(tcase, check_Cm_LoadModel_scenario);
    tcase_add_test(tcase, check_Cm_LoadModel_scenarioHash);
    tcase_add_test(tcase, check_Cm_LoadModel_noScenario);

    suite_add_tcase(suite, tcase);
  }

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
