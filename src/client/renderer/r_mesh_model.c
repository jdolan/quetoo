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

#include "r_local.h"

/**
 * @brief Loads a mesh config from a file.
 */
static bool R_LoadMeshConfig(RenderMeshConfig *config, Parser *parser) {
  char token[MAX_STRING_CHARS];

  memset(config, 0, sizeof(*config));

  config->transform = Mat4_Identity();
  config->scale = 1.f;

  while (true) {

    if (!Parse_Token(parser, PARSE_DEFAULT, token, sizeof(token))) {
      return false;
    }
    if (!Str_Compare(token, "}")) {
      return true;
    }

    if (!Str_Compare(token, "translate")) {

      Vec3 v;
      if (Parse_Primitive(parser, PARSE_DEFAULT | PARSE_WITHIN_QUOTES | PARSE_NO_WRAP, PARSE_FLOAT, v.xyz, 3) != 3) {
        return false;
      }

      config->translate = v;
      config->transform = Mat4_ConcatTranslation(config->transform, v);
      continue;
    }

    if (!Str_Compare(token, "rotate")) {

      Vec3 v;
      if (Parse_Primitive(parser, PARSE_DEFAULT | PARSE_WITHIN_QUOTES | PARSE_NO_WRAP, PARSE_FLOAT, v.xyz, 3) != 3) {
        return false;
      }

      config->rotate = v;
      config->transform = Mat4_ConcatRotation3(config->transform, v);
      continue;
    }

    if (!Str_Compare(token, "scale")) {

      float v;
      if (!Parse_Primitive(parser, PARSE_DEFAULT | PARSE_WITHIN_QUOTES | PARSE_NO_WRAP, PARSE_FLOAT, &v, 1)) {
        return false;
      }

      config->scale = v;
      config->transform = Mat4_ConcatScale(config->transform, v);
      continue;
    }

    return false;
  }
}

/**
 * @brief Marks the model's faces that its `model.cfg`'s `internal` block names, each a `face`
 * pattern matched against the base names of its faces' materials, as seen only from inside the
 * model: a cockpit's instruments, say, which are drawn only for an `EF_SELF` entity.
 * @return True if the block was parsed to its end.
 */
static bool R_LoadMeshConfigInternal(RenderModel *mod, const char *file, Parser *parser) {
  char token[MAX_STRING_CHARS];

  while (Parse_Token(parser, PARSE_DEFAULT, token, sizeof(token))) {

    if (!Str_Compare(token, "}")) {
      return true;
    }

    if (Str_Compare(token, "face") || !Parse_Token(parser, PARSE_DEFAULT, token, sizeof(token))) {
      return false;
    }

    int32_t matched = 0;
    RenderMeshFace *face = mod->mesh->faces;
    for (int32_t i = 0; i < mod->mesh->numFaces; i++, face++) {
      if (GlobMatch(token, Basename(face->name), GLOB_CASE_INSENSITIVE)) {
        face->internal = true;
        matched++;
      }
    }

    if (!matched) {
      Com_Debug(DEBUG_RENDERER, "%s: internal face %s matches no face of %s\n", file, token, mod->media.name);
    }
  }

  return false;
}

/**
 * @brief A `lod` block of a `model.cfg`: the name of the model to draw from a distance on, if it gives one,
 * and the distance.
 */
typedef struct {
  char model[MAX_QPATH];
  float distance;
} RenderMeshLodBlock;

/**
 * @brief The most `lod` blocks that a `model.cfg` may hold, of which the nearest `R_MAX_MESH_LODS` are kept.
 */
#define MAX_LOD_BLOCKS 8

/**
 * @brief Parses a `lod` block, which has a `distance` and may have a `model`.
 * @return True if the block was parsed to its end, and has a distance.
 */
static bool R_LoadMeshConfigLod(Parser *parser, RenderMeshLodBlock *block) {
  char token[MAX_STRING_CHARS];

  memset(block, 0, sizeof(*block));

  while (Parse_Token(parser, PARSE_DEFAULT, token, sizeof(token))) {

    if (!Str_Compare(token, "}")) {
      return block->distance > 0.f;
    }

    if (!Str_Compare(token, "model")) {
      if (!Parse_Token(parser, PARSE_DEFAULT, token, sizeof(token)) || !*token) {
        return false;
      }
      Str_Copy(block->model, token, sizeof(block->model));
    } else if (!Str_Compare(token, "distance")) {
      if (Parse_Primitive(parser, PARSE_DEFAULT | PARSE_WITHIN_QUOTES | PARSE_NO_WRAP, PARSE_FLOAT, &block->distance, 1) != 1) {
        return false;
      }
    } else {
      return false;
    }
  }

  return false;
}

static int R_LoadMeshLods_comparator(const void *a, const void *b) {
  const float x = ((const RenderMeshLodBlock *) a)->distance, y = ((const RenderMeshLodBlock *) b)->distance;
  return (x > y) - (x < y);
}

/**
 * @return Whether the name is that of a distant version by the default naming: `-lod`, or `-lod` and a number.
 */
static bool R_MeshNameIsLod(const char *name) {

  const char *lod = NULL;
  for (const char *c = strstr(name, "-lod"); c; c = strstr(c + 1, "-lod")) {
    lod = c;
  }

  if (!lod) {
    return false;
  }

  for (const char *c = lod + 4; *c; c++) {
    if (!isdigit((unsigned char) *c)) {
      return false;
    }
  }

  return true;
}

/**
 * @brief Loads the distant versions of a model that the `lod` blocks of its `model.cfg` name, sorted by
 * their distances, as many as `R_MAX_MESH_LODS`. A block's `model` is relative to the folder, and where it
 * has none the name is `<model>-lod`, and for the next block by distance `<model>-lod2`, and so on. A
 * `model.cfg` holds for every model in its folder, so that a distant version is not given distant versions
 * of its own, and a model that lacks the file draws as it did, but for the warning.
 * @remarks The distant versions are drawn in place of the model, by `R_AddEntity`, so each MUST be a mesh of
 * one frame, and the model MUST have no tags, which they would lack, for another entity that is linked to
 * it to find.
 */
static void R_LoadMeshLods(RenderModel *mod, const char *file, RenderMeshLodBlock *blocks, int32_t numBlocks) {

  char path[MAX_QPATH];
  Dirname(mod->media.name, path);

  qsort(blocks, (size_t) numBlocks, sizeof(*blocks), R_LoadMeshLods_comparator);

  char names[MAX_LOD_BLOCKS][MAX_QPATH];
  int32_t unnamed = 0;
  for (int32_t i = 0; i < numBlocks; i++) {
    if (*blocks[i].model) {
      Str_Format(names[i], sizeof(names[i]), "%s/%s", path, blocks[i].model);
      StripExtension(names[i], names[i], sizeof(names[i]));
    } else {
      unnamed++;
      if (unnamed == 1) {
        Str_Format(names[i], sizeof(names[i]), "%s-lod", mod->media.name);
      } else {
        Str_Format(names[i], sizeof(names[i]), "%s-lod%d", mod->media.name, unnamed);
      }
    }
  }

  // a model that a block names, or that is named as one by default, is a distant version itself
  if (R_MeshNameIsLod(mod->media.name)) {
    return;
  }
  for (int32_t i = 0; i < numBlocks; i++) {
    if (*blocks[i].model && !Str_Compare(names[i], mod->media.name)) {
      return;
    }
  }

  if (mod->mesh->numTags) {
    Com_Warn("%s: %s has tags, so that it has no distant version\n", file, mod->media.name);
    return;
  }

  for (int32_t i = 0; i < numBlocks; i++) {

    if (mod->mesh->numLods == R_MAX_MESH_LODS) {
      Com_Warn("%s: only the nearest %d distant versions of %s are used\n", file, R_MAX_MESH_LODS, mod->media.name);
      break;
    }

    // a block that names no model is for the version that the model's name gives, which most models have none of, and is no fault where the file is not there
    if (!*blocks[i].model && !R_ModelExists(names[i])) {
      continue;
    }

    RenderModel *lod = R_LoadModel(names[i]);
    if (!lod) {
      continue;
    }

    if (!IS_MESH_MODEL(lod) || lod->mesh->numFrames != 1 || lod->mesh->numTags) {
      Com_Warn("%s: %s must be a mesh of one frame without tags to be a distant version\n", file, lod->media.name);
      continue;
    }

    // the fade to a version is over the last eighth of its distance, and must end before the next begins
    const int32_t n = mod->mesh->numLods;
    if (n && blocks[i].distance * (1.f - R_ENTITY_DISSOLVE) < mod->mesh->lods[n - 1].distance) {
      Com_Warn("%s: the distant version %s is too near the one before it\n", file, lod->media.name);
      continue;
    }

    // each face of the version wears what the model's face with its material wears, and keeps its own where the model has none
    int32_t *faces = Mem_LinkMalloc(Maxi(lod->mesh->numFaces, 1) * sizeof(int32_t), mod->mesh);
    for (int32_t j = 0; j < lod->mesh->numFaces; j++) {
      faces[j] = -1;
      for (int32_t k = 0; k < mod->mesh->numFaces; k++) {
        if (mod->mesh->faces[k].material == lod->mesh->faces[j].material) {
          faces[j] = k;
          break;
        }
      }
      if (faces[j] == -1) {
        Com_Warn("%s: the face %s of %s has a material that %s lacks, and is not given its skin\n", file,
                 lod->mesh->faces[j].name, lod->media.name, mod->media.name);
      }
    }

    mod->mesh->lods[n] = (RenderMeshLod) { .model = lod, .distance = blocks[i].distance, .faces = faces };
    mod->mesh->numLods++;
  }
}

/**
 * @brief Loads the mesh configs for a model.
 */
void R_LoadMeshConfigs(RenderModel *mod) {
  char path[MAX_QPATH];

  Dirname(mod->media.name, path);

  RenderMeshConfig *configs[] = {
    &mod->mesh->config.world, &mod->mesh->config.link, &mod->mesh->config.view
  };
  const char *names[] = { "world", "link", "view", "muzzle", "eye", "internal", "lod" };
  for (size_t i = 0; i < lengthof(configs); i++) {
    memset(configs[i], 0, sizeof(*configs[i]));
    configs[i]->transform = Mat4_Identity();
    configs[i]->scale = 1.f;
  }
  void *buf;
  const char *file = va("%s/model.cfg", path);
  if (Fs_Load(file, &buf) == -1) {
    return;
  }
  Parser parser = Parse_Init(buf, PARSER_ALL_COMMENTS);
  char token[MAX_STRING_CHARS];
  bool seen[lengthof(names)] = { false };
  bool valid = true;
  Vec3 muzzle = Vec3_Zero(), eye = Vec3_Zero();
  RenderMeshLodBlock lods[MAX_LOD_BLOCKS];
  int32_t numLods = 0;
  while (Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token))) {
    if (Str_Compare(token, "{") ||
        !Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token)) || Str_Compare(token, "type") ||
        !Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token))) {
      valid = false;
      break;
    }
    size_t i;
    for (i = 0; i < lengthof(names); i++) {
      if (!Str_Compare(token, names[i])) {
        break;
      }
    }
    if (i == lengthof(names) || (seen[i] && Str_Compare(names[i], "lod"))) {
      valid = false;
      break;
    }
    seen[i] = true;
    if (i < lengthof(configs)) {
      valid = R_LoadMeshConfig(configs[i], &parser);
    } else if (!Str_Compare(names[i], "internal")) {
      valid = R_LoadMeshConfigInternal(mod, file, &parser);
    } else if (!Str_Compare(names[i], "lod")) {
      valid = numLods < MAX_LOD_BLOCKS && R_LoadMeshConfigLod(&parser, &lods[numLods]);
      numLods += valid;
    } else {
      Vec3 *origin = !Str_Compare(names[i], "eye") ? &eye : &muzzle;
      valid = Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token)) && !Str_Compare(token, "origin") &&
              Parse_Primitive(&parser, PARSE_DEFAULT | PARSE_WITHIN_QUOTES | PARSE_NO_WRAP,
                              PARSE_FLOAT, origin->xyz, 3) == 3 &&
              Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token)) && !Str_Compare(token, "}");
    }
    if (!valid) {
      break;
    }
  }
  if (!valid) {
    Com_Error(ERROR_DROP, "Invalid model config %s at line %u\n", file, parser.position.row);
  }
  for (size_t i = 0; i < lengthof(configs); i++) {
    configs[i]->muzzle = muzzle;
  }
  mod->mesh->eye = eye;
  Fs_Free(buf);

  if (numLods) {
    // loading a model formats other strings with `va`, which the name of the file is
    char name[MAX_QPATH];
    Str_Copy(name, file, sizeof(name));
    R_LoadMeshLods(mod, name, lods, numLods);
  }
}

/**
 * @brief Updates the world block without rewriting the other model config blocks.
 */
static bool R_SaveMeshConfig(const RenderMeshConfig *cfg, const char *path) {
  void *buf = NULL;
  Fs_Load(path, &buf);
  const char *start = buf;
  const char *worldStart = NULL, *worldEnd = NULL;
  if (buf) {
    Parser parser = Parse_Init(buf, PARSER_ALL_COMMENTS);
    char token[MAX_STRING_CHARS];
    while (true) {
      const char *block = parser.position.ptr;
      if (!Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token))) {
        break;
      }
      if (Str_Compare(token, "{") ||
          !Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token)) || Str_Compare(token, "type") ||
          !Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token))) {
        Com_Warn("Cannot update invalid model config %s\n", path);
        Fs_Free(buf);
        return false;
      }
      const bool world = !Str_Compare(token, "world");
      bool closed = false;
      while (Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token))) {
        if (!Str_Compare(token, "}")) {
          closed = true;
          break;
        }
      }
      if (!closed || (world && worldStart)) {
        Com_Warn("Cannot update invalid model config %s\n", path);
        Fs_Free(buf);
        return false;
      }
      if (world) {
        worldStart = block;
        worldEnd = parser.position.ptr;
      }
    }
  }

  File *file = Fs_OpenWrite(path);
  if (!file) {
    Com_Warn("Failed to write %s\n", path);
    if (buf) {
      Fs_Free(buf);
    }
    return false;
  }

  char line[MAX_STRING_CHARS];
  size_t len;
  if (buf) {
    Fs_Write(file, start, 1, worldStart ? (size_t) (worldStart - start) : strlen(start));
  }
  const char *header = "\n{\n\"type\" \"world\"\n";
  Fs_Write(file, header, 1, strlen(header));

  if (!Vec3_Equal(cfg->translate, Vec3_Zero())) {
    len = (size_t) Str_Format(line, sizeof(line), "\"translate\" \"%g %g %g\"\n", cfg->translate.x, cfg->translate.y, cfg->translate.z);
    Fs_Write(file, line, 1, len);
  }

  if (!Vec3_Equal(cfg->rotate, Vec3_Zero())) {
    len = (size_t) Str_Format(line, sizeof(line), "\"rotate\" \"%g %g %g\"\n", cfg->rotate.x, cfg->rotate.y, cfg->rotate.z);
    Fs_Write(file, line, 1, len);
  }

  if (cfg->scale != 1.f) {
    len = (size_t) Str_Format(line, sizeof(line), "\"scale\" \"%g\"\n", cfg->scale);
    Fs_Write(file, line, 1, len);
  }

  Fs_Write(file, "}\n", 1, 2);
  if (worldEnd) {
    Fs_Write(file, worldEnd, 1, strlen(worldEnd));
  }
  if (buf) {
    Fs_Free(buf);
  }

  Fs_Close(file);
  Com_Debug(DEBUG_RENDERER, "Wrote %s\n", path);
  return true;
}

/**
 * @brief Media enumerator for R_SaveMeshConfigs_f: saves the world config of a dirty mesh model.
 * @remarks The link and view configs are authored by hand, and are never written.
 */
static void R_SaveMeshConfigs_enumerator(const RenderMedia *media, void *data) {

  if (media->type != R_MEDIA_MODEL) {
    return;
  }

  RenderModel *mod = (RenderModel *) media;
  if (!IS_MESH_MODEL(mod) || !mod->mesh->config.world.dirty) {
    return;
  }

  char path[MAX_QPATH];
  Dirname(mod->media.name, path);

  if (R_SaveMeshConfig(&mod->mesh->config.world, va("%s/model.cfg", path))) {
    mod->mesh->config.world.dirty = false;
    (*(int32_t *) data)++;
  }
}

/**
 * @brief Saves the world configs of all dirty mesh models.
 */
void R_SaveMeshConfigs_f(void) {

  int32_t count = 0;

  R_EnumerateMedia(R_SaveMeshConfigs_enumerator, &count);

  Com_Print("Saved %d mesh config(s)\n", count);
}

/**
 * @brief Calculates tangents for each mesh vertex.
 */
static void R_LoadMeshTangents(RenderModel *mod) {

  assert(mod->mesh);

  const RenderMeshFace *face = mod->mesh->faces;
  for (int32_t i = 0; i < mod->mesh->numFaces; i++, face++) {

    WindingVertex *vertexes = Mem_Malloc(sizeof(WindingVertex) * face->numVertexes);

    for (int32_t j = 0; j < mod->mesh->numFrames; j++) {

      RenderMeshVertex *v = face->vertexes + face->numVertexes * j;
      for (int32_t k = 0; k < face->numVertexes; k++, v++) {
        vertexes[k] = (WindingVertex) {
          .position = &v->position,
          .normal = &v->normal,
          .tangent = &v->tangent,
          .bitangent = &v->bitangent,
          .st = &v->diffusemap
        };
      }

      Winding_Tangents(vertexes, 0, face->numVertexes, (int32_t *) face->elements, face->numElements);

      // a triangle whose texture coordinates meet in a point or a line, as a plain-coloured glass or
      // strut mapped to one texel of a palette is, gives its vertexes no tangent, and a zero one is
      // lit as nothing at all: they take one about their normal instead, as quemap gives a face's
      v = face->vertexes + face->numVertexes * j;
      for (int32_t k = 0; k < face->numVertexes; k++, v++) {

        const float length = Vec3_Length(v->tangent);
        if (isfinite(length) && length > .5f && isfinite(Vec3_Length(v->bitangent))) {
          continue;
        }

        const Vec3 n = v->normal;
        const Vec3 axis = fabsf(n.z) < .9f ? Vec3_Up() : MakeVec3(1.f, 0.f, 0.f);
        const Vec3 t = Vec3_Cross(axis, n);

        Vec3_Tangents(n, t, Vec3_Cross(n, t), &v->tangent, &v->bitangent);
      }
    }

    Mem_Free(vertexes);
  }
}

/**
 * @brief Consolidates a mesh model's vertex and element data into GPU buffers.
 */
void R_LoadMeshVertexArray(RenderModel *mod) {

  assert(mod->mesh);

  RenderMeshModel *mesh = mod->mesh;

  if (!mesh->numFaces) {
    return;
  }

  {
    const RenderMeshFace *face = mesh->faces;
    for (int32_t i = 0; i < mesh->numFaces; i++, face++) {
      mesh->numVertexes += face->numVertexes;
      mesh->numElements += face->numElements;
    }
  }

  assert(mesh->numVertexes);
  assert(mesh->numElements);

  mesh->vertexes = Mem_LinkMalloc(mesh->numVertexes * mesh->numFrames * sizeof(RenderMeshVertex), mesh);
  mesh->elements = Mem_LinkMalloc(mesh->numElements * sizeof(uint32_t), mesh);

  RenderMeshVertex *vertex = mesh->vertexes;
  uint32_t *elements = mesh->elements;

  {
    RenderMeshFace *face = mesh->faces;
    for (int32_t i = 0; i < mesh->numFaces; i++, face++) {

      memcpy(vertex, face->vertexes, face->numVertexes * mesh->numFrames * sizeof(RenderMeshVertex));
      Mem_Free(face->vertexes);

      face->vertexes = vertex;
      vertex += face->numVertexes * mesh->numFrames;

      memcpy(elements, face->elements, face->numElements * sizeof(uint32_t));
      Mem_Free(face->elements);

      face->elements = elements;
      elements += face->numElements;
    }
  }

  R_LoadMeshTangents(mod);

  {
    RenderMeshFace *face = mesh->faces;
    for (int32_t i = 0; i < mesh->numFaces; i++, face++) {
      face->baseVertex = (int32_t) (face->vertexes - mesh->vertexes);
      face->indices = (void *) ((face->elements - mesh->elements) * sizeof(uint32_t));
    }
  }

  mesh->vertexBuffer = $(renderContext.device, createBufferWithConstMem,
      SDL_GPU_BUFFERUSAGE_VERTEX,
      mesh->vertexes,
      mesh->numVertexes * mesh->numFrames * sizeof(RenderMeshVertex));

  mesh->elementsBuffer = $(renderContext.device, createBufferWithConstMem,
      SDL_GPU_BUFFERUSAGE_INDEX,
      mesh->elements,
      mesh->numElements * sizeof(uint32_t));
}

/**
 * @brief Registers the mesh model's material dependencies with the media system.
 */
void R_RegisterMeshModel(RenderMedia *self) {
  RenderModel *mod = (RenderModel *) self;

  const RenderMeshFace *face = mod->mesh->faces;
  for (int32_t i = 0; i < mod->mesh->numFaces; i++, face++) {
    if (face->material) {
      R_RegisterDependency(self, (RenderMedia *) face->material);
    }
  }
  for (int32_t i = 0; i < mod->mesh->numLods; i++) {
    R_RegisterDependency(self, (RenderMedia *) mod->mesh->lods[i].model);
  }
}

/**
 * @brief Releases the mesh model's GPU buffers.
 */
void R_FreeMeshModel(RenderMedia *self) {
  RenderModel *mod = (RenderModel *) self;

  if (mod->mesh) {
    mod->mesh->vertexBuffer = release(mod->mesh->vertexBuffer);
    mod->mesh->elementsBuffer = release(mod->mesh->elementsBuffer);
  }
}
