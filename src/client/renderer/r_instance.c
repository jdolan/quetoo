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
 * @brief An instance as the GPU reads it, three float4s so that Metal, Vulkan and Direct3D agree on
 * its layout. These are the attributes at locations 9 to 11 of the instanced mesh shaders.
 */
typedef struct {
  Vec4 originScale;
  Vec4 angles;
  Vec4 color;
} RenderInstanceData;

static_assert(sizeof(RenderInstanceData) == RENDER_INSTANCE_DATA_SIZE, "RenderInstanceData must match instance.glsl");

static struct {
  /**
   * @brief The staging buffer of every upload, grown to the largest of them.
   */
  TransferBuffer *transferBuffer;

  /**
   * @brief The count of buffers created, which names them.
   */
  int32_t serial;
} module;

/**
 * @brief Packs the instances as the GPU reads them.
 */
static void R_PackInstances(RenderInstanceData *out, const RenderInstance *in, int32_t count) {

  for (int32_t i = 0; i < count; i++, in++, out++) {
    out->originScale = Vec3_ToVec4(in->origin, in->scale);
    out->angles = Vec3_ToVec4(in->angles, 0.f);
    out->color = in->color;
  }
}

/**
 * @brief Finds the bounds of the instances' origins, and their greatest scale.
 * @param bounds Receives the null bounds for no instances.
 * @param maxScale Receives 0 for no instances.
 */
void R_InstanceBounds(const RenderInstance *instances, int32_t count, Box3 *bounds, float *maxScale) {

  *bounds = Box3_Null();
  *maxScale = 0.f;

  const RenderInstance *in = instances;
  for (int32_t i = 0; i < count; i++, in++) {
    *bounds = Box3_Append(*bounds, in->origin);
    *maxScale = Maxf(*maxScale, in->scale);
  }
}

/**
 * @return The distance of the farthest corner of the entity's model, as its matrix places it, from
 * its origin, which no angle of an instance carries it beyond, before its scale.
 * @remarks The matrix is the model's own transform alone, with no instance's yet.
 */
float R_InstanceModelRadius(const RenderEntity *e) {

  const Box3 bounds = Mat4_TransformBounds(e->matrix, e->model->bounds);

  return Vec3_Length(MakeVec3(Maxf(fabsf(bounds.mins.x), fabsf(bounds.maxs.x)),
                              Maxf(fabsf(bounds.mins.y), fabsf(bounds.maxs.y)),
                              Maxf(fabsf(bounds.mins.z), fabsf(bounds.maxs.z))));
}

/**
 * @brief How many of its radii from its middle a wake reaches.
 * @remarks MUST match `WAKE_REACH` in `instance.glsl`.
 */
#define R_WAKE_REACH 3.f

/**
 * @return How the view's wind, and the wakes that reach the entity, lean its instances. One bends as a rod held at
 * its foot does, by the square of the height, so that the lean of its top is spread over the height of its model.
 */
RenderInstanceSway R_InstanceSway(const RenderView *view, const RenderEntity *e) {

  const RenderWind *w = &view->wind;
  const float height = Mat4_TransformBounds(e->matrix, e->model->bounds).maxs.z;

  if (e->sway.x <= 0.f || height <= 0.f || (w->speed <= 0.f && w->gust <= 0.f && !w->numWakes)) {
    return (RenderInstanceSway) { 0 };
  }

  RenderInstanceSway sway = {
    .wind = MakeVec4(w->direction.x, w->direction.y, w->speed, w->gust),
    .gusts = MakeVec4(w->waves, w->carried, w->age, e->sway.x / height),
  };

  int32_t numWakes = 0;

  const RenderWake *wake = w->wakes;
  for (int32_t i = 0; i < w->numWakes && numWakes < MAX_INSTANCE_WAKES; i++, wake++) {

    const Box3 bounds = Box3_Append(Box3_Append(Box3_Null(), wake->start), wake->end);
    const float reach = R_WAKE_REACH * Maxf(wake->startRadius, wake->endRadius);

    if (Box3_Intersects(e->absModelBounds, Box3_Expand(bounds, reach))) {
      sway.wakes[numWakes].start = Vec3_ToVec4(wake->start, wake->startRadius);
      sway.wakes[numWakes].end = Vec3_ToVec4(wake->end, wake->endRadius);
      sway.wakes[numWakes].direction = Vec3_ToVec4(wake->direction, wake->swirl);
      sway.wakes[numWakes].speed = MakeVec4(wake->startSpeed, wake->endSpeed, 0.f, 0.f);
      numWakes++;
    }
  }

  return sway;
}

/**
 * @return The matrix that places a model at the instance, as `instanceMatrix` does in
 * `instance.glsl`, whose terms these are, and so as `Mat4_FromRotationTranslationScale` does.
 */
Mat4 R_InstanceMatrix(const RenderInstance *instance) {

  const float s = instance->scale;
  const Vec3 a = Vec3_Scale(instance->angles, (float) (M_PI * 2.0 / 360.0));

  const float sp = sinf(a.x), cp = cosf(a.x);
  const float sy = sinf(a.y), cy = cosf(a.y);
  const float sr = sinf(a.z), cr = cosf(a.z);

  return Mat4_FromRows(
    MakeVec4((cp * cy) * s, (cp * sy) * s, (-sp) * s, 0.f),
    MakeVec4((sr * sp * cy - cr * sy) * s, (sr * sp * sy + cr * cy) * s, (sr * cp) * s, 0.f),
    MakeVec4((cr * sp * cy + sr * sy) * s, (cr * sp * sy - sr * cy) * s, (cr * cp) * s, 0.f),
    Vec3_ToVec4(instance->origin, 1.f)
  );
}

/**
 * @brief Releases the buffer's GPU buffer and the placements it keeps.
 */
static void R_FreeInstanceBuffer_release(RenderMedia *self) {

  RenderInstanceBuffer *buffer = (RenderInstanceBuffer *) self;

  buffer->buffer = release(buffer->buffer);

  if (buffer->instances) {
    Mem_Free(buffer->instances);
    buffer->instances = NULL;
  }
}

/**
 * @brief Allocates an empty buffer with room for the capacity, without a GPU buffer, which
 * `R_CreateInstanceBuffer` makes, and registers nothing.
 */
RenderInstanceBuffer *R_AllocInstanceBuffer(int32_t capacity) {

  assert(capacity > 0);

  RenderInstanceBuffer *buffer = (RenderInstanceBuffer *) R_AllocMedia(va("instances/%d", module.serial++),
                                                                       sizeof(RenderInstanceBuffer),
                                                                       R_MEDIA_INSTANCES);
  buffer->media.Free = R_FreeInstanceBuffer_release;

  buffer->capacity = capacity;
  buffer->instances = Mem_TagMalloc(capacity * sizeof(RenderInstance), MEM_TAG_RENDERER);
  buffer->bounds = Box3_Null();

  return buffer;
}

/**
 * @brief Creates the buffer's GPU buffer, from its placements.
 */
static void R_CreateInstanceGpuBuffer(RenderInstanceBuffer *buffer) {

  RenderInstanceData *data = Mem_TagMalloc(buffer->capacity * sizeof(RenderInstanceData), MEM_TAG_RENDERER);

  R_PackInstances(data, buffer->instances, buffer->count);

  buffer->buffer = $(renderContext.device, createBufferWithConstMem, SDL_GPU_BUFFERUSAGE_VERTEX,
                     data, buffer->capacity * sizeof(RenderInstanceData));

  Mem_Free(data);

  buffer->dirty = false;
}

/**
 * @brief Creates a buffer of the instances, or, for no instances, of room for the count.
 * @details The buffer is registered with the media of the loading pass in progress, or of the level
 * if none is, and is freed as the next level loads, or at once by `R_FreeInstanceBuffer`.
 */
RenderInstanceBuffer *R_CreateInstanceBuffer(const RenderInstance *instances, int32_t count) {

  if (count < 0) {
    Com_Error(ERROR_DROP, "Invalid instance count %d\n", count);
  }

  RenderInstanceBuffer *buffer = R_AllocInstanceBuffer(Maxi(count, 1));

  if (instances) {
    memcpy(buffer->instances, instances, count * sizeof(RenderInstance));
    buffer->count = count;

    R_InstanceBounds(buffer->instances, buffer->count, &buffer->bounds, &buffer->maxScale);
  }

  R_RegisterMedia((RenderMedia *) buffer);

  R_CreateInstanceGpuBuffer(buffer);

  return buffer;
}

/**
 * @brief Replaces the buffer's instances, growing it if they do not fit.
 * @details The GPU buffer follows in the copy pass of the next frame that draws it. It is cycled
 * there, so that frames still in flight draw what they were given.
 */
void R_UpdateInstanceBuffer(RenderInstanceBuffer *buffer, const RenderInstance *instances, int32_t count) {

  assert(buffer);
  assert(instances || !count);

  if (count < 0) {
    Com_Error(ERROR_DROP, "Invalid instance count %d\n", count);
  }

  const bool grow = count > buffer->capacity;

  if (grow) {
    RenderInstance *grown = Mem_TagMalloc(count * sizeof(RenderInstance), MEM_TAG_RENDERER);
    memcpy(grown, instances, count * sizeof(RenderInstance));

    Mem_Free(buffer->instances);
    buffer->instances = grown;
    buffer->capacity = count;
  } else if (count) {
    memmove(buffer->instances, instances, count * sizeof(RenderInstance));
  }

  buffer->count = count;

  R_InstanceBounds(buffer->instances, buffer->count, &buffer->bounds, &buffer->maxScale);

  buffer->generation++;

  if (grow) {
    buffer->buffer = release(buffer->buffer);
    R_CreateInstanceGpuBuffer(buffer);
  } else {
    buffer->dirty = true;
  }
}

/**
 * @brief Frees the buffer at once. Releasing its GPU buffer only queues its destruction, which the
 * backend carries out once no submitted frame reads it.
 */
void R_FreeInstanceBuffer(RenderInstanceBuffer *buffer) {

  assert(buffer);

  R_FreeMedia((RenderMedia *) buffer);
}

/**
 * @brief Uploads the buffer's placements, if they changed since they were last.
 * @details The upload cycles the GPU buffer: if a frame in flight, or one recorded but not yet
 * submitted, reads it, the backend (Metal and Vulkan alike) writes a second copy beside it, and
 * those frames read the first. The previous contents are then undefined, which is why every
 * placement is written, and why the transfer buffer cycles too.
 */
void R_UploadInstanceBuffer(RenderInstanceBuffer *buffer, CopyPass *pass) {

  if (!buffer->dirty) {
    return;
  }

  buffer->dirty = false;

  if (!buffer->count) {
    return;
  }

  const Uint32 size = buffer->count * sizeof(RenderInstanceData);

  if (!module.transferBuffer || module.transferBuffer->size < size) {
    release(module.transferBuffer);

    module.transferBuffer = $(renderContext.device, createTransferBuffer, &(SDL_GPUTransferBufferCreateInfo) {
      .usage = SDL_GPU_TRANSFERBUFFERUSAGE_UPLOAD,
      .size = (size + 0xffff) & ~0xffffu,
    });
  }

  RenderInstanceData *data = $(module.transferBuffer, map, true);
  R_PackInstances(data, buffer->instances, buffer->count);
  $(module.transferBuffer, unmap);

  $(pass, uploadBuffer,
    &(SDL_GPUTransferBufferLocation) { .transfer_buffer = module.transferBuffer->buffer },
    &(SDL_GPUBufferRegion) { .buffer = buffer->buffer->buffer, .size = size },
    true);
}

/**
 * @brief Releases the staging buffer.
 */
void R_ShutdownInstances(void) {
  module.transferBuffer = release(module.transferBuffer);
}
