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

#include <Objectively/String.h>

#include "cm_local.h"

static const Entity nullEntity = { .key = "", .string = "" };

/**
 * @brief Allocates and returns a new zeroed entity key-value pair.
 */
Entity *Entity_Alloc(void) {

  Entity *pair = Mem_TagMalloc(sizeof(Entity), MEM_TAG_COLLISION);

  pair->key = Mem_Link(Mem_TagCopyString("", MEM_TAG_COLLISION), pair);
  pair->string = Mem_Link(Mem_TagCopyString("", MEM_TAG_COLLISION), pair);

  return pair;
}

/**
 * @brief Replaces one of the pair's strings with a copy of `value`, freed with the pair.
 */
static void Entity_SetPair_string(Entity *pair, char **field, const char *value) {

  char *copy = Mem_Link(Mem_TagCopyString(value ?: "", MEM_TAG_COLLISION), pair);

  if (*field) {
    Mem_Free(*field);
  }

  *field = copy;
}

/**
 * @brief Sets the key and the value of a single entity pair, and parses the value.
 */
Entity *Entity_SetPair(Entity *pair, const char *key, const char *string) {

  assert(pair);
  assert(pair != &nullEntity);

  if (key != pair->key) {
    Entity_SetPair_string(pair, &pair->key, key);
  }

  if (string != pair->string) {
    Entity_SetPair_string(pair, &pair->string, string);
  }

  Entity_Parse(pair);

  return pair;
}

/**
 * @brief Frees the entity and all subsequent pairs in its linked list.
 */
void Entity_Free(Entity *entity) {

  Entity *e = entity, *next;

  while (e) {
    next = e->next;
    if (e->brushes) {
      Mem_Free(e->brushes);
    }
    Mem_Free(e);
    e = next;
  }
}

/**
 * @brief Returns a deep copy of the entity linked list.
 */
Entity *Entity_Copy(const Entity *entity) {

  Entity *copy = NULL;
  for (const Entity *in = entity; in; in = in->next) {

    Entity *out = Entity_SetPair(Entity_Alloc(), in->key, in->string);

    if (in->brushes) {
      out->brushes = Mem_TagCopyString(in->brushes, MEM_TAG_COLLISION);
    }

    out->next = copy;
    copy = out;
  }

  return Entity_Sort(copy);
}

/**
 * @brief Returns a new entity list with keys from src assigned into a copy of dst.
 * @details Keys already present in dst take priority; keys only in src are appended.
 *   Analogous to JavaScript's `Object.assign(dst, src)`.
 * @return A newly allocated entity list; the caller must free with `Entity_Free`.
 */
Entity *Entity_Assign(const Entity *dst, const Entity *src) {

  Entity *out = Entity_Copy(dst);

  for (const Entity *s = src; s; s = s->next) {

    if (!s->parsed) {
      continue;
    }

    if (Entity_Value(out, s->key)->parsed) {
      continue;
    }

    Entity *pair = Entity_SetPair(Entity_Alloc(), s->key, s->string);

    pair->next = out;
    if (out) {
      out->prev = pair;
    }
    out = pair;
  }

  return out;
}

/**
 * @brief Parses the string field of an entity pair into its typed fields.
 */
void Entity_Parse(Entity *pair) {

  assert(pair);
  assert(pair->string);

  pair->parsed = 0;
  pair->nullableString = NULL;

  if (Str_Length(pair->string)) {
    pair->parsed |= ENTITY_STRING;
    pair->nullableString = pair->string;
  }

  if (Parse_QuickPrimitive(pair->string,
                           PARSER_NO_COMMENTS,
                           PARSE_DEFAULT,
                           PARSE_INT32,
                           &pair->integer, 1) == 1) {
    pair->parsed |= ENTITY_INTEGER;
  }

  const size_t count = Parse_QuickPrimitive(pair->string,
                                            PARSER_NO_COMMENTS,
                                            PARSE_DEFAULT,
                                            PARSE_FLOAT,
                                            &pair->vec4, 4);

  switch (count) {
    case 1:
      pair->parsed |= ENTITY_FLOAT;
      break;
    case 2:
      pair->parsed |= ENTITY_VEC2;
      break;
    case 3:
      pair->parsed |= ENTITY_VEC3;
      break;
    case 4:
      pair->parsed |= ENTITY_VEC4;
      break;
  }

  if ((pair->parsed & ENTITY_VEC3) && !(pair->parsed & ENTITY_VEC4)) {
    pair->vec4.w = 1.f;
  }
}

/**
 * @brief GCompareFunc for entity sorting.
 * @details Classname comes first, followed by the rest in lexigraphical order.
 */
static Order Entity_Sort_cmp(const ident a, const ident b) {

  const Entity *m = *(const Entity *const *) a;
  const Entity *n = *(const Entity *const *) b;

  if (!Str_Compare(m->key, "classname")) {
    return OrderAscending;
  }

  if (!Str_Compare(n->key, "classname")) {
    return OrderDescending;
  }

  const int32_t cmp = Str_Compare(m->key, n->key);
  return cmp < 0 ? OrderAscending : cmp > 0 ? OrderDescending : OrderSame;
}

/**
 * @brief Sorts the entity key-value pairs, placing classname first.
 */
Entity *Entity_Sort(Entity *entity) {

  assert(entity);
  assert(entity != &nullEntity);

  Vector *pairs = $(alloc(Vector), initWithSize, sizeof(Entity *));

  for (Entity *e = entity; e; e = e->next) {
    $(pairs, add, &e);
  }

  $(pairs, sort, Entity_Sort_cmp);

  Entity *classname = NULL;

  // now rebuild the linked list

  for (size_t i = 0; i < pairs->count; i++) {

    Entity *e = VectorValue(pairs, Entity *, i);

    if (i == 0) {
      classname = e;
      classname->prev = NULL;
    } else {
      e->prev = VectorValue(pairs, Entity *, i - 1);
    }

    if (i < pairs->count - 1) {
      e->next = VectorValue(pairs, Entity *, i + 1);
    } else {
      e->next = NULL;
    }
  }

  release(pairs);

  return classname;
}

/**
 * @brief The longest key or value that `Entity_LoadAll` reads. The whole entity lump of a BSP is
 * smaller than this, so in practice no key or value is truncated.
 */
#define ENTITY_TOKEN_SIZE MAX_BSP_ENTITIES_SIZE

/**
 * @brief Parses the next token into `token`, reading to the token's end even when it is longer
 * than `ENTITY_TOKEN_SIZE`, so that parsing resumes after it. A token that does not fit is
 * truncated, with a warning that names the entity and the key.
 * @return False at the end of the input.
 */
static bool Entity_LoadAll_token(Parser *parser, char *token, int32_t number, const char *key) {

  if (!Parse_Token(parser, PARSE_DEFAULT | PARSE_ALLOW_OVERRUN, token, ENTITY_TOKEN_SIZE)) {
    return false;
  }

  const size_t length = strlen(token);
  if (length == ENTITY_TOKEN_SIZE - 1) {
    if (key) {
      Com_Warn("Entity %d: value of \"%s\" is %zu or more characters, truncated\n",
               number, key, length);
    } else {
      Com_Warn("Entity %d: a key is %zu or more characters, truncated\n", number, length);
    }
  }

  return true;
}

/**
 * @brief Loads the BSP entity string lump.
 */
List *Entity_LoadAll(const char *entityString) {

  List *entities = $(alloc(List), init);

  char *key = Mem_TagMalloc(ENTITY_TOKEN_SIZE, MEM_TAG_COLLISION);
  char *value = Mem_TagMalloc(ENTITY_TOKEN_SIZE, MEM_TAG_COLLISION);

  Parser parser = Parse_Init(entityString, PARSER_ALL_COMMENTS);

  while (true) {

    char token[MAX_BSP_ENTITY_VALUE];

    if (!Parse_Token(&parser, PARSE_DEFAULT | PARSE_ALLOW_OVERRUN, token, sizeof(token))) {
      break;
    }

    if (!Str_Compare("{", token)) {

      Entity *entity = NULL;

      while (true) {

        Entity *pair = Entity_Alloc();

        const int32_t number = (int32_t) entities->count;

        if (!Entity_LoadAll_token(&parser, key, number, NULL)) {
          Entity_Free(pair);
          break;
        }

        // a key and its value are two tokens, so a value with spaces MUST be quoted; unquoted, its
        // words shift every pair after it by one, until a brace is read as a value. A brace there is
        // that mistake, which is reported at its line, and the brace is left to end the entity.
        const ParserPosition position = parser.position;

        if (!Entity_LoadAll_token(&parser, value, number, key)) {
          *value = '\0';
        } else if (!Str_Compare("}", value) || !Str_Compare("{", value)) {
          Com_Warn("Entity %d, line %u: \"%s\" has no value, or an earlier value has spaces and is "
                   "not quoted\n", number, position.row + 1, key);
          parser.position = position;
          *value = '\0';
        }

        Entity_SetPair(pair, key, value);

        pair->next = entity;
        if (entity) {
          entity->prev = pair;
        }
        entity = pair;

        Parse_PeekToken(&parser, PARSE_DEFAULT | PARSE_ALLOW_OVERRUN, token, sizeof(token));

        if (!Str_Compare("}", token)) {
          break;
        }

        // an entity that is not closed ends where the next begins
        if (!Str_Compare("{", token)) {
          Com_Warn("Entity %d, line %u: is not closed by a }\n", number, parser.position.row + 1);
          break;
        }
      }

      entity = Entity_Sort(entity);

      assert(entity);

      $(entities, append, entity);
    }
  }

  Mem_Free(key);
  Mem_Free(value);

  return entities;
}

/**
 * @brief Returns the index of the entity in the loaded BSP entities array, or -1 if not found.
 */
int32_t Entity_Number(const Entity *entity) {

  for (int32_t i = 0; i < Cm_Bsp()->numEntities; i++) {
    if (Cm_Bsp()->entities[i] == entity) {
      return i;
    }
  }

  return -1;
}

/**
 * @brief Returns the entity pair matching key, or a null entity if not found.
 */
const Entity *Entity_Value(const Entity *entity, const char *key) {

  for (const Entity *e = entity; e; e = e->next) {
    if (!Str_Compare(e->key, key)) {
      return e;
    }
  }

  return &nullEntity;
}

/**
 * @brief Sets the specified key-value pair in the given entity.
 * @details If the key exists, it is modified. If it does not exist, it is added.
 * @param entity The head of the entity linked list.
 * @param key The key to set.
 * @param field How the value should be parsed.
 * @param value The value string.
 * @return The modified key-value pair.
 */
Entity *Entity_SetKeyValue(Entity *entity, const char *key, EntityParsed field, const void *value) {

  assert(entity != &nullEntity);

  Entity *e;
  Entity *target = NULL;
  for (e = entity; e; e = e->next) {
    if (!Str_Compare(e->key, key)) {
      target = e;
      break;
    }
  }

  if (target == NULL) {
    target = Entity_Alloc();
    if (entity) {
      for (e = entity; e->next; e = e->next) ;
      e->next = target;
      target->prev = e;
    }
  }

  const char *string = "";
  char number[MAX_STRING_CHARS];

  switch (field) {
    case ENTITY_STRING:
      string = (const char *) value;
      break;
    case ENTITY_INTEGER:
      Str_Format(number, sizeof(number), "%d", *(int32_t *) value);
      string = number;
      break;
    case ENTITY_FLOAT:
      Str_Format(number, sizeof(number), "%g", *(float *) value);
      string = number;
      break;
    case ENTITY_VEC2: {
      const Vec2 v = *(Vec2 *) value;
      Str_Format(number, sizeof(number), "%g %g", v.x, v.y);
      string = number;
      break;
    }
    case ENTITY_VEC3: {
      const Vec3 v = *(Vec3 *) value;
      Str_Format(number, sizeof(number), "%g %g %g", v.x, v.y, v.z);
      string = number;
      break;
    }
    case ENTITY_VEC4: {
      const Vec4 v = *(Vec4 *) value;
      Str_Format(number, sizeof(number), "%g %g %g %g", v.x, v.y, v.z, v.w);
      string = number;
      break;
    }
  }

  return Entity_SetPair(target, key, string);
}

/**
 * @brief Returns a Vector of brushes belonging to the given entity.
 */
Vector *Entity_Brushes(const Entity *entity) {

  Vector *brushes = $(alloc(Vector), initWithSize, sizeof(CollisionBrush *));

  CollisionBrush *brush = Cm_Bsp()->brushes;
  for (int32_t i = 0; i < Cm_Bsp()->numBrushes; i++, brush++) {

    if (brush->entity == entity) {
      $(brushes, add, &brush);
    }
  }

  return brushes;
}

/**
 * @brief Serializes a `Entity` to an info string.
 */
char *Entity_ToInfoString(const Entity *entity) {
  char *str = Mem_TagMalloc(MAX_INFO_STRING_STRING, MEM_TAG_COLLISION);

  for (const Entity *e = entity; e; e = e->next) {
    if (!InfoString_Set(str, e->key, e->string)) {
      Com_Warn("\"%s\" is too long for an info string, and is left out\n", e->key);
    }
  }

  return str;
}

/**
 * @brief Deserializes an info string to a `Entity`.
 */
Entity *Entity_FromInfoString(const char *str) {

  if (InfoString_Validate(str)) {

    Entity *entity = NULL;
    const char *s = str;

    do {
      char key[MAX_INFO_STRING_KEY] = "", value[MAX_INFO_STRING_VALUE] = "";

      s = InfoString_Next(s, key, value);

      Entity *pair = Entity_SetPair(Entity_Alloc(), key, value);

      pair->next = entity;
      if (entity) {
        entity->prev = pair;
      }
      entity = pair;

    } while (s);

    return Entity_Sort(entity);
  }

  Com_Debug(DEBUG_COLLISION, "Invalid entity info string: %s\n", str);
  return NULL;
}

/**
 * @brief An entity of a .map file, as it is written there.
 */
typedef struct {
  /**
   * @brief The entity's text, from its opening brace to past its closing one.
   */
  const char *start, *end;

  /**
   * @brief The text of its first brush or patch, or `NULL` if it has none.
   */
  const char *brushes;

  /**
   * @brief TrenchBroom's keys: the type and the number of a layer or a group, and the layer and the
   * group that contain the entity.
   */
  char type[MAX_QPATH], id[MAX_QPATH], layer[MAX_QPATH], group[MAX_QPATH];

  /**
   * @brief True if the entity is a layer that TrenchBroom omits from export.
   */
  bool omit;
} EntityText;

/**
 * @return The entities of the .map file text, as `EntityText`.
 */
static Vector *Entity_ParseText(const char *mapText) {

  Vector *texts = $(alloc(Vector), initWithSize, sizeof(EntityText));

  Parser parser = Parse_Init(mapText, PARSER_DEFAULT);
  const int32_t flags = PARSE_DEFAULT | PARSE_ALLOW_OVERRUN;

  char token[MAX_TOKEN_CHARS] = "", value[MAX_TOKEN_CHARS] = "";

  while (Parse_Token(&parser, flags, token, sizeof(token))) {

    if (Str_Compare(token, "{")) {
      continue;
    }

    EntityText text = { .start = parser.position.ptr - 1 };
    int32_t brushDepth = 0;

    while (Parse_Token(&parser, flags, token, sizeof(token))) {

      if (!Str_Compare(token, "{")) {
        if (brushDepth++ == 0 && !text.brushes) {
          text.brushes = parser.position.ptr - 1;
        }
      } else if (!Str_Compare(token, "}")) {
        if (brushDepth-- == 0) {
          text.end = parser.position.ptr;
          break;
        }
      } else if (brushDepth == 0) {

        if (!Parse_Token(&parser, flags, value, sizeof(value))) {
          break;
        }

        if (!Str_Compare(token, "_tb_type")) {
          Str_Copy(text.type, value, sizeof(text.type));
        } else if (!Str_Compare(token, "_tb_id")) {
          Str_Copy(text.id, value, sizeof(text.id));
        } else if (!Str_Compare(token, "_tb_layer")) {
          Str_Copy(text.layer, value, sizeof(text.layer));
        } else if (!Str_Compare(token, "_tb_group")) {
          Str_Copy(text.group, value, sizeof(text.group));
        } else if (!Str_Compare(token, "_tb_layer_omit_from_export")) {
          text.omit = !Str_Compare(value, "1");
        }
      }
    }

    if (text.end == NULL) {
      break;
    }

    $(texts, add, &text);
  }

  return texts;
}

/**
 * @return True if the .bsp lacks the entity, because TrenchBroom omits it, or a layer or group that
 * contains it, from export. This MUST agree with `IsOmitted` in quemap.
 */
static bool Entity_IsOmitted(const Vector *texts, const EntityText *entity) {

  const EntityText *all = texts->elements, *worldspawn = all;
  const EntityText *text = entity;

  if (entity == worldspawn) {
    return false; // whose keys are kept, if nothing else
  }

  for (size_t depth = 0; depth <= texts->count; depth++) {

    if (text->omit) {
      return true;
    }

    if (text == worldspawn) {
      return false;
    }

    const char *id = *text->group ? text->group : text->layer;
    if (!*id && !Str_Compare(text->type, "_tb_layer")) {
      return false;
    }

    text = worldspawn; // which is the default layer

    for (size_t i = 1; *id && i < texts->count; i++) {
      if (*all[i].type && !Str_Compare(all[i].id, id)) {
        text = &all[i];
        break;
      }
    }
  }

  return false;
}

/**
 * @brief Parses .map file text and assigns brush/patch text to entities.
 * @details The raw brush definitions, patchDef2 blocks included, are those of the entity in the same
 * place in the map text, not counting the entities that the compiler omits.
 */
void Entity_ParseBrushes(const char *mapText, Entity **entities, int32_t numEntities) {

  Vector *texts = Entity_ParseText(mapText);

  int32_t number = 0;
  for (size_t i = 0; i < texts->count && number < numEntities; i++) {

    const EntityText *text = VectorElement(texts, EntityText, i);
    if (Entity_IsOmitted(texts, text)) {
      continue;
    }

    Entity *e = entities[number++];

    if (text->brushes) {
      const size_t len = text->end - text->brushes - 1;
      e->brushes = Mem_TagMalloc(len + Str_Length("// brush 0\n") + 1, MEM_TAG_COLLISION);
      strcpy(e->brushes, "// brush 0\n");
      memcpy(e->brushes + Str_Length(e->brushes), text->brushes, len);
    }
  }

  release(texts);
}

/**
 * @brief Finds the entities that the .map file text has and its .bsp lacks.
 */
Vector *Entity_ParseOmitted(const char *mapText) {

  Vector *omitted = $(alloc(Vector), initWithSize, sizeof(EntityOmitted));
  Vector *texts = Entity_ParseText(mapText);

  int32_t number = 0;
  for (size_t i = 0; i < texts->count; i++) {

    const EntityText *text = VectorElement(texts, EntityText, i);
    if (!Entity_IsOmitted(texts, text)) {
      number++;
      continue;
    }

    const size_t len = text->end - text->start;

    EntityOmitted entity = { .number = number, .text = Mem_Malloc(len + 1) };
    memcpy(entity.text, text->start, len);

    $(omitted, add, &entity);
  }

  release(texts);

  return omitted;
}

/**
 * @return The key that tells the entity from the others of its class in an overlay: its `name`, else
 * its `targetname`, or `NULL` for neither.
 */
static const char *Entity_Overlay_identity(const Entity *entity) {

  if (Entity_Value(entity, "name")->parsed) {
    return "name";
  }

  if (Entity_Value(entity, "targetname")->parsed) {
    return "targetname";
  }

  return NULL;
}

/**
 * @return True if the entity is of the class, and, for an identity key, holds the same value of it.
 */
static bool Entity_Overlay_matches(const Entity *entity, const char *classname, const char *key, const char *value) {

  if (Str_Compare(Entity_Value(entity, "classname")->string, classname)) {
    return false;
  }

  return !key || !Str_Compare(Entity_Value(entity, key)->string, value);
}

/**
 * @return True if an entity of the class in the list has an inline model, one of the map's brush
 * models: the class has a brush here, so an overlay may override its entities but not add one.
 */
static bool Entity_Overlay_brush(const List *entities, const char *classname) {

  for (const ListNode *node = entities->head; node; node = node->next) {
    const Entity *entity = node->element;

    if (Entity_Overlay_matches(entity, classname, NULL, NULL) && *Entity_Value(entity, "model")->string == '*') {
      return true;
    }
  }

  return false;
}

/**
 * @brief Sets each of the overlay entity's keys on the entity, but for its `classname` and `remove`.
 */
static void Entity_Overlay_assign(Entity *entity, const Entity *overlay) {

  for (const Entity *pair = overlay; pair; pair = pair->next) {
    if (Str_Compare(pair->key, "classname") && Str_Compare(pair->key, "remove")) {
      Entity_SetKeyValue(entity, pair->key, ENTITY_STRING, pair->string);
    }
  }
}

/**
 * @brief Removes the entity in place: it is emptied to an `info_null`, which every game frees as it
 * spawns and the client game passes over. It keeps its place in the list, because the map's brushes
 * and inline models find their entity by its index.
 */
static void Entity_Overlay_remove(Entity *entity) {

  Entity_Free(entity->next);
  entity->next = NULL;

  Entity_SetPair(entity, "classname", "info_null");
}

/**
 * @brief Overlays the entities of an entity string, such as a scenario's, on a list of entities, such
 * as a map's.
 */
void Entity_Overlay(List *entities, const char *string, const char *name) {

  List *overlay = Entity_LoadAll(string);

  int32_t number = 0;
  for (const ListNode *node = overlay->head; node; node = node->next, number++) {
    Entity *entity = node->element;

    const char *classname = Entity_Value(entity, "classname")->string;
    const Entity *remove = Entity_Value(entity, "remove");
    const bool removes = (remove->parsed & ENTITY_INTEGER) && remove->integer;

    if (!*classname) {
      Com_Warn("%s: entity %d has no classname, and is ignored\n", name, number);
      Entity_Free(entity);
      continue;
    }

    // the worldspawn is one of a kind, and is overridden by its class alone
    if (!Str_Compare(classname, "worldspawn")) {

      Entity *worldspawn = NULL;
      for (const ListNode *n = entities->head; n && !worldspawn; n = n->next) {
        if (Entity_Overlay_matches(n->element, classname, NULL, NULL)) {
          worldspawn = n->element;
        }
      }

      if (removes) {
        Com_Warn("%s: entity %d removes the worldspawn, which can not be removed\n", name, number);
      } else if (!worldspawn) {
        Com_Warn("%s: entity %d overrides the worldspawn, but there is none\n", name, number);
      } else {
        Entity_Overlay_assign(worldspawn, entity);
      }

      Entity_Free(entity);
      continue;
    }

    const char *key = Entity_Overlay_identity(entity);
    const char *value = key ? Entity_Value(entity, key)->string : "";

    // the entities of its class and identity; or, for one that removes and has no identity, its class
    int32_t matched = 0;
    if (key || removes) {
      for (const ListNode *n = entities->head; n; n = n->next) {
        if (Entity_Overlay_matches(n->element, classname, key, value)) {
          if (removes) {
            Entity_Overlay_remove(n->element);
          } else {
            Entity_Overlay_assign(n->element, entity);
          }
          matched++;
        }
      }
    }

    if (removes || matched) {
      if (!matched) {
        Com_Warn("%s: entity %d removes %s%s%s, but there is none\n", name, number, classname, *value ? " " : "", value);
      }
      Entity_Free(entity);
      continue;
    }

    // a new entity, which has no brush: every brush of the map's is its own entity's, but for a point that the
    // overlay places by an origin of its own, as a scenario adds a place aloft to the map's aerodromes
    const bool point = (Entity_Value(entity, "origin")->parsed & ENTITY_VEC3) && !*Entity_Value(entity, "model")->string;
    if (*Entity_Value(entity, "model")->string == '*' || (!point && Entity_Overlay_brush(entities, classname))) {
      Com_Warn("%s: entity %d adds %s%s%s, which needs a brush: only the map's own can be overridden\n",
               name, number, classname, *value ? " " : "", value);
      Entity_Free(entity);
      continue;
    }

    $(entities, append, entity);
  }

  release(overlay);
}

/**
 * @see entity.h
 */
bool Entity_Title(const char *string, char *title, size_t size) {

  if (size == 0) {
    return false;
  }

  *title = '\0';

  List *entities = Entity_LoadAll(string);

  for (const ListNode *node = entities->head; node && !*title; node = node->next) {
    const Entity *entity = node->element;

    if (Str_Compare(Entity_Value(entity, "classname")->string, "worldspawn")) {
      continue;
    }

    char stripped[MAX_BSP_ENTITY_VALUE], trimmed[MAX_BSP_ENTITY_VALUE];
    Str_StripColors(Entity_Value(entity, "message")->string, stripped);

    char *c = strpbrk(stripped, "\n\\");
    if (c) {
      *c = '\0';
    }

    Str_Trim(stripped, trimmed);
    Str_Copy(title, trimmed, size);
  }

  for (const ListNode *node = entities->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(entities);

  return *title != '\0';
}

/**
 * @brief The kinds of an overlay's entries, in the order in which `Entity_WriteOverlay` writes those
 * of a class, which is the order in which they must apply: the removals, so that the overrides find
 * only what stands, and the additions replace what was removed; the overrides; and the additions.
 */
typedef enum {
  ENTITY_OVERLAY_WORLDSPAWN,
  ENTITY_OVERLAY_REMOVE,
  ENTITY_OVERLAY_OVERRIDE,
  ENTITY_OVERLAY_ADD,
} EntityOverlayRank;

/**
 * @brief What becomes of each of the entities that `Entity_WriteOverlay` writes an overlay for.
 */
typedef enum {
  ENTITY_OVERLAY_SAME, // it is as it was
  ENTITY_OVERLAY_CHANGED, // its keys are overridden, in place
  ENTITY_OVERLAY_REMOVED, // it is removed
  ENTITY_OVERLAY_REPLACED, // it is removed, and added again as it was edited
  ENTITY_OVERLAY_KEPT, // it was edited as no overlay can express, and stands as it was
} EntityOverlayStatus;

/**
 * @brief An entry of the overlay that `Entity_WriteOverlay` read, with its text.
 */
typedef struct {
  /**
   * @brief Its pairs, in the order they were written, or `NULL` if it has none.
   */
  Entity *entity;

  /**
   * @brief The text before it that is not its own: blank lines, and comments set apart from it by
   * one.
   */
  const char *free;
  size_t freeLength;

  /**
   * @brief The comments directly above it, which are its own.
   */
  const char *comments;
  size_t commentsLength;

  /**
   * @brief Its text, from the start of the line of its `{` to its `}`.
   */
  const char *block;
  size_t blockLength;

  /**
   * @brief The indentation of its pairs.
   */
  char indent[16];

  /**
   * @brief True if an entry written keeps it.
   */
  bool kept;
} EntityOverlayRead;

/**
 * @brief An entry of the overlay that `Entity_WriteOverlay` writes.
 */
typedef struct {
  EntityOverlayRank rank;

  /**
   * @brief Its pairs.
   */
  Entity *entity;

  /**
   * @brief For the worldspawn and an override, the entity it overrides as it was, and as it was
   * edited; for an addition, the entity it adds, as it was edited.
   */
  const Entity *original, *edited;

  /**
   * @brief The index of the entry read that it keeps, or -1.
   */
  ssize_t read;

  /**
   * @brief Its place in the file: one that keeps an entry read takes that entry's place, a new
   * worldspawn heads the file, and any other new one follows the rest.
   */
  ssize_t order;
} EntityOverlayWrite;

/**
 * @return The value of the entity's key, or `""` if it has none.
 */
static const char *Entity_WriteOverlay_value(const Entity *entity, const char *key) {
  return Entity_Value(entity, key)->string;
}

/**
 * @return True if the entity has the key, with a value: a key with an empty value is one the entity
 * does not have, as an overlay sets it, where `""` unsets it.
 */
static bool Entity_WriteOverlay_has(const Entity *entity, const char *key) {
  return *Entity_WriteOverlay_value(entity, key) != '\0';
}

/**
 * @brief Sets the key of the entity, appending it if the entity has no such key.
 * @return The entity, which is the new pair for a `NULL` entity.
 */
static Entity *Entity_WriteOverlay_set(Entity *entity, const char *key, const char *value) {

  Entity *pair = Entity_SetKeyValue(entity, key, ENTITY_STRING, value);
  return entity ?: pair;
}

/**
 * @return True if the entities have the same keys, with the same values, in whatever order.
 */
static bool Entity_WriteOverlay_equals(const Entity *a, const Entity *b) {

  for (const Entity *pair = a; pair; pair = pair->next) {
    if (*pair->string && Str_Compare(pair->string, Entity_WriteOverlay_value(b, pair->key))) {
      return false;
    }
  }

  for (const Entity *pair = b; pair; pair = pair->next) {
    if (*pair->string && Str_Compare(pair->string, Entity_WriteOverlay_value(a, pair->key))) {
      return false;
    }
  }

  return true;
}

/**
 * @return True if the entities have the same pairs, in the same order.
 */
static bool Entity_WriteOverlay_identical(const Entity *a, const Entity *b) {

  for (; a && b; a = a->next, b = b->next) {
    if (Str_Compare(a->key, b->key) || Str_Compare(a->string, b->string)) {
      return false;
    }
  }

  return a == b;
}

/**
 * @return True if the entity has a brush of the map's: it names an inline model.
 */
static bool Entity_WriteOverlay_brush(const Entity *entity) {
  return *Entity_WriteOverlay_value(entity, "model") == '*';
}

/**
 * @return The entity, for a warning: its class, and its name, or targetname, or origin.
 */
static const char *Entity_WriteOverlay_describe(const Entity *entity) {

  const char *classname = Entity_WriteOverlay_value(entity, "classname");

  const char *key = Entity_Overlay_identity(entity);
  if (key) {
    return va("%s \"%s\"", classname, Entity_WriteOverlay_value(entity, key));
  }

  if (Entity_WriteOverlay_has(entity, "origin")) {
    return va("%s at (%s)", classname, Entity_WriteOverlay_value(entity, "origin"));
  }

  return classname;
}

/**
 * @return True if the entities have the same identity in an overlay: the same name, else the same
 * targetname, or neither.
 */
static bool Entity_WriteOverlay_sameIdentity(const Entity *a, const Entity *b) {

  const char *key = Entity_Overlay_identity(a);
  if (!key) {
    return Entity_Overlay_identity(b) == NULL;
  }

  const char *other = Entity_Overlay_identity(b);
  return other && !Str_Compare(key, other)
    && !Str_Compare(Entity_WriteOverlay_value(a, key), Entity_WriteOverlay_value(b, key));
}

/**
 * @return The rank of an entry of an overlay: the worldspawn, a removal, an override, which has an
 * identity, or else an addition. An entry with an identity that matches no entity adds one too, but
 * which of the two it does depends on the entities it is applied to.
 */
static EntityOverlayRank Entity_WriteOverlay_rank(const Entity *entity) {

  if (!Str_Compare(Entity_WriteOverlay_value(entity, "classname"), "worldspawn")) {
    return ENTITY_OVERLAY_WORLDSPAWN;
  }

  const Entity *remove = Entity_Value(entity, "remove");
  if ((remove->parsed & ENTITY_INTEGER) && remove->integer) {
    return ENTITY_OVERLAY_REMOVE;
  }

  return Entity_Overlay_identity(entity) ? ENTITY_OVERLAY_OVERRIDE : ENTITY_OVERLAY_ADD;
}

/**
 * @brief See entity.h.
 */
bool Entity_OverlayCanOverride(const Entity *entity, const Entity *edited) {

  const char *classname = Entity_WriteOverlay_value(entity, "classname");
  if (Str_Compare(classname, Entity_WriteOverlay_value(edited, "classname"))) {
    return false;
  }

  // an entry's name is always its identity, which it is matched by, so a name can not be set
  const char *name = Entity_WriteOverlay_value(entity, "name");
  if (Str_Compare(name, Entity_WriteOverlay_value(edited, "name"))) {
    return false;
  }

  if (*name) {
    return true;
  }

  const char *targetname = Entity_WriteOverlay_value(entity, "targetname");
  return *targetname && !Str_Compare(targetname, Entity_WriteOverlay_value(edited, "targetname"));
}

/**
 * @return The number of the entities, but the worldspawn, of the entity's class and the identity, or
 * of its class alone for a `NULL` key; in `stands`, of those that are neither removed nor replaced;
 * and in `brush`, whether one of those has a brush.
 */
static size_t Entity_WriteOverlay_group(const Entity **entities, size_t count, const EntityOverlayStatus *status,
                                        const Entity *entity, const char *key, size_t *stands, bool *brush) {

  const char *classname = Entity_WriteOverlay_value(entity, "classname");
  const char *value = key ? Entity_WriteOverlay_value(entity, key) : NULL;

  size_t members = 0;
  *stands = 0;
  *brush = false;

  for (size_t i = 1; i < count; i++) {
    if (Entity_Overlay_matches(entities[i], classname, key, value)) {
      members++;

      if (status[i] != ENTITY_OVERLAY_REMOVED && status[i] != ENTITY_OVERLAY_REPLACED) {
        (*stands)++;
        *brush |= Entity_WriteOverlay_brush(entities[i]);
      }
    }
  }

  return members;
}

/**
 * @brief Finds the way to remove the entity at the index, which is removed or replaced: by its
 * targetname or its name, if every entity of its class with it goes too, or by its class, if every
 * one of its class does. The way of an entry read that removes it comes first.
 * @return True if there is a way, and in `key`, its key, or `NULL` for the class.
 */
static bool Entity_WriteOverlay_removal(const Entity **entities, size_t count, const EntityOverlayStatus *status,
                                        const Vector *reads, size_t index, const char **key) {

  const Entity *entity = entities[index];
  const char *classname = Entity_WriteOverlay_value(entity, "classname");

  const char *keys[4];
  size_t numKeys = 0;

  for (size_t i = 0; i < reads->count; i++) {
    const EntityOverlayRead *read = VectorElement(reads, EntityOverlayRead, i);

    if (!read->entity || Entity_WriteOverlay_rank(read->entity) != ENTITY_OVERLAY_REMOVE) {
      continue;
    }

    if (Str_Compare(Entity_WriteOverlay_value(read->entity, "classname"), classname)) {
      continue;
    }

    const char *k = Entity_Overlay_identity(read->entity);
    if (!k || !Str_Compare(Entity_WriteOverlay_value(read->entity, k), Entity_WriteOverlay_value(entity, k))) {
      keys[numKeys++] = k;
      break;
    }
  }

  keys[numKeys++] = "targetname";
  keys[numKeys++] = "name";
  keys[numKeys++] = NULL;

  for (size_t i = 0; i < numKeys; i++) {

    if (keys[i] && !Entity_WriteOverlay_has(entity, keys[i])) {
      continue;
    }

    size_t stands;
    bool brush;
    Entity_WriteOverlay_group(entities, count, status, entity, keys[i], &stands, &brush);

    if (stands == 0) {
      *key = keys[i];
      return true;
    }
  }

  return false;
}

/**
 * @return The identity by which to override the entity at the index, which is changed: the one an
 * entry read overrides it by, else the one that fewer entities share, and of two, the targetname.
 */
static const char *Entity_WriteOverlay_identify(const Entity **entities, size_t count, const EntityOverlayStatus *status,
                                                const Vector *reads, size_t index, const Entity *edited) {

  const Entity *entity = entities[index];
  const char *classname = Entity_WriteOverlay_value(entity, "classname");

  const bool byName = Entity_WriteOverlay_has(entity, "name");
  const bool byTargetname = Entity_WriteOverlay_has(entity, "targetname") &&
    !Str_Compare(Entity_WriteOverlay_value(entity, "targetname"), Entity_WriteOverlay_value(edited, "targetname"));

  if (!byName || !byTargetname) {
    return byName ? "name" : "targetname";
  }

  for (size_t i = 0; i < reads->count; i++) {
    const EntityOverlayRead *read = VectorElement(reads, EntityOverlayRead, i);

    if (!read->entity || Entity_WriteOverlay_rank(read->entity) != ENTITY_OVERLAY_OVERRIDE) {
      continue;
    }

    if (Str_Compare(Entity_WriteOverlay_value(read->entity, "classname"), classname)) {
      continue;
    }

    const char *k = Entity_Overlay_identity(read->entity);
    if (!Str_Compare(Entity_WriteOverlay_value(read->entity, k), Entity_WriteOverlay_value(entity, k))) {
      return k;
    }
  }

  size_t named, targetnamed;
  bool brush;
  Entity_WriteOverlay_group(entities, count, status, entity, "name", &named, &brush);
  Entity_WriteOverlay_group(entities, count, status, entity, "targetname", &targetnamed, &brush);

  return named < targetnamed ? "name" : "targetname";
}

/**
 * @return True if the key is one that the diff of an entity does not set: its class, its removal,
 * and for an override, the identity it is matched by, and its name, which is an identity.
 */
static bool Entity_WriteOverlay_diff_skips(const char *key, const char *identity) {

  if (!Str_Compare(key, "classname") || !Str_Compare(key, "remove")) {
    return true;
  }

  return identity && (!Str_Compare(key, identity) || !Str_Compare(key, "name"));
}

/**
 * @brief Sets on the entry the keys in which the edited entity differs from the original: its own
 * values, or `""` for a key it no longer has.
 * @param identity For an override, the key it is matched by, or `NULL` for the worldspawn.
 * @return The entry.
 */
static Entity *Entity_WriteOverlay_diff(Entity *entry, const Entity *original, const Entity *edited, const char *identity) {

  for (const Entity *pair = edited; pair; pair = pair->next) {

    if (Entity_WriteOverlay_diff_skips(pair->key, identity)) {
      continue;
    }

    if (Str_Compare(pair->string, Entity_WriteOverlay_value(original, pair->key))) {
      entry = Entity_WriteOverlay_set(entry, pair->key, pair->string);
    }
  }

  for (const Entity *pair = original; pair; pair = pair->next) {

    if (Entity_WriteOverlay_diff_skips(pair->key, identity)) {
      continue;
    }

    if (*pair->string && !Entity_WriteOverlay_has(edited, pair->key)) {
      entry = Entity_WriteOverlay_set(entry, pair->key, "");
    }
  }

  return entry;
}

/**
 * @return A copy of the entity's pairs that have values, in order, but for its class, which is first.
 */
static Entity *Entity_WriteOverlay_copy(const Entity *entity) {

  Entity *copy = Entity_WriteOverlay_set(NULL, "classname", Entity_WriteOverlay_value(entity, "classname"));

  for (const Entity *pair = entity; pair; pair = pair->next) {
    if (*pair->string && Str_Compare(pair->key, "classname")) {
      Entity_WriteOverlay_set(copy, pair->key, pair->string);
    }
  }

  return copy;
}

/**
 * @return The pairs of an entity's block, in the order they were written, or `NULL` for none.
 */
static Entity *Entity_WriteOverlay_readBlock(const char *block, size_t length) {

  char *string = Mem_Malloc(length + 1);
  memcpy(string, block, length);

  Parser parser = Parse_Init(string, PARSER_ALL_COMMENTS);

  char key[MAX_STRING_CHARS], value[MAX_STRING_CHARS];

  Entity *entity = NULL;
  if (Parse_Token(&parser, PARSE_DEFAULT | PARSE_ALLOW_OVERRUN, key, sizeof(key)) && !Str_Compare(key, "{")) {
    while (Parse_Token(&parser, PARSE_DEFAULT | PARSE_ALLOW_OVERRUN, key, sizeof(key)) && Str_Compare(key, "}")) {
      if (!Parse_Token(&parser, PARSE_DEFAULT | PARSE_ALLOW_OVERRUN, value, sizeof(value))) {
        break;
      }
      entity = Entity_WriteOverlay_set(entity, key, value);
    }
  }

  Mem_Free(string);
  return entity;
}

/**
 * @return True if the line, from `start` to `end`, is a comment.
 */
static bool Entity_WriteOverlay_comment(const char *start, const char *end) {

  while (start < end && (*start == ' ' || *start == '\t')) {
    start++;
  }

  if (start == end) {
    return false;
  }

  return *start == '#' || (*start == '/' && start + 1 < end && (start[1] == '/' || start[1] == '*'));
}

/**
 * @return True if the text has anything but whitespace in it.
 */
static bool Entity_WriteOverlay_text(const char *text, size_t length) {

  for (size_t i = 0; i < length; i++) {
    if (!isspace((unsigned char) text[i])) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Skips a comment, if one begins at `c`.
 * @return The end of the comment, or `c` if none begins there.
 */
static const char *Entity_WriteOverlay_skipComment(const char *c) {

  if (*c == '#' || (c[0] == '/' && c[1] == '/')) {
    while (*c && *c != '\n') {
      c++;
    }
  } else if (c[0] == '/' && c[1] == '*') {
    const char *end = Str_Find(c + 2, "*/");
    c = end ? end + 2 : c + Str_Length(c);
  }

  return c;
}

/**
 * @brief Reads the entries of an overlay, with the text before each, into `reads`.
 * @return The text after the last entry, which is kept as it is.
 */
static const char *Entity_WriteOverlay_parse(const char *string, Vector *reads) {

  const char *s = string; // where the text before the next entry begins
  const char *c = string;

  while (*c) {

    if (isspace((unsigned char) *c)) {
      c++;
      continue;
    }

    const char *end = Entity_WriteOverlay_skipComment(c);
    if (end != c) {
      c = end;
      continue;
    }

    if (*c != '{') {
      break; // not an entity: it, and what follows it, is kept as it is
    }

    const char *open = c;

    int32_t depth = 0;
    while (*c) {

      if (*c == '"') {
        end = Str_FindChar(c + 1, '"');
        c = end ? end + 1 : c + Str_Length(c);
        continue;
      }

      end = Entity_WriteOverlay_skipComment(c);
      if (end != c) {
        c = end;
        continue;
      }

      if (*c == '{') {
        depth++;
      } else if (*c == '}' && --depth == 0) {
        c++;
        break;
      }

      c++;
    }

    if (depth) {
      c = open;
      break; // not closed: kept as it is
    }

    // its block begins at the start of the line of its brace, if only blanks precede the brace
    const char *line = open;
    while (line > s && (line[-1] == ' ' || line[-1] == '\t')) {
      line--;
    }
    if (line > s && line[-1] != '\n') {
      line = open;
    }

    // the comments directly above it, back to a blank line, are its own
    const char *comments = line;
    while (comments > s && comments[-1] == '\n') {

      const char *start = comments - 1;
      while (start > s && start[-1] != '\n') {
        start--;
      }

      if (!Entity_WriteOverlay_comment(start, comments - 1)) {
        break;
      }

      comments = start;
    }

    EntityOverlayRead read = {
      .entity = Entity_WriteOverlay_readBlock(open, (size_t) (c - open)),
      .free = s,
      .freeLength = (size_t) (comments - s),
      .comments = comments,
      .commentsLength = (size_t) (line - comments),
      .block = line,
      .blockLength = (size_t) (c - line),
      .indent = "\t",
    };

    // the indentation of its first pair, if that is written on a line of its own
    const char *pair = Str_FindChar(open, '\n');
    if (pair && pair < c) {
      pair++;

      size_t length = 0;
      while (pair + length < c && (pair[length] == ' ' || pair[length] == '\t') && length < sizeof(read.indent) - 1) {
        length++;
      }

      if (length && pair[length] == '"') {
        memcpy(read.indent, pair, length);
        read.indent[length] = '\0';
      }
    }

    $(reads, add, &read);

    // and the rest of the line of its closing brace
    while (*c == ' ' || *c == '\t' || *c == '\r') {
      c++;
    }
    if (*c == '\n') {
      c++;
    }

    s = c;
  }

  return s;
}

/**
 * @return True if the entry read can be kept by the entry written: the same worldspawn, the same
 * removal, or an entity of the same class and identity. An addition with no identity can be kept by
 * any of its class, or with `exact`, only by one of the same pairs.
 */
static bool Entity_WriteOverlay_keeps(const EntityOverlayRead *read, const EntityOverlayWrite *write, bool exact) {

  if (read->kept || !read->entity) {
    return false;
  }

  if (Str_Compare(Entity_WriteOverlay_value(read->entity, "classname"),
                  Entity_WriteOverlay_value(write->entity, "classname"))) {
    return false;
  }

  const EntityOverlayRank rank = Entity_WriteOverlay_rank(read->entity);

  switch (write->rank) {
    case ENTITY_OVERLAY_WORLDSPAWN:
      return rank == ENTITY_OVERLAY_WORLDSPAWN;

    case ENTITY_OVERLAY_REMOVE:
      return rank == ENTITY_OVERLAY_REMOVE && Entity_WriteOverlay_sameIdentity(read->entity, write->entity);

    default:
      if (rank == ENTITY_OVERLAY_WORLDSPAWN || rank == ENTITY_OVERLAY_REMOVE) {
        return false;
      }

      if (!Entity_WriteOverlay_sameIdentity(read->entity, write->entity)) {
        return false;
      }

      if (exact && rank == ENTITY_OVERLAY_ADD) {
        return Entity_WriteOverlay_equals(read->entity, write->entity);
      }

      return true;
  }
}

/**
 * @return The pairs of the entry written, in the order of those of the entry read that it keeps: the
 * keys the entry read set, which take their values now, and then the keys it adds.
 */
static Entity *Entity_WriteOverlay_merge(const EntityOverlayWrite *write, const Entity *read) {

  Entity *entity = NULL;

  if (write->rank == ENTITY_OVERLAY_REMOVE) {
    for (const Entity *pair = read; pair; pair = pair->next) {
      entity = Entity_WriteOverlay_set(entity, pair->key, pair->string);
    }
    return entity;
  }

  for (const Entity *pair = read; pair; pair = pair->next) {

    const Entity *set = Entity_Value(write->entity, pair->key);
    if (*set->key) {
      entity = Entity_WriteOverlay_set(entity, pair->key, set->string);
    } else if (write->rank != ENTITY_OVERLAY_ADD) {
      if (Entity_WriteOverlay_has(write->edited, pair->key)) {
        entity = Entity_WriteOverlay_set(entity, pair->key, Entity_WriteOverlay_value(write->edited, pair->key));
      } else if (Entity_WriteOverlay_has(write->original, pair->key)) {
        entity = Entity_WriteOverlay_set(entity, pair->key, "");
      }
    }
  }

  for (const Entity *pair = write->entity; pair; pair = pair->next) {
    if (!*Entity_Value(entity, pair->key)->key) {
      entity = Entity_WriteOverlay_set(entity, pair->key, pair->string);
    }
  }

  return entity;
}

/**
 * @brief Writes the entity's block.
 */
static void Entity_WriteOverlay_block(String *out, const Entity *entity, const char *indent) {

  $(out, appendCharacters, "{\n");

  for (const Entity *pair = entity; pair; pair = pair->next) {
    $(out, appendFormat, "%s\"%s\" \"%s\"\n", indent, pair->key, pair->string);
  }

  $(out, appendCharacters, "}");
}

/**
 * @brief Appends the text, which need not be terminated.
 */
static void Entity_WriteOverlay_append(String *out, const char *text, size_t length) {

  if (length) {
    $(out, appendFormat, "%.*s", (int32_t) length, text);
  }
}

/**
 * @return True if the text ends with the suffix.
 */
static bool Entity_WriteOverlay_endsWith(const String *text, const char *suffix) {

  const size_t length = Str_Length(suffix);
  return text->length >= length && !memcmp(text->chars + text->length - length, suffix, length);
}

/**
 * @brief Comparator that sorts the entries written by their places in the file.
 */
static Order Entity_WriteOverlay_byOrder(const ident a, const ident b) {

  const EntityOverlayWrite *m = a, *n = b;

  return m->order < n->order ? OrderAscending : m->order > n->order ? OrderDescending : OrderSame;
}

/**
 * @brief Comparator that sorts the entries written by rank, and then by their places in the file.
 */
static Order Entity_WriteOverlay_byRank(const ident a, const ident b) {

  const EntityOverlayWrite *m = a, *n = b;

  if (m->rank != n->rank) {
    return m->rank < n->rank ? OrderAscending : OrderDescending;
  }

  return Entity_WriteOverlay_byOrder(a, b);
}

/**
 * @brief Sorts the entries written into the order of the file, but for the entries of each class,
 * which apply in the order of their ranks: its removals, so that its additions replace what they
 * remove, then its overrides, so that they find only the class's entities that stand, and then its
 * additions. The entries of different classes do not touch, so they keep their places, and those of
 * a class are reordered among their own places.
 */
static void Entity_WriteOverlay_sort(Vector *writes) {

  $(writes, sort, Entity_WriteOverlay_byOrder);

  Vector *members = $(alloc(Vector), initWithSize, sizeof(EntityOverlayWrite));
  Vector *places = $(alloc(Vector), initWithSize, sizeof(size_t));

  for (size_t i = 0; i < writes->count; i++) {

    const char *classname = Entity_WriteOverlay_value(VectorElement(writes, EntityOverlayWrite, i)->entity, "classname");

    bool sorted = false;
    for (size_t j = 0; j < i && !sorted; j++) {
      sorted = !Str_Compare(Entity_WriteOverlay_value(VectorElement(writes, EntityOverlayWrite, j)->entity, "classname"), classname);
    }

    if (sorted) {
      continue;
    }

    $(members, removeAll);
    $(places, removeAll);

    for (size_t j = i; j < writes->count; j++) {
      const EntityOverlayWrite *write = VectorElement(writes, EntityOverlayWrite, j);
      if (!Str_Compare(Entity_WriteOverlay_value(write->entity, "classname"), classname)) {
        $(members, add, (ident) write);
        $(places, add, &j);
      }
    }

    $(members, sort, Entity_WriteOverlay_byRank);

    for (size_t j = 0; j < members->count; j++) {
      const size_t place = VectorValue(places, size_t, j);
      *VectorElement(writes, EntityOverlayWrite, place) = *VectorElement(members, EntityOverlayWrite, j);
    }
  }

  release(members);
  release(places);
}

/**
 * @brief Adds an entry to write.
 * @return The entry.
 */
static EntityOverlayWrite *Entity_WriteOverlay_add(Vector *writes, EntityOverlayRank rank, Entity *entity,
                                                   const Entity *original, const Entity *edited) {

  $(writes, add, &(EntityOverlayWrite) {
    .rank = rank,
    .entity = entity,
    .original = original,
    .edited = edited,
    .read = -1,
  });

  return VectorElement(writes, EntityOverlayWrite, writes->count - 1);
}

/**
 * @brief Applies the overlay to a copy of the entities, and warns of each entity that it does not
 * leave as it was edited.
 * @return The number of entities it does not leave as they were edited.
 */
static int32_t Entity_WriteOverlay_verify(const Entity **entities, size_t count, const Entity *const *edited,
                                          size_t numEdited, const EntityOverlayStatus *status,
                                          const char *string, const char *name) {

  List *overlaid = $(alloc(List), init);
  for (size_t i = 0; i < count; i++) {
    $(overlaid, append, Entity_Copy(entities[i]));
  }

  Entity_Overlay(overlaid, string, name);

  int32_t errors = 0;

  const ListNode *node = overlaid->head;
  for (size_t i = 0; i < count && node; i++, node = node->next) {
    const Entity *entity = node->element;

    if (i && status[i] == ENTITY_OVERLAY_KEPT) {
      continue; // warned of already
    }

    if (i && (status[i] == ENTITY_OVERLAY_REMOVED || status[i] == ENTITY_OVERLAY_REPLACED)) {
      if (Str_Compare(Entity_WriteOverlay_value(entity, "classname"), "info_null") || entity->next) {
        Com_Warn("%s: %s is not removed\n", name, Entity_WriteOverlay_describe(entities[i]));
        errors++;
      }
      continue;
    }

    const Entity *expected = edited[i] ?: entities[i];
    if (!Entity_WriteOverlay_equals(entity, expected)) {
      Com_Warn("%s: %s is not as it was edited\n", name, Entity_WriteOverlay_describe(expected));
      errors++;
    }
  }

  // the entities added: one for each that was replaced or added, in whatever order
  Vector *added = $(alloc(Vector), initWithSize, sizeof(const Entity *));
  for (; node; node = node->next) {
    $(added, add, (ident) &node->element);
  }

  for (size_t i = 1; i < numEdited; i++) {

    const Entity *entity = edited[i];
    if (i < count ? status[i] != ENTITY_OVERLAY_REPLACED : !entity) {
      continue;
    }

    if (Entity_WriteOverlay_brush(entity) || Entity_WriteOverlay_rank(entity) == ENTITY_OVERLAY_WORLDSPAWN) {
      continue; // warned of already
    }

    bool found = false;
    for (size_t j = 0; j < added->count && !found; j++) {
      const Entity **candidate = VectorElement(added, const Entity *, j);
      if (*candidate && Entity_WriteOverlay_equals(*candidate, entity)) {
        *candidate = NULL;
        found = true;
      }
    }

    if (!found) {
      Com_Warn("%s: %s is not added as it was edited\n", name, Entity_WriteOverlay_describe(entity));
      errors++;
    }
  }

  release(added);

  for (node = overlaid->head; node; node = node->next) {
    Entity_Free(node->element);
  }

  release(overlaid);

  return errors;
}

/**
 * @brief See entity.h.
 */
char *Entity_WriteOverlay(const List *entities, const Entity *const *edited, size_t numEdited,
                          const char *string, const char *name, int32_t *errors) {

  const size_t count = entities->count;
  assert(count && numEdited >= count);

  const Entity **map = Mem_Malloc(count * sizeof(Entity *));
  EntityOverlayStatus *status = Mem_Malloc(count * sizeof(EntityOverlayStatus));

  size_t index = 0;
  for (const ListNode *node = entities->head; node; node = node->next) {
    map[index++] = node->element;
  }

  int32_t unexpressed = 0;

  Vector *reads = $(alloc(Vector), initWithSize, sizeof(EntityOverlayRead));
  const char *trailer = Entity_WriteOverlay_parse(string ?: "", reads);

  // what becomes of each: one that can be overridden is; one that can not, but for its brush could
  // be added back as it was edited, is replaced; and one with a brush can be neither
  for (size_t i = 1; i < count; i++) {

    if (!edited[i]) {
      status[i] = ENTITY_OVERLAY_REMOVED;
    } else if (Entity_WriteOverlay_equals(map[i], edited[i])) {
      status[i] = ENTITY_OVERLAY_SAME;
    } else if (Entity_OverlayCanOverride(map[i], edited[i])) {
      status[i] = ENTITY_OVERLAY_CHANGED;
    } else if (Entity_WriteOverlay_brush(map[i])) {
      Com_Warn("%s: %s has a brush, so a scenario can only override its keys, by the name, or else the "
               "targetname, that it keeps: its edit is left out\n", name, Entity_WriteOverlay_describe(map[i]));
      status[i] = ENTITY_OVERLAY_KEPT;
      unexpressed++;
    } else {
      status[i] = ENTITY_OVERLAY_REPLACED;
    }
  }

  // each that is removed or replaced goes with every other of its identity, or of its class if it has
  // none: those that would stand among them are replaced too, so that they are added back as they were
  // edited, unless one has a brush, which can not be added back
  bool changed;
  do {
    changed = false;

    for (size_t i = 1; i < count; i++) {

      if (status[i] != ENTITY_OVERLAY_REMOVED && status[i] != ENTITY_OVERLAY_REPLACED) {
        continue;
      }

      const char *key;
      if (Entity_WriteOverlay_removal(map, count, status, reads, i, &key)) {
        continue;
      }

      // the smaller of the groups of its identities, or its class
      key = NULL;
      size_t members = SIZE_MAX, stands;
      bool brush;

      const char *keys[] = { "targetname", "name" };
      for (size_t j = 0; j < lengthof(keys); j++) {
        if (Entity_WriteOverlay_has(map[i], keys[j])) {
          const size_t group = Entity_WriteOverlay_group(map, count, status, map[i], keys[j], &stands, &brush);
          if (group < members) {
            members = group;
            key = keys[j];
          }
        }
      }

      members = Entity_WriteOverlay_group(map, count, status, map[i], key, &stands, &brush);

      const char *classname = Entity_WriteOverlay_value(map[i], "classname");
      const char *value = key ? Entity_WriteOverlay_value(map[i], key) : NULL;

      // those that stand, which are added back, unless one's edit is left out already; and all that
      // are added back, those replaced already among them
      size_t replaceable = 0, kept = 0;
      for (size_t j = 1; j < count; j++) {
        if (Entity_Overlay_matches(map[j], classname, key, value)) {
          replaceable += status[j] == ENTITY_OVERLAY_SAME || status[j] == ENTITY_OVERLAY_CHANGED;
          kept += status[j] != ENTITY_OVERLAY_REMOVED;
        }
      }

      if (brush || replaceable < stands) {
        Com_Warn("%s: %s can be removed only with every %s%s%s, and one of those has a brush, which can "
                 "not be added back, or an edit that is left out: its edit is left out too\n", name,
                 Entity_WriteOverlay_describe(map[i]), classname, key ? " of its " : "", key ?: "");
        status[i] = ENTITY_OVERLAY_KEPT;
        unexpressed++;
        changed = true;
        continue;
      }

      if (key) {
        Com_Warn("%s: %s shares its %s with %zu other %s, so the scenario removes them all, and adds back "
                 "those the editor keeps\n", name, Entity_WriteOverlay_describe(map[i]), key, members - 1, classname);
      } else {
        Com_Warn("%s: %s has neither name nor targetname, so the scenario takes every %s over from the "
                 "map: it removes the map's %zu, and adds back the %zu that the editor keeps\n", name,
                 Entity_WriteOverlay_describe(map[i]), classname, members, kept);
      }

      for (size_t j = 1; j < count; j++) {
        if (status[j] == ENTITY_OVERLAY_SAME || status[j] == ENTITY_OVERLAY_CHANGED) {
          if (Entity_Overlay_matches(map[j], classname, key, value)) {
            status[j] = ENTITY_OVERLAY_REPLACED;
          }
        }
      }

      changed = true;
    }
  } while (changed);

  Vector *writes = $(alloc(Vector), initWithSize, sizeof(EntityOverlayWrite));

  // the worldspawn, which keys of the map's it sets
  const Entity *worldspawn = edited[0] ?: map[0];
  Entity *entity = Entity_WriteOverlay_set(NULL, "classname", "worldspawn");
  entity = Entity_WriteOverlay_diff(entity, map[0], worldspawn, NULL);
  Entity_WriteOverlay_add(writes, ENTITY_OVERLAY_WORLDSPAWN, entity, map[0], worldspawn);

  // the removals, of each identity or class once
  for (size_t i = 1; i < count; i++) {

    if (status[i] != ENTITY_OVERLAY_REMOVED && status[i] != ENTITY_OVERLAY_REPLACED) {
      continue;
    }

    const char *key = NULL;
    if (!Entity_WriteOverlay_removal(map, count, status, reads, i, &key)) {
      continue; // the loop above leaves none such
    }

    entity = Entity_WriteOverlay_set(NULL, "classname", Entity_WriteOverlay_value(map[i], "classname"));
    if (key) {
      Entity_WriteOverlay_set(entity, key, Entity_WriteOverlay_value(map[i], key));
    }
    Entity_WriteOverlay_set(entity, "remove", "1");

    bool written = false;
    for (size_t j = 0; j < writes->count && !written; j++) {
      const EntityOverlayWrite *write = VectorElement(writes, EntityOverlayWrite, j);
      written = write->rank == ENTITY_OVERLAY_REMOVE && Entity_WriteOverlay_identical(write->entity, entity);
    }

    if (written) {
      Entity_Free(entity);
    } else {
      Entity_WriteOverlay_add(writes, ENTITY_OVERLAY_REMOVE, entity, NULL, NULL);
    }
  }

  // the overrides, of each identity once, which every entity that shares it takes
  for (size_t i = 1; i < count; i++) {

    if (status[i] != ENTITY_OVERLAY_CHANGED) {
      continue;
    }

    const char *key = Entity_WriteOverlay_identify(map, count, status, reads, i, edited[i]);
    const char *classname = Entity_WriteOverlay_value(map[i], "classname");
    const char *value = Entity_WriteOverlay_value(map[i], key);

    EntityOverlayWrite *write = NULL;
    for (size_t j = 0; j < writes->count && !write; j++) {
      EntityOverlayWrite *w = VectorElement(writes, EntityOverlayWrite, j);
      if (w->rank == ENTITY_OVERLAY_OVERRIDE && !Str_Compare(Entity_Overlay_identity(w->entity), key) &&
          Entity_Overlay_matches(w->entity, classname, key, value)) {
        write = w;
      }
    }

    if (!write) {
      entity = Entity_WriteOverlay_set(NULL, "classname", classname);
      Entity_WriteOverlay_set(entity, key, value);
      write = Entity_WriteOverlay_add(writes, ENTITY_OVERLAY_OVERRIDE, entity, map[i], edited[i]);
    }

    write->entity = Entity_WriteOverlay_diff(write->entity, map[i], edited[i], key);
  }

  // the additions: each replaced, and then each added
  for (size_t i = 1; i < numEdited; i++) {

    if (i < count ? status[i] != ENTITY_OVERLAY_REPLACED : !edited[i]) {
      continue;
    }

    if (Entity_WriteOverlay_brush(edited[i])) {
      Com_Warn("%s: %s has a brush, so a scenario can not add it: it is left out\n", name,
               Entity_WriteOverlay_describe(edited[i]));
      unexpressed++;
      continue;
    }

    if (Entity_WriteOverlay_rank(edited[i]) == ENTITY_OVERLAY_WORLDSPAWN) {
      Com_Warn("%s: a second worldspawn can not be added: it is left out\n", name);
      unexpressed++;
      continue;
    }

    Entity_WriteOverlay_add(writes, ENTITY_OVERLAY_ADD, Entity_WriteOverlay_copy(edited[i]), NULL, edited[i]);
  }

  // each keeps the entry read of its rank and identity, with its place and its comments; an addition
  // with no identity keeps one of the same pairs, if there is one, and else the next of its class
  for (int32_t pass = 0; pass < 2; pass++) {
    for (size_t i = 0; i < writes->count; i++) {
      EntityOverlayWrite *write = VectorElement(writes, EntityOverlayWrite, i);

      if (write->read != -1) {
        continue;
      }

      for (size_t j = 0; j < reads->count; j++) {
        EntityOverlayRead *read = VectorElement(reads, EntityOverlayRead, j);

        if (Entity_WriteOverlay_keeps(read, write, pass == 0)) {
          read->kept = true;
          write->read = (ssize_t) j;
          break;
        }
      }
    }
  }

  // a worldspawn that sets nothing, and was not written before, is not written now
  const EntityOverlayWrite *first = VectorElement(writes, EntityOverlayWrite, 0);
  if (first->read == -1 && !first->entity->next) {
    Entity_Free(first->entity);
    $(writes, removeAt, 0);
  }

  for (size_t i = 0; i < writes->count; i++) {
    EntityOverlayWrite *write = VectorElement(writes, EntityOverlayWrite, i);

    if (write->read != -1) {
      write->order = write->read;
    } else if (write->rank == ENTITY_OVERLAY_WORLDSPAWN) {
      write->order = -1;
    } else {
      write->order = (ssize_t) (reads->count + i);
    }
  }

  Entity_WriteOverlay_sort(writes);

  // the text: the free text before the first entry read stays at the head of the file; each entry
  // that keeps one read keeps its comments, and its text, if its pairs are as they were; and the free
  // text of an entry read that is not kept moves to the next that is
  String *out = $(alloc(String), init);

  if (reads->count) {
    const EntityOverlayRead *read = VectorElement(reads, EntityOverlayRead, 0);
    Entity_WriteOverlay_append(out, read->free, read->freeLength);
  }

  for (size_t i = 0; i < writes->count; i++) {
    const EntityOverlayWrite *write = VectorElement(writes, EntityOverlayWrite, i);

    String *text = $(alloc(String), init);

    if (write->read != -1) {
      const EntityOverlayRead *read = VectorElement(reads, EntityOverlayRead, write->read);

      size_t start = (size_t) write->read;
      while (start > 1 && !VectorElement(reads, EntityOverlayRead, start - 1)->kept) {
        start--;
      }

      for (size_t j = start; j < (size_t) write->read; j++) {
        const EntityOverlayRead *other = VectorElement(reads, EntityOverlayRead, j);
        if (Entity_WriteOverlay_text(other->free, other->freeLength)) {
          Entity_WriteOverlay_append(text, other->free, other->freeLength);
        }
      }

      if (write->read > 0) {
        Entity_WriteOverlay_append(text, read->free, read->freeLength);
      }

      Entity_WriteOverlay_append(text, read->comments, read->commentsLength);

      Entity *merged = Entity_WriteOverlay_merge(write, read->entity);
      if (Entity_WriteOverlay_identical(merged, read->entity)) {
        Entity_WriteOverlay_append(text, read->block, read->blockLength);
      } else {
        Entity_WriteOverlay_block(text, merged, read->indent);
      }
      Entity_Free(merged);
    } else {
      Entity_WriteOverlay_block(text, write->entity, "\t");
    }

    $(text, appendCharacters, "\n");

    // set apart from the last by a blank line
    if (out->length) {
      if (!Entity_WriteOverlay_endsWith(out, "\n")) {
        $(out, appendCharacters, "\n");
      }
      if (!Entity_WriteOverlay_endsWith(out, "\n\n") && text->chars[0] != '\n') {
        $(out, appendCharacters, "\n");
      }
    }

    $(out, appendString, text);
    release(text);
  }

  // the free text of the entries read after the last kept, and the text after them all
  size_t last = reads->count;
  while (last > 1 && !VectorElement(reads, EntityOverlayRead, last - 1)->kept) {
    last--;
  }

  for (size_t i = Maxz(last, 1); i < reads->count; i++) {
    const EntityOverlayRead *read = VectorElement(reads, EntityOverlayRead, i);
    if (Entity_WriteOverlay_text(read->free, read->freeLength)) {
      Entity_WriteOverlay_append(out, read->free, read->freeLength);
    }
  }

  Entity_WriteOverlay_append(out, trailer, Str_Length(trailer));

  char *overlay = Mem_CopyString(out->length ? out->chars : "");
  release(out);

  unexpressed += Entity_WriteOverlay_verify(map, count, edited, numEdited, status, overlay, name);

  if (errors) {
    *errors = unexpressed;
  }

  for (size_t i = 0; i < writes->count; i++) {
    Entity_Free(VectorElement(writes, EntityOverlayWrite, i)->entity);
  }
  release(writes);

  for (size_t i = 0; i < reads->count; i++) {
    Entity_Free(VectorElement(reads, EntityOverlayRead, i)->entity);
  }
  release(reads);

  Mem_Free(status);
  Mem_Free(map);

  return overlay;
}
