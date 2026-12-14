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
 * @brief Updates or creates an editor entity from an info string.
 */
void Sv_EditEditorEntity(int32_t number, const char *info) {

  Entity *def = Entity_FromInfoString(info);

  if (!def) {
    Com_Warn("Invalid entity info string for %d\n", number);
    return;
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
      return;
    }
  }

  svs.game->SpawnEditorEntity(number, def);

  Sv_ConfigureEditorEntity(number);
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
}

/**
 * @brief Resolves the map brushes for each BSP entity.
 */
void Sv_LoadEditorMap(void) {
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

  Fs_Free(buffer);
}

/**
 * @brief Saves all current editor entity changes back to the .map file.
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

  char path[MAX_QPATH];
  StripExtension(sv.configStrings[CS_BSP], path, sizeof(path));
  Str_Append(path, ".map", sizeof(path));

  File *file = Fs_OpenWrite(path);
  if (!file) {
    Com_Warn("Failed to save %s\n", path);
    return;
  }

  Fs_Print(file, "// Game: Quetoo\n");
  Fs_Print(file, "// Format: Valve220\n");

  int32_t entityNum = 0;
  for (int32_t i = 0; i < sv_maxEntities->integer; i++) {

    if (!sv.configStrings[CS_ENTITIES + i][0]) {
      continue;
    }

    const GameEntity *ent = sv.entities[i].gent;
    if (!ent->def) {
      continue;
    }

    Fs_Print(file, "// entity %d\n", entityNum++);
    Fs_Print(file, "{\n");

    for (const Entity *e = ent->def; e; e = e->next) {
      Fs_Write(file, "\"", 1, 1);
      Fs_Write(file, e->key, 1, strlen(e->key));
      Fs_Write(file, "\" \"", 3, 1);
      Fs_Write(file, e->string, 1, strlen(e->string));
      Fs_Write(file, "\"\n", 2, 1);
    }

    const char *brushes = "";
    for (const Entity *e = ent->def; e; e = e->next) {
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
