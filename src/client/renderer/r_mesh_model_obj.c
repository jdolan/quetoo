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

typedef struct {
  uint32_t v;
  uint32_t vt;
  uint32_t vn;
  uint32_t el;
} RenderObjFaceVertex;

/**
 * @brief The most corners an OBJ face may have: a triangle or a quad.
 */
#define OBJ_FACE_VERTEXES 4

typedef struct {
  RenderObjFaceVertex fv[OBJ_FACE_VERTEXES];
} RenderObjFace;

typedef struct {
  char name[MAX_QPATH];
  Vector *f;
} RenderObjGroup;

/**
 * @brief The position of an OBJ vertex, and its baked occlusion, which `v x y z r g b` gives as a grey:
 * the share of the ambient light that reaches it, as Blender and others write a vertex's color.
 */
typedef struct {
  Vec3 position;
  float occlusion;
} RenderObjVertex;

typedef struct {
  Vector *v;
  Vector *vt;
  Vector *vn;
  Vector *g;
} RenderObj;

/**
 * @brief A face's vertexes by the hash of their bytes, open addressed, so that each corner finds
 * its vertex in constant time. A linear search took seconds for a model of a few hundred thousand
 * triangles.
 */
typedef struct {
  uint32_t *slots;
  size_t mask;
} RenderObjVertexTable;

#define OBJ_VERTEX_TABLE_EMPTY UINT32_MAX

/**
 * @return The FNV-1a hash of the vertex's bytes, which are all floats, so it has no padding.
 */
static uint32_t R_HashObjVertex(const RenderMeshVertex *v) {

  const uint8_t *bytes = (const uint8_t *) v;

  uint32_t hash = 2166136261u;
  for (size_t i = 0; i < sizeof(*v); i++) {
    hash = (hash ^ bytes[i]) * 16777619u;
  }

  return hash;
}

/**
 * @brief Finds or appends a face vertex and returns its index. The face's vertexes have room for
 * every corner of its group.
 */
static uint32_t R_FindOrAppendObjVertex(RenderMeshFace *face, RenderObjVertexTable *table, const RenderMeshVertex *v) {

  for (size_t i = R_HashObjVertex(v) & table->mask;; i = (i + 1) & table->mask) {
    const uint32_t index = table->slots[i];

    if (index == OBJ_VERTEX_TABLE_EMPTY) {
      table->slots[i] = face->numVertexes;
      face->vertexes[face->numVertexes] = *v;
      return face->numVertexes++;
    }

    if (!memcmp(v, face->vertexes + index, sizeof(*v))) {
      return index;
    }
  }
}

/**
 * @brief Appends one triangle to a face's element list, which has room for every triangle of its
 * group.
 */
static void R_AppendObjElements(RenderMeshFace *face, uint32_t a, uint32_t b, uint32_t c) {

  uint32_t *elements = ((uint32_t *) face->elements) + face->numElements;

  elements[0] = a;
  elements[1] = b;
  elements[2] = c;

  face->numElements += 3;
}

/**
 * @brief Loads an OBJ model into the mesh renderer format.
 * @return False, with a warning, for a model of more groups than `MAX_MESH_FACES`: a render entity has
 * a skin for no more.
 */
static bool R_LoadObjModel(RenderModel *mod, void *buffer) {
  RenderMeshModel *out;

  mod->mesh = out = Mem_LinkMalloc(sizeof(RenderMeshModel), mod);
  out->numFrames = 1;

  RenderObj obj = {
    .v = $(alloc(Vector), initWithSize, sizeof(RenderObjVertex)),
    .vt = $(alloc(Vector), initWithSize, sizeof(Vec2)),
    .vn = $(alloc(Vector), initWithSize, sizeof(Vec3)),
    .g = $(alloc(Vector), initWithSize, sizeof(RenderObjGroup)),
  };

  RenderObjGroup group = {
    .name = "default",
    .f = $(alloc(Vector), initWithSize, sizeof(RenderObjFace))
  };

  char *file = buffer;

  for (char *line = strtok(file, "\r\n"); line; line = strtok(NULL, "\r\n")) {

    Vec3 vec;
    if (Str_CompareN("v ", line, Str_Length("v ")) == 0) {
      float v[6];
      const size_t count = Parse_QuickPrimitive(line + Str_Length("v "), PARSER_NO_COMMENTS, PARSE_DEFAULT, PARSE_FLOAT, v, lengthof(v));
      if (count >= 3) {
        const RenderObjVertex vertex = {
          .position = MakeVec3(v[0], v[2], v[1]),
          .occlusion = count == lengthof(v) ? 1.f - Clampf01((v[3] + v[4] + v[5]) / 3.f) : 0.f,
        };
        mod->bounds = Box3_Append(mod->bounds, vertex.position);
        $(obj.v, add, (ident) &vertex);
      }
    } else if (Str_CompareN("vt ", line, Str_Length("vt ")) == 0) {
      if (Parse_QuickPrimitive(line + Str_Length("vt "), PARSER_NO_COMMENTS, PARSE_DEFAULT, PARSE_FLOAT, &vec, 2) == 2) {
        vec.y = -vec.y;
        $(obj.vt, add, &vec);
      }
    } else if (Str_CompareN("vn ", line, Str_Length("vn ")) == 0) {
      if (Parse_QuickPrimitive(line + Str_Length("vn "), PARSER_NO_COMMENTS, PARSE_DEFAULT, PARSE_FLOAT, &vec, 3) == 3) {
        vec = Vec3_Normalize(MakeVec3(vec.x, vec.z, vec.y));
        $(obj.vn, add, &vec);
      }
    } else if (Str_CompareN("usemtl ", line, Str_Length("usemtl ")) == 0) {
      if (group.f->count) {
        $(obj.g, add, &group);
      } else {
        release(group.f);
      }
      Str_Copy(group.name, line + Str_Length("usemtl "), sizeof(group.name));
      group.f = $(alloc(Vector), initWithSize, sizeof(RenderObjFace));
    } else if (Str_CompareN("g ", line, Str_Length("g ")) == 0) {
      if (group.f->count) {
        $(obj.g, add, &group);
      } else {
        release(group.f);
      }
      Str_Copy(group.name, line + Str_Length("g "), sizeof(group.name));
      group.f = $(alloc(Vector), initWithSize, sizeof(RenderObjFace));
    } else if (Str_CompareN("f ", line, Str_Length("f ")) == 0) {

      RenderObjFace face;
      memset(&face, 0, sizeof(face));

      int32_t i = 0;

      char *token = line + 1;
      while (*token) {

        if (i == lengthof(face.fv)) {
          Com_Error(ERROR_DROP, "%s uses complex faces, try triangles\n", mod->media.name);
        }

        RenderObjFaceVertex *fv = &face.fv[i++];
        fv->v = (uint32_t) strtoul(token + 1, &token, 10);
        if (*token == '/') {
          fv->vt = (uint32_t) strtoul(token + 1, &token, 10);
          if (*token == '/') {
            fv->vn = (uint32_t) strtoul(token + 1, &token, 10);
          }
        } else if (fv->v == 0) {
          break;
        }
      }

      $(group.f, add, &face);
    }
  }

  if (group.f->count) {
    $(obj.g, add, &group);
  } else {
    release(group.f);
  }

  if (obj.g->count > MAX_MESH_FACES) {
    Com_Warn("Failed to load %s: %zu faces exceeds the maximum of %d\n", mod->media.name, obj.g->count, MAX_MESH_FACES);

    for (size_t i = 0; i < obj.g->count; i++) {
      release(VectorElement(obj.g, RenderObjGroup, i)->f);
    }

    release(obj.v);
    release(obj.vt);
    release(obj.vn);
    release(obj.g);

    return false;
  }

  out->numFaces = (int32_t) obj.g->count;

  out->faces = Mem_LinkMalloc(out->numFaces * sizeof(RenderMeshFace), out);

  // a player model's faces are its meshes, which its skins dress, by their names, as an MD3's are: their
  // materials are the players' own
  const AssetContext context = Str_CompareN(mod->media.name, "players/", 8) ? ASSET_CONTEXT_MODELS : ASSET_CONTEXT_PLAYERS;

  for (int32_t i = 0; i < out->numFaces; i++) {
    const RenderObjGroup *group = VectorElement(obj.g, RenderObjGroup, i);
    RenderMeshFace *face = out->faces + i;

    Str_Copy(face->name, group->name, sizeof(face->name));
    face->material = R_LoadMaterial(face->name, context);
    R_RegisterDependency((RenderMedia *) mod, (RenderMedia *) face->material);

    // room for every corner and every triangle, trimmed once the group is read
    const size_t corners = group->f->count ? group->f->count * OBJ_FACE_VERTEXES : 1;
    const size_t triangles = group->f->count ? group->f->count * (OBJ_FACE_VERTEXES - 2) : 1;

    face->vertexes = Mem_Malloc(corners * sizeof(RenderMeshVertex));
    face->elements = Mem_Malloc(triangles * 3 * sizeof(uint32_t));

    // at most half full, so that a probe ends soon
    RenderObjVertexTable table = { .mask = 1 };
    while (table.mask + 1 < corners * 2) {
      table.mask = (table.mask << 1) | 1;
    }

    table.slots = Mem_Malloc((table.mask + 1) * sizeof(uint32_t));
    for (size_t j = 0; j <= table.mask; j++) {
      table.slots[j] = OBJ_VERTEX_TABLE_EMPTY;
    }

    for (size_t j = 0; j < group->f->count; j++) {
      RenderObjFace *f = VectorElement(group->f, RenderObjFace, j);

      for (size_t k = 0; k < lengthof(f->fv); k++) {
        RenderObjFaceVertex *fv = f->fv + k;

        if (fv->v == 0) {
          break;
        }

        if (fv->v > obj.v->count) {
          Com_Error(ERROR_DROP, "%s has out-of-range vertex index %u\n", mod->media.name, fv->v);
        }

        if (fv->vt > obj.vt->count) {
          Com_Error(ERROR_DROP, "%s has out-of-range texcoord index %u\n", mod->media.name, fv->vt);
        }

        if (fv->vn == 0 || fv->vn > obj.vn->count) {
          Com_Error(ERROR_DROP, "%s is missing vertex normals\n", mod->media.name);
        }

        const RenderMeshVertex v = {
          .position = VectorElement(obj.v, RenderObjVertex, fv->v - 1)->position,
          .diffusemap = fv->vt ? VectorValue(obj.vt, Vec2, fv->vt - 1) : Vec2_Zero(),
          .normal = VectorValue(obj.vn, Vec3, fv->vn - 1),
          .occlusion = VectorElement(obj.v, RenderObjVertex, fv->v - 1)->occlusion,
        };

        fv->el = R_FindOrAppendObjVertex(face, &table, &v);
      }

      for (size_t k = 2; k < lengthof(f->fv); k++) {

        const RenderObjFaceVertex *a = &f->fv[0];
        const RenderObjFaceVertex *b = &f->fv[k - 1];
        const RenderObjFaceVertex *c = &f->fv[k];

        if (c->v == 0) {
          break;
        }

        R_AppendObjElements(face, a->el, b->el, c->el);
      }
    }

    Mem_Free(table.slots);

    face->vertexes = Mem_Realloc(face->vertexes, Maxi(1, face->numVertexes) * sizeof(RenderMeshVertex));
    face->elements = Mem_Realloc(face->elements, Maxi(1, face->numElements) * sizeof(uint32_t));

    release(group->f);
  }

  R_LoadMeshConfigs(mod);

  R_LoadMeshVertexArray(mod);

  release(obj.v);
  release(obj.vt);
  release(obj.vn);
  release(obj.g);

  Com_Debug(DEBUG_RENDERER, "!================================\n");
  Com_Debug(DEBUG_RENDERER, "!R_LoadObjModel:   %s\n", mod->media.name);
  Com_Debug(DEBUG_RENDERER, "!  Vertexes:       %d\n", mod->mesh->numVertexes);
  Com_Debug(DEBUG_RENDERER, "!  Elements:       %d\n", mod->mesh->numElements);
  Com_Debug(DEBUG_RENDERER, "!  Frames:         %d\n", mod->mesh->numFrames);
  Com_Debug(DEBUG_RENDERER, "!  Tags:           %d\n", mod->mesh->numTags);
  Com_Debug(DEBUG_RENDERER, "!  Faces:          %d\n", mod->mesh->numFaces);
  Com_Debug(DEBUG_RENDERER, "!  Animations:     %d\n", mod->mesh->numAnimations);
  Com_Debug(DEBUG_RENDERER, "!================================\n");

  return true;
}

/**
 * @brief The OBJ model format descriptor.
 */
const RenderModelFormat renderObjModelFormat = {
  .extension = "obj",
  .type = MODEL_MESH,
  .Load = R_LoadObjModel,
  .Register = R_RegisterMeshModel,
  .Free = R_FreeMeshModel,
};
