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
#include "r_local.h"

Quetoo quetoo;

Cvar *developer;
Cvar *editor;

static Cvar instances = { .integer = 1, .value = 1.f };
static Cvar entityDistance;
static Cvar alphaTest = { .integer = 1, .value = 1.f };
static Cvar lightingDistance = { .integer = 2048, .value = 2048.f };
static Cvar shadows = { .integer = 1, .value = 1.f };

static Cvar *previousInstances, *previousEntityDistance, *previousAlphaTest, *previousLightingDistance, *previousShadows;

/**
 * @brief Setup fixture.
 */
void setup(void) {
  static Cvar nullCvar;

  developer = &nullCvar;
  editor = &nullCvar;

  Mem_Init();

  previousInstances = r_instances;
  previousEntityDistance = r_entityDistance;

  instances = (Cvar) { .integer = 1, .value = 1.f };
  entityDistance = (Cvar) { 0 };

  previousAlphaTest = r_alphaTest;
  previousLightingDistance = r_lightingDistance;
  previousShadows = r_shadows;

  r_instances = &instances;
  r_entityDistance = &entityDistance;
  r_alphaTest = &alphaTest;
  r_lightingDistance = &lightingDistance;
  r_shadows = &shadows;

  R_InitMedia();
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {

  R_ShutdownMedia();

  r_instances = previousInstances;
  r_entityDistance = previousEntityDistance;
  r_alphaTest = previousAlphaTest;
  r_lightingDistance = previousLightingDistance;
  r_shadows = previousShadows;

  Mem_Shutdown();
}

START_TEST(check_R_InstanceBounds) {
  Box3 bounds;
  float maxScale;

  R_InstanceBounds(NULL, 0, &bounds, &maxScale);
  ck_assert(Box3_IsNull(bounds));
  ck_assert_float_eq(0.f, maxScale);

  const RenderInstance one = { .origin = MakeVec3(1.f, 2.f, 3.f), .scale = 1.5f };
  R_InstanceBounds(&one, 1, &bounds, &maxScale);
  ck_assert(Vec3_Equal(bounds.mins, one.origin));
  ck_assert(Vec3_Equal(bounds.maxs, one.origin));
  ck_assert_float_eq(1.5f, maxScale);

  // the bounds are of the origins, which an instance's angles do not move, and its scale is not
  // among them but is the greatest
  const RenderInstance many[] = {
    { .origin = MakeVec3(-10.f, 4.f, 0.f), .angles = MakeVec3(10.f, 20.f, 30.f), .scale = 1.f },
    { .origin = MakeVec3(25.f, -8.f, 7.f), .angles = MakeVec3(0.f, 90.f, 0.f), .scale = 3.f },
    { .origin = MakeVec3(0.f, 0.f, -2.f), .scale = 2.f },
  };

  R_InstanceBounds(many, lengthof(many), &bounds, &maxScale);
  ck_assert(Vec3_Equal(bounds.mins, MakeVec3(-10.f, -8.f, -2.f)));
  ck_assert(Vec3_Equal(bounds.maxs, MakeVec3(25.f, 4.f, 7.f)));
  ck_assert_float_eq(3.f, maxScale);
} END_TEST

/**
 * @brief The matrix the instanced shaders build is the one an ordinary entity is drawn with, so that
 * the two draws agree. `instanceMatrix` in `instance.glsl` is `R_InstanceMatrix` term for term.
 */
START_TEST(check_R_InstanceMatrix) {
  const Vec3 angles[] = {
    MakeVec3(0.f, 0.f, 0.f),
    MakeVec3(0.f, 137.f, 0.f),
    MakeVec3(25.f, 0.f, 0.f),
    MakeVec3(25.f, -60.f, 0.f),
    MakeVec3(0.f, 45.f, 12.f),
    MakeVec3(-30.f, 200.f, 75.f),
  };

  for (size_t i = 0; i < lengthof(angles); i++) {
    const RenderInstance instance = {
      .origin = MakeVec3(100.f, -250.f, 33.f),
      .angles = angles[i],
      .scale = 1.75f,
    };

    const Mat4 expected = Mat4_FromRotationTranslationScale(instance.angles, instance.origin, instance.scale);
    const Mat4 actual = R_InstanceMatrix(&instance);

    for (int32_t r = 0; r < 4; r++) {
      for (int32_t c = 0; c < 4; c++) {
        ck_assert_float_eq_tol(expected.m[r][c], actual.m[r][c], 1e-4f);
      }
    }
  }
} END_TEST

/**
 * @brief Allocates a model, which has bounds and a mesh with an identity transform, and no GPU.
 */
static RenderModel *Test_Model(RenderMeshModel *mesh) {

  RenderModel *model = (RenderModel *) R_AllocMedia("models/check_r_instance/tris.obj", sizeof(RenderModel), R_MEDIA_MODEL);

  mesh->config.world.transform = Mat4_Identity();

  model->type = MODEL_MESH;
  model->mesh = mesh;
  model->bounds = MakeBox3(MakeVec3(-10.f, -10.f, 0.f), MakeVec3(10.f, 10.f, 50.f));

  R_RegisterMedia((RenderMedia *) model);
  return model;
}

/**
 * @brief Allocates a buffer of the instances, as `R_CreateInstanceBuffer` does but for the GPU.
 */
static RenderInstanceBuffer *Test_Buffer(const RenderInstance *in, int32_t count) {

  RenderInstanceBuffer *buffer = R_AllocInstanceBuffer(count);
  R_RegisterMedia((RenderMedia *) buffer);

  memcpy(buffer->instances, in, count * sizeof(RenderInstance));
  buffer->count = count;

  R_InstanceBounds(buffer->instances, buffer->count, &buffer->bounds, &buffer->maxScale);
  return buffer;
}

START_TEST(check_R_AddInstancedEntity) {
  RenderMeshModel mesh = { 0 };
  RenderModel *model = Test_Model(&mesh);

  const RenderInstance placements[] = {
    { .origin = MakeVec3(0.f, 0.f, 0.f), .angles = MakeVec3(30.f, 70.f, 15.f), .scale = 1.f, .color = Vec4_One() },
    { .origin = MakeVec3(1000.f, 0.f, 0.f), .angles = MakeVec3(0.f, 200.f, 0.f), .scale = 2.f, .color = Vec4_One() },
    { .origin = MakeVec3(0.f, -500.f, 300.f), .angles = MakeVec3(-45.f, 10.f, 80.f), .scale = .5f, .color = Vec4_One() },
  };

  RenderInstanceBuffer *buffer = Test_Buffer(placements, lengthof(placements));

  static RenderView view;
  memset(&view, 0, sizeof(view));
  view.origin = MakeVec3(900.f, 0.f, 0.f);

  RenderEntity ent = {
    .model = model,
    .instances = buffer,
    .origin = MakeVec3(7777.f, 7777.f, 7777.f),
    .scale = 9.f,
    .color = Vec4_One(),
    .effects = EF_SCENERY,
  };

  // the entity is the placements' alone: its own origin and scale are ignored, and every placed
  // model, whichever way it is turned, lies within its bounds
  RenderEntity *e = R_AddEntity(&view, &ent);
  ck_assert_ptr_nonnull(e);
  ck_assert_int_eq(1, view.numEntities);
  ck_assert_ptr_eq(buffer, e->instances);
  ck_assert(Mat4_Equal(Mat4_Identity(), e->matrix));
  ck_assert(Vec3_Equal(Box3_Center(buffer->bounds), e->origin));
  ck_assert_float_eq(0.f, e->dissolve);

  for (size_t i = 0; i < lengthof(placements); i++) {
    const Mat4 matrix = R_InstanceMatrix(&placements[i]);

    for (int32_t corner = 0; corner < 8; corner++) {
      const Vec3 point = MakeVec3((corner & 1) ? model->bounds.maxs.x : model->bounds.mins.x,
                                  (corner & 2) ? model->bounds.maxs.y : model->bounds.mins.y,
                                  (corner & 4) ? model->bounds.maxs.z : model->bounds.mins.z);
      const Vec3 world = Mat4_Transform(matrix, point);

      ck_assert_msg(Box3_ContainsPoint(Box3_Expand(e->absModelBounds, .01f), world),
                    "instance %zu corner %d escapes the bounds", i, corner);
    }
  }

  // scenery fades by `r_entityDistance` unless the entity says otherwise, and the view is inside
  // the bounds, whose nearest point is no distance at all
  entityDistance.value = 4096.f;
  e = R_AddEntity(&view, &ent);
  ck_assert_ptr_nonnull(e);
  ck_assert_float_eq(4096.f, e->fadeDistance);

  ent.fadeDistance = 100.f;
  e = R_AddEntity(&view, &ent);
  ck_assert_ptr_nonnull(e);
  ck_assert_float_eq(100.f, e->fadeDistance);

  // a view farther from the nearest point of the bounds than the fade sees none of it
  view.origin = MakeVec3(5000.f, 0.f, 0.f);
  const int32_t numEntities = view.numEntities;
  ck_assert_ptr_null(R_AddEntity(&view, &ent));
  ck_assert_int_eq(numEntities, view.numEntities);

  // an entity that does not fade, as the map's does not, is not culled by distance at all
  ent.effects = 0;
  ent.fadeDistance = 0.f;
  e = R_AddEntity(&view, &ent);
  ck_assert_ptr_nonnull(e);
  ck_assert_float_eq(0.f, e->fadeDistance);

  // with none, there is nothing to draw
  buffer->count = 0;
  ck_assert_ptr_null(R_AddEntity(&view, &ent));
  buffer->count = lengthof(placements);

  // and without a mesh model
  ent.model = NULL;
  ck_assert_ptr_null(R_AddEntity(&view, &ent));
  ent.model = model;

  // `r_instances 0` expands the placements into entities of their own, to compare the draws
  r_instances->integer = 0;

  view.numEntities = 0;
  e = R_AddEntity(&view, &ent);
  ck_assert_ptr_nonnull(e);
  ck_assert_int_eq(3, view.numEntities);

  for (int32_t i = 0; i < view.numEntities; i++) {
    const RenderEntity *single = &view.entities[i];
    ck_assert_ptr_null(single->instances);
    ck_assert(Vec3_Equal(placements[i].origin, single->origin));
    ck_assert_float_eq(placements[i].scale, single->scale);

    const Mat4 matrix = R_InstanceMatrix(&placements[i]);
    for (int32_t r = 0; r < 4; r++) {
      for (int32_t c = 0; c < 4; c++) {
        ck_assert_float_eq_tol(matrix.m[r][c], single->matrix.m[r][c], 1e-4f);
      }
    }
  }
} END_TEST

/**
 * @brief A light caches its shadow tile while its hash holds still, so the hash must change with
 * whatever an instanced caster draws: its buffer, the placements in it, and how many.
 */
START_TEST(check_R_InstanceShadowHash) {
  RenderMeshModel mesh = { 0 };
  RenderModel *model = Test_Model(&mesh);

  const RenderInstance placements[] = {
    { .origin = MakeVec3(0.f, 0.f, 0.f), .scale = 1.f, .color = Vec4_One() },
    { .origin = MakeVec3(100.f, 0.f, 0.f), .scale = 1.f, .color = Vec4_One() },
  };

  RenderInstanceBuffer *a = Test_Buffer(placements, lengthof(placements));
  RenderInstanceBuffer *b = Test_Buffer(placements, lengthof(placements));

  static RenderView view;
  memset(&view, 0, sizeof(view));

  static RenderDiagnostics diagnostics;
  renderDiagnostics = &diagnostics;

  RenderEntity ent = { .model = model, .instances = a, .scale = 1.f, .color = Vec4_One() };
  ck_assert_ptr_nonnull(R_AddEntity(&view, &ent));

  RenderLight light = { .origin = MakeVec3(50.f, 0.f, 20.f), .radius = 300.f };
  light.bounds = Box3_FromCenterRadius(light.origin, light.radius);

  R_UpdateLightEntities(&view, &light, 0);
  ck_assert_int_eq(1, light.numEntities);

  const uint64_t hash = light.hash;
  ck_assert_uint_ne(0, hash);

  R_UpdateLightEntities(&view, &light, 0);
  ck_assert_uint_eq(hash, light.hash);

  a->generation++;
  R_UpdateLightEntities(&view, &light, 0);
  ck_assert_uint_ne(hash, light.hash);

  const uint64_t last = light.hash;

  a->count--;
  R_UpdateLightEntities(&view, &light, 0);
  ck_assert_uint_ne(last, light.hash);
  a->count++;

  // another buffer of the same placements is another draw, and a refilled one cannot be mistaken for
  // the one it was
  a->generation--;
  view.numEntities = 0;
  ent.instances = b;
  ck_assert_ptr_nonnull(R_AddEntity(&view, &ent));
  R_UpdateLightEntities(&view, &light, 0);
  ck_assert_uint_ne(hash, light.hash);

  renderDiagnostics = NULL;
} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_r_instance");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_R_InstanceBounds);
  tcase_add_test(tcase, check_R_InstanceMatrix);
  tcase_add_test(tcase, check_R_AddInstancedEntity);
  tcase_add_test(tcase, check_R_InstanceShadowHash);

  Suite *suite = suite_create("check_r_instance");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
