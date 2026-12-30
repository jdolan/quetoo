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

#include <Objectively/Data.h>
#include <Objectively/JSONContext.h>

#include "bg_vehicle.h"
#include "cg_parts.h"
#include "collision/entity.h"
#include "common/image.h"

/**
 * @brief The most materials that the client reads in a model's skin: its `CG_MAX_MODEL_SKIN_MAPS`, in `cg_client.h`, which a
 * test does not include. The lines after it are ignored, with a warning in the log.
 */
#define TEST_MAX_MODEL_SKIN_MAPS 64

/**
 * @file
 * @brief Aircraft data tests: each aircraft's model, team and aerodrome in the roster, the parts
 * that its model ships with, its seats, and the entity data that tells the other clients how it flies.
 */

/**
 * @brief A wing or the tail that is lost is told in the entity data, with the surfaces that it carries,
 * to every client, and each is read back.
 */
START_TEST(check_Aces_BrokenData) {

  const int32_t structures[] = {
    0,
    PM_LOST_WING_LEFT,
    PM_LOST_WING_RIGHT,
    PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT,
    PM_LOST_TAIL,
    PM_LOST_TAIL | PM_LOST_WING_LEFT,
    PM_LOST_TAIL | PM_LOST_WING_RIGHT | PM_LOST_RUDDER,
  };

  for (size_t i = 0; i < lengthof(structures); i++) {
    const PMoveControls controls = { .elevator = .4f, .aileron = -1.f, .rudder = .6f };

    PMoveControls unpacked;
    float rpm;
    int32_t lost;
    Pm_UnpackAircraftData(Pm_PackAircraftData(&controls, 1313.f, structures[i]), &unpacked, &rpm, &lost);

    ck_assert_int_eq(lost, Pm_LostWithStructures(structures[i]));
    ck_assert_float_eq_tol(rpm, 1310.f, .1f);

    // what it carries is lost, and nothing else is
    ck_assert((lost & PM_LOST_ELEVATOR) == ((structures[i] & PM_LOST_TAIL) ? PM_LOST_ELEVATOR : 0));
    ck_assert((lost & PM_LOST_AILERONS) == ((structures[i] & (PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT)) ? PM_LOST_AILERONS : 0));

    if (!(lost & PM_LOST_ELEVATOR)) {
      ck_assert_float_eq_tol(unpacked.elevator, .4f, .01f);
    }
    if (!(lost & PM_LOST_AILERONS)) {
      ck_assert_float_eq_tol(unpacked.aileron, -1.f, .001f);
    }
    if (!(lost & PM_LOST_RUDDER)) {
      ck_assert_float_eq_tol(unpacked.rudder, .6f, .01f);
    }
  }
} END_TEST

/**
 * @brief The controls' deflections, the engine's speed and the surfaces lost survive their entity
 * data: the deflections to a 123rd, the speed to 10 rpm, up to 2550, and a lost surface as none,
 * which no full deflection is taken for.
 */
START_TEST(check_Aces_AircraftData) {

  const PMoveControls controls = { .elevator = -1.f, .aileron = .5f, .rudder = .3f };

  PMoveControls unpacked;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(Pm_PackAircraftData(&controls, 1313.f, 0), &unpacked, &rpm, &lost);

  ck_assert_float_eq_tol(unpacked.elevator, controls.elevator, .005f);
  ck_assert_float_eq_tol(unpacked.aileron, controls.aileron, .005f);
  ck_assert_float_eq_tol(unpacked.rudder, controls.rudder, .005f);
  ck_assert_float_eq_tol(rpm, 1310.f, .1f);
  ck_assert_int_eq(lost, 0);

  Pm_UnpackAircraftData(Pm_PackAircraftData(&(const PMoveControls) { .elevator = 1.f, .rudder = -1.f }, 99999.f, 0), &unpacked, &rpm, &lost);
  ck_assert_float_eq_tol(unpacked.elevator, 1.f, .001f);
  ck_assert_float_eq_tol(unpacked.rudder, -1.f, .001f);
  ck_assert_float_eq_tol(rpm, 2550.f, .1f);
  ck_assert_int_eq(lost, 0);

  Pm_UnpackAircraftData(Pm_PackAircraftData(&controls, 1313.f, PM_LOST_ELEVATOR | PM_LOST_RUDDER), &unpacked, &rpm, &lost);
  ck_assert_int_eq(lost, PM_LOST_ELEVATOR | PM_LOST_RUDDER);
  ck_assert_float_eq(unpacked.elevator, 0.f);
  ck_assert_float_eq(unpacked.rudder, 0.f);
  ck_assert_float_eq_tol(unpacked.aileron, controls.aileron, .005f);
  ck_assert_float_eq_tol(rpm, 1310.f, .1f);
} END_TEST

/**
 * @brief The deflections an aircraft flew, which the other clients draw, are the commanded ones
 * as the pilot's wounds scale them, the auto-level's when it flies for the pilot, and none for a
 * wreck.
 */
START_TEST(check_Aces_FlownControls) {

  Test_Flight t;
  Test_Launch(&t, Pm_AircraftIndex("spad-s7"), 40.f, 0.f, 1500.f);

  t.controls.elevator = .5f;
  t.controls.aileron = -.4f;
  t.controls.rudder = .8f;
  Test_Step(&t);

  PMoveControls flown = Pm_FlownControls();
  ck_assert_float_eq_tol(flown.elevator, .5f, .01f);
  ck_assert_float_eq_tol(flown.aileron, -.4f, .01f);
  ck_assert_float_eq_tol(flown.rudder, .8f, .01f);

  // a pilot wounded to half health works three quarters of the stick
  t.stats[STAT_HEALTH] = (int16_t) (PM_PILOT_HEALTH * .5f);
  Test_Step(&t);

  flown = Pm_FlownControls();
  ck_assert_float_eq_tol(flown.elevator, .375f, .01f);
  ck_assert_float_eq_tol(flown.aileron, -.3f, .01f);
  ck_assert_float_eq_tol(flown.rudder, .6f, .01f);

  // the auto-level flies a banked aircraft's ailerons whatever the stick says
  t.stats[STAT_HEALTH] = (int16_t) PM_PILOT_HEALTH;
  t.pm.s.viewAngles.z = 60.f;
  t.controls = (PMoveControls) { .throttle = 1.f, .rudder = .5f };
  t.stats[STAT_AUTO_LEVEL] = 1;
  Test_Step(&t);

  flown = Pm_FlownControls();
  ck_assert_float_lt(flown.aileron, -.1f);
  ck_assert_float_eq_tol(flown.rudder, 0.f, .001f);

  // a wreck flies none
  t.pm.s.flags |= PMF_CRASHED;
  t.controls.elevator = 1.f;
  Test_Step(&t);

  flown = Pm_FlownControls();
  ck_assert_float_eq(flown.elevator, 0.f);
  ck_assert_float_eq(flown.aileron, 0.f);
  ck_assert_float_eq(flown.rudder, 0.f);

  // and what is packed is what was flown
  t.pm.s.flags &= ~PMF_CRASHED;
  t.stats[STAT_AUTO_LEVEL] = 0;
  t.controls = (PMoveControls) { .throttle = 1.f, .elevator = -1.f };
  Test_Step(&t);
  flown = Pm_FlownControls();

  PMoveControls unpacked;
  float rpm;
  int32_t lost;
  Pm_UnpackAircraftData(Pm_PackAircraftData(&flown, 0.f, 0), &unpacked, &rpm, &lost);
  ck_assert_float_eq_tol(unpacked.elevator, -1.f, .01f);
} END_TEST

/**
 * @brief Asserts that every vertex of an aircraft's model has its grey, the ambient occlusion that
 * aces-data's acocclusion.py bakes into it, and that whatever writes the model again drops.
 */
static void Test_Occlusion(const char *path) {

  void *buffer;
  ck_assert_msg(Fs_Load(path, &buffer) > 0, "%s", path);

  int32_t numBare = 0;
  for (const char *line = buffer; line && *line; line = strchr(line, '\n') ? strchr(line, '\n') + 1 : NULL) {
    if (line[0] == 'v' && line[1] == ' ') {
      int32_t numValues = 0;
      for (const char *c = line + 1; *c && *c != '\n'; c++) {
        numValues += c[0] == ' ' && c[1] != ' ';
      }
      numBare += numValues < 6;
    }
  }
  Fs_Free(buffer);

  ck_assert_msg(numBare == 0, "%s has %d vertexes with no ambient occlusion: bake it", path, numBare);
}

/**
 * @brief Each aircraft's parts, in its model's aircraft.json, read; each has its three structures, and
 * every model in them is there, and all but the propellers' blades are baked with their ambient
 * occlusion, where the models are present. Where they are not, which is in CI,
 * which fetches only the aircraft.json files, the checks of the models are skipped, and the test
 * says so.
 */
START_TEST(check_Aces_PartsData) {

  const PMoveFiles files = {
    .LoadFile = Fs_Load,
    .FreeFile = Fs_Free,
    .EnumerateFiles = Fs_Enumerate,
    .Warn = Com_Warn_,
  };

  int32_t numSkipped = 0;

  Test_ForEachAeroplane(i) {


    // an aircraft that shares another's model, as the D.VIIF the D.VII's, has its parts too
    const char *name = Pm_AircraftModel(Pm_Aircraft(i));

    PMoveReader reader = { 0 };
    Dictionary *root = Pm_ReadFile(&reader, &files, va("models/aircraft/%s/aircraft.json", name));
    ck_assert_msg(root != NULL, "%s", reader.error);

    CGameParts parts;
    ck_assert_msg(Cg_ReadParts(&reader, root, &parts), "%s", reader.error);
    release(root);

    ck_assert_int_ge(parts.numParts, 3);

    // the models are checked where they are present, which in CI they are not
    const bool models = Fs_Exists(va("models/aircraft/%s/%s.obj", name, name));
    numSkipped += !models;

    if (models) {
      Test_Occlusion(va("models/aircraft/%s/%s.obj", name, name));
    }

    // what spins with each propeller but its blades, which are not baked
    for (int32_t j = 0; j < Pm_Aircraft(i)->numPropellers && models; j++) {
      const char *hub = va("models/aircraft/%s/%s-hub.obj", name, Pm_Aircraft(i)->propellers[j].model);
      if (Fs_Exists(hub)) {
        Test_Occlusion(hub);
      }
    }

    // the guns its gunners hold, and their posts
    for (int32_t j = 0; j < Pm_Aircraft(i)->numMounts && models; j++) {
      const PMoveMount *m = &Pm_Aircraft(i)->mounts[j];
      const char *held[] = { m->weapon, m->post };
      for (size_t k = 0; k < lengthof(held); k++) {
        if (*held[k]) {
          const char *model = va("models/aircraft/%s/%s", name, held[k]);
          Test_Occlusion(model);
        }
      }
    }

    // each is given three structures, a wing of each side and the tail, once
    int32_t numStructures = 0;

    // every aircraft rolls on at least a pair of wheels
    int32_t numWheels = 0;

    for (int32_t j = 0; j < parts.numParts; j++) {
      const CGamePart *part = &parts.parts[j];

      if (*part->model && models) {
        const char *model = va("models/aircraft/%s/%s", name, part->model);
        Test_Occlusion(model);
      }

      ck_assert_int_lt(part->parent, j);

      numStructures += part->structure != CG_BREAK_NONE;

      // the wheels: of the size of a tyre, on an axle that is level, or nearly, and have a model
      if (part->wheels) {
        ck_assert_msg(*part->model, "%s's %s has no model", name, part->name);
        ck_assert_msg(part->radius >= .25f && part->radius <= .5f, "%s's %s has a radius of %g", name, part->name, part->radius);
        ck_assert_msg(part->axis.y > .99f, "%s's %s has an axle of %g, %g, %g", name, part->name, part->axis.x, part->axis.y, part->axis.z);
        ck_assert_msg(part->pivot.z < 0.f && part->pivot.x > 0.f, "%s's %s has its axle at %g, %g, %g", name, part->name,
                      part->pivot.x, part->pivot.y, part->pivot.z);

        // and a model that is not empty: its faces are most of its lines
        if (!models) {
          numWheels++;
          continue;
        }

        void *buffer;
        const int64_t length = Fs_Load(va("models/aircraft/%s/%s", name, part->model), &buffer);
        ck_assert(length > 0);
        int32_t numFaces = 0;
        for (const char *line = buffer; line && *line; line = strchr(line, '\n') ? strchr(line, '\n') + 1 : NULL) {
          numFaces += line[0] == 'f' && line[1] == ' ';
        }
        Fs_Free(buffer);
        ck_assert_msg(numFaces >= 100, "%s's %s has %d faces", name, part->name, numFaces);

        numWheels++;
        continue;
      }

      // a structure, the wings of a side or the tail, turns nothing: it has a model, and the size and
      // the height it lies at when it separates
      if (part->structure != CG_BREAK_NONE) {
        ck_assert_msg(*part->model, "%s's %s has no model", name, part->name);
        ck_assert_msg(part->radius > 0.f && part->rest >= 0.f, "%s's %s has a radius of %g and a rest of %g", name,
                      part->name, part->radius, part->rest);
        continue;
      }

      ck_assert_float_ge(fabsf(Cg_PartDegrees(part, 1.f)) + fabsf(Cg_PartDegrees(part, -1.f)), 1.f);

      // only the E.III's warping wings stay on when their control is lost; any other part is shed
      const bool warps = !Str_Compare(name, "fokker-e3") && part->driver == CG_DEFLECTION_AILERON;
      ck_assert_msg(part->fixed == warps, "%s's %s is %sfixed", name, part->name, part->fixed ? "" : "not ");
    }

    ck_assert_msg(numWheels >= 1, "%s has no wheels", name);
    ck_assert_msg(numStructures == 3, "%s has %d structures", name, numStructures);
  }

  if (numSkipped) {
    fprintf(stderr, "check_Aces_PartsData: SKIPPED the model files of %d of %d aircraft: their .obj files are not in ACES_DATA\n",
            numSkipped, Pm_NumAircraft());
  }
} END_TEST

/**
 * @brief The directories of `models/vehicles`, as `Fs_Enumerate` finds them.
 */
typedef struct {
  char names[PM_MAX_VEHICLE_TYPES][MAX_QPATH];
  int32_t count;
} Test_VehicleDirectories;

static void Test_VehicleDirectory(const char *path, void *data) {
  Test_VehicleDirectories *directories = data;

  if (directories->count < PM_MAX_VEHICLE_TYPES) {
    Str_Copy(directories->names[directories->count++], path, MAX_QPATH);
  }
}

/**
 * @brief The year of a scenario, from its name, as `campaign-britain-1916-07-01` and `multiplayer-summer-1915` have it, or 0 for
 * one that is of no year, as a part, `_roads`, and the `sortie-template` are.
 */
static int32_t Test_ScenarioYear(const char *name) {

  const char *year = strstr(name, "-19");
  if (!year || !isdigit(year[3]) || !isdigit(year[4])) {
    return 0;
  }

  return atoi(year + 1);
}

/**
 * @brief Loads the entities of a file of the data, or an empty list if there is none.
 */
static List *Test_LoadEntities(const char *path) {

  void *buffer;
  if (Fs_Load(path, &buffer) <= 0) {
    return Entity_LoadAll("");
  }

  List *defs = Entity_LoadAll(buffer);
  Fs_Free(buffer);

  return defs;
}

static void Test_FreeEntities(List *defs) {

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(defs);
}

/**
 * @return True if a `path_corner` of the name is in the list, and its kind of net, `road`, `rail` or `river`, is `net`.
 * @param found Set if there is a corner of the name, of whatever net.
 */
static bool Test_CornerIsOn(const List *corners, const char *name, const char *net, bool *found) {

  for (const ListNode *node = corners->head; node; node = node->next) {
    const Entity *def = node->element;

    if (!strcmp(Entity_Value(def, "classname")->string, "path_corner") && !strcmp(Entity_Value(def, "targetname")->string, name)) {
      *found = true;

      const char *kind = Entity_Value(def, "net")->string;
      return !strcmp(*kind ? kind : "road", net);
    }
  }

  return false;
}

/**
 * @brief What `Test_ScenarioVehicles` reads, and what it read: the files that load a vehicle type, and how many scenarios, vehicles
 * and targets it held to what they should be.
 */
typedef struct {
  const PMoveFiles *files;
  int32_t read, vehicles, targets;
} Test_VehicleScenarios;

/**
 * @brief Holds the vehicles that a scenario places to the years that their types served: each of its `func_vehicle`s, `func_train`s
 * and `func_vessel`s, and each car of a consist; and to the net that they drive: the corner that a vehicle's `target` names is one
 * of its map's roads, for a vehicle, its rails, for a train, and its rivers, for a vessel, as a map that is made again may rename
 * them, which leaves the traffic that the scenario holds standing, with no way to go. A mission or a match is of a year, and the
 * sortie's template and the part that makes the traffic are of none: every type of the traffic serves in every year.
 */
static void Test_ScenarioVehicles(const char *path, void *data) {

  Test_VehicleScenarios *scenarios = data;
  const PMoveFiles *files = scenarios->files;

  const int32_t year = Test_ScenarioYear(Basename(path));

  // a part holds no vehicle, but for the traffic's, whose targets are held to the net as any scenario's are
  if (!year && strcmp(Basename(path), "sortie-template.ent") && strcmp(Basename(path), "_traffic.ent")) {
    return;
  }

  void *buffer;
  if (Fs_Load(path, &buffer) <= 0) {
    return;
  }

  List *defs = Entity_LoadAll(buffer);
  Fs_Free(buffer);

  scenarios->read++;

  // the map's own corners, which the game reads from its parts: every scenario of the map drives them
  char directory[MAX_QPATH];
  Str_Copy(directory, path, sizeof(directory));
  *(char *) Basename(directory) = '\0';

  List *roads = Test_LoadEntities(va("%s_roads.ent", directory));
  List *rails = Test_LoadEntities(va("%s_rails.ent", directory));
  List *rivers = Test_LoadEntities(va("%s_rivers.ent", directory));

  for (const ListNode *node = defs->head; node; node = node->next) {
    const Entity *def = node->element;
    const char *classname = Entity_Value(def, "classname")->string;

    // func_vehicle, func_vehicle_team1 and the rest of its classes
    const bool road = !Str_CompareN(classname, "func_vehicle", 12);
    const bool rail = !Str_CompareN(classname, "func_train", 10);
    const bool river = !Str_CompareN(classname, "func_vessel", 11);

    if (!road && !rail && !river) {
      continue;
    }

    scenarios->vehicles++;

    char names[256];
    Str_Copy(names, *Entity_Value(def, "consist")->string ? Entity_Value(def, "consist")->string : Entity_Value(def, "vehicle")->string, sizeof(names));

    char *save = NULL;
    for (char *name = Str_Tokenize(names, " ", &save); name; name = Str_Tokenize(NULL, " ", &save)) {

      const PMoveVehicle *v = Pm_LoadVehicle(name, files);
      ck_assert_msg(v != NULL, "%s places a %s, which did not load", path, name);

      if (year) {
        ck_assert_msg(year >= v->from && year <= v->until, "%s places a %s in %d, which served from %d to %d", path, name, year,
                      v->from, v->until);
      }
    }

    const char *target = Entity_Value(def, "target")->string;
    if (*target) {
      scenarios->targets++;

      bool found = false;
      const char *net = road ? "road" : rail ? "rail" : "river";
      const bool on = Test_CornerIsOn(river ? rivers : rail ? rails : roads, target, net, &found);

      ck_assert_msg(on, "%s places a %s @ %s that drives to %s, %s", path, classname, Entity_Value(def, "origin")->string, target,
                    found ? va("which is not on a %s", net) : "which no corner of the map has: it was named by a map that has been made again");
    }
  }

  Test_FreeEntities(defs);
  Test_FreeEntities(roads);
  Test_FreeEntities(rails);
  Test_FreeEntities(rivers);
}

/**
 * @brief The map directories of `scenarios`, as `Fs_Enumerate` finds them.
 */
typedef struct {
  char names[16][MAX_QPATH];
  int32_t count;
} Test_ScenarioMaps;

static void Test_ScenarioMap(const char *path, void *data) {
  Test_ScenarioMaps *maps = data;

  if (maps->count < (int32_t) lengthof(maps->names)) {
    Str_Copy(maps->names[maps->count++], path, MAX_QPATH);
  }
}

/**
 * @brief A scenario of a year places only the vehicles that served in it: its date is held to each type's `served`.
 */
START_TEST(check_Aces_ScenarioVehicles) {

  const PMoveFiles files = {
    .LoadFile = Fs_Load,
    .FreeFile = Fs_Free,
    .EnumerateFiles = Fs_Enumerate,
    .Warn = Com_Warn_,
  };

  Pm_ClearVehicles();

  ck_assert_int_eq(Test_ScenarioYear("campaign-britain-1916-07-01.ent"), 1916);
  ck_assert_int_eq(Test_ScenarioYear("multiplayer-summer-1915.ent"), 1915);
  ck_assert_int_eq(Test_ScenarioYear("sortie-template.ent"), 0);
  ck_assert_int_eq(Test_ScenarioYear("_roads.ent"), 0);

  static Test_ScenarioMaps maps;
  memset(&maps, 0, sizeof(maps));
  Fs_Enumerate("scenarios/*", Test_ScenarioMap, &maps);

  // a walk that finds no file holds nothing to anything, and passes: say how many it read
  Test_VehicleScenarios scenarios = { .files = &files };

  for (int32_t i = 0; i < maps.count; i++) {
    Fs_Enumerate(va("%s/*.ent", maps.names[i]), Test_ScenarioVehicles, &scenarios);
  }

  ck_assert_msg(maps.count > 0 && scenarios.read > 0, "check_Aces_ScenarioVehicles read %d scenarios of %d maps", scenarios.read, maps.count);

  fprintf(stderr, "check_Aces_ScenarioVehicles: %d vehicles, %d with a target, in %d scenarios of %d maps\n", scenarios.vehicles,
          scenarios.targets, scenarios.read, maps.count);
} END_TEST

/**
 * @brief What `Test_ScenarioMasks` is asked, and tells: the map whose scenarios are read, and how many masks it looked for.
 */
typedef struct {
  const char *map;
  int32_t looked;
} Test_MaskCount;

/**
 * @return True if the data holds an image of that name, as the client game finds one: `Img_LoadSurface`'s formats, by name alone.
 */
static bool Test_MaskExists(const char *name) {

  int64_t size, modified;
  return Img_StatSurface(name, &size, &modified);
}

/**
 * @brief Holds the masks that a scenario's trees and grass grow in to the data: each `misc_vegetation` and `misc_grass` names one,
 * or grows in its map's own, `charts/<map>/terrain` for a tree and `charts/<map>/grass` for grass, and a mask that is not there makes
 * the client game warn and drop every plant of the entity, which the level then has none of. A mask of "" is none, and the plants grow anywhere.
 */
static void Test_ScenarioMasks(const char *path, void *data) {

  Test_MaskCount *count = data;

  void *buffer;
  if (Fs_Load(path, &buffer) <= 0) {
    return;
  }

  List *defs = Entity_LoadAll(buffer);
  Fs_Free(buffer);

  for (const ListNode *node = defs->head; node; node = node->next) {
    const Entity *def = node->element;
    const char *classname = Entity_Value(def, "classname")->string;

    const char *fallback;
    if (!Str_Compare(classname, "misc_vegetation")) {
      fallback = "terrain";
    } else if (!Str_Compare(classname, "misc_grass")) {
      fallback = "grass";
    } else {
      continue;
    }

    char name[MAX_QPATH];

    const Entity *mask = Entity_Value(def, "mask");
    if (mask->parsed & ENTITY_STRING) {
      Str_Copy(name, mask->string, sizeof(name));
    } else {
      Str_Format(name, sizeof(name), "charts/%s/%s", count->map, fallback);
    }

    if (!*name) {
      continue;
    }

    count->looked++;

    ck_assert_msg(Test_MaskExists(name), "%s: a %s at %s grows in the mask %s, which is not an image in the data", path, classname,
                  Entity_Value(def, "origin")->string, name);
  }

  for (const ListNode *node = defs->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(defs);
}

/**
 * @brief A shipped scenario's trees and grass grow in masks that are in the data. Where the data holds no charts at all, which in CI
 * it does not, there is nothing to hold them to, and the test says that it was skipped.
 */
START_TEST(check_Aces_ScenarioMasks) {

  ck_assert(!Test_MaskExists("charts/no-such-map/vegetation"));

  static Test_ScenarioMaps charts;
  memset(&charts, 0, sizeof(charts));
  Fs_Enumerate("charts/*", Test_ScenarioMap, &charts);

  if (!charts.count) {
    fprintf(stderr, "check_Aces_ScenarioMasks: SKIPPED: there are no charts in ACES_DATA\n");
    return;
  }

  static Test_ScenarioMaps maps;
  memset(&maps, 0, sizeof(maps));
  Fs_Enumerate("scenarios/*", Test_ScenarioMap, &maps);

  // every folder of scenarios is a map's, whose charts a scenario that has trees or grass is held to; the data holds no more
  // than the maps' own, but for what another test writes beside them
  int32_t looked = 0;

  for (int32_t i = 0; i < maps.count; i++) {

    Test_MaskCount count = { .map = Basename(maps.names[i]) };
    Fs_Enumerate(va("%s/*.ent", maps.names[i]), Test_ScenarioMasks, &count);

    looked += count.looked;
  }

  // and there are some, or the test holds nothing
  ck_assert_int_gt(looked, 0);
} END_TEST

/**
 * @brief Each vehicle type's `vehicle.json` reads, and is of the First World War: it served in 1914 to 1918 at the
 * widest. Where its model is present, which in CI it is not, it has the skins of the teams that its `teams` lists, `team1.skin`
 * for the Entente's and `team2.skin` for the Central Powers', and `wreck.skin`, and the `variant<n>.skin` of each of its
 * `variants`, and every material that they replace by is there; and where it has wheels, its `parts` read as an aircraft's do,
 * its `hull` is there, and each wheel's model, and each wheel is a tyre's, within the box of the model.
 */
START_TEST(check_Aces_VehicleData) {

  const PMoveFiles files = {
    .LoadFile = Fs_Load,
    .FreeFile = Fs_Free,
    .EnumerateFiles = Fs_Enumerate,
    .Warn = Com_Warn_,
  };

  Pm_ClearVehicles();

  static Test_VehicleDirectories directories;
  memset(&directories, 0, sizeof(directories));
  Fs_Enumerate("models/vehicles/*", Test_VehicleDirectory, &directories);

  int32_t numTypes = 0, numSkipped = 0;

  for (int32_t i = 0; i < directories.count; i++) {
    const char *name = Basename(directories.names[i]);

    if (!Fs_Exists(va("models/vehicles/%s/vehicle.json", name))) {
      continue;
    }

    const PMoveVehicle *v = Pm_LoadVehicle(name, &files);
    ck_assert_msg(v != NULL, "%s did not load", name);
    numTypes++;

    ck_assert_int_ge(v->from, 1914);
    ck_assert_int_le(v->until, 1918);
    ck_assert_msg(v->teams, "%s is used by no one", name);

    // the sound that it makes as it runs: those with an engine make one, which is a loop that is there, a lorry's, a locomotive's
    // or a ship's, and a horse wagon and the cars of a train, which have none, make none
    static const struct {
      const char *name, *sound;
    } sounds[] = {
      { "lorry", "vehicles/lorry" }, { "german-lorry", "vehicles/lorry" }, { "liberty-truck", "vehicles/lorry" },
      { "staff-car", "vehicles/lorry" }, { "locomotive", "vehicles/locomotive" }, { "jinty", "vehicles/locomotive" },
      { "barge", "vehicles/ship" }, { "tug", "vehicles/ship" }, { "v-class-destroyer", "vehicles/ship" },
      { "wagon", "" }, { "railcar", "" }, { "closed-rail-car", "" },
    };

    for (size_t j = 0; j < lengthof(sounds); j++) {
      if (!strcmp(name, sounds[j].name)) {
        ck_assert_msg(!strcmp(v->sound, sounds[j].sound), "%s's sound is \"%s\", not \"%s\"", name, v->sound, sounds[j].sound);
      }
    }

    if (*v->sound) {
      ck_assert_msg(Fs_Exists(va("sounds/%s.wav", v->sound)), "%s's sound, sounds/%s.wav, is missing", name, v->sound);
    }

    if (!Fs_Exists(Pm_VehicleModel(v))) {
      numSkipped++;
      continue;
    }

    // the skins of the teams that used it, and a wreck's, and no more; and the variants'
    char skins[2 + PM_MAX_VEHICLE_VARIANTS + 1][MAX_QPATH];
    size_t numSkins = 0;
    static const char *teamSkins[] = { NULL, "team1", "team2", "wreck" };
    for (int32_t j = 1; j <= 3; j++) {
      if (Pm_VehicleHasSkin(v, j)) {
        Str_Copy(skins[numSkins++], teamSkins[j], MAX_QPATH);
      }
    }
    for (int32_t j = 1; j <= v->variants; j++) {
      Str_Format(skins[numSkins++], MAX_QPATH, "variant%d", j);
    }

    for (size_t j = 0; j < numSkins; j++) {

      const char *path = va("models/vehicles/%s/%s.skin", name, skins[j]);

      void *buffer;
      const int64_t length = Fs_Load(path, &buffer);
      ck_assert_msg(length > 0, "%s is missing", path);

      char *text = Mem_Malloc((size_t) length + 1);
      memcpy(text, buffer, (size_t) length);
      text[length] = '\0';
      Fs_Free(buffer);

      int32_t lines = 0;
      char *save = NULL;
      for (char *line = strtok_r(text, "\r\n", &save); line; line = strtok_r(NULL, "\r\n", &save)) {
        if (*line == '#') {
          continue;
        }

        const char *to = strchr(line, ',');
        ck_assert_msg(to, "%s: %s replaces nothing", path, line);
        ck_assert_msg(Fs_Exists(va("models/%s.mat", to + 1)), "%s: models/%s.mat is missing", path, to + 1);
        lines++;
      }
      Mem_Free(text);

      ck_assert_msg(lines >= 1, "%s replaces no material", path);
      ck_assert_msg(lines <= TEST_MAX_MODEL_SKIN_MAPS, "%s replaces %d materials, and the client reads %d", path, lines,
                    TEST_MAX_MODEL_SKIN_MAPS);
    }

    // its wheels, which are models of their own, and the hull that is left of the whole
    PMoveReader reader = { 0 };
    Dictionary *root = Pm_ReadFile(&reader, &files, va("models/vehicles/%s/vehicle.json", name));
    ck_assert_msg(root != NULL, "%s", reader.error);

    CGameParts parts;
    ck_assert_msg(Cg_ReadParts(&reader, root, &parts), "%s", reader.error);

    char hull[MAX_QPATH] = "";
    Pm_ReadString(&reader, root, NULL, "hull", hull, sizeof(hull), false);
    release(root);

    ck_assert_msg(!parts.numParts || *hull, "%s has wheels and no hull", name);

    if (*hull) {
      ck_assert_msg(Fs_Exists(va("models/vehicles/%s/%s", name, hull)), "%s's hull, %s, is missing", name, hull);
      ck_assert_msg(parts.numParts, "%s has a hull and no wheels", name);
    }

    const Box3 box = Box3_Expand(v->bounds, .1f);
    for (int32_t j = 0; j < parts.numParts; j++) {
      const CGamePart *part = &parts.parts[j];
      ck_assert_msg(part->wheels, "%s's %s is no wheels: a vehicle's parts are its wheels", name, part->name);
      ck_assert_msg(*part->model && Fs_Exists(va("models/vehicles/%s/%s", name, part->model)), "%s's %s: %s is missing", name,
                    part->name, part->model);
      ck_assert_msg(Box3_ContainsPoint(box, part->pivot), "%s's %s turns about a pivot outside the vehicle", name, part->name);
      ck_assert_msg(part->pivot.z >= part->radius * .8f && part->pivot.z <= part->radius * 1.2f, "%s's %s is not a wheel of its radius on the ground",
                    name, part->name);
    }
  }

  ck_assert_msg(numTypes > 0, "no models/vehicles/*/vehicle.json: aces-data has no vehicles");

  if (numSkipped) {
    fprintf(stderr, "check_Aces_VehicleData: SKIPPED the skins of %d of %d types: their models are not in ACES_DATA\n",
            numSkipped, numTypes);
  }

  Pm_ClearVehicles();
} END_TEST

/**
 * @return The box about a model's vertexes, in an aircraft's coordinates: an OBJ's are x ahead, y up and z left.
 */
static Box3 Test_ModelBounds(const char *path) {

  void *buffer;
  ck_assert_msg(Fs_Load(path, &buffer) > 0, "%s", path);

  Box3 bounds = Box3_Null();
  for (const char *line = buffer; line && *line; line = strchr(line, '\n') ? strchr(line, '\n') + 1 : NULL) {
    if (line[0] == 'v' && line[1] == ' ') {
      char *c = (char *) line + 1;
      const float ahead = strtof(c, &c);
      const float up = strtof(c, &c);
      const float left = strtof(c, &c);
      bounds = Box3_Append(bounds, MakeVec3(ahead, left, up));
    }
  }
  Fs_Free(buffer);

  return bounds;
}

/**
 * @brief The height of open air, in metres, that an aileron's hit box may take in above or below its ailerons.
 */
#define TEST_AILERON_GAP .15f

/**
 * @brief An aileron's hit box holds ailerons, and no open air: one box a side that spans two or three wings
 * would let a round that passes between them damage an aileron. And each aileron lies in such a box. Where the
 * models are not, as in CI, the aircraft are skipped.
 */
START_TEST(check_Aces_AileronBoxes) {

  const PMoveFiles files = {
    .LoadFile = Fs_Load,
    .FreeFile = Fs_Free,
    .EnumerateFiles = Fs_Enumerate,
    .Warn = Com_Warn_,
  };

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    const char *name = Pm_AircraftModel(a);

    if (!Fs_Exists(va("models/aircraft/%s/%s.obj", name, name))) {
      continue;
    }

    PMoveReader reader = { 0 };
    Dictionary *root = Pm_ReadFile(&reader, &files, va("models/aircraft/%s/aircraft.json", name));
    ck_assert_msg(root != NULL, "%s", reader.error);

    CGameParts parts;
    ck_assert_msg(Cg_ReadParts(&reader, root, &parts), "%s", reader.error);
    release(root);

    Box3 ailerons[CG_MAX_PARTS];
    int32_t numAilerons = 0;

    for (int32_t j = 0; j < parts.numParts; j++) {
      const CGamePart *part = &parts.parts[j];
      if (part->driver == CG_DEFLECTION_AILERON && *part->model) {
        ailerons[numAilerons++] = Test_ModelBounds(va("models/aircraft/%s/%s", name, part->model));
      }
    }

    int32_t numBoxed = 0;
    bool boxed[CG_MAX_PARTS] = { false };

    for (int32_t j = 0; j < a->numHitBoxes; j++) {
      if (a->hitZones[j] != PM_ZONE_AILERONS) {
        continue;
      }

      const Box3 box = a->hitBoxes[j];

      // climb from the box's floor, over the ailerons within it, each no further above the last than the gap
      float covered = box.mins.z;
      for (bool climbed = true; climbed; ) {
        climbed = false;

        for (int32_t k = 0; k < numAilerons; k++) {
          const Box3 b = ailerons[k];
          if (Box3_Intersects(box, b) && b.mins.z <= covered + TEST_AILERON_GAP && b.maxs.z > covered) {
            covered = b.maxs.z;
            climbed = true;
          }
        }
      }

      ck_assert_msg(covered >= box.maxs.z - TEST_AILERON_GAP, "%s's aileron box from %g to %g up has open air above %g",
                    a->name, box.mins.z, box.maxs.z, covered);

      for (int32_t k = 0; k < numAilerons; k++) {
        if (!boxed[k] && Box3_ContainsPoint(box, Box3_Center(ailerons[k]))) {
          boxed[k] = true;
          numBoxed++;
        }
      }
    }

    ck_assert_msg(numBoxed == numAilerons, "%s has %d of %d ailerons in a hit box", a->name, numBoxed, numAilerons);
  }
} END_TEST

/**
 * @brief The roster is published in a few config strings, and read back from them whole and in order: a
 * full one, of the longest names there may be, and one that ends within a string.
 */
START_TEST(check_Aces_RosterStrings) {

  static char written[MAX_AIRCRAFT][MAX_QPATH], read[MAX_AIRCRAFT][MAX_QPATH];
  const char *names[MAX_AIRCRAFT];

  for (int32_t i = 0; i < MAX_AIRCRAFT; i++) {
    memset(written[i], 'a' + i % 26, MAX_QPATH - 1);
    names[i] = written[i];
  }

  const int32_t counts[] = { 0, 1, AIRCRAFT_PER_STRING, AIRCRAFT_PER_STRING + 3, MAX_AIRCRAFT };
  for (size_t c = 0; c < lengthof(counts); c++) {

    int32_t count = 0;
    for (int32_t i = 0; i < MAX_AIRCRAFT_STRINGS; i++) {
      char string[MAX_STRING_CHARS];
      Pm_FormatRoster(names, counts[c], i, string, sizeof(string));
      count = Pm_ParseRoster(string, read, count);
    }

    ck_assert_int_eq(count, counts[c]);
    for (int32_t i = 0; i < count; i++) {
      ck_assert_str_eq(read[i], written[i]);
    }
  }
} END_TEST

/**
 * @brief An aircraft's model directory is its name, unless it names another's, and is never empty.
 */
START_TEST(check_Aces_AircraftModel) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    const char *model = Pm_AircraftModel(a);

    ck_assert_ptr_nonnull(model);
    ck_assert(*model);

    if (!*a->model) {
      ck_assert_str_eq(model, a->name);
    }
  }
} END_TEST

/**
 * @brief In team play each team flies its own aircraft, and every aircraft has a team and a title.
 */
START_TEST(check_Aces_AircraftAllowed) {

  const int32_t spadS7 = Pm_AircraftIndex("spad-s7"), fokkerDr1 = Pm_AircraftIndex("fokker-dr1");
  const int32_t gotha = Pm_AircraftIndex("gotha-g5"), handleyPage = Pm_AircraftIndex("handley-page-o400");

  ck_assert(Pm_AircraftAllowed(spadS7, TEAM_RED));
  ck_assert(!Pm_AircraftAllowed(spadS7, TEAM_BLUE));
  ck_assert(Pm_AircraftAllowed(fokkerDr1, TEAM_BLUE));
  ck_assert(!Pm_AircraftAllowed(fokkerDr1, TEAM_RED));
  ck_assert(Pm_AircraftAllowed(fokkerDr1, TEAM_NONE));

  ck_assert(Pm_AircraftAllowed(gotha, TEAM_BLUE));
  ck_assert(!Pm_AircraftAllowed(gotha, TEAM_RED));
  ck_assert(Pm_AircraftAllowed(gotha, TEAM_NONE));
  ck_assert(Pm_AircraftAllowed(handleyPage, TEAM_RED));
  ck_assert(!Pm_AircraftAllowed(handleyPage, TEAM_BLUE));

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    ck_assert_msg(*a->title, "%s has no title", a->name);
    ck_assert_msg(Pm_AircraftAllowed(i, TEAM_RED) != Pm_AircraftAllowed(i, TEAM_BLUE),
                  "%s flies for neither team, or both", a->name);
  }
} END_TEST

/**
 * @brief An aerodrome keeps the aircraft it names, each by its whole name, or all, and any is kept with no aerodrome.
 */
START_TEST(check_Aces_AircraftKept) {

  const int32_t d7 = Pm_AircraftIndex("fokker-d7"), d7f = Pm_AircraftIndex("fokker-d7f");
  const int32_t dr1 = Pm_AircraftIndex("fokker-dr1");

  ck_assert(Pm_AircraftKept(NULL, d7));
  ck_assert(Pm_AircraftKept("", d7));
  ck_assert(Pm_AircraftKept(PM_AIRCRAFT_ALL, d7));

  ck_assert(Pm_AircraftKept("fokker-d7", d7));
  ck_assert(!Pm_AircraftKept("fokker-d7", d7f));
  ck_assert(!Pm_AircraftKept("fokker-d7f", d7));
  ck_assert(Pm_AircraftKept("fokker-d7f fokker-d7", d7));
  ck_assert(Pm_AircraftKept("fokker-d7 fokker-d7f", d7f));
  ck_assert(Pm_AircraftKept("pfalz-d3 fokker-dr1 albatros-d5", dr1));
  ck_assert(!Pm_AircraftKept("pfalz-d3 albatros-d5", dr1));
} END_TEST

/**
 * @brief The fuel is carried in decilitres, in an int16_t: no aircraft's tank holds more than the
 * 3276.7 litres that it can count.
 */
START_TEST(check_Aces_FuelFitsStat) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_msg(a->fuel > 0.f && a->fuel * 10.f <= INT16_MAX, "%s holds %.1f L", a->name, a->fuel);
  }
} END_TEST

/**
 * @brief Each aircraft names the nations that flew it, its builder first, and flies for its builder's team:
 * a Nieuport is French, and the Entente's, whoever else flew it.
 */
START_TEST(check_Aces_Nations) {

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_msg(a->nations & (1u << a->nation), "%s: its builder did not fly it", a->name);
    ck_assert_msg(a->faction == (a->nation < PM_NATION_GERMANY ? PM_FACTION_ENTENTE : PM_FACTION_CENTRAL),
                  "%s flies for another team than its builder's", a->name);
  }

  const PMoveAircraft *spad = Pm_Aircraft(Pm_AircraftIndex("spad-s13"));
  ck_assert_int_eq(spad->nation, PM_NATION_FRANCE);
  ck_assert_int_eq(spad->nations, (1u << PM_NATION_BRITAIN) | (1u << PM_NATION_FRANCE) | (1u << PM_NATION_USA) | (1u << PM_NATION_ITALY));

  const PMoveAircraft *albatros = Pm_Aircraft(Pm_AircraftIndex("albatros-d3"));
  ck_assert_int_eq(albatros->nation, PM_NATION_GERMANY);
  ck_assert(albatros->nations & (1u << PM_NATION_AUSTRIA_HUNGARY));

  ck_assert_str_eq(Pm_NationName(PM_NATION_USA), "usa");
  ck_assert_str_eq(Pm_NationName(PM_NATION_AUSTRIA_HUNGARY), "austria-hungary");

} END_TEST

/**
 * @brief The types of bomb weigh what the Air Ministry's leaflets say the British did, and each blast
 * reaches by the cube root of its mass from the 20 lb Cooper's. Every aircraft's loads are each offered
 * whole and then halved, but a load of one bomb, and the aircraft that carried them carry their
 * published loads: the O/400 its sixteen 112 lb bombs first, which its climb was published with, eight
 * 250 lb, or the one 1,650 lb SN; the Breguet 14 B.2 Michelin's 32 bombs of 8 kg; the Camel and the
 * S.E.5a four Cooper bombs; and the Gotha G.V seven of 50 kg first, or one of 300 kg.
 */
START_TEST(check_Aces_BombLoads) {

  ck_assert_ptr_eq(Pm_Bomb(0), Pm_FindBomb("20lb"));
  ck_assert_ptr_null(Pm_FindBomb("cookie"));
  ck_assert_float_eq_tol(Pm_FindBomb("20lb")->mass, 24.f * .4536f, .05f);
  ck_assert_float_eq_tol(Pm_FindBomb("112lb")->mass, 116.5f * .4536f, .05f);
  ck_assert_float_eq_tol(Pm_FindBomb("250lb")->mass, 250.f * .4536f, .05f);
  ck_assert_float_eq_tol(Pm_FindBomb("1650lb")->mass, 1650.f * .4536f, .05f);

  ck_assert_float_eq_tol(Pm_BombScale(Pm_Bomb(0)), 1.f, .001f);
  ck_assert_float_eq_tol(Pm_BombScale(Pm_FindBomb("1650lb")), 4.09f, .01f);

  for (int32_t i = 0; i < Pm_NumBombs(); i++) {
    ck_assert_ptr_eq(Pm_Bomb(Pm_BombIndex(Pm_Bomb(i))), Pm_Bomb(i));
    ck_assert_ptr_eq(Pm_FindBomb(Pm_Bomb(i)->name), Pm_Bomb(i));
  }

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    for (int32_t j = 0; j < a->numBombLoads; j++) {
      const PMoveBombLoad *load = &a->bombLoads[j];
      if (load->count == 1) {
        continue;
      }

      ck_assert_msg(j + 1 < a->numBombLoads, "%s's load of %d is not halved", a->name, load->count);
      const PMoveBombLoad *half = &a->bombLoads[++j];
      ck_assert_msg(half->bomb == load->bomb && half->count == load->count / 2, "%s's load of %d %s is halved as %d %s",
                    a->name, load->count, load->bomb->name, half->count, half->bomb->name);
    }
  }

  const struct {
    const char *aircraft, *bomb;
    int32_t count;
    bool first;
  } published[] = {
    { "handley-page-o400", "112lb", 16, true },
    { "handley-page-o400", "250lb", 8, false },
    { "handley-page-o400", "1650lb", 1, false },
    { "breguet-14", "8kg", 32, false },
    { "sopwith-camel", "20lb", 4, true },
    { "raf-se5a", "20lb", 4, true },
    { "gotha-g5", "50kg", 7, true },
    { "gotha-g5", "300kg", 1, false },
  };

  for (size_t i = 0; i < lengthof(published); i++) {
    const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex(published[i].aircraft));
    ck_assert_str_eq(a->name, published[i].aircraft);

    bool found = false;
    for (int32_t j = 0; j < a->numBombLoads; j++) {
      const PMoveBombLoad *load = &a->bombLoads[j];
      if (!strcmp(load->bomb->name, published[i].bomb) && load->count == published[i].count) {
        ck_assert_msg(j == 0 || !published[i].first, "%s's first load is not %d %s", a->name, published[i].count,
                      published[i].bomb);
        found = true;
      }
    }
    ck_assert_msg(found, "%s does not carry %d %s", a->name, published[i].count, published[i].bomb);
  }
} END_TEST

/**
 * @brief The level bombers have bomb sights, beneath their fuselages, within their bounds; and only an
 * aircraft that carries bombs has one.
 */
START_TEST(check_Aces_BombSights) {

  const char *bombers[] = { "handley-page-o400", "gotha-g5", "caproni-ca3", "breguet-14", "caudron-g4" };

  for (size_t i = 0; i < lengthof(bombers); i++) {
    const PMoveAircraft *a = Pm_Aircraft(Pm_AircraftIndex(bombers[i]));
    ck_assert_str_eq(a->name, bombers[i]);
    ck_assert_msg(a->hasBombSight, "%s has no bomb sight", a->name);
  }

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    if (!a->hasBombSight) {
      continue;
    }

    Test_Report("%s's bomb sight is at (%.2f, %.2f, %.2f)\n", a->name, a->bombSight.x, a->bombSight.y, a->bombSight.z);

    ck_assert_msg(a->numBombLoads > 0, "%s has a bomb sight, and no bombs", a->name);
    ck_assert_msg(Box3_ContainsPoint(a->bounds, a->bombSight), "%s's bomb sight is out of its bounds", a->name);
    ck_assert_msg(a->bombSight.z < 0.f, "%s's bomb sight is not beneath it", a->name);
  }
} END_TEST

/**
 * @brief What the game assumes of every aircraft that its loader cannot express: the coefficients that
 * are solved from its spec sheet are positive and finite, its damage zones have the pilot and the engine
 * that the damage and the flare pistol look for, and a gunner for each mount, and its loadout and
 * rounds fit the 16-bit statistics and inventory that carry them.
 */
START_TEST(check_Aces_AircraftInvariants) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);
    const char *name = a->name;

    // solved from its spec sheet and its parts: a flight model that divides by any of these
    const float solved[] = {
      a->liftMax, a->stallAngle, a->trimAngle, a->takeoffAngle, a->dragZero, a->dragInduced, a->radius,
    };
    for (size_t j = 0; j < lengthof(solved); j++) {
      ck_assert_msg(isfinite(solved[j]) && solved[j] > 0.f, "%s's coefficient %zu is %g", name, j, solved[j]);
    }
    ck_assert_msg(a->takeoffAngle >= a->trimAngle, "%s takes off at %g, trimmed at %g", name, a->takeoffAngle, a->trimAngle);
    ck_assert_msg(a->numExtremities > 0, "%s has no extremities to strike the world with", name);
    ck_assert_msg(isfinite(a->groundPitch), "%s has a ground pitch of %g", name, a->groundPitch);

    // its engine and its propellers
    ck_assert_msg(a->powerplant, "%s has no engine", name);
    ck_assert_msg(a->numPropellers > 0, "%s has no propeller", name);
    ck_assert_msg(a->rpm > 0.f && a->rpmMax > a->rpm, "%s runs at %g rpm, to %g", name, a->rpm, a->rpmMax);
    ck_assert_msg(a->temperatureMin > 0.f && a->temperatureMax > a->temperatureMin, "%s runs %g to %g degrees", name,
                  a->temperatureMin, a->temperatureMax);

    // it stands on its wheels, which are below it, with its skid behind them
    ck_assert_msg(a->track > 0.f && a->wheels.z < 0.f && a->skid.z < 0.f, "%s stands on %g, %g, %g, track %g", name,
                  a->wheels.x, a->wheels.z, a->skid.z, a->track);

    // its damage zones: a pilot, whom a flare pistol and a wound find, and an engine for each propeller, each of which
    // stops a line of fire, and each surface and gunner that its damage takes away
    int32_t zones[PM_ZONE_GUNNER_2 + 1] = { 0 };
    for (int32_t j = 0; j < a->numHitBoxes; j++) {
      ck_assert_int_ge(a->hitZones[j], PM_ZONE_AIRFRAME);
      ck_assert_int_le(a->hitZones[j], PM_ZONE_GUNNER_2);
      zones[a->hitZones[j]]++;
    }

    ck_assert_msg(zones[PM_ZONE_PILOT] >= 1, "%s has no pilot zone", name);
    ck_assert_msg(zones[PM_ZONE_ENGINE] == a->numPropellers, "%s has %d engine zones for %d propellers", name,
                  zones[PM_ZONE_ENGINE], a->numPropellers);
    ck_assert_msg(zones[PM_ZONE_AIRFRAME] >= 1, "%s has no airframe zone", name);
    ck_assert_msg(zones[PM_ZONE_ELEVATOR] >= 1, "%s has no elevator zone", name);
    ck_assert_msg(zones[PM_ZONE_AILERONS] >= 1, "%s has no aileron zone", name);
    ck_assert_msg(zones[PM_ZONE_RUDDER] >= 1, "%s has no rudder zone", name);

    // a gunner at each mount, but where the gunner of another works it, and at no other
    ck_assert_int_le(a->numMounts, MAX_AIRCRAFT_MOUNTS);
    int32_t men = 0;
    for (int32_t j = 0; j < MAX_AIRCRAFT_MOUNTS; j++) {
      const int32_t gunners = zones[PM_ZONE_GUNNER + j];
      if (j < a->numMounts) {
        const bool own = Pm_MountGunner(a, j) == j;
        men += own;
        ck_assert_msg(own ? gunners >= 1 : gunners == 0, "%s has %d gunner zones for mount %d", name, gunners, j);
        ck_assert_msg(a->mounts[j].gunType, "%s's mount %d has no gun", name, j);
      } else {
        ck_assert_msg(gunners == 0, "%s has a gunner zone for mount %d, which it has not", name, j);
      }
    }
    ck_assert_msg(a->crew > men, "%s has a crew of %d for a pilot and %d gunners", name, a->crew, men);

    // a gun drawn in its gunner's hands is drawn where it fires from: over its arcs, the tracers from its
    // drawn muzzle run within half a metre of the server's bullets, which start at the mount's
    for (int32_t j = 0; j < a->numMounts; j++) {
      const PMoveMount *m = &a->mounts[j];
      if (!*m->weapon) {
        continue;
      }

      const int32_t seat = Pm_MountSeat(a, j);
      ck_assert_msg(seat != -1, "%s's mount %d holds a gun, and has no gunner", name, j);

      for (float bearing = m->bearingMin; bearing <= m->bearingMax; bearing += 5.f) {
        for (float elevation = m->elevationMin; elevation <= m->elevationMax; elevation += 5.f) {
          const float cosine = cosf(Radians(elevation));
          const Vec3 dir = MakeVec3(cosine * cosf(Radians(bearing)), cosine * sinf(Radians(bearing)),
                                    sinf(Radians(elevation)));

          const Vec3 offset = Vec3_Subtract(Pm_DrawnMuzzle(m, a->seats[seat].origin, bearing, elevation), m->gun);
          const float beside = Vec3_Length(Vec3_Subtract(offset, Vec3_Scale(dir, Vec3_Dot(offset, dir))));

          ck_assert_msg(beside < .5f, "%s's mount %d draws its muzzle %g m beside its bullets at %g, %g", name, j,
                        beside, bearing, elevation);
        }
      }
    }

    // its fixed guns, and the rounds they hold, which are carried in the int16_t inventory
    for (int32_t j = 0; j < a->numGuns; j++) {
      ck_assert_msg(a->gunTypes[j], "%s's gun %d is not loaded", name, j);
    }
    ck_assert_msg((int64_t) a->bullets * a->numGuns <= INT16_MAX, "%s carries %d rounds", name, a->bullets * a->numGuns);
    ck_assert_msg(a->numGuns == 0 || a->bullets > 0, "%s has guns and no rounds", name);
    for (int32_t j = 0; j < a->numBombLoads; j++) {
      const PMoveBombLoad *load = &a->bombLoads[j];
      ck_assert_msg(load->bomb && load->count > 0 && load->count <= INT16_MAX, "%s's load %d carries %d bombs", name,
                    j, load->count);
    }
  }
} END_TEST

/**
 * @brief Reads seats from JSON text, as an aircraft.json has them.
 */
static bool Test_ReadSeats(const char *text, PMoveAircraft *a, char *error, size_t size) {

  JSONContext *context = $(alloc(JSONContext), init);
  Data *data = $$(Data, dataWithConstMemory, (ident) text, strlen(text));

  PMoveReader reader = { .path = "test" };
  bool read = false;

  ident root = $(context, objectFromData, data, 0);
  if (root && $((Object *) root, isKindOfClass, _Dictionary())) {
    read = Pm_ReadSeats(&reader, root, a);
  } else if (root) {
    Pm_ReadError(&reader, "must hold an object");
  } else {
    const Error *e = $(context->errors, firstObject);
    Pm_ReadError(&reader, "%s", e->message->chars);
  }

  snprintf(error, size, "%s", reader.error);

  release(root);
  release(data);
  release(context);

  return read;
}

/**
 * @brief Only a two-seater is a heavy fighter: an aircraft of one seat that says so is refused, so that the key,
 * which a bot reads as "fly it as a scout is flown", is never one a single-seater carries, and no aircraft with
 * three seats or more, whose gunners it is flown for, may have it.
 */
START_TEST(check_Aces_HeavyFighters) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_msg(!a->heavyFighter || a->numSeats == 2, "%s is a heavy fighter, with %d seats", a->name, a->numSeats);
  }
} END_TEST

/**
 * @brief Every aircraft says how many Camels' gunfire its airframe takes, which is as strong as its size
 * would have it, from a third of it to six times it: a bomber is not as fragile as a fighter, a fighter that
 * history gave a name for weakness or strength is not out of the run of them, and a figure above that is a typo
 * (the pilot, not the airframe, brings a fighter down once the airframe takes twice a Camel's). It has a pilot to
 * fly it, and a second pilot's box is a second pilot.
 */
START_TEST(check_Aces_AircraftRobustness) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_msg(isfinite(a->robustness) && a->robustness > 0.f, "%s's robustness is %g", a->name, a->robustness);

    const float size = sqrtf(a->mass / 659.f);
    ck_assert_msg(a->robustness >= .35f * size && a->robustness <= 6.f * size,
                  "%s's robustness is %g, for a size of %g", a->name, a->robustness, size);

    ck_assert_msg(a->pilots >= 1, "%s has no pilot's box to strike", a->name);
  }
} END_TEST

/**
 * @brief Seats are each the origin of the pilot model seated there, the pilot's first: one at least,
 * and no more than an aircraft may have. Anything else is refused, and says where.
 */
START_TEST(check_Aces_SeatsConfig) {

  PMoveAircraft a;
  char error[MAX_STRING_CHARS];

  // the Gotha's: its pilot, its nose gunner and its rear gunner
  const char *gotha =
    "{ \"seats\": [\n"
    "  // the pilot\n"
    "  { \"origin\": [3.93665, 0.17982, -0.08639] },\n"
    "  { \"origin\": [5.31229, 0, 0.26308] },\n"
    "  { \"origin\": [1.54229, 0, 0.26308] },\n"
    "] }\n";

  memset(&a, 0, sizeof(a));
  ck_assert_msg(Test_ReadSeats(gotha, &a, error, sizeof(error)), "%s", error);
  ck_assert_int_eq(a.numSeats, 3);
  ck_assert_float_eq_tol(a.seats[0].origin.x, 3.93665f, 1e-5f);
  ck_assert_float_eq_tol(a.seats[0].origin.y, .17982f, 1e-5f);
  ck_assert_float_eq_tol(a.seats[0].origin.z, -.08639f, 1e-5f);
  ck_assert_float_eq_tol(a.seats[2].origin.x, 1.54229f, 1e-5f);

  // read again, they are the file's, not the last file's as well
  ck_assert(Test_ReadSeats("{ \"seats\": [ { \"origin\": [1, 0, 0] } ] }", &a, error, sizeof(error)));
  ck_assert_int_eq(a.numSeats, 1);

  const char *invalid[] = {
    "{}",
    "{ \"seats\": [] }",
    "{ \"seats\": {} }",
    "{ \"seats\": [ [1, 0, 0] ] }",
    "{ \"seats\": [ {} ] }",
    "{ \"seats\": [ { \"origin\": [1, 0] } ] }",
    "{ \"seats\": [ { \"origin\": \"pilot\" } ] }",
    "{ \"seats\": [ { \"origin\": [1, 0, 0], \"facing\": 180 } ] }",
    "{ \"seats\": [ { \"orgin\": [1, 0, 0] } ] }",
    ("{ \"seats\": [ { \"origin\": [1, 0, 0] }, { \"origin\": [2, 0, 0] }, { \"origin\": [3, 0, 0] },"
     " { \"origin\": [4, 0, 0] }, { \"origin\": [5, 0, 0] } ] }"),
  };

  for (size_t i = 0; i < lengthof(invalid); i++) {
    memset(&a, 0, sizeof(a));
    ck_assert_msg(!Test_ReadSeats(invalid[i], &a, error, sizeof(error)), "%s", invalid[i]);
    ck_assert_msg(strstr(error, "seats"), "%s: %s", invalid[i], error);
  }
} END_TEST

/**
 * @brief Every aircraft has a seat that it is flown from, its first, and no more seats than its crew,
 * each of them within its bounds.
 */
START_TEST(check_Aces_Seats) {

  Test_ForEachAeroplane(i) {

    const PMoveAircraft *a = Pm_Aircraft(i);

    ck_assert_msg(a->numSeats >= 1, "%s has no seat to be flown from", a->name);
    ck_assert_msg(a->numSeats <= a->crew, "%s has %d seats for a crew of %d", a->name, a->numSeats, a->crew);

    for (int32_t j = 0; j < a->numSeats; j++) {
      const Vec3 seat = a->seats[j].origin;
      ck_assert_msg(Box3_ContainsPoint(a->bounds, seat), "%s's seat %d, %g %g %g, is outside it", a->name, j,
                    seat.x, seat.y, seat.z);
    }
  }
} END_TEST

/**
 * @see tests_aces.h
 */
/**
 * @brief Aces's world scale is one fact, a unit to a metre, from which the sound distances follow:
 * what the sound stage derives from it equals the literals it was given before, and the default's
 * scale still derives the default's distances exactly.
 */
START_TEST(check_Aces_UnitsPerMetre) {

  ck_assert_float_eq(ACES_UNITS_PER_METRE, 1.f);

  // the sound distances, in aces's units, as they were: 6.502 m and 52.019 m
  const float scale = Sound_DistanceScale(ACES_UNITS_PER_METRE);
  ck_assert_float_eq(scale, 1.f / UNITS_PER_METRE);
  ck_assert_float_eq_tol(SOUND_REFERENCE_DISTANCE * scale, 6.502f, 1e-3f);
  ck_assert_float_eq_tol(SOUND_MAX_DISTANCE * scale, 52.019f, 1e-3f);

  // and the default's, a unit to an inch, scales by exactly 1
  ck_assert_float_eq(Sound_DistanceScale(UNITS_PER_METRE), 1.f);

} END_TEST

/**
 * @brief The paintings of oil that GogglesView lands on the goggles, three of each of its layers, and
 * the droplets that a rotary showers them with, six sprites, are in aces-data, as its goggles_oil.py
 * paints them.
 */
START_TEST(check_Aces_OilPaintings) {

  const char *layers[] = { "film", "splash", "spray" };

  for (size_t i = 0; i < lengthof(layers); i++) {
    for (int32_t n = 1; n <= 3; n++) {
      const char *name = va("pics/oil/%s-%d.png", layers[i], n);
      ck_assert_msg(Fs_Exists(name), "%s is missing", name);
    }
  }

  for (int32_t n = 0; n < 6; n++) {
    const char *name = va("sprites/rain/drop_%d.png", n);
    ck_assert_msg(Fs_Exists(name), "%s is missing", name);
  }
} END_TEST

void Test_AddDataTests(TCase *tcase) {

  tcase_add_test(tcase, check_Aces_UnitsPerMetre);

  tcase_add_test(tcase, check_Aces_AircraftData);
  tcase_add_test(tcase, check_Aces_RosterStrings);
  tcase_add_test(tcase, check_Aces_FlownControls);
  tcase_add_test(tcase, check_Aces_PartsData);
  tcase_add_test(tcase, check_Aces_AileronBoxes);
  tcase_add_test(tcase, check_Aces_AircraftAllowed);
  tcase_add_test(tcase, check_Aces_AircraftKept);
  tcase_add_test(tcase, check_Aces_AircraftModel);
  tcase_add_test(tcase, check_Aces_BrokenData);
  tcase_add_test(tcase, check_Aces_FuelFitsStat);
  tcase_add_test(tcase, check_Aces_Nations);
  tcase_add_test(tcase, check_Aces_VehicleData);
  tcase_add_test(tcase, check_Aces_ScenarioVehicles);
  tcase_add_test(tcase, check_Aces_ScenarioMasks);
  tcase_add_test(tcase, check_Aces_AircraftInvariants);
  tcase_add_test(tcase, check_Aces_AircraftRobustness);
  tcase_add_test(tcase, check_Aces_HeavyFighters);
  tcase_add_test(tcase, check_Aces_BombLoads);
  tcase_add_test(tcase, check_Aces_BombSights);
  tcase_add_test(tcase, check_Aces_SeatsConfig);
  tcase_add_test(tcase, check_Aces_Seats);
  tcase_add_test(tcase, check_Aces_OilPaintings);
}
