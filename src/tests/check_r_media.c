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

static bool Test_WaitForIdle(const RenderDevice *self) {
  return true;
}

/**
 * @brief Setup fixture.
 */
void setup(void) {
  static Cvar nullCvar;

  // Objectively dispatches through the instance's Class, so a stub device needs one
  static RenderDeviceInterface interface = { .waitForIdle = Test_WaitForIdle };
  static Class clazz = { .interface = &interface };
  static RenderDevice device = { .object = { .clazz = &clazz } };

  developer = &nullCvar;
  editor = &nullCvar;

  Mem_Init();

  renderContext.device = &device;
  renderOcclusion.boxes = $(alloc(Vector), initWithSize, sizeof(Box3));

  R_InitMedia();
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {

  R_ShutdownMedia();

  renderOcclusion.boxes = release(renderOcclusion.boxes);
  renderContext.device = NULL;

  Mem_Shutdown();
}

START_TEST(check_R_RegisterMedia) {
  R_BeginLoading();

  RenderMedia *parent1 = R_AllocMedia("parent1", sizeof(RenderMedia), R_MEDIA_GENERIC);
  R_RegisterMedia(parent1);

  ck_assert_msg(R_FindMedia("parent1", R_MEDIA_GENERIC) == parent1, "Failed to find parent1");

  RenderMedia *child1 = R_AllocMedia("child1", sizeof(RenderMedia), R_MEDIA_GENERIC);
  R_RegisterDependency(parent1, child1);

  ck_assert_msg(R_FindMedia("child1", R_MEDIA_GENERIC) == child1, "Failed to find child1");

  RenderMedia *grandchild1 = R_AllocMedia("grandchild1", sizeof(RenderMedia), R_MEDIA_GENERIC);
  R_RegisterDependency(child1, grandchild1);

  R_EndLoading();

  ck_assert_msg(R_FindMedia("parent1", R_MEDIA_GENERIC) == parent1, "Erroneously freed parent1");
  ck_assert_msg(R_FindMedia("child1", R_MEDIA_GENERIC) == child1, "Erroneously freed child1");
  ck_assert_msg(R_FindMedia("grandchild1", R_MEDIA_GENERIC) == grandchild1, "Erroneously freed grandchild1");

  int32_t oldSeed = parent1->seed;

  R_BeginLoading();

  ck_assert(R_FindMedia("parent1", R_MEDIA_GENERIC) == parent1);
  ck_assert_msg(oldSeed != parent1->seed, "Seed for parent1 has not changed");
  ck_assert_msg(child1->seed == parent1->seed, "Dependency child1 not retained");
  ck_assert_msg(grandchild1->seed == parent1->seed, "Dependency grandchild1 not retained");

  R_BeginLoading();
  R_EndLoading();

  ck_assert_msg(Mem_Size() == 0, "Not all memory freed: %u", (uint32_t) Mem_Size());

  R_BeginLoading();

  RenderMedia *copy0 = R_AllocMedia("copy", sizeof(RenderMedia), R_MEDIA_GENERIC);
  R_RegisterMedia(copy0);

  ck_assert_msg(R_FindMedia("copy", R_MEDIA_GENERIC) == copy0, "Failed to find copy0");

  RenderMedia *copy1 = R_AllocMedia("copy", sizeof(RenderMedia), R_MEDIA_GENERIC);
  R_RegisterMedia(copy1);

  ck_assert_msg(R_FindMedia("copy", R_MEDIA_GENERIC) == copy1, "Failed to replace copy0 with copy1");

  R_BeginLoading();
  R_EndLoading();

  ck_assert_msg(Mem_Size() == 0, "Not all memory freed: %u", (uint32_t) Mem_Size());

} END_TEST

START_TEST(check_R_FreeMedia) {
  R_BeginLoading();

  RenderMedia *media = R_AllocMedia("free_me", sizeof(RenderMedia), R_MEDIA_GENERIC);
  R_RegisterMedia(media);

  ck_assert_msg(R_FindMedia("free_me", R_MEDIA_GENERIC) == media, "Failed to find free_me before free");

  R_FreeMedia(media);

  ck_assert_msg(R_FindMedia("free_me", R_MEDIA_GENERIC) == NULL, "free_me should not be findable after R_FreeMedia");

  R_BeginLoading();
  R_EndLoading();

  ck_assert_msg(Mem_Size() == 0, "Not all memory freed: %u", (uint32_t) Mem_Size());

} END_TEST

/**
 * @brief An instance buffer is media like any other: the loading pass that creates it keeps it, and
 * the next reaps it, which needs no device when it never made a GPU buffer, and a buffer may be freed
 * before then.
 */
START_TEST(check_R_InstanceBufferMedia) {
  R_BeginLoading();

  RenderInstanceBuffer *kept = R_AllocInstanceBuffer(4);
  R_RegisterMedia((RenderMedia *) kept);

  RenderInstanceBuffer *reaped = R_AllocInstanceBuffer(8);
  R_RegisterMedia((RenderMedia *) reaped);

  RenderInstanceBuffer *freed = R_AllocInstanceBuffer(2);
  R_RegisterMedia((RenderMedia *) freed);

  char keptName[MAX_QPATH], reapedName[MAX_QPATH], freedName[MAX_QPATH];
  Str_Copy(keptName, kept->media.name, sizeof(keptName));
  Str_Copy(reapedName, reaped->media.name, sizeof(reapedName));
  Str_Copy(freedName, freed->media.name, sizeof(freedName));

  ck_assert_str_ne(keptName, reapedName);
  ck_assert_str_ne(keptName, freedName);

  R_EndLoading();

  ck_assert_ptr_eq(kept, R_FindMedia(keptName, R_MEDIA_INSTANCES));
  ck_assert_ptr_eq(reaped, R_FindMedia(reapedName, R_MEDIA_INSTANCES));

  R_FreeInstanceBuffer(freed);
  ck_assert_ptr_null(R_FindMedia(freedName, R_MEDIA_INSTANCES));

  // the next pass keeps what is registered in it, and reaps the rest
  R_BeginLoading();
  R_RegisterMedia((RenderMedia *) kept);
  R_EndLoading();

  ck_assert_ptr_eq(kept, R_FindMedia(keptName, R_MEDIA_INSTANCES));
  ck_assert_ptr_null(R_FindMedia(reapedName, R_MEDIA_INSTANCES));

  R_BeginLoading();
  R_EndLoading();

  ck_assert_ptr_null(R_FindMedia(keptName, R_MEDIA_INSTANCES));

  ck_assert_msg(Mem_Size() == 0, "Not all memory freed: %u", (uint32_t) Mem_Size());

} END_TEST

START_TEST(check_R_ModelConfig) {
  Fs_Init(FS_NONE);
  ck_assert(Fs_SetGame(TEST_GAME, NULL));
  const char *path = "models/check_model_config/model.cfg";
  const char *other =
    "\n// keep this placement and fractional muzzle\n"
    "{\n\"type\" \"link\"\n\"translate\" \"4 5 6\"\n}\n"
    "{\n\"type\" \"view\"\n\"scale\" \"2\"\n\"translate\" \"1 2 3\"\n}\n"
    "{\n\"type\" \"muzzle\"\n\"origin\" \"20 0 20.5\"\n}\n"
    // distant versions, in any order, that this test has no files of: they warn, and the model draws as it did
    "{\n\"type\" \"lod\"\n\"model\" \"tris-far\"\n\"distance\" \"200\"\n}\n"
    "{\n\"type\" \"lod\"\n\"distance\" \"60\"\n}\n";
  File *file = Fs_OpenWrite(path);
  ck_assert_ptr_nonnull(file);
  Fs_Print(file, "{\n\"type\" \"world\"\n\"scale\" \"0.8\"\n}\n%s", other);
  Fs_Close(file);

  RenderModel *model = (RenderModel *) R_AllocMedia("models/check_model_config/tris.obj",
                                                   sizeof(RenderModel), R_MEDIA_MODEL);
  RenderMeshModel mesh = { 0 };
  model->type = MODEL_MESH;
  model->mesh = &mesh;
  R_LoadMeshConfigs(model);
  ck_assert_float_eq(mesh.config.world.scale, .8f);
  ck_assert_float_eq(mesh.config.link.translate.x, 4.f);
  ck_assert_float_eq(mesh.config.view.transform.array[0], 2.f);
  ck_assert_float_eq(mesh.config.view.muzzle.z, 20.5f);
  ck_assert(Vec3_Equal(mesh.config.link.muzzle, mesh.config.view.muzzle));
  ck_assert_int_eq(mesh.numLods, 0);

  R_RegisterMedia((RenderMedia *) model);
  mesh.config.world.translate = MakeVec3(10.f, 11.f, 12.f);
  mesh.config.world.scale = 1.f;
  mesh.config.world.dirty = true;
  R_SaveMeshConfigs_f();
  ck_assert(!mesh.config.world.dirty);
  void *buf;
  ck_assert_int_ge(Fs_Load(path, &buf), 0);
  ck_assert_ptr_nonnull(strstr(buf, other));
  List *blocks = Entity_LoadAll(buf);
  ck_assert_int_eq(blocks->count, 6);
  for (const ListNode *node = blocks->head; node; node = node->next) {
    Entity_Free(node->element);
  }
  release(blocks);
  Fs_Free(buf);
  R_LoadMeshConfigs(model);
  ck_assert_float_eq(mesh.config.world.translate.x, 10.f);
  ck_assert_float_eq(mesh.config.world.scale, 1.f);
  ck_assert_float_eq(mesh.config.link.translate.x, 4.f);
  ck_assert_float_eq(mesh.config.view.muzzle.z, 20.5f);
  ck_assert(Fs_Delete(path));
  Fs_Shutdown();
} END_TEST

START_TEST(check_R_QualityBudgets) {
  const int32_t levels[] = { -1, 0, 1, 2, 3, 4 };
  const float scales[] = { .25f, .25f, .25f, .5f, 1.f, 1.f };

  for (size_t i = 0; i < lengthof(levels); i++) {
    const Cvar quality = { .integer = levels[i] };
    ck_assert_float_eq(scales[i], R_QualityScale(&quality));
    ck_assert_int_eq(clamp(levels[i], 1, 3), R_QualityLevel(&quality));
    ck_assert_int_eq((int32_t) (scales[i] * 8), 2 << (R_QualityLevel(&quality) - 1));
    ck_assert_int_eq((int32_t) (scales[i] * 64), 16 << (R_QualityLevel(&quality) - 1));
    ck_assert_int_eq((int32_t) (scales[i] * 16), 4 << (R_QualityLevel(&quality) - 1));
  }

  ck_assert_int_eq(1888, sizeof(renderUniforms.block));
  ck_assert_int_eq(1808, offsetof(struct RenderUniformBlock, prevViewProjection));
  ck_assert_int_eq(432, offsetof(struct RenderUniformBlock, shadowSamples));
  ck_assert_int_eq(436, offsetof(struct RenderUniformBlock, parallaxShadow));
  ck_assert_int_eq(440, offsetof(struct RenderUniformBlock, parallaxSamples));
  ck_assert_int_eq(444, offsetof(struct RenderUniformBlock, parallaxShadowSamples));
  ck_assert_int_eq(448, offsetof(struct RenderUniformBlock, parallaxRefineSteps));
  ck_assert_int_eq(468, offsetof(struct RenderUniformBlock, numDirectionalLights));
  ck_assert_int_eq(472, offsetof(struct RenderUniformBlock, fogHorizon));
  ck_assert_int_eq(480, offsetof(struct RenderUniformBlock, directionalLights));
  ck_assert_int_eq(64, offsetof(RenderDirectionalLightUniform, cascades));
  ck_assert_int_eq(68, offsetof(RenderDirectionalLightUniform, layer));
  ck_assert_int_eq(72, offsetof(RenderDirectionalLightUniform, clouds));
  ck_assert_int_eq(80, offsetof(RenderDirectionalLightUniform, shadows));
  ck_assert_int_eq(592, sizeof(RenderDirectionalLightUniform));
  ck_assert_int_eq(1664, offsetof(struct RenderUniformBlock, skyTint));
  ck_assert_int_eq(1680, offsetof(struct RenderUniformBlock, sunDirection));
  ck_assert_int_eq(1696, offsetof(struct RenderUniformBlock, sunColor));
  ck_assert_int_eq(1712, offsetof(struct RenderUniformBlock, sunGlow));
  ck_assert_int_eq(1728, offsetof(struct RenderUniformBlock, fogOpacity));
  ck_assert_int_eq(1744, offsetof(struct RenderUniformBlock, moonDirection));
  ck_assert_int_eq(1760, offsetof(struct RenderUniformBlock, moonColor));
  ck_assert_int_eq(1776, offsetof(struct RenderUniformBlock, cloudShadowMap));
  ck_assert_int_eq(1792, offsetof(struct RenderUniformBlock, cloudShadowProjection));
} END_TEST

/**
 * @brief The cvars that R_UpdateUniforms and R_MaterialUniforms read, none of which a test
 * registers, and the values that stand in for them.
 */
static Cvar **uniformVariables[] = {
  &r_ambient, &r_modulate, &r_saturation, &r_caustics, &r_ambientOcclusion,
  &r_lightingDistance, &r_drawWireframe, &r_parallaxShadow, &r_shadowQuality,
  &r_parallaxQuality, &r_parallaxShadowQuality, &r_parallax, &r_alphaTest,
  &r_roughness, &r_hardness, &r_specularity, &r_fog, &r_fogNear, &r_fogFar,
  &r_horizonDistance, &r_cloudShadows,
};
static TestCvarStub uniformStubs[lengthof(uniformVariables)];

/**
 * @brief Stands in a value of 1 for each of the uniforms' cvars, and fills a view to update them
 * from, which needs no world.
 */
static void Test_StubUniforms(RenderView *view) {

  for (size_t i = 0; i < lengthof(uniformVariables); i++) {
    Test_StubCvar(&uniformStubs[i], uniformVariables[i], 1.f);
  }

  memset(view, 0, sizeof(*view));

  view->type = VIEW_PLAYER_MODEL;
  view->viewport = (Vec4i) { .z = 1920, .w = 1080 };
  view->fov = MakeVec2(45.f, 35.f);
  view->forward = MakeVec3(1.f, 0.f, 0.f);
  view->up = MakeVec3(0.f, 0.f, 1.f);
}

/**
 * @brief Restores the uniforms' cvars that Test_StubUniforms stood in for.
 */
static void Test_RestoreUniforms(void) {

  for (size_t i = 0; i < lengthof(uniformVariables); i++) {
    Test_RestoreCvar(&uniformStubs[i]);
  }
}

START_TEST(check_R_QualityUniforms) {
  static RenderView view;
  Test_StubUniforms(&view);

  Material def = { .parallax = 8.f };
  const RenderMaterial material = { .def = &def };
  RenderMaterialUniforms uniforms;

  for (int32_t level = 1; level <= 3; level++) {
    r_shadowQuality->integer = level;
    r_parallaxQuality->integer = level;
    r_parallaxShadowQuality->integer = level;
    R_UpdateUniforms(&view);
    ck_assert_int_eq(2 << (level - 1), renderUniforms.block.shadowSamples);
    ck_assert_float_eq(.25f * (1 << (level - 1)), renderUniforms.block.parallaxSamples);
    ck_assert_float_eq(.25f * (1 << (level - 1)), renderUniforms.block.parallaxShadowSamples);
    ck_assert_int_eq(1 << (level - 1), renderUniforms.block.parallaxRefineSteps);

    r_parallax->value = .6f;
    R_MaterialUniforms(&material, 0, &uniforms);
    ck_assert_float_eq_tol(.25f * (level + 1),
      uniforms.parallax * uniforms.parallax / (8.f * 8.f * .6f * .6f), .00001f);
    r_parallax->value = 0.f;
    R_MaterialUniforms(&material, 0, &uniforms);
    ck_assert_float_eq(0.f, uniforms.parallax);
  }

  Test_RestoreUniforms();
} END_TEST

START_TEST(check_R_HorizonUniforms) {
  static RenderView view;
  Test_StubUniforms(&view);

  // a map without a horizon has none, whatever the cvar asks, and so no fog at all
  r_horizonDistance->value = 16384.f;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(0.f, renderUniforms.block.fogHorizon.x);
  ck_assert_float_eq(0.f, renderUniforms.block.fogHorizon.y);
  ck_assert_float_eq(0.f, renderUniforms.block.fogColor.w);

  view.fogHorizon = MakeVec2(4096.f, 8192.f);

  // negative, the map's own; a horizon alone is fog, so the fog takes its density
  r_horizonDistance->value = -1.f;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(4096.f, renderUniforms.block.fogHorizon.x);
  ck_assert_float_eq(8192.f, renderUniforms.block.fogHorizon.y);
  ck_assert_float_eq(1.f, renderUniforms.block.fogColor.w);

  // overridden, the near distance moves with the far one, in proportion
  r_horizonDistance->value = 16384.f;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(8192.f, renderUniforms.block.fogHorizon.x);
  ck_assert_float_eq(16384.f, renderUniforms.block.fogHorizon.y);

  r_horizonDistance->value = 2048.f;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(1024.f, renderUniforms.block.fogHorizon.x);
  ck_assert_float_eq(2048.f, renderUniforms.block.fogHorizon.y);

  // 0, none
  r_horizonDistance->value = 0.f;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(0.f, renderUniforms.block.fogHorizon.x);
  ck_assert_float_eq(0.f, renderUniforms.block.fogHorizon.y);
  ck_assert_float_eq(0.f, renderUniforms.block.fogColor.w);

  // r_fog thins the horizon as it does the rest of the fog
  r_horizonDistance->value = -1.f;
  r_fog->value = .5f;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(8192.f, renderUniforms.block.fogHorizon.y);
  ck_assert_float_eq(.5f, renderUniforms.block.fogColor.w);

  // the distance fog hides all beyond its far distance, unless the view says how much, as at the
  // edge of a cloud, which the horizon is not
  ck_assert_float_eq(1.f, renderUniforms.block.fogOpacity);
  view.fogOpacity = .4f;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(.4f, renderUniforms.block.fogOpacity);
  ck_assert_float_eq(.5f, renderUniforms.block.fogColor.w);
  view.fogOpacity = 2.f;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(1.f, renderUniforms.block.fogOpacity);

  Test_RestoreUniforms();
} END_TEST

START_TEST(check_R_SkyUniforms) {
  static RenderView view;
  Test_StubUniforms(&view);

  // a view that says nothing of its sky leaves it as it is, with no sun in it
  R_UpdateUniforms(&view);
  ck_assert_float_eq(1.f, renderUniforms.block.skyTint.x);
  ck_assert_float_eq(1.f, renderUniforms.block.skyTint.z);
  ck_assert_float_eq(0.f, renderUniforms.block.skyTint.w);
  ck_assert_float_eq(1.f, renderUniforms.block.sunDirection.z);
  ck_assert_float_eq(0.f, renderUniforms.block.sunColor.x);
  ck_assert_float_eq(0.f, renderUniforms.block.sunGlow.x);

  // one that does tints it, veils it, and places its sun, toward which the direction is normalized
  view.skyTint = MakeVec3(1.f, .5f, .25f);
  view.skyFog = 2.f;
  view.sunDirection = MakeVec3(0.f, -3.f, 4.f);
  view.sunColor = MakeVec3(8.f, 6.f, -1.f);
  R_UpdateUniforms(&view);
  ck_assert_float_eq(.5f, renderUniforms.block.skyTint.y);
  ck_assert_float_eq(1.f, renderUniforms.block.skyTint.w);
  ck_assert_float_eq_tol(-.6f, renderUniforms.block.sunDirection.y, .0001f);
  ck_assert_float_eq_tol(.8f, renderUniforms.block.sunDirection.z, .0001f);
  ck_assert(renderUniforms.block.sunDirection.w > .9999f && renderUniforms.block.sunDirection.w < 1.f);
  ck_assert_float_eq(8.f, renderUniforms.block.sunColor.x);
  ck_assert_float_eq(0.f, renderUniforms.block.sunColor.z);

  Test_RestoreUniforms();
} END_TEST

START_TEST(check_R_CloudShadowUniforms) {
  static RenderView view;
  Test_StubUniforms(&view);

  static RenderBspModel bsp;
  static RenderModel world = { .bsp = &bsp };

  // which a view of the world reads, and the player model's does not
  TestCvarStub voxels;
  Test_StubCvar(&voxels, &r_drawBspVoxels, 0.f);

  // a view that the client game gives no clouds samples none, and shadows no light by them
  view.type = VIEW_MAIN;
  renderModels.world = &world;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(0.f, R_CloudShadowStrength(&view));
  ck_assert_float_eq(0.f, renderUniforms.block.cloudShadowMap.z);
  ck_assert_float_eq(0.f, renderUniforms.block.cloudShadowProjection.w);

  // one that it gives clouds to finds their map where they have drifted since it was drawn, and
  // carries each point along the line toward the light that it was drawn along to their bases
  static uint8_t texels[4 * 4];
  view.cloudShadows = (RenderCloudShadows) {
    .texels = texels,
    .size = 4,
    .revision = 1,
    .mins = MakeVec2(-1000.f, -2000.f),
    .maxs = MakeVec2(3000.f, 2000.f),
    .base = 1500.f,
    .top = 2400.f,
    .direction = MakeVec3(-3.f, 0.f, 4.f),
    .offset = MakeVec2(100.f, -50.f),
    .strength = .75f,
  };

  R_UpdateUniforms(&view);
  ck_assert_float_eq(.75f, R_CloudShadowStrength(&view));
  ck_assert_float_eq(-900.f, renderUniforms.block.cloudShadowMap.x);
  ck_assert_float_eq(-2050.f, renderUniforms.block.cloudShadowMap.y);
  ck_assert_float_eq(1.f / 4000.f, renderUniforms.block.cloudShadowMap.z);
  ck_assert_float_eq(1.f / 4000.f, renderUniforms.block.cloudShadowMap.w);
  ck_assert_float_eq_tol(-.75f, renderUniforms.block.cloudShadowProjection.x, 1e-6f);
  ck_assert_float_eq(0.f, renderUniforms.block.cloudShadowProjection.y);
  ck_assert_float_eq(1500.f, renderUniforms.block.cloudShadowProjection.z);
  ck_assert_float_eq_tol(1.f / 900.f, renderUniforms.block.cloudShadowProjection.w, 1e-9f);

  // as light.glsl reads it: a point on the ground beneath a texel's centre, as it has drifted, along
  // the light, finds that texel's centre
  const Vec4 map = renderUniforms.block.cloudShadowMap, projection = renderUniforms.block.cloudShadowProjection;
  const Vec3 point = MakeVec3(-1000.f + 100.f + 2.5f * 1000.f + .75f * 1500.f, -2000.f - 50.f + 1.5f * 1000.f, 0.f);
  const float u = (point.x + projection.x * (projection.z - point.z) - map.x) * map.z;
  const float v = (point.y + projection.y * (projection.z - point.z) - map.y) * map.w;
  ck_assert_float_eq_tol(2.5f / 4.f, u, 1e-5f);
  ck_assert_float_eq_tol(1.5f / 4.f, v, 1e-5f);

  // they shadow the light that their map was drawn along, and none other: not a soft light that
  // casts no shadows, nor another sun
  view.type = VIEW_SUBVIEW;
  view.numDirectionalLights = 2;
  view.directionalLights[0] = (RenderLight) { .flags = R_LIGHT_DIRECTIONAL, .direction = MakeVec3(.6f, 0.f, -.8f) };
  view.directionalLights[1] = (RenderLight) { .flags = R_LIGHT_DIRECTIONAL, .direction = MakeVec3(0.f, .6f, -.8f) };
  R_UpdateUniforms(&view);
  R_UpdateDirectionalLights(&view);
  ck_assert_float_eq(.75f, renderUniforms.block.directionalLights[0].clouds);
  ck_assert_float_eq(0.f, renderUniforms.block.directionalLights[1].clouds);
  view.directionalLights[0].flags |= R_LIGHT_NO_SHADOW;
  R_UpdateDirectionalLights(&view);
  ck_assert_float_eq(0.f, renderUniforms.block.directionalLights[0].clouds);
  view.numDirectionalLights = 0;
  view.type = VIEW_MAIN;

  // r_cloudShadows scales their shadows, and at 0, there are none
  r_cloudShadows->value = .5f;
  ck_assert_float_eq(.375f, R_CloudShadowStrength(&view));
  r_cloudShadows->value = 0.f;
  R_UpdateUniforms(&view);
  ck_assert_float_eq(0.f, R_CloudShadowStrength(&view));
  ck_assert_float_eq(0.f, renderUniforms.block.cloudShadowMap.z);
  r_cloudShadows->value = 1.f;

  // nor are there in a view of no world, as the player model's, nor where the light is below the
  // horizon, nor without texels
  view.type = VIEW_PLAYER_MODEL;
  ck_assert_float_eq(0.f, R_CloudShadowStrength(&view));
  view.type = VIEW_MAIN;
  view.cloudShadows.direction = MakeVec3(1.f, 0.f, -.1f);
  ck_assert_float_eq(0.f, R_CloudShadowStrength(&view));
  view.cloudShadows.direction = MakeVec3(-3.f, 0.f, 4.f);
  view.cloudShadows.texels = NULL;
  ck_assert_float_eq(0.f, R_CloudShadowStrength(&view));

  renderModels.world = NULL;
  Test_RestoreCvar(&voxels);
  Test_RestoreUniforms();
} END_TEST

START_TEST(check_R_SubviewResolutions) {
  SDL_DisplayMode display = { .pixel_density = 1.f };
  Cvar scale = { .value = 1.f };
  const SDL_DisplayMode *previousDisplay = renderContext.displayMode;
  Cvar *previousScale = r_framebufferScale;
  renderContext.displayMode = &display;
  r_framebufferScale = &scale;

  const SDL_Size window = MakeSize(1919, 1079);
  const SDL_Size expected[] = { MakeSize(479, 269), MakeSize(639, 359), MakeSize(959, 539) };

  for (int32_t i = 0; i < 3; i++) {
    Cvar quality = { .integer = i + 1 };
    SDL_Size size = R_SubviewSize(window, &quality);
    ck_assert_int_eq(expected[i].w, size.w);
    ck_assert_int_eq(expected[i].h, size.h);

    display.pixel_density = 2.f;
    scale.value = .75f;
    size = R_SubviewSize(window, &quality);
    ck_assert_int_eq((int32_t) (expected[i].w * 1.5f), size.w);
    ck_assert_int_eq((int32_t) (expected[i].h * 1.5f), size.h);
    display.pixel_density = scale.value = 1.f;

    size = R_SubviewSize(MakeSize(1, 1), &quality);
    ck_assert_int_eq(1, size.w);
    ck_assert_int_eq(1, size.h);
  }

  Cvar quality = { .integer = 100 };
  SDL_Size size = R_SubviewSize(window, &quality);
  ck_assert_int_eq(959, size.w);
  quality.integer = -100;
  size = R_SubviewSize(window, &quality);
  ck_assert_int_eq(479, size.w);

  renderContext.displayMode = previousDisplay;
  r_framebufferScale = previousScale;
} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_r_media");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_R_RegisterMedia);
  tcase_add_test(tcase, check_R_FreeMedia);
  tcase_add_test(tcase, check_R_InstanceBufferMedia);
  tcase_add_test(tcase, check_R_ModelConfig);
  tcase_add_test(tcase, check_R_QualityBudgets);
  tcase_add_test(tcase, check_R_QualityUniforms);
  tcase_add_test(tcase, check_R_HorizonUniforms);
  tcase_add_test(tcase, check_R_SkyUniforms);
  tcase_add_test(tcase, check_R_CloudShadowUniforms);
  tcase_add_test(tcase, check_R_SubviewResolutions);

  Suite *suite = suite_create("check_r_media");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
