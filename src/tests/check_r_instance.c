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

static TestCvarStub alphaTest, lightingDistance, shadows, fog, horizonDistance;

/**
 * @brief Setup fixture.
 */
void setup(void) {
  static Cvar nullCvar;

  developer = &nullCvar;
  editor = &nullCvar;

  Mem_Init();

  Test_StubCvar(&alphaTest, &r_alphaTest, 1.f);
  Test_StubCvar(&lightingDistance, &r_lightingDistance, 2048.f);
  Test_StubCvar(&shadows, &r_shadows, 1.f);
  Test_StubCvar(&fog, &r_fog, 1.f);
  Test_StubCvar(&horizonDistance, &r_horizonDistance, -1.f);

  R_InitMedia();
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {

  R_ShutdownMedia();

  Test_RestoreCvar(&alphaTest);
  Test_RestoreCvar(&lightingDistance);
  Test_RestoreCvar(&shadows);
  Test_RestoreCvar(&fog);
  Test_RestoreCvar(&horizonDistance);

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

  // an entity fades by its own distance, which the client game sets, and the view is inside the
  // bounds, whose nearest point is no distance at all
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

  // each placement is where an entity of its own, placed the same, would be drawn
  for (int32_t i = 0; i < (int32_t) lengthof(placements); i++) {

    RenderEntity alone = ent;
    alone.instances = NULL;
    alone.fadeDistance = 0.f;
    alone.origin = placements[i].origin;
    alone.angles = placements[i].angles;
    alone.scale = placements[i].scale;

    view.numEntities = 0;
    const RenderEntity *single = R_AddEntity(&view, &alone);
    ck_assert_ptr_nonnull(single);

    const Mat4 matrix = R_InstanceMatrix(&placements[i]);
    for (int32_t r = 0; r < 4; r++) {
      for (int32_t c = 0; c < 4; c++) {
        ck_assert_float_eq_tol(matrix.m[r][c], single->matrix.m[r][c], 1e-4f);
      }
    }
  }
} END_TEST

/**
 * @brief An entity of its own fades by its own distance, which the client game sets: solid but for a
 * share of its pixels over the last eighth of it, and not drawn beyond it. One that sets none, as an
 * aircraft or a player does, is drawn at any distance.
 */
START_TEST(check_R_AddEntityFade) {
  RenderMeshModel mesh = { 0 };
  RenderModel *model = Test_Model(&mesh);

  static RenderView view;
  memset(&view, 0, sizeof(view));

  RenderEntity ent = {
    .model = model,
    .scale = 1.f,
    .color = Vec4_One(),
  };

  // no fade: drawn however far away, and solid
  view.origin = MakeVec3(1000000.f, 0.f, 0.f);
  RenderEntity *e = R_AddEntity(&view, &ent);
  ck_assert_ptr_nonnull(e);
  ck_assert_float_eq(0.f, e->dissolve);

  ent.fadeDistance = 1000.f;

  // nearer than the last eighth, solid
  view.origin = MakeVec3(500.f, 0.f, 0.f);
  e = R_AddEntity(&view, &ent);
  ck_assert_ptr_nonnull(e);
  ck_assert_float_eq(0.f, e->dissolve);

  // within it, dissolving: 950 is 75 of the 125 into it
  view.origin = MakeVec3(950.f, 0.f, 0.f);
  e = R_AddEntity(&view, &ent);
  ck_assert_ptr_nonnull(e);
  ck_assert_float_eq_tol(.6f, e->dissolve, 1e-4f);

  // at the distance and beyond, not added at all, so that no pass draws it or its shadow
  const int32_t numEntities = view.numEntities;

  view.origin = MakeVec3(1000.f, 0.f, 0.f);
  ck_assert_ptr_null(R_AddEntity(&view, &ent));

  view.origin = MakeVec3(5000.f, 0.f, 0.f);
  ck_assert_ptr_null(R_AddEntity(&view, &ent));

  ck_assert_int_eq(numEntities, view.numEntities);
} END_TEST

/**
 * @brief An entity wholly past the view's horizon, where the draw would cull it, is not added, and takes no room in the
 * view, nor casts a shadow. What the draw never culls is added however far it is.
 */
START_TEST(check_R_AddEntityHorizon) {
  RenderMeshModel mesh = { 0 };
  RenderModel *model = Test_Model(&mesh);

  static RenderView view;
  memset(&view, 0, sizeof(view));
  view.type = VIEW_MAIN;
  view.fogHorizon = MakeVec2(4096.f, 8192.f);

  RenderEntity ent = {
    .model = model,
    .scale = 1.f,
    .color = Vec4_One(),
    .effects = EF_NO_SHADOW,
  };

  // within the horizon, added; wholly past it, not, and the view keeps its room
  ent.origin = MakeVec3(8000.f, 0.f, 0.f);
  const RenderEntity *within = R_AddEntity(&view, &ent);
  ck_assert_ptr_nonnull(within);

  const int32_t numEntities = view.numEntities;
  ent.origin = MakeVec3(9000.f, 0.f, 0.f);
  ck_assert_ptr_null(R_AddEntity(&view, &ent));
  ck_assert_int_eq(numEntities, view.numEntities);

  // the instances of one entity, all of them past it
  const RenderInstance placements[] = {
    { .origin = MakeVec3(9000.f, 0.f, 0.f), .scale = 1.f, .color = Vec4_One() },
    { .origin = MakeVec3(9500.f, 500.f, 0.f), .scale = 1.f, .color = Vec4_One() },
  };
  RenderEntity instanced = ent;
  instanced.instances = Test_Buffer(placements, lengthof(placements));
  ck_assert_ptr_null(R_AddEntity(&view, &instanced));

  // with fog that r_fog thins, the world beyond still shows, and so does it
  r_fog->value = .5f;
  ck_assert_ptr_nonnull(R_AddEntity(&view, &ent));
  r_fog->value = 1.f;

  // with no horizon, at any distance, as in every map of Quetoo's
  view.fogHorizon = Vec2_Zero();
  ck_assert_ptr_nonnull(R_AddEntity(&view, &ent));
  view.fogHorizon = MakeVec2(4096.f, 8192.f);

  // what the draw never culls: a child, which goes with its parent, the view's own, and a player model view's
  ent.parent = within;
  ck_assert_ptr_nonnull(R_AddEntity(&view, &ent));
  ent.parent = NULL;

  ent.effects = EF_NO_SHADOW | EF_SELF;
  ck_assert_ptr_nonnull(R_AddEntity(&view, &ent));
  ent.effects = EF_NO_SHADOW;

  view.type = VIEW_PLAYER_MODEL;
  ck_assert_ptr_nonnull(R_AddEntity(&view, &ent));
  view.type = VIEW_MAIN;

  // one that casts a shadow is no different: its shadow falls where the horizon hides the land as well
  ent.effects = 0;
  ck_assert_ptr_null(R_AddEntity(&view, &ent));
} END_TEST

static char warned[MAX_PRINT_MSG];
static int32_t numWarned;

/**
 * @brief Catches the warnings, to count them and read the last.
 */
static void Test_Warn(const char *msg) {
  Str_Copy(warned, msg, sizeof(warned));
  numWarned++;
}

/**
 * @brief A full view refuses what more it is offered, and tells of it at the next frame, with how many: once a level,
 * since a view at the edge of full fits and fills by turns. What the horizon hides is not refused, and not counted.
 */
START_TEST(check_R_AddEntityFull) {
  RenderMeshModel mesh = { 0 };
  RenderModel *model = Test_Model(&mesh);

  RenderMeshModel ground = { 0 };
  RenderModel *world = Test_Model(&ground);
  renderModels.world = world;

  quetoo.Warn = Test_Warn;

  static RenderView view;
  memset(&view, 0, sizeof(view));
  view.type = VIEW_MAIN;
  view.fogHorizon = MakeVec2(4096.f, 8192.f);

  const RenderEntity ent = {
    .model = model,
    .scale = 1.f,
    .color = Vec4_One(),
    .effects = EF_NO_SHADOW,
  };

  RenderEntity beyond = ent;
  beyond.origin = MakeVec3(9000.f, 0.f, 0.f);

  for (int32_t i = 0; i < MAX_VIEW_ENTITIES; i++) {
    ck_assert_ptr_nonnull(R_AddEntity(&view, &ent));
  }

  for (int32_t i = 0; i < 3; i++) {
    ck_assert_ptr_null(R_AddEntity(&view, &ent));
  }
  ck_assert_ptr_null(R_AddEntity(&view, &beyond));
  ck_assert_int_eq(MAX_VIEW_ENTITIES, view.numEntities);

  // nothing is told of as it is refused, but once, at the next frame
  ck_assert_int_eq(0, numWarned);

  R_InitViewEntities(&view);
  ck_assert_int_eq(0, view.numEntities);
  ck_assert_int_eq(1, numWarned);
  ck_assert_ptr_nonnull(strstr(warned, "MAX_VIEW_ENTITIES: 3 entities not drawn"));

  // full again in the same level, it says nothing more
  for (int32_t i = 0; i < MAX_VIEW_ENTITIES + 2; i++) {
    R_AddEntity(&view, &ent);
  }
  R_InitViewEntities(&view);
  ck_assert_int_eq(1, numWarned);

  // a frame that fits tells of nothing
  R_AddEntity(&view, &ent);
  R_InitViewEntities(&view);
  ck_assert_int_eq(1, numWarned);

  // in the next level, it is told of again
  world->media.seed++;
  for (int32_t i = 0; i < MAX_VIEW_ENTITIES + 5; i++) {
    R_AddEntity(&view, &ent);
  }
  R_InitViewEntities(&view);
  ck_assert_int_eq(2, numWarned);
  ck_assert_ptr_nonnull(strstr(warned, "MAX_VIEW_ENTITIES: 5 entities not drawn"));

  quetoo.Warn = NULL;
  renderModels.world = NULL;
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
 * @brief The view's rotation is its axes', wherever the view is: it is not the direction to a point a
 * unit ahead of it, rounded to the floats about it.
 */
START_TEST(check_R_ViewMatrix) {

  static RenderView view;
  memset(&view, 0, sizeof(view));
  Vec3_Vectors(MakeVec3(-12.3f, 31.7f, 23.9f), &view.forward, &view.right, &view.up);

  const Mat4 atOrigin = R_ViewMatrix(&view);

  view.origin = MakeVec3(-6500.31f, 40.77f, 1400.13f);
  const Mat4 afar = R_ViewMatrix(&view);

  for (int32_t i = 0; i < 3; i++) {
    for (int32_t j = 0; j < 3; j++) {
      ck_assert_float_eq(atOrigin.m[i][j], afar.m[i][j]);
    }
  }

  // the view looks down its negative z, and carries its origin to its own
  for (int32_t i = 0; i < 3; i++) {
    ck_assert_float_eq_tol(-view.forward.xyz[i], afar.m[i][2], 1e-6f);
  }

  const Vec3 origin = Mat4_Transform(afar, view.origin);
  ck_assert_float_eq_tol(0.f, Vec3_Length(origin), 1e-3f);
} END_TEST

/**
 * @brief An aircraft flies 6 km from the world's origin, its eye placed in its cockpit as the aces
 * client game places it, and a point of its cockpit half a metre ahead of the eye is taken to the view
 * by the matrix that it is drawn with. Flown straight, the point holds still before the eye, though
 * each frame's origins round differently; turned, it is where the model's and the view's own floats
 * put it, to a hundredth of a millimetre. Concatenated in float, it moved by as much as a millimetre.
 */
START_TEST(check_R_ModelViewMatrix) {

  const Vec3 eye = MakeVec3(.9f, 0.f, .81f);
  const Vec3 point = Vec3_Add(eye, MakeVec3(.5f, .15f, -.1f));

  for (int32_t turn = 0; turn < 2; turn++) {

    Vec3 origin = MakeVec3(-6500.f, 40.f, 1400.f);
    Vec3 angles = MakeVec3(-2.f, 30.f, turn ? 30.f : 0.f);
    const Vec3 velocity = MakeVec3(47.6f, 27.5f, 1.f);

    Vec3 previous = Vec3_Zero();

    for (int32_t frame = 0; frame < 250; frame++) {

      origin = Vec3_Fmaf(origin, .008f, velocity);
      angles.y += turn ? 20.f * .008f : 0.f;

      static RenderView view;
      memset(&view, 0, sizeof(view));
      Vec3_Vectors(angles, &view.forward, &view.right, &view.up);

      view.origin = Vec3_Fmaf(origin, eye.x, view.forward);
      view.origin = Vec3_Fmaf(view.origin, -eye.y, view.right);
      view.origin = Vec3_Fmaf(view.origin, eye.z, view.up);

      const Mat4 model = Mat4_FromRotationTranslationScale(angles, origin, 1.f);
      const Vec3 p = Mat4_Transform(R_ModelViewMatrix(&view, model), point);

      if (!turn) {
        if (frame) {
          ck_assert_float_eq_tol(0.f, Vec3_Distance(p, previous), 1e-5f);
        }
        previous = p;
        continue;
      }

      // where the point is before the eye, in double, of the model's and the view's own floats
      const Mat4 rotation = R_ViewMatrix(&view);
      double exact[3] = { 0.0, 0.0, 0.0 };
      for (int32_t i = 0; i < 3; i++) {
        double world = model.m[3][i];
        for (int32_t j = 0; j < 3; j++) {
          world += (double) model.m[j][i] * point.xyz[j];
        }
        for (int32_t j = 0; j < 3; j++) {
          exact[j] += (double) rotation.m[i][j] * (world - view.origin.xyz[i]);
        }
      }

      const Vec3 error = MakeVec3((float) (p.x - exact[0]), (float) (p.y - exact[1]), (float) (p.z - exact[2]));
      ck_assert_float_eq_tol(0.f, Vec3_Length(error), 1e-5f);
    }
  }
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
  tcase_add_test(tcase, check_R_AddEntityFade);
  tcase_add_test(tcase, check_R_AddEntityHorizon);
  tcase_add_test(tcase, check_R_AddEntityFull);
  tcase_add_test(tcase, check_R_InstanceShadowHash);
  tcase_add_test(tcase, check_R_ViewMatrix);
  tcase_add_test(tcase, check_R_ModelViewMatrix);

  Suite *suite = suite_create("check_r_instance");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
