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

#include "sv_local.h"

/**
 * @brief The scenario the editor edits, if the level has one.
 */
static struct {
  /**
   * @brief The scenario's name.
   */
  char scenario[MAX_QPATH];

  /**
   * @brief The map's own entities, which the scenario overlays, or `NULL` if the editor edits the
   * map itself.
   */
  List *entities;

  /**
   * @brief True for each of the level's entities, the map's and the scenario's, that the scenario or
   * the editor removed.
   */
  bool removed[MAX_ENTITIES];

  /**
   * @brief The comments that the .map begins with, by which TrenchBroom knows its game and format.
   */
  char header[MAX_STRING_CHARS];

  /**
   * @brief The entities of the .map, as `EntityOmitted`, that the level lacks, because TrenchBroom omits
   * their layer from export. They are saved as they were.
   */
  Vector *omitted;
} module;

/**
 * @brief Frees the map's own entities that the editor's scenario overlays.
 */
static void Sv_FreeEditorScenario(void) {

  if (module.entities) {
    for (const ListNode *node = module.entities->head; node; node = node->next) {
      Entity_Free(node->element);
    }
    module.entities = release(module.entities);
  }

  memset(module.removed, 0, sizeof(module.removed));
  module.scenario[0] = '\0';
}

/**
 * @brief Frees what is kept of the .map to save it with.
 */
static void Sv_FreeEditorMap(void) {

  if (module.omitted) {
    for (size_t i = 0; i < module.omitted->count; i++) {
      Mem_Free(VectorElement(module.omitted, EntityOmitted, i)->text);
    }
    module.omitted = release(module.omitted);
  }

  Str_Copy(module.header, "// Game: Quetoo\n// Format: Quake3 (Valve)\n", sizeof(module.header));
}

/**
 * @brief Keeps the comments that the .map text begins with, up to its first entity's.
 */
static void Sv_LoadEditorMapHeader(const char *mapText) {

  const char *end = mapText;
  while (!Str_CompareN(end, "//", 2) && Str_CompareN(end, "// entity", 9)) {
    end += strcspn(end, "\n");
    end += *end == '\n';
  }

  const size_t len = end - mapText;
  if (len && len < sizeof(module.header)) {
    memcpy(module.header, mapText, len);
    module.header[len] = '\0';
  }
}

/**
 * @return The map's own entity at the index, without its scenario's keys, or `NULL` if the editor
 * edits no scenario, or the entity is not the map's.
 */
static const Entity *Sv_EditorMapEntity(int32_t number) {

  if (!module.entities || number < 0) {
    return NULL;
  }

  const ListNode *node = module.entities->head;
  for (int32_t i = 0; i < number && node; i++) {
    node = node->next;
  }

  return node ? node->element : NULL;
}

/**
 * @brief Applies editor presentation to the entity the game module spawned, and
 * publishes its definition to the client.
 * @details Entities the game left as `SOLID_EDITOR` are non-functional bounding
 * boxes, and are sized here. Movers are fully initialized by the game module, and
 * keep the bounds and solidity it gave them.
 */
void Sv_ConfigureEditorEntity(int32_t number) {

  GameEntity *ent = sv.entities[number].gent;

  if (!ent->inUse) {
    return;
  }

  ent->s.color = Color32i(0xffffffff);

  if (!Str_Compare(ent->classname, "worldspawn")) {
    ent->s.effects = EF_WORLD;
  } else if (!Str_CompareN(ent->classname, "info_player", Str_Length("info_player"))) {
    ent->s.color = Color32i(0xffff00ff);
  } else if (!Str_CompareN(ent->classname, "trigger_", Str_Length("trigger_"))) {
    ent->s.color = Color32i(0xff0088ff);
  } else if (!Str_CompareN(ent->classname, "func_", Str_Length("func_"))) {
    ent->s.color = Color32i(0xff00ff00);
  } else if (!Str_CompareN(ent->classname, "misc_", Str_Length("misc_"))) {
    ent->s.color = Color32i(0xff00ffff);
  } else if (!Str_CompareN(ent->classname, "item_", Str_Length("item_"))) {
    ent->s.color = Color32i(0xffffff00);
  }

  if (ent->solid == SOLID_EDITOR) {

    ent->bounds = Box3_FromCenterRadius(Vec3_Zero(), 8.f);

    if (!Str_CompareN(ent->classname, "info_player", Str_Length("info_player"))) {
      ent->bounds = MakeBox3(MakeVec3(-16.f, -16.f, -24.f), MakeVec3(16.f, 16.f, 36.f));
    } else if (!Str_CompareN(ent->classname, "light", Str_Length("light"))) {
      ent->bounds = Box3_FromCenterRadius(Vec3_Zero(), 4.f);
    }

    bool hasBrushes = false;

    // use the BSP inline model to set bounds
    const char *model = Entity_Value(ent->def, "model")->string;
    if (*model == '*') {
      const CollisionModel *mod = Cm_Model(model);
      ent->bounds = mod->bounds;
      hasBrushes = true;
    } else {
      // entity may have brushes without an inline model (e.g. misc_dust, brushes merged into worldspawn)
      // brush->entity always points to the original Cm_Bsp() entity; def may be a re-parsed copy after edits
      const Entity *bspDef = number < Cm_Bsp()->numEntities ? Cm_Bsp()->entities[number] : ent->def;
      Vector *brushes = Entity_Brushes(bspDef);
      if (brushes->count) {
        hasBrushes = true;
        ent->bounds = Box3_Null();
        for (uint32_t j = 0; j < brushes->count; j++) {
          const CollisionBrush *brush = VectorValue(brushes, CollisionBrush *, j);
          ent->bounds = Box3_Union(ent->bounds, brush->bounds);
        }
      }
      release(brushes);
    }

    // brushes without an origin are compiled in world space, so angles would turn them about the
    // world origin; in game, the classes that read angles as a direction clear them (G_SetMoveDir)
    if (hasBrushes && !(Entity_Value(ent->def, "origin")->parsed & ENTITY_VEC3)) {
      ent->s.angles = Vec3_Zero();
    }

    Sv_LinkEntity(ent);
  }

  char *info = Entity_ToInfoString(ent->def);

  Sv_SetConfigString(CS_ENTITIES + number, info);

  Mem_Free(info);
}

/**
 * @brief Checks an edit against what a scenario can say. Its overlay overrides the keys of one of
 * the map's entities in place, finding it by its name, or else its targetname, and can remove one and
 * add another in its place, but not one with a brush, which is the map's own. So an entity with a
 * brush can not change its class, nor the identity it is found by, nor be changed at all if it has
 * none; and none can be added.
 * @return True if the scenario can make the entity at `number`, or a new one for -1, the definition.
 */
static bool Sv_EditorScenarioAllows(int32_t number, const Entity *def) {

  if (!module.entities) {
    return true;
  }

  const char *classname = Entity_Value(def, "classname")->string;

  const Entity *entity = Sv_EditorMapEntity(number);
  if (entity) {

    if (*Entity_Value(entity, "model")->string != '*' || Entity_OverlayCanOverride(entity, def)) {
      return true;
    }

    if (*Entity_Value(entity, "name")->string || *Entity_Value(entity, "targetname")->string) {
      Com_Warn("%s has a brush, so the scenario can only override its keys: its class, and its name, "
               "or else its targetname, by which the scenario finds it, can not change\n", classname);
    } else {
      Com_Warn("%s has a brush, and neither name nor targetname, so the scenario can not find it to "
               "change it: name it in the map, or edit the map\n", classname);
    }

    return false;
  }

  if (*Entity_Value(def, "model")->string == '*') {
    Com_Warn("%s has a brush, so the scenario can not add it: only the map's own can be overridden\n",
             classname);
    return false;
  }

  return true;
}

/**
 * @brief Updates or creates an editor entity from an info string.
 * @return True if the edit is made, false if it is refused, and the entity left as it was.
 */
bool Sv_EditEditorEntity(int32_t number, const char *info) {

  Entity *def = Entity_FromInfoString(info);

  if (!def) {
    Com_Warn("Invalid entity info string for %d\n", number);
    return false;
  }

  if (!Sv_EditorScenarioAllows(number, def)) {
    Entity_Free(def);
    return false;
  }

  if (number > -1) {
    GameEntity *entity = sv.entities[number].gent;
    Entity *ent = (Entity *) entity->def;

    if (ent) {
      def->brushes = ent->brushes;
      ent->brushes = NULL;
    }

    svs.game->FreeEditorEntity(number);

    Entity_Free(ent);
  } else {
    for (int32_t i = Cm_Bsp()->numEntities; i < sv_maxEntities->integer; i++) {
      if (sv.entities[i].gent->inUse == false) {
        number = i;
        break;
      }
    }

    if (number == -1) {
      Com_Warn("No free entity slots available\n");
      Entity_Free(def);
      return false;
    }
  }

  svs.game->SpawnEditorEntity(number, def);

  Sv_ConfigureEditorEntity(number);

  if (number < Cm_Bsp()->numEntities) {
    module.removed[number] = false;
  }

  return true;
}

/**
 * @brief Removes an editor entity from the world and clears its config string slot.
 * @details The definition is server owned, so it is freed here, after the game module
 * has torn down every entity referencing it.
 */
void Sv_FreeEditorEntity(int32_t number) {

  Entity *def = (Entity *) sv.entities[number].gent->def;

  svs.game->FreeEditorEntity(number);

  Entity_Free(def);

  Sv_SetConfigString(CS_ENTITIES + number, "");

  // one of the level's own, which the scenario no longer has: see Sv_SaveEditorScenario
  if (number < Cm_Bsp()->numEntities) {
    module.removed[number] = true;
  }
}

/**
 * @brief Frees the level's entities that the editor's scenario removed, which it overlaid as
 * `info_null`s in their places, so that the editor shows the level as it is played, and the scenario
 * goes on removing them, unless they are added back.
 */
void Sv_ConfigureEditorScenario(void) {

  if (!module.entities) {
    return;
  }

  const ListNode *node = module.entities->head;
  // a map may hold more entities than the server: those past its last are never spawned, nor removed
  const int32_t count = Mini(Cm_Bsp()->numEntities, MAX_ENTITIES);
  for (int32_t i = 0; i < count && node; i++, node = node->next) {

    const Entity *entity = node->element;
    const Entity *overlaid = Cm_Bsp()->entities[i];

    if (i == 0) {
      continue; // the worldspawn
    }
    if (overlaid->next || Str_Compare(Entity_Value(overlaid, "classname")->string, "info_null")) {
      continue;
    }

    if (!entity->next && !Str_Compare(Entity_Value(entity, "classname")->string, "info_null")) {
      continue; // the map's own, empty
    }

    if (sv.entities[i].gent->inUse) {
      Sv_FreeEditorEntity(i);
    } else {
      module.removed[i] = true;
    }
  }
}

/**
 * @brief Resolves the map brushes for each BSP entity, and with a scenario, the map's own entities,
 * which it overlays.
 * @param mapListEntry The level's map list entry, which may name a scenario that does not load.
 */
void Sv_LoadEditorMap(const Entity *mapListEntry) {

  Sv_FreeEditorScenario();
  Sv_FreeEditorMap();

  // the scenario the level plays; or the one it was to, which does not load, because it is not
  // written yet, which the editor writes, rather than write what is meant for it to the map
  const char *scenario = sv.configStrings[CS_SCENARIO];
  if (!*scenario && mapListEntry) {

    scenario = Entity_Value(mapListEntry, "scenario")->string;

    char path[MAX_QPATH];
    if (Cm_ScenarioPath(sv.configStrings[CS_BSP], scenario, path, sizeof(path))) {
      Com_Print("Editing scenario %s, which does not load: saving writes %s\n", scenario, path);
    } else {
      scenario = "";
    }
  }

  // its entities are overlaid on the map's, and saved as the difference, to the scenario
  if (*scenario) {
    Str_Copy(module.scenario, scenario, sizeof(module.scenario));
    module.entities = Entity_LoadAll(Cm_EntityString());
  }

  char path[MAX_QPATH];
  StripExtension(sv.configStrings[CS_BSP], path, sizeof(path));
  Str_Append(path, ".map", sizeof(path));

  void *buffer;
  if (Fs_Load(path, &buffer) == -1) {
    Com_Warn("Could not load %s\n", path);
    Com_Warn("You will not be able to edit inline model entities\n");
    return;
  }

  Entity_ParseBrushes(buffer, Cm_Bsp()->entities, Cm_Bsp()->numEntities);

  module.omitted = Entity_ParseOmitted(buffer);
  Sv_LoadEditorMapHeader(buffer);

  Fs_Free(buffer);
}

/**
 * @return The entity at `number` as the editor left it, or `NULL` if there is none, or it was removed.
 * One of the level's own that the game did not keep, as the aces game drops an aircraft spawn whose
 * aerodrome is but an editor's placeholder, stands as it was loaded, and is saved so.
 */
static const Entity *Sv_EditorEntity(int32_t number) {

  const GameEntity *ent = sv.entities[number].gent;
  if (*sv.configStrings[CS_ENTITIES + number] && ent->def) {
    return ent->def;
  }

  if (number < Mini(Cm_Bsp()->numEntities, MAX_ENTITIES) && !module.removed[number]) {
    return Cm_Bsp()->entities[number];
  }

  return NULL;
}

/**
 * @brief Saves the editor's changes to the scenario, as the overlay that makes the map's entities
 * the level's as the editor left them. The scenario's entries that still apply keep their places and
 * their comments, and the map is untouched. See `Entity_WriteOverlay`.
 */
static void Sv_SaveEditorScenario(void) {

  char path[MAX_QPATH];
  if (!Cm_ScenarioPath(sv.configStrings[CS_BSP], module.scenario, path, sizeof(path))) {
    Com_Warn("\"%s\" is not a scenario's name\n", module.scenario);
    return;
  }

  // each of the level's entities, by number, as the editor left it, or NULL if it is removed: the
  // map's, then the scenario's additions, then the editor's
  const int32_t numEdited = sv_maxEntities->integer;
  const Entity **edited = Mem_Malloc(sizeof(Entity *) * numEdited);

  for (int32_t i = 0; i < numEdited; i++) {
    edited[i] = Sv_EditorEntity(i);
  }

  void *buffer = NULL;
  if (Fs_Load(path, &buffer) <= 0) {
    buffer = NULL;
  }

  int32_t errors = 0;
  char *overlay = Entity_WriteOverlay(module.entities, edited, numEdited, buffer, path, &errors);

  const bool existed = buffer != NULL;
  if (buffer) {
    Fs_Free(buffer);
  }

  Mem_Free(edited);

  if (!existed && !*overlay) {
    Com_Print("Nothing to write to %s: the level is as the map has it\n", path);
    Mem_Free(overlay);
    return;
  }

  File *file = Fs_OpenWrite(path);
  if (!file) {
    Com_Warn("Failed to save %s\n", path);
    Mem_Free(overlay);
    return;
  }

  const size_t length = Str_Length(overlay);
  Fs_Write(file, overlay, 1, length);
  Fs_Close(file);

  // announce the scenario as it is now, which a client that loads the level reads; one not written
  // before is not announced, nor overlaid, until the level is loaded again
  if (*sv.configStrings[CS_SCENARIO]) {
    char hash[MAX_QPATH];
    Manifest_HashData(overlay, length, hash, sizeof(hash));
    Sv_SetConfigString(CS_SCENARIO_HASH, hash);
  }

  Mem_Free(overlay);

  if (errors) {
    Com_Warn("Wrote %s, in which %d of your edits are not as you made them: see above\n", path, errors);
  } else {
    Com_Print("Wrote %s\n", path);
  }
}

/**
 * @return The number of the level's entity of the class that is found by the same name, or else
 * targetname, as `def` is, or -1 if there is none, or `def` has neither.
 */
static int32_t Sv_EditorEntityLike(const Entity *def) {

  const char *key = *Entity_Value(def, "name")->string ? "name" : (*Entity_Value(def, "targetname")->string ? "targetname" : NULL);
  if (!key) {
    return -1;
  }

  for (int32_t i = 0; i < sv_maxEntities->integer; i++) {

    const Entity *entity = Sv_EditorEntity(i);
    if (entity && !Str_Compare(Entity_Value(entity, "classname")->string, Entity_Value(def, "classname")->string) &&
        !Str_Compare(Entity_Value(entity, key)->string, Entity_Value(def, key)->string)) {
      return i;
    }
  }

  return -1;
}

/**
 * @brief Imports a part of a scenario, `scenarios/<map>/_<part>.ent`, into the scenario that the editor edits:
 * each of its entities joins the level as the scenario's own, in place of the one of its class and name, or else
 * targetname, that the level has, as the scenario's would; and its worldspawn is not imported, because each
 * scenario sets its own sky, weather and season. The scenario is then saved as one file, which needs no part
 * to be played.
 */
void Sv_EditorImport_f(void) {

  if (svs.state != SV_ACTIVE_GAME || !editor->value || !module.entities) {
    Com_Warn("Importing needs the editor, editing a scenario\n");
    return;
  }

  if (Cmd_Argc() != 2 || strpbrk(Cmd_Argv(1), "/\\: ") || Str_Find(Cmd_Argv(1), "..")) {
    Com_Print("Usage: %s <part>, a file of scenarios/<map>/ whose name begins with an underscore\n", Cmd_Argv(0));
    return;
  }

  // the name is the part's, with or without its underscore
  char map[MAX_QPATH];
  StripExtension(Basename(sv.configStrings[CS_BSP]), map, sizeof(map));

  const char *part = Cmd_Argv(1);
  char path[MAX_QPATH];
  Str_Format(path, sizeof(path), "scenarios/%s/%s%s.ent", map, *part == '_' ? "" : "_", part);

  char *string;
  if (Fs_Load(path, (void **) &string) <= 0) {
    Com_Warn("Failed to load %s\n", path);
    return;
  }

  List *entities = Entity_LoadAll(string);
  Fs_Free(string);

  int32_t imported = 0, refused = 0;
  for (const ListNode *node = entities->head; node; node = node->next) {

    const Entity *entity = node->element;
    if (!Str_Compare(Entity_Value(entity, "classname")->string, "worldspawn")) {
      continue;
    }

    char *info = Entity_ToInfoString(entity);
    if (info && Sv_EditEditorEntity(Sv_EditorEntityLike(entity), info)) {
      imported++;
    } else {
      refused++;
    }
    Mem_Free(info);
  }

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(entities);

  Com_Print("Imported %d entities from %s%s\n", imported, path, refused ? va(", and refused %d", refused) : "");
}

/**
 * @brief Saves all current editor entity changes back to the .map file, or with a scenario, to the
 * scenario.
 */
void Sv_SaveEditorMap_f(void) {

  if (svs.state != SV_ACTIVE_GAME) {
    Com_Warn("Server is not initialized\n");
    return;
  }

  if (!editor->value) {
    Com_Warn("Editor is not active.\n");
    return;
  }

  if (module.entities) {
    Sv_SaveEditorScenario();
    return;
  }

  char path[MAX_QPATH];
  StripExtension(sv.configStrings[CS_BSP], path, sizeof(path));
  Str_Append(path, ".map", sizeof(path));

  File *file = Fs_OpenWrite(path);
  if (!file) {
    Com_Warn("Failed to save %s\n", path);
    return;
  }

  Fs_Print(file, "%s", module.header);

  int32_t entityNum = 0;
  size_t omitted = 0;
  for (int32_t i = 0; i < sv_maxEntities->integer; i++) {

    // the level's own are followed by the editor's, and the omitted that the .map ends with go between
    while (module.omitted && omitted < module.omitted->count) {

      const EntityOmitted *o = VectorElement(module.omitted, EntityOmitted, omitted);
      if (o->number > i) {
        break;
      }

      Fs_Print(file, "// entity %d\n", entityNum++);
      Fs_Write(file, o->text, 1, Str_Length(o->text));
      Fs_Print(file, "\n");
      omitted++;
    }

    const Entity *def = Sv_EditorEntity(i);
    if (!def) {
      continue;
    }

    Fs_Print(file, "// entity %d\n", entityNum++);
    Fs_Print(file, "{\n");

    for (const Entity *e = def; e; e = e->next) {

      // the compiler numbers the inline models, and TrenchBroom has no such key
      if (!Str_Compare(e->key, "model") && *e->string == '*') {
        continue;
      }

      Fs_Write(file, "\"", 1, 1);
      Fs_Write(file, e->key, 1, strlen(e->key));
      Fs_Write(file, "\" \"", 3, 1);
      Fs_Write(file, e->string, 1, strlen(e->string));
      Fs_Write(file, "\"\n", 2, 1);
    }

    const char *brushes = "";
    for (const Entity *e = def; e; e = e->next) {
      if (e->brushes) {
        brushes = e->brushes;
        break;
      }
    }
    Fs_Write(file, brushes, sizeof(char), Str_Length(brushes));

    Fs_Print(file, "}\n");
  }

  Fs_Close(file);

  Com_Print("Wrote %d entities to %s\n", entityNum, path);
}
