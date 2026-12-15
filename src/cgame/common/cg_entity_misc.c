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

#include "cg_local.h"
#include "cg_grass.h"

/**
 * @brief The `misc_dist` type.
 */
typedef struct {
  /**
   * @brief The sprite template.
   */
  CGameSprite sprite;

  /**
   * @brief The sprite origins, clipped to the backing entity's brushes.
   */
  Vec3 *origins;

  /**
   * @brief The count of sprite origins.
   */
  int32_t numOrigins;

  /**
   * @brief The dust density.
   */
  float density;

  /**
   * @brief Per-particle random acceleration range, applied symmetrically on each axis.
   */
  Vec3 accelerationSpread;

  /**
   * @brief Per-particle random initial rotation range normalized to [0, 1], where 1 is pi radians.
   */
  float rotationSpread;

  /**
   * @brief Per-particle random velocity range, applied symmetrically on each axis.
   */
  Vec3 velocitySpread;

  /**
   * @brief Per-particle random size range as a +/- fraction of base size.
   */
  float sizeSpread;

  /**
   * @brief The count of active sprites.
   */
  int32_t numActive;

  /**
   * @brief The last client time this emitter was visible.
   */
  uint32_t lastVisible;
} CGameDust;

/**
 * @brief Initializes a `misc_dust` entity by loading its sprite and computing spawn origins from brushes.
 */
static const char *dustPresetDefault =
  "\\sprite\\particle"
  "\\color\\1 1 1"
  "\\size\\1"
  "\\velocity_spread\\1 1 1"
  "\\size_spread\\.1"
  "\\lifetime\\10"
  "\\lighting\\1"
  "\\density\\1"
  "\\hz\\10";

static const char *dustPresetEmbers =
  "\\sprite\\particle2"
  "\\velocity\\0 0 5"
  "\\acceleration\\8 8 8"
  "\\acceleration_spread\\8 12 8"
  "\\color\\1 .25 .0125"
  "\\end_color\\.125 0 0"
  "\\size\\2.25"
  "\\size_velocity\\-.25"
  "\\lifetime\\2"
  "\\lighting\\0"
  "\\density\\.33"
  "\\hz\\10";

static const char *dustPresetBubbles =
  "\\sprite\\bubble"
  "\\velocity\\0 0 32"
  "\\acceleration\\.33 .33 .33"
  "\\color\\1 1 1"
  "\\size\\0.1"
  "\\size_velocity\\1"
  "\\lifetime\\1"
  "\\lighting\\1"
  "\\density\\12"
  "\\hz\\10";

static const char *dustPresetFizz =
  "\\velocity\\0 0 4"
  "\\acceleration_spread\\4 4 2"
  "\\rotation_spread\\1"
  "\\color\\1 1 1"
  "\\end_color\\.6 .6 .6"
  "\\size\\2.5"
  "\\size_spread\\1"
  "\\lifetime\\.666"
  "\\lighting\\2"
  "\\density\\1"
  "\\hz\\10";

static const char *dustPresetFlame =
  "\\velocity\\0 0 5"
  "\\acceleration\\0 0 120"
  "\\acceleration_spread\\4 4 0"
  "\\color\\1 .45 .05"
  "\\end_color\\.6 .05 0"
  "\\size\\1.5"
  "\\size_velocity\\14"
  "\\size_acceleration\\80"
  "\\lifetime\\.85"
  "\\lighting\\0"
  "\\density\\.5"
  "\\hz\\10";

static const char *dustPresetSteam =
  "\\velocity\\0 0 32"
  "\\acceleration\\0 0 20"
  "\\acceleration_spread\\1 1 0"
  "\\color\\.5 .5 .5"
  "\\size\\20"
  "\\size_velocity\\10"
  "\\lifetime\\1.2"
  "\\lighting\\.5"
  "\\density\\.2"
  "\\hz\\8";

static void Cg_misc_dust_Init(CGameEntity *self) {

  CGameDust *dust = self->data;

  const char *type = cgi.EntityValue(self->def, "type")->nullableString;

  const char *presetStr = dustPresetDefault;
  if (!Str_Compare(type, "embers")) {
    presetStr = dustPresetEmbers;
  } else if (!Str_Compare(type, "bubbles")) {
    presetStr = dustPresetBubbles;
  } else if (!Str_Compare(type, "fizz")) {
    presetStr = dustPresetFizz;
  } else if (!Str_Compare(type, "flame")) {
    presetStr = dustPresetFlame;
  } else if (!Str_Compare(type, "steam")) {
    presetStr = dustPresetSteam;
  }

  Entity *preset = cgi.EntityFromInfoString(presetStr);
  Entity *def = cgi.EntityAssign(self->def, preset);
  cgi.FreeEntity(preset);

  const bool custom = cgi.EntityValue(self->def, "sprite")->nullableString != NULL;

  if (!custom && !Str_Compare(type, "fizz")) {
    dust->sprite.animation = cgameMedia.sprites.fizz01;
  } else if (!custom && !Str_Compare(type, "flame")) {
    dust->sprite.atlasImage = cgameMedia.sprites.flame;
  } else if (!custom && !Str_Compare(type, "steam")) {
    dust->sprite.atlasImage = cgameMedia.sprites.steam;
  } else {
    const char *name = cgi.EntityValue(def, "sprite")->nullableString ?: "particle";
    dust->sprite.image = cgi.LoadImage(va("sprites/%s", name), IMG_SPRITE);
    if (dust->sprite.image == NULL) {
      dust->sprite.image = cgi.LoadImage("sprites/particle", IMG_SPRITE);
      Cg_Warn("%s @ %s failed to load sprite %s\n", self->clazz->classname, vtos(self->origin), name);
    }
  }

  dust->sprite.velocity = cgi.EntityValue(def, "velocity")->vec3;
  dust->sprite.acceleration = cgi.EntityValue(def, "acceleration")->vec3;
  dust->sprite.rotation = cgi.EntityValue(def, "rotation")->value;
  dust->sprite.rotationVelocity = cgi.EntityValue(def, "rotation_velocity")->value;
  dust->sprite.dir = cgi.EntityValue(def, "dir")->vec3;
  dust->sprite.color = cgi.EntityValue(def, "color")->vec3;
  dust->sprite.endColor = cgi.EntityValue(def, "end_color")->vec3;
  dust->sprite.size = cgi.EntityValue(def, "size")->value;
  dust->sprite.sizeVelocity = cgi.EntityValue(def, "size_velocity")->value;
  dust->sprite.sizeAcceleration = cgi.EntityValue(def, "size_acceleration")->value;
  dust->sprite.width = cgi.EntityValue(def, "width")->value;
  dust->sprite.height = cgi.EntityValue(def, "height")->value;
  dust->sprite.bounce = cgi.EntityValue(def, "bounce")->value;
  dust->sprite.lifetime = SECONDS_TO_MILLIS(cgi.EntityValue(def, "lifetime")->value);
  dust->sprite.lighting = cgi.EntityValue(def, "lighting")->value;

  dust->density = cgi.EntityValue(def, "density")->value;

  const Entity *sizeSpread = cgi.EntityValue(def, "size_spread");
  dust->sizeSpread = (sizeSpread->parsed & ENTITY_FLOAT) ? sizeSpread->value : .1f;
  dust->velocitySpread = cgi.EntityValue(def, "velocity_spread")->vec3;
  dust->accelerationSpread = cgi.EntityValue(def, "acceleration_spread")->vec3;
  dust->rotationSpread = Clampf01(cgi.EntityValue(def, "rotation_spread")->value);

  self->hz = cgi.EntityValue(def, "hz")->value;

  cgi.FreeEntity(def);

  self->bounds = Box3_Null();

  const CollisionBsp *bsp = cgi.WorldModel()->bsp->collision;
  const Entity *brushDef = self->id < bsp->numEntities ? bsp->entities[self->id] : self->def;
  Vector *brushes = cgi.EntityBrushes(brushDef);
  for (size_t i = 0; i < brushes->count; i++) {

    const CollisionBrush *brush = VectorValue(brushes, CollisionBrush *, i);
    self->bounds = Box3_Union(self->bounds, brush->bounds);

    const Vec3 brushSize = Box3_Size(brush->bounds);
    const int32_t brushOrigins = Maxi(Vec3_Length(brushSize) * dust->density, 1);

    if (dust->origins) {
      dust->origins = cgi.Realloc(dust->origins, (dust->numOrigins + brushOrigins) * sizeof(Vec3));
    } else {
      dust->origins = cgi.LinkMalloc(brushOrigins * sizeof(Vec3), dust);
    }

    int32_t j = dust->numOrigins;
    while (j < dust->numOrigins + brushOrigins) {

      const Vec3 point = Box3_RandomPoint(brush->bounds);

      if (cgi.PointInsideBrush(point, brush)) {
        dust->origins[j++] = point;
      }
    }

    dust->numOrigins += brushOrigins;
  }

  release(brushes);
}

/**
 * @brief Edit callback that purges all live sprites referencing this entity's data.
 */
static void Cg_misc_dust_Free(CGameEntity *self) {
  Cg_FreeSpritesByData(self->data);
  ((CGameDust *)self->data)->lastVisible = 0;
}

/**
 * @brief Think callback that fades dust sprites in at birth and decrements the active count at death.
 */
static void Cg_misc_dust_SpriteThink(CGameSprite *sprite, float life, float delta) {

  CGameDust *dust = sprite->data;

  if (life <= .1f) {
    sprite->color = Vec3_Scale(dust->sprite.color, life / .1f);
  }

  if (life >= 1.f) {
    dust->numActive--;
  }
}

/**
 * @brief Spawns one dust sprite and optionally backdates it for visibility catch-up.
 */
static CGameSprite *Cg_misc_dust_SpawnSprite(CGameDust *dust, uint32_t ageMsec) {

  CGameSprite s = dust->sprite;

  s.origin = dust->origins[RandomRangei(0, dust->numOrigins)];
  s.origin = Vec3_Add(s.origin, Vec3_RandomDir());
  const float minSize = Maxf(0.f, s.size * (1.f - dust->sizeSpread));
  const float maxSize = Maxf(minSize, s.size * (1.f + dust->sizeSpread));
  s.size = RandomRangef(minSize, maxSize);
  s.velocity = Vec3_Add(s.velocity, Vec3_RandomRanges(
    -dust->velocitySpread.x, dust->velocitySpread.x,
    -dust->velocitySpread.y, dust->velocitySpread.y,
    -dust->velocitySpread.z, dust->velocitySpread.z));
  s.rotation += RandomRangef(-(float) M_PI * dust->rotationSpread, (float) M_PI * dust->rotationSpread);
  s.acceleration = Vec3_Add(s.acceleration, Vec3_RandomRanges(
    -dust->accelerationSpread.x, dust->accelerationSpread.x,
    -dust->accelerationSpread.y, dust->accelerationSpread.y,
    -dust->accelerationSpread.z, dust->accelerationSpread.z));
  s.lifetime = RandomRangeu(s.lifetime * .666f, s.lifetime * 1.333f);
  s.Think = Cg_misc_dust_SpriteThink;
  s.data = dust;
  s.flags |= SPRITE_DATA_NO_FREE;

  CGameSprite *emitted = Cg_AddSprite(&s);
  if (!emitted) {
    return NULL;
  }

  if (ageMsec && emitted->lifetime > 1) {
    ageMsec = (uint32_t) Minui64(ageMsec, emitted->lifetime - 1);
    emitted->time -= ageMsec;
    emitted->timestamp -= ageMsec;
  }

  dust->numActive++;
  return emitted;
}

/**
 * @brief Emits dust sprites to maintain the active count up to the number of configured origins.
 */
static void Cg_misc_dust_Think(CGameEntity *self) {

  if (!cg_addAtmospheric->value) {
    return;
  }

  CGameDust *dust = self->data;

  const uint32_t now = cgi.client->unclampedTime;
  uint32_t hiddenMsec = 0;
  if (dust->lastVisible) {
    const uint32_t elapsed = now - dust->lastVisible;
    const uint32_t gapThreshold = (uint32_t) Maxui64(cgi.client->worldMsec * 2u, 64u);
    if (elapsed > gapThreshold) {
      hiddenMsec = elapsed;
    }
  }

  while (dust->numActive < dust->numOrigins) {
    uint32_t ageMsec = 0;
    if (hiddenMsec) {
      const uint32_t maxLifetimeAge = (uint32_t) Maxf(dust->sprite.lifetime, 2.f) - 1;
      const uint32_t maxAge = (uint32_t) Minui64(hiddenMsec, maxLifetimeAge);
      const uint32_t minAge = (uint32_t) Minui64(maxAge, maxAge / 10);
      ageMsec = RandomRangeu(minAge, maxAge + 1);
    }

    if (!Cg_misc_dust_SpawnSprite(dust, ageMsec)) {
      break;
    }
  }

  dust->lastVisible = now;
}

/**
 * @brief The client-side entity class descriptor for the `misc_dust` ambient dust emitter.
 */
const CGameEntityClass cgameMiscDust = {
  .classname = "misc_dust",
  .Init = Cg_misc_dust_Init,
  .Free = Cg_misc_dust_Free,
  .Think = Cg_misc_dust_Think,
  .dataSize = sizeof(CGameDust)
};

/**
 * @brief The `misc_flame` type.
 */
typedef struct {
  /**
   * @brief Flame radius.
   */
  float radius;

  /**
   * @brief Flame density.
   */
  float density;

  /**
   * @brief The looping sample to play.
   */
  SoundSample *sample;
} CGameFlame;

/**
 * @brief Initializes a `misc_flame` entity by reading radius, density, and sound from the entity definition.
 */
static void Cg_misc_flame_Init(CGameEntity *self) {

  self->hz = cgi.EntityValue(self->def, "hz")->value ?: 10.f;
  self->drift = cgi.EntityValue(self->def, "drift")->value ?: .1f;

  CGameFlame *flame = self->data;

  flame->density = cgi.EntityValue(self->def, "density")->value ?: .666f;
  flame->radius = cgi.EntityValue(self->def, "radius")->value ?: 16.f;

  self->bounds = Box3_FromCenterRadius(self->origin, flame->radius * 16.f);

  const char *sound = cgi.EntityValue(self->def, "sound")->nullableString;
  if (sound) {
    if (Str_Compare(sound, "none")) {
      flame->sample = cgi.LoadSample(sound, ASSET_CONTEXT_SOUNDS);
    }
  } else {
    flame->sample = cgameMedia.sounds.fire;
  }
}

/**
 * @brief Emits flame sprites for a `misc_flame` entity each frame.
 */
static void Cg_misc_flame_Think(CGameEntity *self) {

  CGameFlame *flame = self->data;

  const float r = flame->radius;
  const float s = Clampf(r / 64.f, .125f, 1.f);

  for (int32_t i = 0; i < flame->radius * flame->density; i++) {
    const float hue = COLOR_HUE_ORANGE + RandomRangef(-20.f, 20.f);
    const float sat = RandomRangef(.7f, 1.f);

    if (!Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.flame,
        .origin = Vec3_Fmaf(self->origin, r, Vec3_RandomRanges(-s, s, -s, s, -.1f, .5f)),
        .velocity = Vec3_Scale(Vec3_RandomRanges(-r, r, -r, r, 0.f, 24.f), s * s),
        .acceleration.z = 150.f * s,
        .lifetime = 750 + Randomf() * 250,
        .size = 1.f,
        .sizeVelocity = 16.f,
        .sizeAcceleration = 150.f * s,
        .color = ColorHSV(hue, sat, RandomRangef(.7f, 1.f)).vec3,
      })) {
      break;
    }
  }

  // Smoke — rises above the flame column, expanding and drifting upward
  const int32_t numSmoke = (int32_t) Maxf(1.f, flame->radius * flame->density * .15f);
  for (int32_t i = 0; i < numSmoke; i++) {
    RenderAnimation *anim = (i & 1) ? cgameMedia.sprites.smoke05 : cgameMedia.sprites.smoke04;
    const Vec3 smokeOrigin = {
      .x = self->origin.x + RandomRangef(-r * .3f, r * .3f),
      .y = self->origin.y + RandomRangef(-r * .3f, r * .3f),
      .z = self->origin.z + r * RandomRangef(1.f, 2.5f),
    };
    const float sz = Maxf(4.f, r * RandomRangef(.4f, .8f));
    if (!Cg_AddSprite(&(CGameSprite) {
        .animation = anim,
        .origin = smokeOrigin,
        .velocity = MakeVec3(RandomRangef(-8.f, 8.f) * s,
                         RandomRangef(-8.f, 8.f) * s,
                         RandomRangef(20.f, 40.f) * s),
        .rotation = RandomRadian(),
        .rotationVelocity = RandomRangef(-.2f, .2f),
        .lifetime = Cg_AnimationLifetime(anim, RandomRangef(10.f, 20.f)),
        .size = sz,
        .sizeVelocity = sz * .5f,
        .color = Vec3_Scale(Vec3_One(), RandomRangef(.15f, .65f)),
        .lighting = 1.f,
      })) {
      break;
    }
  }

  if (flame->sample) {
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = flame->sample,
      .origin = self->origin,
      .flags = S_PLAY_AMBIENT | S_PLAY_LOOP | S_PLAY_FRAME,
      .pitch = RandomRangei(-1, 1),
      .data = self
    });
  }
}

/**
 * @brief The client-side entity class descriptor for the `misc_flame` ambient fire effect.
 */
const CGameEntityClass cgameMiscFlame = {
  .classname = "misc_flame",
  .Init = Cg_misc_flame_Init,
  .Think = Cg_misc_flame_Think,
  .dataSize = sizeof(CGameFlame)
};

/**
 * @brief The edge of the grid cell in which models that stand in no BSP block are instanced together.
 */
#define CG_INSTANCED_CELL 2048.f

/**
 * @return The key of the instanced entity a model standing at the point is drawn by: the BSP block
 * that holds it, so that the entity lies in one block, and the renderer's occlusion test of its
 * bounds is as exact as the block's own; or, where it stands in no block, or `cell` is given, the
 * grid cell of that edge, whose key is negative.
 */
static int64_t Cg_EntityInstancedKey(const Vec3 point, float cell) {

  if (cell <= 0.f) {
    const RenderBspModel *bsp = cgi.WorldModel()->bsp;

    const RenderBspBlock *block = bsp->blocks;
    for (int32_t i = 0; i < bsp->numBlocks; i++, block++) {
      if (Box3_ContainsPoint(block->node->bounds, point)) {
        return i;
      }
    }

    cell = CG_INSTANCED_CELL;
  }

  const int64_t x = (int64_t) floorf(point.x / cell), y = (int64_t) floorf(point.y / cell);

  return -1 - ((((x + 0x8000) & 0xffff) << 16) | ((y + 0x8000) & 0xffff));
}

/**
 * @brief The `misc_model` type.
 */
typedef struct {
  /**
   * @brief The model as an entity of its own.
   */
  RenderEntity entity;

  /**
   * @brief The model's skin, the name of the `.skin` file beside it that it wears, or empty. Models
   * that wear the same skin are drawn together.
   */
  char skin[MAX_QPATH];

  /**
   * @brief Whether the model is drawn with others, as an instance of an instanced entity, instead. The
   * first of their models, its leader, holds the instanced entity, which it adds for them all.
   */
  bool instanced;
  RenderEntity *instancedEntity;
} CGameMiscModel;

/**
 * @brief Initializes a `misc_model` entity by loading its model from the entity definition.
 */
static void Cg_misc_model_Init(CGameEntity *self) {

  CGameMiscModel *misc = self->data;
  RenderEntity *entity = &misc->entity;

  entity->origin = self->origin;
  entity->angles = cgi.EntityValue(self->def, "angles")->vec3;
  entity->scale = cgi.EntityValue(self->def, "scale")->value ?: 1.f;
  entity->lerp = 1.f;
  entity->color = Vec4_One();
  entity->effects = EF_SCENERY;

  const Entity *model = cgi.EntityValue(self->def, "model");
  if (model->parsed & ENTITY_STRING) {
    entity->model = cgi.LoadModel(model->string);
    if (entity->model) {
      entity->bounds = Box3_Scale(entity->model->bounds, entity->scale);
      entity->absBounds = Box3_Translate(entity->bounds, entity->origin);

      // a skin is a `.skin` file in the model's directory, as an aircraft's liveries are
      const Entity *skin = cgi.EntityValue(self->def, "skin");
      if ((skin->parsed & ENTITY_STRING) && *skin->string) {

        char dir[MAX_QPATH];
        Dirname(model->string, dir);

        const char *path = va("%s%s.skin", dir, skin->string);

        CGameModelSkin *modelSkin = cgi.Malloc(sizeof(*modelSkin), MEM_TAG_CGAME_LEVEL);
        if (Cg_LoadModelSkin(path, modelSkin)) {
          Str_Copy(misc->skin, skin->string, sizeof(misc->skin));
          Cg_ApplyModelSkin(modelSkin, entity);
        } else {
          Cg_Warn("%s @ %s: Failed to load %s\n", self->clazz->classname, vtos(self->origin), path);
        }
        cgi.Free(modelSkin);
      }
    } else {
      Cg_Warn("%s @ %s: Failed to load %s\n", self->clazz->classname, vtos(self->origin), model->string);
    }
  } else {
    Cg_Warn("%s @ %s has no model specified\n", self->clazz->classname, vtos(self->origin));
  }
}

/**
 * @return True if the `misc_model` may be drawn with others of its model and skin, as an instance of one entity:
 * if nothing about it varies from frame to frame, or is not an instance's to vary, and what the
 * instanced draw omits, which is the material stages, the faces that blend, and the frames of an
 * animation, its model does not have.
 */
static bool Cg_misc_model_Instancable(const CGameEntity *self) {

  const CGameMiscModel *misc = self->data;
  const RenderEntity *entity = &misc->entity;

  if (!IS_MESH_MODEL(entity->model) || entity->model->mesh->numFrames != 1) {
    return false;
  }

  if (entity->effects != EF_SCENERY || self->target) {
    return false;
  }

  // a model that is another's target, a teammate or in any way given a state is left as it is
  static const char *keys[] = { "target", "targetname", "team", "effects", "frame" };
  for (size_t i = 0; i < lengthof(keys); i++) {
    if (cgi.EntityValue(self->def, keys[i])->parsed) {
      return false;
    }
  }

  const RenderMeshFace *face = entity->model->mesh->faces;
  for (int32_t i = 0; i < entity->model->mesh->numFaces; i++, face++) {

    const RenderMaterial *worn = entity->hasSkins ? entity->skins[i] : face->material;

    const Material *material = worn ? worn->def : NULL;
    if (material && ((material->surface & (SURF_MASK_BLEND | SURF_MATERIAL)) || (material->stageFlags & STAGE_DRAW))) {
      return false;
    }
  }

  return true;
}

/**
 * @brief A group of `misc_model`s of the same model and skin that stand in the same block, which are
 * drawn as the instances of one buffer.
 */
typedef struct {
  int64_t key;
  const RenderModel *model;
  CGameEntity *leader;
  int32_t count;
  RenderInstance *instances;
  int32_t numInstances;
} CGameMiscModelInstanced;

/**
 * @brief Draws the map's static `misc_model`s instanced, an entity for each model in each BSP block, as
 * the level loads, so that a map with hundreds of buildings draws a few dozen entities, in a few
 * dozen draws, for them. The rest, which have effects, a target, animation or a state, or
 * materials the instanced draw omits, stay as entities of their own; so do any in the editor,
 * which edits them.
 */
static void Cg_misc_model_PostInit(void) {

  if (editor->value) {
    return;
  }

  int32_t numModels = 0;
  for (uint32_t i = 0; i < cgameEntities->count; i++) {
    numModels += VectorElement(cgameEntities, CGameEntity, i)->clazz == &cgameMiscModel;
  }

  if (numModels == 0) {
    return;
  }

  CGameMiscModelInstanced *instanced = cgi.Malloc(numModels * sizeof(*instanced), MEM_TAG_CGAME_LEVEL);
  int32_t *instancedOf = cgi.Malloc(numModels * sizeof(*instancedOf), MEM_TAG_CGAME_LEVEL);
  int32_t numInstanced = 0;

  int32_t m = 0;
  for (uint32_t i = 0; i < cgameEntities->count; i++) {

    CGameEntity *self = VectorElement(cgameEntities, CGameEntity, i);
    if (self->clazz != &cgameMiscModel) {
      continue;
    }

    instancedOf[m] = -1;

    if (Cg_misc_model_Instancable(self)) {

      const CGameMiscModel *misc = self->data;
      const int64_t key = Cg_EntityInstancedKey(misc->entity.origin, 0.f);

      int32_t b = 0;
      while (b < numInstanced && (instanced[b].key != key || instanced[b].model != misc->entity.model ||
                                  Str_Compare(((const CGameMiscModel *) instanced[b].leader->data)->skin, misc->skin))) {
        b++;
      }

      if (b == numInstanced) {
        instanced[numInstanced++] = (CGameMiscModelInstanced) { .key = key, .model = misc->entity.model, .leader = self };
      }

      instanced[b].count++;
      instancedOf[m] = b;
    }

    m++;
  }

  for (int32_t b = 0; b < numInstanced; b++) {
    instanced[b].instances = instanced[b].count > 1 ? cgi.Malloc(instanced[b].count * sizeof(RenderInstance), MEM_TAG_CGAME_LEVEL) : NULL;
  }

  m = 0;
  for (uint32_t i = 0; i < cgameEntities->count; i++) {

    CGameEntity *self = VectorElement(cgameEntities, CGameEntity, i);
    if (self->clazz != &cgameMiscModel) {
      continue;
    }

    CGameMiscModelInstanced *group = instancedOf[m] >= 0 ? &instanced[instancedOf[m]] : NULL;
    m++;

    // a model alone in its block is drawn as it is
    if (!group || group->count < 2) {
      continue;
    }

    CGameMiscModel *misc = self->data;

    group->instances[group->numInstances++] = (RenderInstance) {
      .origin = misc->entity.origin,
      .angles = misc->entity.angles,
      .scale = misc->entity.scale,
      .color = Vec4_One(),
    };

    misc->instanced = true;
    self->bounds = misc->entity.absBounds;
  }

  int32_t numEntities = 0, numInstances = 0;

  for (int32_t b = 0; b < numInstanced; b++) {

    const CGameMiscModelInstanced *group = &instanced[b];
    if (group->count < 2) {
      continue;
    }

    CGameMiscModel *leader = group->leader->data;

    // the instances wear the leader's skin, which is theirs: a group is of one skin
    leader->instancedEntity = cgi.LinkMalloc(sizeof(RenderEntity), leader);
    *leader->instancedEntity = (RenderEntity) {
      .id = leader,
      .model = group->model,
      .instances = cgi.CreateInstanceBuffer(group->instances, group->count),
      .scale = 1.f,
      .lerp = 1.f,
      .color = Vec4_One(),
      .effects = EF_SCENERY,
      .hasSkins = leader->entity.hasSkins,
    };

    memcpy(leader->instancedEntity->skins, leader->entity.skins, sizeof(leader->entity.skins));

    numEntities++;
    numInstances += group->count;

    cgi.Free(group->instances);
  }

  cgi.Free(instanced);
  cgi.Free(instancedOf);

  Cg_Debug("%d of %d models in %d instanced entities\n", numInstances, numModels, numEntities);
}

/**
 * @brief Adds the `misc_model` entity's render entity to the view each frame, or the instanced entity it
 * leads.
 * It is scenery, which the renderer draws only within `r_entityDistance`.
 */
static void Cg_misc_model_Think(CGameEntity *self) {

  const CGameMiscModel *misc = self->data;

  if (misc->instanced) {

    if (misc->instancedEntity) {
      cgi.AddEntity(cgi.view, misc->instancedEntity);
    }

    return;
  }

  if (misc->entity.model) {
    const RenderEntity *out = cgi.AddEntity(cgi.view, &misc->entity);
    if (out) {
      self->bounds = out->absModelBounds;
    }
  }
}

/**
 * @brief The client-side entity class descriptor for the `misc_model` static model renderer.
 */
const CGameEntityClass cgameMiscModel = {
  .classname = "misc_model",
  .Init = Cg_misc_model_Init,
  .Think = Cg_misc_model_Think,
  .PostInit = Cg_misc_model_PostInit,
  .dataSize = sizeof(CGameMiscModel)
};

/**
 * @brief The most keep-out circles a `misc_vegetation` takes.
 */
#define MAX_VEGETATION_KEEP_OUTS 16

/**
 * @brief The models of a `misc_vegetation` that stand in one BSP block, drawn as the instances of
 * one buffer.
 */
typedef struct {
  /**
   * @brief The block's index, or a negative key for a grid cell (see `Cg_EntityInstancedKey`).
   */
  int64_t key;

  /**
   * @brief The instances, which are freed when the models are drawn as entities of their own, and
   * the entity that draws them.
   */
  RenderInstanceBuffer *buffer;
  RenderEntity entity;
} CGameVegetationInstanced;

/**
 * @brief The `misc_vegetation` type: a species of tree, or another plant, scattered over the ground
 * as sceneryfu scatters misc_models, but as the level loads, so that a map holds one entity rather
 * than thousands, and each player may thin or thicken them with `cg_vegetationDensity`. The models
 * are placed by a seeded sequence of tries, the same for every player, so that a lower density
 * places the first of the same models. It keeps them itself, rather than as a misc_model each, so
 * that they keep clear of the map's misc_models without testing each other, and a change of
 * density may place them again in the middle of the entities' frame. They are drawn instanced, an
 * entity for each BSP block they stand in, which is one draw for the many.
 */
typedef struct {
  /**
   * @brief The model, and its height, from which its scale is taken.
   */
  const RenderModel *model;
  float modelHeight;

  /**
   * @brief How many to place at a density of 1, and how tall they stand.
   */
  int32_t count;
  Vec2 heights;

  /**
   * @brief The ground's extent, about the entity's origin, which the mask covers.
   */
  Vec2 size;

  /**
   * @brief The density mask, its channel's values in rows from the north, and its size, or NULL to
   * place them anywhere; and the image and channel it was read from, so that every vegetation of
   * the same mask shares one copy of it.
   */
  byte *mask;
  int32_t maskWidth, maskHeight;
  char maskName[MAX_QPATH];
  int32_t maskChannel;

  /**
   * @brief The cosine of the steepest slope a model stands on.
   */
  float steepest;

  /**
   * @brief Circles, as x, y and radius, in which none stands.
   */
  Vec3 keepOuts[MAX_VEGETATION_KEEP_OUTS];
  int32_t numKeepOuts;

  /**
   * @brief The seed of the tries.
   */
  uint64_t seed;

  /**
   * @brief The edge of the grid cells the models are instanced together in, if the entity asks for
   * them instead of the BSP blocks (`cell`).
   */
  float cell;

  /**
   * @brief Every model placed, in the order of the tries, and the instanced entity of each; and the state of
   * the sequence, and the count of tries, where the last left off. A lower density takes the first
   * of them, and a higher one places more from there, so that neither places any twice.
   */
  RenderInstance *placed;
  int32_t *instancedOf;
  int32_t numPlaced, capacity;
  uint64_t state;
  int32_t tries;

  /**
   * @brief The instanced entities, by the blocks the models stand in.
   */
  CGameVegetationInstanced *instanced;
  int32_t numInstanced, numInstancedCapacity;

  /**
   * @brief The count of the placed models at the density, which are those drawn, and the density
   * at which that was found, or a negative one before any.
   */
  int32_t active;
  float density;

  /**
   * @brief The count of models the instanced entities hold, or a negative one before they are filled.
   */
  int32_t instancedModels;
} CGameMiscVegetation;

/**
 * @return The next number of the sequence `state`, from 0 to 1.
 */
static float Cg_misc_vegetation_random(uint64_t *state) {
  return Cg_SplitMix(state);
}

/**
 * @return The mask's value, from 0 to 1, at `fx` east and `fy` north across its extent.
 */
static float Cg_misc_vegetation_mask(const CGameMiscVegetation *vegetation, float fx, float fy) {
  return Cg_MaskSample(vegetation->mask, vegetation->maskWidth, vegetation->maskHeight, fx, fy);
}

/**
 * @return The channel of a mask image, as `r`, `g` or `b` names it, or green for any other name.
 */
static int32_t Cg_MaskChannel(const Entity *channel) {

  const char *channels = "rgb";
  const char *c = (channel->parsed & ENTITY_STRING) ? strchr(channels, tolower(*channel->string)) : NULL;

  return c && *c ? (int32_t) (c - channels) : 1;
}

/**
 * @brief Reads one channel of an image as a density mask, in rows from the north, and keeps it with
 * the owner, which frees it. The entity that asks for it warns, and drops its models, if it is not
 * found.
 * @return The mask, or `NULL` if the image could not be loaded.
 */
static byte *Cg_LoadMask(const char *name, int32_t channel, void *owner, int32_t *width, int32_t *height) {

  SDL_Surface *surface = cgi.LoadSurface(name);
  if (!surface) {
    return NULL;
  }

  byte *mask = cgi.LinkMalloc(surface->w * surface->h, owner);

  const byte *pixels = surface->pixels;
  for (int32_t y = 0; y < surface->h; y++) {
    for (int32_t x = 0; x < surface->w; x++) {
      mask[y * surface->w + x] = pixels[y * surface->pitch + x * 4 + channel];
    }
  }

  *width = surface->w;
  *height = surface->h;

  SDL_DestroySurface(surface);

  return mask;
}

/**
 * @brief Reads an image as a colour map, in rows from the north, scaled down by a box filter to no more
 * than `GRASS_COLORMAP_SIZE` along its longer side, and keeps it with the owner, which frees it. The
 * full image is never copied: a ground of 4096 by 4096 pixels would be 48 MB as RGB, and the map kept
 * is a sixteenth of it.
 * @return The map's RGB pixels, or `NULL` if the image could not be loaded.
 */
static byte *Cg_LoadColorMap(const char *name, void *owner, int32_t *width, int32_t *height) {

  SDL_Surface *surface = cgi.LoadSurface(name);
  if (!surface) {
    return NULL;
  }

  Cg_ColorMapSize(surface->w, surface->h, GRASS_COLORMAP_SIZE, width, height);

  byte *colormap = cgi.LinkMalloc((size_t) *width * *height * 3, owner);

  Cg_ColorMapShrink(surface->pixels, surface->pitch, 4, surface->w, surface->h, colormap, *width, *height);

  SDL_DestroySurface(surface);

  return colormap;
}

/**
 * @return True if a `misc_model` stands within `clearance` of the point, as a building does.
 */
static bool Cg_misc_vegetation_occupied(const Vec3 point, float clearance) {

  for (uint32_t i = 0; i < cgameEntities->count; i++) {
    const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
    if (ent->clazz != &cgameMiscModel) {
      continue;
    }

    const RenderEntity *e = &((const CGameMiscModel *) ent->data)->entity;
    if (e->model &&
        point.x > e->absBounds.mins.x - clearance && point.x < e->absBounds.maxs.x + clearance &&
        point.y > e->absBounds.mins.y - clearance && point.y < e->absBounds.maxs.y + clearance) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Grows an array owned by the entity, keeping what it held.
 */
static void *Cg_misc_vegetation_grow(CGameEntity *self, void *array, size_t size, size_t newSize) {

  void *grown = cgi.LinkMalloc(newSize, self->data);

  if (array) {
    memcpy(grown, array, size);
    cgi.Free(array);
  }

  return grown;
}

/**
 * @return The instanced entity of the models that stand in the block, or cell, of the key, made if
 * the vegetation has none yet.
 */
static int32_t Cg_misc_vegetation_instanced(CGameEntity *self, int64_t key) {

  CGameMiscVegetation *vegetation = self->data;

  for (int32_t i = 0; i < vegetation->numInstanced; i++) {
    if (vegetation->instanced[i].key == key) {
      return i;
    }
  }

  if (vegetation->numInstanced == vegetation->numInstancedCapacity) {
    const int32_t capacity = Maxi(vegetation->numInstancedCapacity * 2, 16);

    vegetation->instanced = Cg_misc_vegetation_grow(self, vegetation->instanced,
                                                  vegetation->numInstanced * sizeof(CGameVegetationInstanced),
                                                  capacity * sizeof(CGameVegetationInstanced));
    vegetation->numInstancedCapacity = capacity;
  }

  CGameVegetationInstanced *group = &vegetation->instanced[vegetation->numInstanced];

  *group = (CGameVegetationInstanced) {
    .key = key,
    .entity = {
      .model = vegetation->model,
      .scale = 1.f,
      .lerp = 1.f,
      .color = Vec4_One(),
      .effects = EF_SCENERY,
    },
  };

  return vegetation->numInstanced++;
}

/**
 * @brief Places models until `count` of them are placed, or its tries, which are a hundred for each
 * and a thousand more, are spent: from where the last left off, so that the first are the same for
 * every count. The models stand on the ground beneath the entity's origin, by the mask, on slopes
 * no steeper than it allows, outside its keep-outs, and clear of the map's models.
 */
static void Cg_misc_vegetation_place(CGameEntity *self, int32_t count) {

  CGameMiscVegetation *vegetation = self->data;

  if (count > vegetation->capacity) {
    const int32_t capacity = Maxi(count, vegetation->capacity + vegetation->capacity / 2);

    vegetation->placed = Cg_misc_vegetation_grow(self, vegetation->placed,
                                                 vegetation->numPlaced * sizeof(RenderInstance),
                                                 capacity * sizeof(RenderInstance));
    vegetation->instancedOf = Cg_misc_vegetation_grow(self, vegetation->instancedOf,
                                                  vegetation->numPlaced * sizeof(int32_t),
                                                  capacity * sizeof(int32_t));
    vegetation->capacity = capacity;
  }

  const Vec2 mins = Vec2_Subtract(Vec3_XY(self->origin), Vec2_Scale(vegetation->size, .5f));

  const int32_t tries = 100 * count + 1000;

  while (vegetation->numPlaced < count && vegetation->tries < tries) {

    vegetation->tries++;

    uint64_t *state = &vegetation->state;

    const float fx = Cg_misc_vegetation_random(state), fy = Cg_misc_vegetation_random(state);
    const float chance = Cg_misc_vegetation_random(state), yaw = Cg_misc_vegetation_random(state) * 360.f;
    const float height = Mixf(vegetation->heights.x, vegetation->heights.y, Cg_misc_vegetation_random(state));

    if (vegetation->mask && chance >= Cg_misc_vegetation_mask(vegetation, fx, fy)) {
      continue;
    }

    const Vec3 point = MakeVec3(mins.x + fx * vegetation->size.x, mins.y + fy * vegetation->size.y, self->origin.z);

    bool kept = false;
    for (int32_t k = 0; k < vegetation->numKeepOuts && !kept; k++) {
      const Vec3 keep = vegetation->keepOuts[k];
      kept = Vec2_Distance(Vec3_XY(point), Vec3_XY(keep)) <= keep.z;
    }
    if (kept) {
      continue;
    }

    // the world alone: this runs as the level loads, when the frame has no entities to trace
    const Vec3 below = MakeVec3(point.x, point.y, -MAX_WORLD_COORD);
    const CollisionTrace tr = cgi.BoxTrace(point, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);
    if (tr.startSolid || tr.fraction == 1.f || tr.plane.normal.z < vegetation->steepest) {
      continue;
    }

    if (Cg_misc_vegetation_occupied(tr.end, 2.f)) {
      continue;
    }

    vegetation->instancedOf[vegetation->numPlaced] = Cg_misc_vegetation_instanced(self, Cg_EntityInstancedKey(tr.end, vegetation->cell));

    vegetation->placed[vegetation->numPlaced++] = (RenderInstance) {
      .origin = tr.end,
      .angles = MakeVec3(0.f, yaw, 0.f),
      .scale = vegetation->modelHeight > 0.f ? height / vegetation->modelHeight : 1.f,
      .color = Vec4_One(),
    };
  }

  if (vegetation->numPlaced < count) {
    Cg_Warn("%s @ %s: placed only %d of %d in %d tries\n", self->clazz->classname, vtos(self->origin), vegetation->numPlaced, count, vegetation->tries);
  }
}

/**
 * @brief Gives each instanced entity the first `vegetation->active` models placed that stand in its
 * block, as its instances. Each is made as its first model is, and grows or shrinks with the density,
 * through the renderer's buffer, whose in-flight frames keep what they were given.
 */
static void Cg_misc_vegetation_instanced_fill(CGameEntity *self) {

  CGameMiscVegetation *vegetation = self->data;

  int32_t *counts = cgi.Malloc(Maxi(vegetation->numInstanced, 1) * sizeof(int32_t), MEM_TAG_CGAME_LEVEL);
  RenderInstance **instances = cgi.Malloc(Maxi(vegetation->numInstanced, 1) * sizeof(RenderInstance *), MEM_TAG_CGAME_LEVEL);

  for (int32_t i = 0; i < vegetation->active; i++) {
    counts[vegetation->instancedOf[i]]++;
  }

  for (int32_t b = 0; b < vegetation->numInstanced; b++) {
    instances[b] = counts[b] ? cgi.Malloc(counts[b] * sizeof(RenderInstance), MEM_TAG_CGAME_LEVEL) : NULL;
    counts[b] = 0;
  }

  for (int32_t i = 0; i < vegetation->active; i++) {
    const int32_t b = vegetation->instancedOf[i];
    instances[b][counts[b]++] = vegetation->placed[i];
  }

  for (int32_t b = 0; b < vegetation->numInstanced; b++) {

    CGameVegetationInstanced *group = &vegetation->instanced[b];

    if (!group->buffer && counts[b]) {
      group->buffer = cgi.CreateInstanceBuffer(instances[b], counts[b]);
    } else if (group->buffer) {
      cgi.UpdateInstanceBuffer(group->buffer, instances[b], counts[b]);
    }

    group->entity.id = group;
    group->entity.instances = group->buffer;

    if (instances[b]) {
      cgi.Free(instances[b]);
    }
  }

  cgi.Free(counts);
  cgi.Free(instances);

  vegetation->instancedModels = vegetation->active;
}

/**
 * @brief Finds the models at the density, which places those it has not, and drops the instances made
 * for another.
 */
static void Cg_misc_vegetation_density(CGameEntity *self, float density) {

  CGameMiscVegetation *vegetation = self->data;

  const uint64_t start = SDL_GetTicksNS();

  vegetation->density = density;

  const int32_t count = (int32_t) lroundf(vegetation->count * Maxf(density, 0.f));

  if (count > 0 && vegetation->model) {
    Cg_misc_vegetation_place(self, count);
  }

  vegetation->active = vegetation->model ? Mini(count, vegetation->numPlaced) : 0;

  Cg_Debug("%s @ %s: %d of %d placed at density %g in %.1f ms\n", self->clazz->classname, vtos(self->origin),
           vegetation->active, vegetation->numPlaced, density, (SDL_GetTicksNS() - start) / 1e6);
}

/**
 * @brief Initializes a `misc_vegetation` from its definition. Its models are placed as it first
 * thinks, once the map's models are loaded, so that they keep clear of them.
 */
static void Cg_misc_vegetation_Init(CGameEntity *self) {

  CGameMiscVegetation *vegetation = self->data;

  vegetation->density = -1.f;
  vegetation->instancedModels = -1;
  vegetation->count = (int32_t) cgi.EntityValue(self->def, "count")->value;

  const Entity *size = cgi.EntityValue(self->def, "size");
  if (!(size->parsed & ENTITY_VEC2) || size->vec2.x <= 0.f || size->vec2.y <= 0.f) {
    Cg_Warn("%s @ %s has no size, the ground's extent it scatters over\n", self->clazz->classname, vtos(self->origin));
    return;
  }
  vegetation->size = size->vec2;

  const Entity *model = cgi.EntityValue(self->def, "model");
  if (!(model->parsed & ENTITY_STRING)) {
    Cg_Warn("%s @ %s has no model specified\n", self->clazz->classname, vtos(self->origin));
    return;
  }

  vegetation->model = cgi.LoadModel(model->string);
  if (!vegetation->model) {
    Cg_Warn("%s @ %s: Failed to load %s\n", self->clazz->classname, vtos(self->origin), model->string);
    return;
  }

  vegetation->modelHeight = vegetation->model->bounds.maxs.z;

  const Entity *heights = cgi.EntityValue(self->def, "height");
  if (heights->parsed & ENTITY_VEC2) {
    vegetation->heights = heights->vec2;
  } else {
    vegetation->heights = MakeVec2(vegetation->modelHeight, vegetation->modelHeight);
  }

  // the mask's one channel is kept with the level, to place the models again as the density changes,
  // and shared by every vegetation that reads the same one, as each species of a wood does
  const Entity *mask = cgi.EntityValue(self->def, "mask");
  if (mask->parsed & ENTITY_STRING) {
    const int32_t offset = Cg_MaskChannel(cgi.EntityValue(self->def, "channel"));

    Str_Copy(vegetation->maskName, mask->string, sizeof(vegetation->maskName));
    vegetation->maskChannel = offset;

    for (uint32_t i = 0; i < cgameEntities->count && !vegetation->mask; i++) {
      const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
      if (ent->clazz == &cgameMiscVegetation) {
        const CGameMiscVegetation *other = ent->data;
        if (other->mask && other->maskChannel == offset && !Str_Compare(other->maskName, vegetation->maskName)) {
          vegetation->mask = other->mask;
          vegetation->maskWidth = other->maskWidth;
          vegetation->maskHeight = other->maskHeight;
        }
      }
    }
  }

  if (vegetation->maskName[0] && !vegetation->mask) {
    vegetation->mask = Cg_LoadMask(vegetation->maskName, vegetation->maskChannel, self->data,
                                   &vegetation->maskWidth, &vegetation->maskHeight);
    if (!vegetation->mask) {
      Cg_Warn("%s @ %s: Failed to load mask %s\n", self->clazz->classname, vtos(self->origin), vegetation->maskName);
      vegetation->model = NULL;
      return;
    }
  }

  const float slope = cgi.EntityValue(self->def, "max_slope")->value ?: 90.f;
  vegetation->steepest = cosf(Radians(slope)) - 1e-6f;

  const Entity *keepOut = cgi.EntityValue(self->def, "keep_out");
  if (keepOut->parsed & ENTITY_STRING) {
    Parser parser = Parse_Init(keepOut->string, PARSER_NO_COMMENTS);
    while (vegetation->numKeepOuts < MAX_VEGETATION_KEEP_OUTS &&
           Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, vegetation->keepOuts[vegetation->numKeepOuts].xyz, 3) == 3) {
      vegetation->numKeepOuts++;
    }
  }

  vegetation->seed = (uint64_t) cgi.EntityValue(self->def, "seed")->integer;
  vegetation->state = vegetation->seed;

  vegetation->cell = cgi.EntityValue(self->def, "cell")->value;
}

/**
 * @brief Places the `misc_vegetation`s' models, and instances them, as the level loads, once the map's
 * models are all loaded, so that they keep clear of them, and the loading screen hides the traces.
 */
static void Cg_misc_vegetation_PostInit(void) {

  cgi.LoadingProgress(-1, "vegetation");

  for (uint32_t i = 0; i < cgameEntities->count; i++) {

    CGameEntity *self = VectorElement(cgameEntities, CGameEntity, i);
    if (self->clazz != &cgameMiscVegetation) {
      continue;
    }

    Cg_misc_vegetation_density(self, cg_vegetationDensity->value);
    Cg_misc_vegetation_instanced_fill(self);
  }
}

/**
 * @brief Finds the `misc_vegetation`'s models again when `cg_vegetationDensity` changes, and adds
 * them to the view, an instanced entity for each block they stand in. They are scenery, which the
 * renderer draws only within `r_entityDistance`.
 */
static void Cg_misc_vegetation_Think(CGameEntity *self) {

  CGameMiscVegetation *vegetation = self->data;

  if (vegetation->density != cg_vegetationDensity->value) {
    Cg_misc_vegetation_density(self, cg_vegetationDensity->value);
  }

  if (vegetation->instancedModels != vegetation->active) {
    Cg_misc_vegetation_instanced_fill(self);
  }

  for (int32_t i = 0; i < vegetation->numInstanced; i++) {
    if (vegetation->instanced[i].buffer) {
      cgi.AddEntity(cgi.view, &vegetation->instanced[i].entity);
    }
  }
}

/**
 * @brief The client-side entity class descriptor for `misc_vegetation`, a species scattered over the
 * ground as the level loads.
 */
const CGameEntityClass cgameMiscVegetation = {
  .classname = "misc_vegetation",
  .Init = Cg_misc_vegetation_Init,
  .Think = Cg_misc_vegetation_Think,
  .PostInit = Cg_misc_vegetation_PostInit,
  .dataSize = sizeof(CGameMiscVegetation)
};

/**
 * @brief The most tiles a `misc_grass` may find missing in a frame, and the seconds ahead of the camera,
 * at its speed, that tiles are built for.
 */
#define MAX_GRASS_MISSING 128
#define GRASS_LEAD_SECONDS 1.f

/**
 * @brief What the ground's colour is multiplied by to tint a clump. The tufts are a grey of about 0.865,
 * and each clump's own brightness averages 0.9, so the ground's colour alone left a clump at 0.78 of
 * the ground beneath it, darker than it and hard to see against it; this lifts it to about 1.05, a
 * little brighter, so that the grass stands out from the ground it grows on.
 */
#define GRASS_COLORMAP_GAIN 1.35f

/**
 * @brief A tile of grass: the clumps that stand in a square of the ground, drawn as the
 * instances of one buffer.
 */
typedef struct {

  /**
   * @brief The tile's coordinates, in tiles from the world's origin.
   */
  int32_t tx, ty;

  /**
   * @brief Whether the slot holds a tile, which is ready once its buffer holds its clumps.
   */
  bool used, ready;

  /**
   * @brief The last frame the tile was in range, by which the least recently used is found.
   */
  int64_t frame;

  /**
   * @brief The buffer, which the slot keeps for the tiles it holds in turn, and the entity that draws
   * it.
   */
  RenderInstanceBuffer *buffer;
  RenderEntity entity;
} CGameGrassTile;

/**
 * @brief The `misc_grass` type: clumps of grass standing on the ground around the camera, thick enough
 * for a pilot to judge the last metres of a landing by. The ground is too wide to scatter as
 * `misc_vegetation` scatters trees, as the level loads, so the grass is built as the camera moves, in
 * tiles of the ground anchored at the world's origin. Each is placed by a sequence seeded from its
 * own coordinates, so that it comes back as it was, standing on the ground that a short trace finds
 * for each clump. A trace costs a fraction of a microsecond, so a tile is built whole, in the frame that
 * wants it. The tiles that lie ahead of the camera are built before it reaches them, into a cache that gives up the least recently used.
 * One entity grows one model, as `misc_vegetation` grows one species: a map that wants a meadow of
 * several places an entity for each, with seeds that differ.
 *
 * The tufts are grey, and each clump is tinted by the colour of the ground it stands on: the `colormap`
 * image, laid over the extent as the mask is, is sampled at the clump, so that grass is green over a
 * green field and straw over a dry one. Without one, the `color` key tints them all.
 */
typedef struct {

  /**
   * @brief The model every clump is, and its height, or `NULL` for none, in which case there is no grass.
   */
  const RenderModel *model;
  float modelHeight;

  /**
   * @brief The world units in a metre, the tiles' edge, and the distance the grass is drawn to, in
   * world units; and how tall the clumps stand, in metres.
   */
  float unitsPerMetre, tileSize, radius;
  Vec2 heights;

  /**
   * @brief The clumps' spacing, in metres; and the squares, `cells` by `cells`, that a tile is split
   * into at the density built, one try each, for which `placed` has room for `placedCapacity`.
   */
  float spacing;
  int32_t cells, placedCapacity;

  /**
   * @brief The density, which the cvar multiplies, and the seed.
   */
  float density;
  uint64_t seed;

  /**
   * @brief The density mask over the extent `size` about `origin`, or `NULL` for grass anywhere.
   */
  byte *mask;
  int32_t maskWidth, maskHeight;
  Vec2 origin, size;

  /**
   * @brief The colour map over the same extent, or `NULL` for none, shared by every `misc_grass` that
   * names the same image, and the name it was loaded by; and the colour that tints every clump when
   * there is none.
   */
  byte *colormap;
  int32_t colormapWidth, colormapHeight;
  char colormapName[MAX_QPATH];
  Vec3 color;

  /**
   * @brief The height from which the ground beneath a tile is sought: the entity's own, which stands
   * above the ground it covers and beneath the sky, as a `misc_vegetation`'s does.
   */
  float top;

  /**
   * @brief The cosine of the steepest slope a clump stands on.
   */
  float steepest;

  /**
   * @brief The tiles' slots, which are made once, as many as may be in range, and the density they
   * were built at.
   */
  CGameGrassTile *tiles;
  int32_t numTiles;
  float builtDensity;

  /**
   * @brief The tile being built, the try it has reached, the height of the ground at its center, the
   * clumps found so far, and the bounds of the map's models that stand in it, which the clumps keep
   * clear of. They hold a tile only while it is built.
   */
  CGameGrassTile *building;
  int32_t cursor;
  float groundZ;
  RenderInstance *placed;
  int32_t count;
  Box3 *occluders;
  int32_t numOccluders, occludersCapacity;

  /**
   * @brief Where the camera was the frame before, for the way it is going.
   */
  Vec2 previous;
  bool hasPrevious;

  /**
   * @brief The frame count.
   */
  int64_t frame;
} CGameMiscGrass;

/**
 * @return The slot for a tile to be built in: one that holds none, or that of the least recently used
 * tile that was not in range this frame. It is `NULL` if every tile is in range.
 */
static CGameGrassTile *Cg_misc_grass_acquire(CGameMiscGrass *grass) {

  CGameGrassTile *oldest = NULL;

  for (int32_t i = 0; i < grass->numTiles; i++) {
    CGameGrassTile *tile = &grass->tiles[i];

    if (!tile->used) {
      return tile;
    }

    if (tile->frame < grass->frame && (!oldest || tile->frame < oldest->frame)) {
      oldest = tile;
    }
  }

  return oldest;
}

/**
 * @brief Gathers the bounds of the map's models that stand in or near the tile, which are buildings,
 * so that no grass grows through them.
 */
static void Cg_misc_grass_occluders(CGameMiscGrass *grass, const CGameGrassTile *tile) {

  const float clearance = 1.5f * grass->unitsPerMetre;

  const Box3 area = Box3_Expand(MakeBox3(
    MakeVec3(tile->tx * grass->tileSize, tile->ty * grass->tileSize, -MAX_WORLD_COORD),
    MakeVec3((tile->tx + 1) * grass->tileSize, (tile->ty + 1) * grass->tileSize, MAX_WORLD_COORD)), clearance);

  grass->numOccluders = 0;

  for (uint32_t i = 0; i < cgameEntities->count; i++) {
    const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
    if (ent->clazz != &cgameMiscModel) {
      continue;
    }

    const RenderEntity *e = &((const CGameMiscModel *) ent->data)->entity;
    if (!e->model || !Box3_Intersects(area, e->absBounds)) {
      continue;
    }

    if (grass->numOccluders == grass->occludersCapacity) {
      const int32_t capacity = Maxi(grass->occludersCapacity * 2, 16);

      Box3 *grown = cgi.Malloc(capacity * sizeof(Box3), MEM_TAG_CGAME_LEVEL);
      if (grass->occluders) {
        memcpy(grown, grass->occluders, grass->numOccluders * sizeof(Box3));
        cgi.Free(grass->occluders);
      }

      grass->occluders = grown;
      grass->occludersCapacity = capacity;
    }

    grass->occluders[grass->numOccluders++] = Box3_Expand(e->absBounds, clearance);
  }
}

/**
 * @brief Sets the slot to build the tile at `tx`, `ty`, whose clumps the steps that follow find. Each
 * is stood on the ground within reach of the height of the tile's center, which is found here by a
 * trace through the whole world, so that the many traces that follow are short.
 */
static void Cg_misc_grass_start(CGameMiscGrass *grass, CGameGrassTile *tile, int32_t tx, int32_t ty) {

  tile->tx = tx;
  tile->ty = ty;
  tile->used = true;
  tile->ready = false;
  tile->frame = grass->frame;

  const int32_t capacity = grass->cells * grass->cells;

  if (!tile->buffer) {
    tile->buffer = cgi.CreateInstanceBuffer(NULL, capacity);

    tile->entity = (RenderEntity) {
      .id = &tile->entity,
      .model = grass->model,
      .instances = tile->buffer,
      .scale = 1.f,
      .lerp = 1.f,
      .color = Vec4_One(),
      .effects = EF_SCENERY | EF_NO_SHADOW | EF_NO_SUBVIEW,
      .fadeDistance = grass->radius,
    };
  }

  grass->count = 0;

  // sought from the entity's height, not the top of the world: a map enclosed in sky would give
  // every tile the roof of its sky box for its ground, and grow its grass above the sky
  const Vec3 center = MakeVec3((tx + .5f) * grass->tileSize, (ty + .5f) * grass->tileSize, grass->top);
  const Vec3 below = MakeVec3(center.x, center.y, -MAX_WORLD_COORD);

  // the world alone: the frame's entities are not what grass stands on
  const CollisionTrace tr = cgi.BoxTrace(center, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);

  // a tile over no ground has no grass, and is done at once
  grass->cursor = (tr.startSolid || tr.fraction == 1.f) ? capacity : 0;
  grass->groundZ = tr.end.z;
  grass->building = tile;

  Cg_misc_grass_occluders(grass, tile);
}

/**
 * @brief Gives the tile its clumps, to its buffer, once all its tries are made.
 */
static void Cg_misc_grass_finish(CGameMiscGrass *grass) {

  CGameGrassTile *tile = grass->building;

  cgi.UpdateInstanceBuffer(tile->buffer, grass->placed, grass->count);

  tile->ready = true;
  grass->building = NULL;
}

/**
 * @brief Makes all the building tile's tries, and gives it its clumps. A try finds its clump by the
 * mask and the density, outside the buildings, and then stands it on the ground beneath it, by a trace
 * from above to below the height of the tile's center.
 */
static void Cg_misc_grass_step(CGameMiscGrass *grass, float density) {

  const CGameGrassTile *tile = grass->building;

  const int32_t total = grass->cells * grass->cells;

  const float reach = 0.75f * grass->tileSize;
  const Vec2 mins = Vec2_Subtract(grass->origin, Vec2_Scale(grass->size, .5f));

  for (; grass->cursor < total; grass->cursor++) {

    const CGameGrassSample s = Cg_GrassSample(grass->seed, tile->tx, tile->ty, grass->cursor, grass->cells, grass->tileSize);

    // above 1, the density has packed the tries closer, and each stands as at 1
    float chance = Minf(density, 1.f);

    if (grass->mask) {
      const float fx = (s.point.x - mins.x) / grass->size.x, fy = (s.point.y - mins.y) / grass->size.y;
      if (fx < 0.f || fx > 1.f || fy < 0.f || fy > 1.f) {
        continue;
      }

      chance *= Cg_MaskSample(grass->mask, grass->maskWidth, grass->maskHeight, fx, fy);
    }

    if (s.chance >= chance) {
      continue;
    }

    bool occupied = false;
    for (int32_t i = 0; i < grass->numOccluders && !occupied; i++) {
      const Box3 box = grass->occluders[i];
      occupied = s.point.x > box.mins.x && s.point.x < box.maxs.x && s.point.y > box.mins.y && s.point.y < box.maxs.y;
    }
    if (occupied) {
      continue;
    }

    const Vec3 above = MakeVec3(s.point.x, s.point.y, grass->groundZ + reach);
    const Vec3 below = MakeVec3(s.point.x, s.point.y, grass->groundZ - reach);

    const CollisionTrace tr = cgi.BoxTrace(above, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);

    if (tr.startSolid || tr.fraction == 1.f || tr.plane.normal.z < grass->steepest) {
      continue;
    }

    const float height = Mixf(grass->heights.x, grass->heights.y, s.height) * grass->unitsPerMetre;

    // the ground's colour beneath the clump, if there is a map of it, by the clump's own brightness
    Vec3 tint = grass->color;
    if (grass->colormap) {
      tint = Cg_ColorMapSample(grass->colormap, grass->colormapWidth, grass->colormapHeight,
                               (s.point.x - mins.x) / grass->size.x, (s.point.y - mins.y) / grass->size.y);
      tint = Vec3_Scale(tint, GRASS_COLORMAP_GAIN);
    }

    const Vec4 color = Vec3_ToVec4(Vec3_Scale(tint, Mixf(.8f, 1.f, s.tint)), 1.f);

    // sunk a little, so that the foot of a clump does not show on a slope
    grass->placed[grass->count++] = (RenderInstance) {
      .origin = Vec3_Fmaf(tr.end, -.04f * height, Vec3_Up()),
      .angles = MakeVec3(0.f, s.yaw, 0.f),
      .scale = grass->modelHeight > 0.f ? height / grass->modelHeight : 1.f,
      .color = color,
    };
  }

  Cg_misc_grass_finish(grass);
}

/**
 * @return The tile at `tx`, `ty` in the cache, or `NULL`.
 */
static CGameGrassTile *Cg_misc_grass_find(CGameMiscGrass *grass, int32_t tx, int32_t ty) {

  for (int32_t i = 0; i < grass->numTiles; i++) {
    CGameGrassTile *tile = &grass->tiles[i];
    if (tile->used && tile->tx == tx && tile->ty == ty) {
      return tile;
    }
  }

  return NULL;
}

/**
 * @brief A tile that is not in the cache, and how far it is from where the camera is, or will be.
 */
typedef struct {
  int32_t tx, ty;
  float distance;
} CGameGrassMissing;

/**
 * @return True if nothing solid lies within `reach` below the point, so that the grass beneath it is
 * out of range.
 */
static bool Cg_misc_grass_above(const Vec3 point, float reach) {

  const Vec3 below = Vec3_Fmaf(point, -reach, Vec3_Up());
  const CollisionTrace tr = cgi.BoxTrace(point, below, Box3_Zero(), 0, CONTENTS_MASK_SOLID);

  return tr.fraction == 1.f && !tr.startSolid;
}

/**
 * @brief Draws the tiles in range, and builds those that are missing, nearest first. The cache holds a tile as long as it is in range of where the camera is, or will be
 * in a second, and then lets it go as a new tile needs its slot.
 */
static void Cg_misc_grass_Think(CGameEntity *self) {

  CGameMiscGrass *grass = self->data;

  const float density = grass->density * cg_grassDensity->value;
  if (!grass->model || density <= 0.f) {
    return;
  }

  // a density above 1 packs the tries closer, so the tiles are built again at their new spacing
  if (density != grass->builtDensity) {
    for (int32_t i = 0; i < grass->numTiles; i++) {
      grass->tiles[i].used = grass->tiles[i].ready = false;
    }
    grass->builtDensity = density;

    grass->cells = Cg_GrassCells(GRASS_TILE_METRES, grass->spacing, density);

    const int32_t capacity = grass->cells * grass->cells;
    if (capacity > grass->placedCapacity) {
      if (grass->placed) {
        cgi.Free(grass->placed);
      }
      grass->placed = cgi.LinkMalloc(capacity * sizeof(RenderInstance), self->data);
      grass->placedCapacity = capacity;
    }
  }

  grass->frame++;

  const Vec3 camera = cgi.view->origin;
  const Vec2 here = Vec3_XY(camera);
  const float seconds = cgi.client->worldMsec / 1000.f;

  const Vec2 ahead = Cg_GrassAhead(here, grass->hasPrevious ? grass->previous : here, seconds,
                                   GRASS_LEAD_SECONDS, 2.f * grass->tileSize);

  grass->previous = here;
  grass->hasPrevious = true;

  // grass is out of range from higher than its radius, anywhere around the camera, so that an
  // aircraft aloft builds none of it
  const float reach = grass->radius + grass->tileSize;
  if (Cg_misc_grass_above(camera, reach) &&
      Cg_misc_grass_above(Vec3_Add(camera, MakeVec3(grass->radius, 0.f, 0.f)), reach) &&
      Cg_misc_grass_above(Vec3_Add(camera, MakeVec3(-grass->radius, 0.f, 0.f)), reach) &&
      Cg_misc_grass_above(Vec3_Add(camera, MakeVec3(0.f, grass->radius, 0.f)), reach) &&
      Cg_misc_grass_above(Vec3_Add(camera, MakeVec3(0.f, -grass->radius, 0.f)), reach)) {
    return;
  }

  CGameGrassMissing missing[MAX_GRASS_MISSING];
  int32_t numMissing = 0;

  // the tiles within a tile of the radius are kept, and built, for the camera to come to them
  const float keep = grass->radius + grass->tileSize;

  const int32_t tx0 = Cg_GrassTile(Minf(here.x, ahead.x) - keep, grass->tileSize);
  const int32_t tx1 = Cg_GrassTile(Maxf(here.x, ahead.x) + keep, grass->tileSize);
  const int32_t ty0 = Cg_GrassTile(Minf(here.y, ahead.y) - keep, grass->tileSize);
  const int32_t ty1 = Cg_GrassTile(Maxf(here.y, ahead.y) + keep, grass->tileSize);

  for (int32_t ty = ty0; ty <= ty1; ty++) {
    for (int32_t tx = tx0; tx <= tx1; tx++) {

      const float distance = Cg_GrassTileDistance(tx, ty, grass->tileSize, here);
      const float soonest = Minf(distance, Cg_GrassTileDistance(tx, ty, grass->tileSize, ahead));
      if (soonest > keep) {
        continue;
      }

      CGameGrassTile *tile = Cg_misc_grass_find(grass, tx, ty);
      if (tile) {
        tile->frame = grass->frame;

        if (tile->ready && distance <= grass->radius) {
          if (tile->buffer->count) {
            cgi.AddEntity(cgi.view, &tile->entity);
          }
        }
      } else if (numMissing < MAX_GRASS_MISSING) {
        missing[numMissing++] = (CGameGrassMissing) { .tx = tx, .ty = ty, .distance = soonest };
      }
    }
  }

  // nearest first, each in the frame that wants it
  for (;;) {

    int32_t next = -1;
    for (int32_t i = 0; i < numMissing; i++) {
      if (missing[i].distance >= 0.f && (next < 0 || missing[i].distance < missing[next].distance)) {
        next = i;
      }
    }

    if (next < 0) {
      break;
    }

    CGameGrassTile *tile = Cg_misc_grass_acquire(grass);
    if (!tile) {
      break;
    }

    Cg_misc_grass_start(grass, tile, missing[next].tx, missing[next].ty);
    missing[next].distance = -1.f;

    Cg_misc_grass_step(grass, density);
  }
}

/**
 * @brief Initializes a `misc_grass` from its definition. Its tiles are built as the camera moves.
 */
static void Cg_misc_grass_Init(CGameEntity *self) {

  CGameMiscGrass *grass = self->data;

  const Entity *model = cgi.EntityValue(self->def, "model");
  if (!(model->parsed & ENTITY_STRING)) {
    Cg_Warn("%s @ %s has no model specified\n", self->clazz->classname, vtos(self->origin));
    return;
  }

  grass->model = cgi.LoadModel(model->string);
  if (!grass->model) {
    Cg_Warn("%s @ %s: Failed to load %s\n", self->clazz->classname, vtos(self->origin), model->string);
    return;
  }

  grass->modelHeight = grass->model->bounds.maxs.z;
  grass->top = self->origin.z;

  grass->unitsPerMetre = cgi.EntityValue(self->def, "scale")->value ?: cgameUnitsPerMetre;
  grass->tileSize = GRASS_TILE_METRES * grass->unitsPerMetre;
  grass->radius = (cgi.EntityValue(self->def, "radius")->value ?: 150.f) * grass->unitsPerMetre;

  grass->spacing = cgi.EntityValue(self->def, "spacing")->value ?: 2.f;

  const Entity *heights = cgi.EntityValue(self->def, "height");
  grass->heights = (heights->parsed & ENTITY_VEC2) ? heights->vec2 : MakeVec2(.25f, .6f);

  const Entity *density = cgi.EntityValue(self->def, "density");
  grass->density = (density->parsed & ENTITY_FLOAT) ? density->value : 1.f;

  grass->seed = (uint64_t) cgi.EntityValue(self->def, "seed")->integer;

  const float slope = cgi.EntityValue(self->def, "max_slope")->value ?: 45.f;
  grass->steepest = cosf(Radians(slope)) - 1e-6f;

  // the green the tufts were painted before they were made grey, so that a map that names no colour
  // looks as it did
  const Entity *color = cgi.EntityValue(self->def, "color");
  grass->color = (color->parsed & ENTITY_VEC3) ? color->vec3 : MakeVec3(.44f, .58f, .33f);

  const Entity *mask = cgi.EntityValue(self->def, "mask");
  const Entity *colormap = cgi.EntityValue(self->def, "colormap");

  if ((mask->parsed | colormap->parsed) & ENTITY_STRING) {

    const Entity *size = cgi.EntityValue(self->def, "size");
    if (!(size->parsed & ENTITY_VEC2) || size->vec2.x <= 0.f || size->vec2.y <= 0.f) {
      Cg_Warn("%s @ %s has a mask or colormap but no size, the ground's extent it covers\n", self->clazz->classname, vtos(self->origin));
      grass->model = NULL;
      return;
    }

    grass->origin = Vec3_XY(self->origin);
    grass->size = size->vec2;
  }

  if (mask->parsed & ENTITY_STRING) {

    grass->mask = Cg_LoadMask(mask->string, Cg_MaskChannel(cgi.EntityValue(self->def, "channel")), self->data,
                              &grass->maskWidth, &grass->maskHeight);
    if (!grass->mask) {
      Cg_Warn("%s @ %s: Failed to load mask %s\n", self->clazz->classname, vtos(self->origin), mask->string);
      grass->model = NULL;
      return;
    }
  }

  // the colour map is shared by every grass that names it, as the three kinds of a meadow do
  if (colormap->parsed & ENTITY_STRING) {

    Str_Copy(grass->colormapName, colormap->string, sizeof(grass->colormapName));

    for (uint32_t i = 0; i < cgameEntities->count && !grass->colormap; i++) {
      const CGameEntity *ent = VectorElement(cgameEntities, CGameEntity, i);
      if (ent != self && ent->clazz == &cgameMiscGrass) {
        const CGameMiscGrass *other = ent->data;
        if (other->colormap && !Str_Compare(other->colormapName, grass->colormapName)) {
          grass->colormap = other->colormap;
          grass->colormapWidth = other->colormapWidth;
          grass->colormapHeight = other->colormapHeight;
        }
      }
    }

    if (!grass->colormap) {
      grass->colormap = Cg_LoadColorMap(grass->colormapName, self->data, &grass->colormapWidth, &grass->colormapHeight);
      if (!grass->colormap) {
        Cg_Warn("%s @ %s: Failed to load colormap %s\n", self->clazz->classname, vtos(self->origin), grass->colormapName);
        grass->model = NULL;
        return;
      }
    }
  }

  // enough slots for the tiles in range of the camera and of where it is going, and a few over
  const int32_t across = 2 * (int32_t) ceilf((grass->radius + grass->tileSize) / grass->tileSize) + 1;
  grass->numTiles = across * across + 2 * across;
  grass->tiles = cgi.LinkMalloc(grass->numTiles * sizeof(CGameGrassTile), self->data);

  grass->builtDensity = -1.f;
}

/**
 * @brief The client-side entity class descriptor for `misc_grass`, clumps of grass around the camera.
 */
const CGameEntityClass cgameMiscGrass = {
  .classname = "misc_grass",
  .Init = Cg_misc_grass_Init,
  .Think = Cg_misc_grass_Think,
  .dataSize = sizeof(CGameMiscGrass)
};

/**
 * @brief The `misc_sound` type.
 */
typedef struct {
  /**
   * @brief The play sample template.
   */
  SoundPlaySample play;
} CGameMiscSound;

/**
 * @brief Initializes a `misc_sound` entity by loading its sample and configuring play parameters.
 */
static void Cg_misc_sound_Init(CGameEntity *self) {

  self->hz = cgi.EntityValue(self->def, "hz")->value ?: 0.f;
  self->drift = cgi.EntityValue(self->def, "drift")->value ?: .3f;

  CGameMiscSound *sound = self->data;

  if (cgi.EntityValue(self->def, "sound")->parsed & ENTITY_STRING) {
    sound->play.sample = cgi.LoadSample(cgi.EntityValue(self->def, "sound")->string, ASSET_CONTEXT_SOUNDS);
  } else {
    Cg_Warn("%s @ %s has no sound specified\n", self->clazz->classname, vtos(self->origin));
  }

  sound->play.origin = self->origin;
  sound->play.flags = S_PLAY_AMBIENT;

  if (self->hz == 0.f) {
    sound->play.flags |= S_PLAY_LOOP | S_PLAY_FRAME;
  }

  sound->play.data = sound;
}

/**
 * @brief Plays the configured ambient sound sample for a `misc_sound` entity each frame.
 */
static void Cg_misc_sound_Think(CGameEntity *self) {

  const CGameMiscSound *sound = self->data;

  if (sound->play.sample) {
    Cg_AddSample(cgi.stage, &sound->play);
  }
}

/**
 * @brief The client-side entity class descriptor for the `misc_sound` ambient sound emitter.
 */
const CGameEntityClass cgameMiscSound = {
  .classname = "misc_sound",
  .Init = Cg_misc_sound_Init,
  .Think = Cg_misc_sound_Think,
  .dataSize = sizeof(CGameMiscSound)
};

/**
 * @brief The `misc_sparks` type.
 */
typedef struct {
  /**
   * @brief The sparks direction, configured by either key, or by target entity.
   */
  Vec3 dir;

  /**
   * @brief The count of sparks per emission.
   */
  int32_t count;
} CGameMiscSparks;

/**
 * @brief Initializes a `misc_sparks` entity by resolving its emission direction and spark count.
 */
static void Cg_misc_sparks_Init(CGameEntity *self) {

  self->hz = cgi.EntityValue(self->def, "hz")->value ?: .5f;
  self->drift = cgi.EntityValue(self->def, "drift")->value ?: 3.f;

  CGameMiscSparks *sparks = self->data;

  if (self->target) {
    const Vec3 targetOrigin = cgi.EntityValue(self->target, "origin")->vec3;
    sparks->dir = Vec3_Normalize(Vec3_Subtract(targetOrigin, self->origin));
  } else {
    if (cgi.EntityValue(self->def, "angle")->parsed & ENTITY_INTEGER) {
      const int32_t angle = cgi.EntityValue(self->def, "angle")->integer;
      if (angle == -1.f) {
        sparks->dir = Vec3_Up();
      } else if (angle == -2.f) {
        sparks->dir = Vec3_Down();
      } else {
        Vec3_Vectors(MakeVec3(0.f, angle, 0.f), &sparks->dir, NULL, NULL);
      }
    } else {
      sparks->dir = Vec3_Up();
    }
  }

  sparks->count = cgi.EntityValue(self->def, "count")->integer ?: 12;
}

/**
 * @brief Emits sparks from the entity's origin using the configured direction and count.
 */
static void Cg_misc_sparks_Think(CGameEntity *self) {

  const CGameMiscSparks *sparks = self->data;

  Cg_SparksEffect(self->origin, sparks->dir, sparks->count);
}

/**
 * @brief The client-side entity class descriptor for the `misc_sparks` spark emitter.
 */
const CGameEntityClass cgameMiscSparks = {
  .classname = "misc_sparks",
  .Init = Cg_misc_sparks_Init,
  .Think = Cg_misc_sparks_Think,
  .dataSize = sizeof(CGameMiscSparks)
};

/**
 * @brief The `misc_sprite` type.
 */
typedef struct {
  /**
   * @brief The sprite template instance.
   */
  CGameSprite sprite;

  /**
   * @brief The count of sprites to spawn per Think.
   */
  int32_t count;
} CGameMiscSprite;

/**
 * @brief Initializes a `misc_sprite` entity by loading the sprite and reading emission parameters.
 */
static void Cg_misc_sprite_Init(CGameEntity *self) {

  self->hz = cgi.EntityValue(self->def, "hz")->value ?: .5f;
  self->drift = cgi.EntityValue(self->def, "drift")->value ?: 3.f;

  CGameMiscSprite *sprite = self->data;

  sprite->count = cgi.EntityValue(self->def, "count")->integer ?: 1;

  const char *name = cgi.EntityValue(self->def, "sprite")->nullableString ?: "particle";
  sprite->sprite.image = cgi.LoadImage(va("sprites/%s", name), IMG_SPRITE);
  if (sprite->sprite.image == NULL) {
    sprite->sprite.image = cgi.LoadImage("sprites/particle", IMG_SPRITE);
    Cg_Warn("%s @ %s failed to load sprite %s\n",
         self->clazz->classname,
         vtos(self->origin),
         name);
  }

  sprite->sprite.origin = self->origin;

  if (self->target) {
    const Vec3 targetOrigin = cgi.EntityValue(self->target, "origin")->vec3;
    sprite->sprite.velocity = Vec3_Subtract(targetOrigin, self->origin);
  } else {
    sprite->sprite.velocity = cgi.EntityValue(self->def, "velocity")->vec3;
  }

  sprite->sprite.acceleration = cgi.EntityValue(self->def, "acceleration")->vec3;
  sprite->sprite.rotation = cgi.EntityValue(self->def, "rotation")->value;
  sprite->sprite.rotationVelocity = cgi.EntityValue(self->def, "rotation_velocity")->value;
  sprite->sprite.dir = cgi.EntityValue(self->def, "dir")->vec3;

  const Entity *color = cgi.EntityValue(self->def, "color");
  if (color->parsed & ENTITY_VEC3) {
    sprite->sprite.color = color->vec3;
  } else {
    sprite->sprite.color = MakeVec3(1.f, 1.f, 1.f);
  }

  const Entity *endColor = cgi.EntityValue(self->def, "end_color");
  if (endColor->parsed & ENTITY_VEC3) {
    sprite->sprite.endColor = endColor->vec3;
  } else {
    sprite->sprite.endColor = MakeVec3(0.f, 0.f, 0.f);
  }

  sprite->sprite.size = cgi.EntityValue(self->def, "size")->value ?: 1.f;
  sprite->sprite.sizeVelocity = cgi.EntityValue(self->def, "size_velocity")->value;
  sprite->sprite.sizeAcceleration = cgi.EntityValue(self->def, "size_acceleration")->value;
  sprite->sprite.width = cgi.EntityValue(self->def, "width")->value;
  sprite->sprite.height = cgi.EntityValue(self->def, "height")->value;
  sprite->sprite.bounce = cgi.EntityValue(self->def, "bounce")->value;
  sprite->sprite.lifetime = SECONDS_TO_MILLIS(cgi.EntityValue(self->def, "lifetime")->value ?: 10.f);
  sprite->sprite.lighting = cgi.EntityValue(self->def, "lighting")->value ?: 1.f;
}

/**
 * @brief Emits interpolated sprites between the entity and its team counterpart each frame.
 */
static void Cg_misc_sprite_Think(CGameEntity *self) {

  const CGameMiscSprite *this = self->data, *that = self->data;

  const CGameEntity *teammate = Cg_EntityForDefinition(self->team);
  if (teammate) {
    if (!Str_Compare(self->clazz->classname, teammate->clazz->classname)) {
      that = teammate->data;
    } else {
      Cg_Warn("Teammate is not %s\n", self->clazz->classname);
    }
  }

  if (this->sprite.media) {
    for (int32_t i = 0; i < this->count; i++) {

      CGameSprite s = this->sprite;

      if (Randomi() & 1) {
        s.media = that->sprite.media;
      }

      s.origin = Vec3_Mix(this->sprite.origin, that->sprite.origin, Randomf());
      s.velocity = Vec3_Mix(this->sprite.velocity, that->sprite.velocity, Randomf());
      s.acceleration = Vec3_Mix(this->sprite.acceleration, that->sprite.acceleration, Randomf());
      s.rotation = Mixf(this->sprite.rotation, that->sprite.rotation, Randomf());
      s.rotationVelocity = Mixf(this->sprite.rotationVelocity, that->sprite.rotationVelocity, Randomf());
      s.dir = Vec3_Mix(this->sprite.dir, that->sprite.dir, Randomf());
      s.color = Vec3_Mix(this->sprite.color, that->sprite.color, Randomf());
      s.endColor = Vec3_Mix(this->sprite.endColor, that->sprite.endColor, Randomf());
      s.size = Mixf(this->sprite.size, that->sprite.size, Randomf());
      s.width = Mixf(this->sprite.width, that->sprite.width, Randomf());
      s.height = Mixf(this->sprite.height, that->sprite.height, Randomf());
      s.sizeVelocity = Mixf(this->sprite.sizeVelocity, that->sprite.sizeVelocity, Randomf());
      s.sizeAcceleration = Mixf(this->sprite.sizeAcceleration, that->sprite.sizeAcceleration, Randomf());
      s.bounce = Mixf(this->sprite.bounce, that->sprite.bounce, Randomf());
      s.lighting = Mixf(this->sprite.lighting, that->sprite.lighting, Randomf());

      Cg_AddSprite(&s);
    }
  }
}

/**
 * @brief The client-side entity class descriptor for the `misc_sprite` configurable sprite emitter.
 */
const CGameEntityClass cgameMiscSprite = {
  .classname = "misc_sprite",
  .Init = Cg_misc_sprite_Init,
  .Think = Cg_misc_sprite_Think,
  .dataSize = sizeof(CGameMiscSprite)
};

/**
 * @brief Data struct holding velocity, size, count, and sound sample for a `misc_steam` entity.
 */
typedef struct {
  Vec3 velocity;
  float size;
  int32_t count;
  SoundSample *sample;
} CGameMiscSteam;

/**
 * @brief Initializes a `misc_steam` entity by resolving velocity, size, count, and optional sound.
 */
static void Cg_misc_steam_Init(CGameEntity *self) {

  CGameMiscSteam *steam = self->data;

  self->hz = cgi.EntityValue(self->def, "hz")->value ?: 30.f;
  self->drift = cgi.EntityValue(self->def, "drift")->value ?: .01f;

  if (self->target) {
    const Vec3 targetOrigin = cgi.EntityValue(self->target, "origin")->vec3;
    steam->velocity = Vec3_Subtract(targetOrigin, self->origin);
  } else {
    const Entity *velocity = cgi.EntityValue(self->def, "velocity");
    if (velocity->parsed & ENTITY_VEC3) {
      steam->velocity = velocity->vec3;
    } else {
      steam->velocity = MakeVec3(0.f, 0.f, 32.f);
    }
  }

  steam->size = cgi.EntityValue(self->def, "size")->value ?: 32.f;
  steam->count = cgi.EntityValue(self->def, "count")->integer ?: 1;

  const char *sound = cgi.EntityValue(self->def, "sound")->nullableString;
  if (sound) {
    if (Str_Compare(sound, "none")) {
      steam->sample = cgi.LoadSample(sound, ASSET_CONTEXT_SOUNDS);
    }
  } else {
    steam->sample = cgameMedia.sounds.steam;
  }
}

/**
 * @brief Emits steam puff sprites or a bubble trail and plays the steam loop sound each frame.
 */
static void Cg_misc_steam_Think(CGameEntity *self) {

  const CGameMiscSteam *steam = self->data;

  const Vec3 end = Vec3_Add(self->origin, steam->velocity);

  if (cgi.PointContents(end) & CONTENTS_MASK_LIQUID) {
    Cg_BubbleTrail(NULL, self->origin, end, 2.f);
    return;
  }

  for (int32_t i = 0; i < steam->count; i++) {
    if (!Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.steam,
      .origin = self->origin,
      .velocity = Vec3_Add(steam->velocity, Vec3_RandomRange(-2.f, 2.f)),
      .acceleration = Vec3_Add(Vec3_Scale(Vec3_Up(), 20.f), Vec3_RandomDir()),
      .lifetime = 6500 / (5.f + Randomf() * .5f),
      .rotation = Randomf(),
      .rotationVelocity = RandomRangef(-1.f, 1.f),
      .size = RandomRangef(.9f * steam->size, 1.1f * steam->size),
      .sizeVelocity = 10.f,
      .color = MakeVec3(.25f, .25f, .25f),
      .lighting = 0.5f,
    })) {
      break;
    };
  }

  if (steam->sample) {
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = steam->sample,
      .origin = self->origin,
      .flags = S_PLAY_AMBIENT | S_PLAY_LOOP | S_PLAY_FRAME,
      .data = self,
    });
  }
}

/**
 * @brief The client-side entity class descriptor for the `misc_steam` steam vent emitter.
 */
const CGameEntityClass cgameMiscSteam = {
  .classname = "misc_steam",
  .Init = Cg_misc_steam_Init,
  .Think = Cg_misc_steam_Think,
  .dataSize = sizeof(CGameMiscSteam)
};

/**
 * @brief The `misc_weather` type.
 */
typedef struct {
  /**
   * @brief The weather type bitmask.
   */
  int32_t weather;

  /**
   * @brief The sprite origins (xyz) and fall heights (w).
   */
  Vec4 *origins;

  /**
   * @brief The count of sprite origins.
   */
  int32_t numOrigins;

  /**
   * @brief The density multiplier.
   */
  float density;

  /**
   * @brief The count of active sprites.
   */
  int32_t numActive;

  /**
   * @brief The ambient sound sample.
   */
  SoundSample *sample;

  /**
   * @brief The last client time this emitter was visible.
   */
  uint32_t lastVisible;
} CGameWeather;

/**
 * @brief Initializes a `misc_weather` entity by reading weather type, sound, and brush spawn origins.
 */
static void Cg_misc_weather_Init(CGameEntity *self) {

  CGameWeather *weather = self->data;

  const char *type = cgi.EntityValue(self->def, "weather")->nullableString;
  if (type) {
    if (Str_Find(type, "rain")) {
      weather->weather |= WEATHER_RAIN;
    }
    if (Str_Find(type, "snow")) {
      weather->weather |= WEATHER_SNOW;
    }
    if (Str_Find(type, "ash")) {
      weather->weather |= WEATHER_ASH;
    }
  }

  if (!weather->weather) {
    weather->weather = WEATHER_RAIN;
  }

  const char *sound = cgi.EntityValue(self->def, "sound")->nullableString;
  if (sound) {
    if (Str_Compare(sound, "none")) {
      weather->sample = cgi.LoadSample(sound, ASSET_CONTEXT_SOUNDS);
    }
  } else {
    if (weather->weather & WEATHER_RAIN) {
      weather->sample = cgameMedia.sounds.rain;
    } else if (weather->weather & WEATHER_SNOW) {
      weather->sample = cgameMedia.sounds.snow;
    } else if (weather->weather & WEATHER_ASH) {
      weather->sample = cgameMedia.sounds.ash;
    }
  }

  weather->density = cgi.EntityValue(self->def, "density")->value ?: 1.f;

  if (weather->weather & WEATHER_RAIN) {
    self->hz = cgi.EntityValue(self->def, "hz")->value ?: 30.f;
  } else {
    self->hz = cgi.EntityValue(self->def, "hz")->value ?: 10.f;
  }

  self->bounds = Box3_Null();

  const CollisionBsp *bsp = cgi.WorldModel()->bsp->collision;
  const Entity *brushDef = self->id < bsp->numEntities ? bsp->entities[self->id] : self->def;
  Vector *brushes = cgi.EntityBrushes(brushDef);
  for (size_t i = 0; i < brushes->count; i++) {

    const CollisionBrush *brush = VectorValue(brushes, CollisionBrush *, i);
    self->bounds = Box3_Union(self->bounds, brush->bounds);

    const Vec3 brushSize = Box3_Size(brush->bounds);

    // Grid spacing derived from XY footprint and density, independent of brush height
    const float spacing = powf(brushSize.x * brushSize.y, 0.25f) / sqrtf(weather->density);
    const int32_t numCols = Maxi((int32_t) (brushSize.x / spacing), 1);
    const int32_t numRows = Maxi((int32_t) (brushSize.y / spacing), 1);
    const float dx = brushSize.x / numCols;
    const float dy = brushSize.y / numRows;

    if (weather->origins) {
      weather->origins = cgi.Realloc(weather->origins, (weather->numOrigins + numCols * numRows) * sizeof(Vec4));
    } else {
      weather->origins = cgi.LinkMalloc(numCols * numRows * sizeof(Vec4), weather);
    }

    for (int32_t row = 0; row < numRows; row++) {
      for (int32_t col = 0; col < numCols; col++) {

        const float x = brush->bounds.mins.x + (col + 0.5f) * dx;
        const float y = brush->bounds.mins.y + (row + 0.5f) * dy;

        for (float z = brush->bounds.maxs.z; z >= brush->bounds.mins.z; z -= 1.f) {
          if (cgi.PointInsideBrush(MakeVec3(x, y, z), brush)) {
            weather->origins[weather->numOrigins++] = MakeVec4(x, y, z, 0.f);
            break;
          }
        }
      }
    }
  }

  release(brushes);
}

/**
 * @brief Think callback that decrements the active weather sprite count when a sprite expires.
 */
static void Cg_misc_weather_SpriteThink(CGameSprite *sprite, float life, float delta) {

  CGameWeather *weather = sprite->data;

  if (life >= 1.f) {
    weather->numActive--;
  }
}

/**
 * @brief Spawns one weather sprite and optionally backdates it for visibility catch-up.
 */
static CGameSprite *Cg_misc_weather_SpawnSprite(CGameEntity *self, CGameWeather *weather, uint32_t ageMsec) {

  const int32_t index = RandomRangei(0, weather->numOrigins);
  Vec4 *origin = &weather->origins[index];
  Vec3 pos = MakeVec3(origin->x, origin->y, origin->z);

  if (origin->w == 0.f) {
    const Vec3 end = MakeVec3(pos.x, pos.y, pos.z - MAX_WORLD_AXIAL);
    const CollisionTrace trace = cgi.Trace(pos, end, Box3_Zero(), NULL, CONTENTS_SOLID);
    origin->w = pos.z - trace.end.z;
    self->bounds = Box3_Append(self->bounds, trace.end);
  }

  float height = origin->w;

  // Distribute spawn origins randomly along the vertical axis to avoid "sheet" effect.
  const float verticalOffset = Randomf() * origin->w;
  pos.z -= verticalOffset;
  height = origin->w - verticalOffset;

  CGameSprite s = {
    .origin = pos,
    .Think = Cg_misc_weather_SpriteThink,
    .data = weather,
    .flags = SPRITE_DATA_NO_FREE,
  };

  if (weather->weather & WEATHER_RAIN) {
    s.atlasImage = cgameMedia.sprites.rain;
    s.color = MakeVec3(1.f, 1.f, 1.f);
    s.size = 32.f;
    s.velocity = Vec3_Subtract(Vec3_RandomRange(-2.f, 2.f), MakeVec3(0.f, 0.f, 800.f));
    s.axis = SPRITE_AXIS_X | SPRITE_AXIS_Y;
    s.lifetime = 1000.f * Maxf(height - s.size, 0.f) / 800.f * RandomRangef(.8f, 1.2f);
    s.lighting = 1.f;

    // Suppress splash bursts for catch-up sprites; they should appear already in-flight.
    if (!ageMsec && Randomf() > .8f) {
      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.waterRing,
        .lifetime = 300,
        .origin = MakeVec3(pos.x, pos.y, pos.z - height + 2.f),
        .size = 4.f,
        .sizeVelocity = 4.f * 6.f,
        .rotation = RandomRadian(),
        .dir = Vec3_Up(),
        .color = MakeVec3(1.f, 1.f, 1.f),
        .lighting = 1.f
      });
    }
  } else if (weather->weather & WEATHER_SNOW) {
    s.atlasImage = cgameMedia.sprites.snow;
    s.color = MakeVec3(1.f, 1.f, 1.f);
    s.size = 4.f;
    s.velocity = Vec3_Subtract(Vec3_RandomRange(-12.f, 12.f), MakeVec3(0.f, 0.f, 120.f));
    s.acceleration = Vec3_RandomRange(-12.f, 12.f);
    s.lifetime = 1000.f * height / 120.f * RandomRangef(.8f, 1.2f);
  } else if (weather->weather & WEATHER_ASH) {
    const float color = RandomRangef(0.25f, 0.75f);
    s.atlasImage = cgameMedia.sprites.ash;
    s.color = MakeVec3(color, color, color);
    s.size = RandomRangef(1.f, 3.f);
    s.velocity = Vec3_Subtract(Vec3_RandomRange(-12.f, 12.f), MakeVec3(0.f, 0.f, 25.f));
    s.acceleration = Vec3_RandomRange(-12.f, 12.f);
    s.rotation = RandomRadian();
    s.lifetime = 1000.f * height / 25.f * RandomRangef(.8f, 1.2f);
  }

  CGameSprite *emitted = Cg_AddSprite(&s);
  if (!emitted) {
    return NULL;
  }

  if (ageMsec && emitted->lifetime > 1) {
    ageMsec = (uint32_t) Minui64(ageMsec, emitted->lifetime - 1);
    emitted->time -= ageMsec;
    emitted->timestamp -= ageMsec;
  }

  weather->numActive++;
  return emitted;
}

/**
 * @brief Edit callback that purges all live sprites referencing this entity's data.
 */
static void Cg_misc_weather_Free(CGameEntity *self) {
  Cg_FreeSpritesByData(self->data);
  ((CGameWeather *)self->data)->lastVisible = 0;
}

static void Cg_misc_weather_Think(CGameEntity *self) {

  if (!cg_addWeather->value) {
    return;
  }

  CGameWeather *weather = self->data;

  const uint32_t now = cgi.client->unclampedTime;
  if (weather->sample) {
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = weather->sample,
      .flags = S_PLAY_AMBIENT | S_PLAY_LOOP | S_PLAY_FRAME,
      .entity = Cg_Self()
    });
  }

  uint32_t hiddenMsec = 0;
  if (weather->lastVisible) {
    const uint32_t elapsed = now - weather->lastVisible;
    const uint32_t gapThreshold = (uint32_t) Maxui64(cgi.client->worldMsec * 2u, 64u);
    if (elapsed > gapThreshold) {
      hiddenMsec = elapsed;
    }
  }

  while (weather->numActive < weather->numOrigins * cg_addWeather->value) {
    uint32_t ageMsec = 0;
    if (hiddenMsec) {
      const uint32_t maxAge = (uint32_t) Minui64(hiddenMsec, 1500u);
      const uint32_t minAge = (uint32_t) Minui64(maxAge, maxAge / 10);
      ageMsec = RandomRangeu(minAge, maxAge + 1);
    }

    if (!Cg_misc_weather_SpawnSprite(self, weather, ageMsec)) {
      break;
    }
  }

  weather->lastVisible = now;
}

/**
 * @brief The client-side entity class descriptor for the `misc_weather` ambient weather system.
 */
const CGameEntityClass cgameMiscWeather = {
  .classname = "misc_weather",
  .Init = Cg_misc_weather_Init,
  .Free = Cg_misc_weather_Free,
  .Think = Cg_misc_weather_Think,
  .dataSize = sizeof(CGameWeather)
};
