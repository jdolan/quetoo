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

/**
 * @brief Dynamic light source accounting structure.
 */
static struct {
  /**
   * @brief The allocated lights.
   */
  List *allocated;

  /**
   * @brief The free lights.
   */
  List *free;
} module;

static CGameLight *Cg_PopLight(List *lights) {

  if (lights == NULL || lights->head == NULL) {
    return NULL;
  }

  ListNode *node = lights->head;
  CGameLight *light = node->element;

  $(lights, removeNode, node);

  return light;
}

/**
 * @brief Allocates a dynamic light source.
 */
static CGameLight *Cg_AllocLight(const CGameLight *in) {

  CGameLight *light = Cg_PopLight(module.free);
  if (light == NULL) {
    light = cgi.Malloc(sizeof(CGameLight), MEM_TAG_CGAME_LEVEL);
  }

  *light = *in;

  light->intensity = light->intensity ?: 1.f;

  light->time = cgi.client->unclampedTime;

  $(module.allocated, prepend, light);
  return light;
}

/**
 * @brief Frees the specified light source.
 */
static void Cg_FreeLight(CGameLight *light) {

  ListNode *node = $(module.allocated, nodeForElement, light);
  assert(node);

  $(module.allocated, removeNode, node);
  $(module.free, prepend, light);
}

/**
 * @brief Adds a dynamic light source to the current view if dynamic lights are enabled.
 */
void Cg_AddLight(const CGameLight *in) {

  if (!cg_addLights->value) {
    return;
  }

  Cg_AllocLight(in);
}

/**
 * @brief Applies light style animation to an intensity value.
 * @param intensity The base intensity.
 * @param style The style string (a-z, animated at 10Hz). May be empty.
 * @param drift A phase offset (0-1 fraction of the style cycle) to desynchronize instances.
 * @return The animated intensity.
 */
float Cg_AnimateLight(float intensity, const char *style, float drift) {

  if (style && *style) {
    const size_t len = Str_Length(style);
    const uint32_t phaseOffset = (uint32_t)(drift * len * 100);
    const uint32_t time = cgi.client->unclampedTime + phaseOffset;
    const uint32_t styleIndex = (time / 100) % len;
    const uint32_t styleTime = (time / 100) * 100;

    const float lerp = (time - styleTime) / 100.f;

    const float s = (style[(styleIndex + 0) % len] - 'a') / (float) ('z' - 'a');
    const float u = (style[(styleIndex + 1) % len] - 'a') / (float) ('z' - 'a');

    intensity *= Clampf(Mixf(s, u, lerp), FLT_EPSILON, 1.f);
  }

  return intensity;
}

/**
 * @brief Returns the intensity of a stage light, scaled by the stage pulse with the same formula
 * as the material shaders, so that the light and the glow stay in phase.
 */
float Cg_AnimateStageLight(const MaterialStage *stage) {

  float intensity = stage->light.intensity;

  if (stage->flags & STAGE_PULSE) {
    const float t = cgi.view->ticks * .001f;
    intensity *= (sinf(t * stage->pulse.hz * (float) M_PI) + 1.f) * .5f;
  }

  return intensity;
}

/**
 * @brief Resolves the model index for a BSP inline model string (e.g. `"*3"`).
 * @return The model index, or -1 if not found.
 */
static int32_t Cg_ResolveBspModel(const char *model) {

  for (int32_t i = 1; i < MAX_MODELS; i++) {
    if (!Str_Compare(cgi.client->configStrings[CS_MODELS + i], model)) {
      return i;
    }
  }

  return -1;
}

/**
 * @brief Adds all BSP light sources to the view.
 * @details For lights with a `targetEntity`, resolves the current world position of the
 * attached inline model entity each frame and adds the light as a dynamic (unshadowed) light.
 * @remarks A `common/origin` brush compiles the target's brushwork relative to that origin, and
 * leaves it on the entity as its `origin` key, so the light is carried as an offset from it. A
 * target without one has no `origin` key, leaving the offset as the light's own world position.
 * The offset rides the same transform the renderer builds for the target's brushwork, from the
 * interpolated origin and angles, so the light pivots with a train that turns its corners.
 */
static void Cg_AddBspLights(void) {

  RenderBspLight *l = cgi.WorldModel()->bsp->lights;
  for (int32_t i = 0; i < cgi.WorldModel()->bsp->numLights; i++, l++) {

    float intensity = Cg_AnimateLight(l->intensity ?: 1.f, l->style, l->drift);

    const MaterialStage *stage = l->material ? cgi.MaterialLightStage(l->material->def) : NULL;
    if (stage) {
      intensity = Cg_AnimateStageLight(stage);
    }

    if (l->targetEntity) {

      const char *model = cgi.EntityValue(l->targetEntity, "model")->nullableString;
      if (!model) {
        continue;
      }

      const int32_t model1 = Cg_ResolveBspModel(model);
      if (model1 == -1) {
        continue;
      }

      const Vec3 compiledOrigin = cgi.EntityValue(l->targetEntity, "origin")->vec3;
      const Vec3 offset = Vec3_Subtract(l->origin, compiledOrigin);

      Vec3 origin = l->origin;
      for (int32_t j = 0; j < MAX_ENTITIES; j++) {
        const ClientEntity *ent = &cgi.client->entities[j];
        if (ent->current.model1 == model1) {
          origin = Mat4_Transform(Mat4_FromRotationTranslationScale(ent->angles, ent->origin, 1.f), offset);
          break;
        }
      }

      cgi.AddLight(cgi.view, &(const RenderLight) {
        .origin = origin,
        .color = l->color,
        .radius = l->radius,
        .intensity = intensity,
        .bounds = Box3_FromCenterRadius(origin, l->radius),
      });
    } else {
      cgi.AddLight(cgi.view, &(const RenderLight) {
        .origin = l->origin,
        .color = l->color,
        .radius = l->radius,
        .intensity = intensity,
        .bounds = l->bounds,
        .bspLight = l,
      });
    }
  }
}

/**
 * @brief Adds all allocated dynamic lights to the current view, draining those that have decayed.
 */
void Cg_AddDynamicLights(void) {

  for (ListNode *node = module.allocated->head; node; ) {
    ListNode *next = node->next;

    CGameLight *light = node->element;

    const uint32_t age = cgi.client->unclampedTime - light->time;
    float intensity = light->intensity;
    if (light->decay) {
      intensity = Mixf(intensity, 0.f, age / (float) light->decay);
    }

    if (cg_addLights->value) {
      cgi.AddLight(cgi.view, &(const RenderLight) {
        .origin = light->origin,
        .color = light->color,
        .radius = light->radius,
        .intensity = intensity,
        .bounds = Box3_FromCenterRadius(light->origin, light->radius),
        .source = light->source,
        .flags = light->flags,
      });
    }

    if (age >= light->decay) {
      Cg_FreeLight(light);
    }

    node = next;
  }
}

/**
 * @brief A sun's color and intensity. It shines from the `light_sun` toward its target.
 */
typedef struct {
  Vec3 color;
  float intensity;
} CGameLightSun;

/**
 * @brief Initializes a `light_sun`, warning when it has no target to aim at, or when the map has
 * more suns than the renderer draws.
 */
static void Cg_light_sun_Init(CGameEntity *self) {

  CGameLightSun *sun = self->data;

  const Entity *color = cgi.EntityValue(self->def, "color");
  const Entity *intensity = cgi.EntityValue(self->def, "intensity");

  sun->color = (color->parsed & ENTITY_VEC3) ? color->vec3 : Vec3_One();
  sun->intensity = (intensity->parsed & ENTITY_FLOAT) ? intensity->value : 1.f;

  if (!self->target) {
    Cg_Warn("light_sun @ %s has no target, so it shines straight down\n", vtos(self->origin));
  }

  // the suns already loaded; this one is added after its initialization
  int32_t suns = 0;
  if (cgameEntities) {
    const CGameEntity *e = cgameEntities->elements;
    for (uint32_t i = 0; i < cgameEntities->count; i++, e++) {
      suns += e->clazz == &cgameLightSun;
    }
  }

  if (suns == MAX_DIRECTIONAL_LIGHTS) {
    Cg_Warn("light_sun @ %s is one too many: only the first %d suns shine\n", vtos(self->origin), MAX_DIRECTIONAL_LIGHTS);
  }
}

/**
 * @brief Adds a `light_sun`, a directional light shining from it toward its target, as a spotlight
 * is aimed. Its direction is read each frame, so moving its target in the editor turns it.
 */
static void Cg_light_sun_Think(CGameEntity *self) {

  const CGameLightSun *sun = self->data;

  Vec3 direction = Vec3_Down();
  if (self->target) {
    const Vec3 target = cgi.EntityValue(self->target, "origin")->vec3;
    if (!Vec3_Equal(target, self->origin)) {
      direction = Vec3_Normalize(Vec3_Subtract(target, self->origin));
    }
  }

  cgi.AddLight(cgi.view, &(const RenderLight) {
    .flags = R_LIGHT_DIRECTIONAL,
    .direction = direction,
    .color = sun->color,
    .intensity = sun->intensity,
  });
}

/**
 * @brief A sun: a directional light, which a map may have more than one of. It shines from itself
 * toward its target, typically an `info_null`, so that it is aimed in the editor.
 */
const CGameEntityClass cgameLightSun = {
  .classname = "light_sun",
  .Init = Cg_light_sun_Init,
  .Think = Cg_light_sun_Think,
  .dataSize = sizeof(CGameLightSun)
};

/**
 * @brief Adds all BSP and allocated dynamic lights to the current view. Suns are client-side
 * entities, and add themselves as they think.
 */
void Cg_AddLights(void) {

  Cg_AddBspLights();

  Cg_AddDynamicLights();
}

/**
 * @brief Initializes the allocated and free dynamic light queues.
 */
void Cg_InitLights(void) {

  memset(&module, 0, sizeof(module));

  module.allocated = $(alloc(List), init);
  module.free = $(alloc(List), init);
}

/**
 * @brief Frees all allocated and free dynamic light queue memory.
 */
void Cg_FreeLights(void) {

  if (module.allocated) {
    module.allocated->destroy = cgi.Free;
    module.allocated = release(module.allocated);
  }

  if (module.free) {
    module.free->destroy = cgi.Free;
    module.free = release(module.free);
  }
}
