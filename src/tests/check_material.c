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
#include "common/image.h"
#include "common/material.h"

Quetoo quetoo;

/**
 * @brief Setup fixture.
 */
void setup(void) {
	Mem_Init();
	Fs_Init(FS_NONE);
	ck_assert(Fs_SetGame(TEST_GAME, NULL));
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {
	Fs_Shutdown();
	Mem_Shutdown();
}

START_TEST(check_Material_Load_light) {

	Test_WriteFile("check_light.mat",
		"{\n"
		"	{\n"
		"		texture check_light\n"
		"		pulse 1.5\n"
		"		light.radius 200\n"
		"		light.color 1 0 1\n"
		"		light.intensity 1.5\n"
		"	}\n"
		"	{\n"
		"		texture check_light\n"
		"		light.intensity 2\n"
		"	}\n"
		"}\n"
	);

	Material *m = Material_Load("check_light", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert(m->stageFlags & STAGE_LIGHT);

	const MaterialStage *s = m->stages;
	ck_assert_ptr_nonnull(s);
	ck_assert(s->flags & STAGE_LIGHT);
	ck_assert(s->flags & STAGE_PULSE);
	ck_assert_float_eq(s->pulse.hz, 1.5f);
	ck_assert_float_eq(s->light.radius, 200.f);
	ck_assert(Vec3_Equal(s->light.color, MakeVec3(1.f, 0.f, 1.f)));
	ck_assert_float_eq(s->light.intensity, 1.5f);

	s = s->next;
	ck_assert_ptr_nonnull(s);
	ck_assert(s->flags & STAGE_LIGHT);
	ck_assert_float_eq(s->light.radius, STAGE_LIGHT_RADIUS);
	ck_assert(Vec3_Equal(s->light.color, Vec3_Zero()));
	ck_assert_float_eq(s->light.intensity, 2.f);

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Save_light) {

	Test_WriteFile("check_save.mat",
		"{\n"
		"	{\n"
		"		texture check_save\n"
		"		light.radius 150\n"
		"		light.color 0.5 0.25 1\n"
		"		light.intensity 0.75\n"
		"	}\n"
		"}\n"
	);

	Material *m = Material_Load("check_save", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert(Material_Save(m));
	Material_Free(m);

	m = Material_Load("check_save", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	const MaterialStage *s = m->stages;
	ck_assert_ptr_nonnull(s);
	ck_assert(s->flags & STAGE_LIGHT);
	ck_assert_float_eq(s->light.radius, 150.f);
	ck_assert(Vec3_Equal(s->light.color, MakeVec3(.5f, .25f, 1.f)));
	ck_assert_float_eq(s->light.intensity, .75f);

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Load_envmap) {

	Test_WriteFile("check_envmap.mat",
		"{\n"
		"	{\n"
		"		texture check_envmap\n"
		"		envmap\n"
		"	}\n"
		"	{\n"
		"		reflect\n"
		"		envmap 0.2\n"
		"		color 1 1 1 .5\n"
		"	}\n"
		"	{\n"
		"		envmap sky\n"
		"		color 1 1 1 .75\n"
		"	}\n"
		"}\n"
	);

	Material *m = Material_Load("check_envmap", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	const MaterialStage *s = m->stages;
	ck_assert_ptr_nonnull(s);
	ck_assert(s->flags & STAGE_ENVMAP);
	ck_assert(s->flags & STAGE_TEXTURE);
	ck_assert(s->flags & STAGE_DRAW);
	ck_assert_str_eq(s->asset.name, "check_envmap");
	ck_assert_float_eq(s->envmap.amount, STAGE_ENVMAP_AMOUNT);

	s = s->next;
	ck_assert_ptr_nonnull(s);
	ck_assert(s->flags & STAGE_ENVMAP);
	ck_assert(s->flags & STAGE_REFLECT);
	ck_assert(s->flags & STAGE_COLOR);
	ck_assert_float_eq(s->envmap.amount, .2f);

	// the sky's reflection names no texture, and is drawn
	s = s->next;
	ck_assert_ptr_nonnull(s);
	ck_assert(s->flags & STAGE_ENVMAP);
	ck_assert(s->flags & STAGE_ENVMAP_SKY);
	ck_assert(s->flags & STAGE_DRAW);
	ck_assert(!(s->flags & STAGE_TEXTURE));
	ck_assert_float_eq(s->color.a, .75f);

	ck_assert(Material_Save(m));
	Material_Free(m);

	m = Material_Load("check_envmap", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	s = m->stages;
	ck_assert(s->flags & STAGE_ENVMAP);
	ck_assert(s->flags & STAGE_TEXTURE);
	ck_assert_float_eq(s->envmap.amount, STAGE_ENVMAP_AMOUNT);

	s = s->next;
	ck_assert(s->flags & STAGE_ENVMAP);
	ck_assert(s->flags & STAGE_REFLECT);
	ck_assert_float_eq(s->envmap.amount, .2f);

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Load_pulse_drift_ignored) {

	Test_WriteFile("check_drift.mat",
		"{\n"
		"	{\n"
		"		texture check_drift\n"
		"		pulse 2.00 1.000\n"
		"		emissive 0.5\n"
		"	}\n"
		"}\n"
	);

	Material *m = Material_Load("check_drift", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	const MaterialStage *s = m->stages;
	ck_assert_ptr_nonnull(s);
	ck_assert(s->flags & STAGE_PULSE);
	ck_assert_float_eq(s->pulse.hz, 2.f);
	ck_assert(s->flags & STAGE_EMISSIVE);
	ck_assert_float_eq(s->emissive, .5f);

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Load_fade) {

	Test_WriteFile("check_fade.mat",
		"{\n"
		"	{\n"
		"		texture check_fade\n"
		"		blend zero one_minus_src_color\n"
		"		fade 15 50\n"
		"	}\n"
		"	{\n"
		"		texture check_fade\n"
		"		fade 50 15\n"
		"	}\n"
		"	{\n"
		"		texture check_fade\n"
		"		fade 10\n"
		"	}\n"
		"}\n"
	);

	Material *m = Material_Load("check_fade", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	const MaterialStage *s = m->stages;
	ck_assert_ptr_nonnull(s);
	ck_assert(s->flags & STAGE_FADE);
	ck_assert_float_eq(s->fade.start, 15.f);
	ck_assert_float_eq(s->fade.end, 50.f);

	// far must exceed near, and both values are required: a bad fade leaves the stage unfaded
	s = s->next;
	ck_assert_ptr_nonnull(s);
	ck_assert(!(s->flags & STAGE_FADE));

	s = s->next;
	ck_assert_ptr_nonnull(s);
	ck_assert(!(s->flags & STAGE_FADE));

	ck_assert(Material_Save(m));
	Material_Free(m);

	m = Material_Load("check_fade", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert(m->stages->flags & STAGE_FADE);
	ck_assert_float_eq(m->stages->fade.start, 15.f);
	ck_assert_float_eq(m->stages->fade.end, 50.f);
	ck_assert(m->stageFlags & STAGE_FADE);

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Load_heightmap) {

	Test_WriteFile("check_height.mat",
		"{\n"
		"	diffusemap check_height\n"
		"	heightmap textures/other/ground_height\n"
		"}\n"
	);

	Material *m = Material_Load("check_height", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert_str_eq(m->heightmap.name, "textures/other/ground_height");

	// a heightmap named apart from the material is written back as it was read
	ck_assert(Material_Save(m));
	Material_Free(m);

	m = Material_Load("check_height", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert_str_eq(m->heightmap.name, "textures/other/ground_height");

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Resolve_heightmap) {

	Test_WriteFile("check_plain.png", "x");
	Test_WriteFile("check_plain_height.png", "x");

	// a heightmap beside the diffusemap is found as a normalmap is
	Material *m = Material_Load("check_plain", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert_str_eq(m->heightmap.path, "check_plain_height.png");
	Material_Free(m);

	// and a ground's, whose maps are each named for a season, as the ground's normalmap is: one height
	// for every season, or a season's own
	Test_WriteFile("check_land.mat",
		"{\n"
		"	diffusemap check_land\n"
		"	variant summer\n"
		"}\n"
	);
	Test_WriteFile("check_land-summer.png", "x");
	Test_WriteFile("check_land-summer_norm.png", "x");
	Test_WriteFile("check_land_height.png", "x");
	Test_WriteFile("check_land-winter.png", "x");
	Test_WriteFile("check_land-winter_height.png", "x");

	m = Material_Load("check_land", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert_str_eq(m->normalmap.path, "check_land-summer_norm.png");
	ck_assert_str_eq(m->heightmap.path, "check_land_height.png");

	Material_ResolveVariant(m, "winter");
	ck_assert_str_eq(m->heightmap.path, "check_land-winter_height.png");

	Material_ResolveVariant(m, "autumn");
	ck_assert_str_eq(m->heightmap.path, "check_land_height.png");

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Resolve_one_normalmap_for_every_season) {

	// a ground that has one normal map and one height, named for its diffuse, for its four seasons: each has its own diffuse
	// and specular map. These files are the test home's for good, so no other test is given these names.
	Test_WriteFile("check_year.mat",
		"{\n"
		"	diffusemap check_year\n"
		"	variant summer\n"
		"}\n"
	);
	Test_WriteFile("check_year_norm.jpg", "x");
	Test_WriteFile("check_year_height.jpg", "x");

	const char *seasons[] = { "summer", "autumn", "spring", "winter" };
	for (size_t i = 0; i < lengthof(seasons); i++) {
		Test_WriteFile(va("check_year-%s.jpg", seasons[i]), "x");
		Test_WriteFile(va("check_year-%s_spec.jpg", seasons[i]), "x");
	}

	Material *m = Material_Load("check_year", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	for (size_t i = 0; i < lengthof(seasons); i++) {
		Material_ResolveVariant(m, seasons[i]);

		ck_assert_str_eq(m->diffusemap.path, va("check_year-%s.jpg", seasons[i]));
		ck_assert_str_eq(m->specularmap.path, va("check_year-%s_spec.jpg", seasons[i]));
		ck_assert_str_eq(m->normalmap.path, "check_year_norm.jpg");
		ck_assert_str_eq(m->heightmap.path, "check_year_height.jpg");
	}

	Material_Free(m);

} END_TEST

START_TEST(check_Material_ResolveStageFlags) {

	Test_WriteFile("check_flags.mat",
		"{\n"
		"	{\n"
		"		texture check_flags\n"
		"		light.intensity 1\n"
		"	}\n"
		"}\n"
	);

	Material *m = Material_Load("check_flags", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert(m->stageFlags & STAGE_LIGHT);

	m->stages->flags &= ~STAGE_LIGHT;
	Material_ResolveStageFlags(m);
	ck_assert(!(m->stageFlags & STAGE_LIGHT));

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Load_light_only_stage) {

	Test_WriteFile("check_only.mat",
		"{\n"
		"	{\n"
		"		light.radius 200\n"
		"		light.intensity 1.5\n"
		"	}\n"
		"	{\n"
		"		texture check_only\n"
		"		pulse 1\n"
		"	}\n"
		"}\n"
	);

	Material *m = Material_Load("check_only", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	const MaterialStage *s = Material_LightStage(m);
	ck_assert_ptr_eq(s, m->stages);
	ck_assert(!(s->flags & STAGE_DRAW));
	ck_assert_float_eq(s->light.radius, 200.f);

	ck_assert_ptr_nonnull(m->stages->next);
	ck_assert(m->stages->next->flags & STAGE_PULSE);

	Material_Free(m);

} END_TEST

START_TEST(check_Material_AddStage_RemoveStage) {

	Test_WriteFile("check_edit.mat",
		"{\n"
		"	diffusemap check_edit\n"
		"	{\n"
		"		texture check_edit\n"
		"		pulse 1\n"
		"	}\n"
		"}\n"
	);

	Material *m = Material_Load("check_edit", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert(!(m->stageFlags & STAGE_LIGHT));

	MaterialStage *s = Material_AddStage(m);
	ck_assert_ptr_nonnull(s);
	ck_assert_ptr_eq(m->stages->next, s);
	ck_assert(s->flags & STAGE_TEXTURE);
	ck_assert_str_eq(s->asset.name, "check_edit");
	ck_assert(m->dirty);

	s->flags |= STAGE_LIGHT;
	s->light.intensity = 3.f;
	Material_ResolveStage(m, s);
	ck_assert(m->stageFlags & STAGE_LIGHT);
	ck_assert_float_eq(s->light.radius, STAGE_LIGHT_RADIUS);
	ck_assert_ptr_eq(Material_LightStage(m), s);

	Material_RemoveStage(m, s);
	ck_assert_ptr_null(m->stages->next);
	ck_assert(!(m->stageFlags & STAGE_LIGHT));
	ck_assert_ptr_null(Material_LightStage(m));

	Material_Free(m);

} END_TEST

START_TEST(check_Material_VariantName) {

	char name[MAX_QPATH];

	Material_VariantName("aces/cappy-ground", NULL, "winter", name, sizeof(name));
	ck_assert_str_eq(name, "aces/cappy-ground-winter");

	// a map's variant goes before its suffix, so that it is the variant's own map
	Material_VariantName("aces/cappy-ground_norm", "_norm", "winter", name, sizeof(name));
	ck_assert_str_eq(name, "aces/cappy-ground-winter_norm");

	Material_VariantName("aces/cappy-ground_spec", "_spec", "autumn", name, sizeof(name));
	ck_assert_str_eq(name, "aces/cappy-ground-autumn_spec");

	Material_VariantName("aces/cappy-ground_d", "_d", "spring", name, sizeof(name));
	ck_assert_str_eq(name, "aces/cappy-ground-spring_d");

	// a map named otherwise, and a name that is only the suffix, take the variant at their end
	Material_VariantName("aces/relief", "_norm", "spring", name, sizeof(name));
	ck_assert_str_eq(name, "aces/relief-spring");

	Material_VariantName("_norm", "_norm", "winter", name, sizeof(name));
	ck_assert_str_eq(name, "_norm-winter");

} END_TEST

START_TEST(check_Material_ResolveVariant_preferred) {

	Test_WriteFile("check_season.png", "x");
	Test_WriteFile("check_season_norm.png", "x");
	Test_WriteFile("check_season_spec.png", "x");
	Test_WriteFile("check_season-winter.png", "x");
	Test_WriteFile("check_season-winter_norm.png", "x");
	Test_WriteFile("check_season-winter_spec.png", "x");

	Material *m = Material_Load("check_season", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	ck_assert_str_eq(m->diffusemap.path, "check_season.png");
	ck_assert_str_eq(m->normalmap.path, "check_season_norm.png");
	ck_assert_str_eq(m->specularmap.path, "check_season_spec.png");

	ck_assert_int_eq(Material_ResolveVariant(m, "winter"), 3);

	ck_assert_str_eq(m->diffusemap.path, "check_season-winter.png");
	ck_assert_str_eq(m->normalmap.path, "check_season-winter_norm.png");
	ck_assert_str_eq(m->specularmap.path, "check_season-winter_spec.png");

	// the names are kept, so that the material saves as it was written
	ck_assert_str_eq(m->diffusemap.name, "check_season");
	ck_assert_str_eq(m->normalmap.name, "check_season_norm");
	ck_assert_str_eq(m->specularmap.name, "check_season_spec");

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Load_jxl) {

	Test_WriteFile("check_jxl.jxl", "x");
	Test_WriteFile("check_jxl_norm.jxl", "x");

	Material *m = Material_Load("check_jxl", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	ck_assert_str_eq(m->diffusemap.path, "check_jxl.jxl");
	ck_assert_str_eq(m->normalmap.path, "check_jxl_norm.jxl");

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Load_jxl_last) {

	// a name that has another format as well loads as it did: JPEG-XL is the last that is tried. These files are
	// the test home's for good, so no other test is given these names.
	Test_WriteFile("check_jxl_last.jxl", "x");
	Test_WriteFile("check_jxl_last.jpg", "x");
	Test_WriteFile("check_jxl_last_norm.jxl", "x");
	Test_WriteFile("check_jxl_last_norm.png", "x");

	Material *m = Material_Load("check_jxl_last", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	ck_assert_str_eq(m->diffusemap.path, "check_jxl_last.jpg");
	ck_assert_str_eq(m->normalmap.path, "check_jxl_last_norm.png");

	Material_Free(m);

} END_TEST

/**
 * @brief A JPEG-XL image of 4 by 2, lossless: a row of opaque red above one of half-transparent green, whose last
 * texel is transparent blue.
 */
static const uint8_t jxl[] = {
	0xff, 0x0a, 0x08, 0x70, 0xb0, 0x12, 0x08, 0x00, 0x10, 0x00, 0x74, 0x00, 0x4b, 0x18, 0x8b, 0x15, 0xc2, 0x49, 0x43,
	0x4a, 0x0c, 0x21, 0x02, 0xc6, 0x15, 0xcd, 0xbc, 0x05, 0x44, 0x00, 0x90, 0x7f, 0x4e, 0xf5, 0x17, 0x21, 0x80, 0x58,
	0x0e, 0x23, 0x26
};

/**
 * @brief Writes `len` bytes of a JPEG-XL image to the test home, and loads it as the engine would.
 */
static SDL_Surface *Test_LoadJXL(const char *name, const uint8_t *data, size_t len) {

	File *file = Fs_OpenWrite(va("%s.jxl", name));
	ck_assert_ptr_nonnull(file);
	ck_assert_int_eq(Fs_Write(file, data, 1, len), len);
	Fs_Close(file);

	return Img_LoadSurface(name);
}

START_TEST(check_Img_LoadSurface_jxl) {

	SDL_Surface *surf = Test_LoadJXL("check_jxl_image", jxl, sizeof(jxl));

#if defined(HAVE_JXL)
	ck_assert_ptr_nonnull(surf);
	ck_assert_int_eq(surf->w, 4);
	ck_assert_int_eq(surf->h, 2);
	ck_assert_int_eq(surf->format, SDL_PIXELFORMAT_RGBA32);

	const uint8_t *pixels = surf->pixels;
	const uint8_t red[] = { 255, 0, 0, 255 }, green[] = { 0, 255, 0, 128 }, blue[] = { 0, 0, 255, 0 };

	ck_assert_mem_eq(pixels, red, 4);
	ck_assert_mem_eq(pixels + 3 * 4, red, 4);
	ck_assert_mem_eq(pixels + surf->pitch, green, 4);
	ck_assert_mem_eq(pixels + surf->pitch + 3 * 4, blue, 4);

	SDL_DestroySurface(surf);
#else
	ck_assert_ptr_null(surf);
	ck_assert_ptr_nonnull(strstr(SDL_GetError(), "does not support JPEG-XL"));
#endif

} END_TEST

#if defined(HAVE_JXL)
START_TEST(check_Img_LoadSurface_jxl_truncated) {

	for (size_t len = 0; len < sizeof(jxl); len++) {
		ck_assert_ptr_null(Test_LoadJXL("check_jxl_truncated", jxl, len));
	}

} END_TEST

START_TEST(check_Img_LoadSurface_jxl_corrupt) {

	// any result is good but a crash: the format has no checksum, so some of these do decode
	for (size_t i = 0; i < sizeof(jxl) * 8; i++) {
		uint8_t corrupt[sizeof(jxl)];
		memcpy(corrupt, jxl, sizeof(jxl));
		corrupt[i / 8] ^= 1 << (i % 8);
		SDL_DestroySurface(Test_LoadJXL("check_jxl_corrupt", corrupt, sizeof(corrupt)));
	}

} END_TEST

START_TEST(check_Img_LoadSurface_jxl_absurd) {

	// the headers of square images of 16385 and of 2^30 pixels a side, which no image follows
	const uint8_t large[] = { 0xff, 0x0a, 0x06, 0x00, 0x02, 0x00, 0xf2, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff };
	const uint8_t largest[] = { 0xff, 0x0a, 0xfe, 0xff, 0xff, 0xff, 0xf3, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff };

	ck_assert_ptr_null(Test_LoadJXL("check_jxl_large", large, sizeof(large)));
	ck_assert_str_eq(SDL_GetError(), "16385x16385 exceeds 16384 pixels a side");

	ck_assert_ptr_null(Test_LoadJXL("check_jxl_largest", largest, sizeof(largest)));
	ck_assert_str_eq(SDL_GetError(), "1073741824x1073741824 exceeds 16384 pixels a side");

} END_TEST
#endif

START_TEST(check_Material_ResolveVariant_fallback) {

	Test_WriteFile("check_fall.png", "x");
	Test_WriteFile("check_fall_norm.png", "x");
	Test_WriteFile("check_fall_spec.png", "x");
	Test_WriteFile("check_fall-autumn.png", "x");
	Test_WriteFile("check_fall-spring_spec.png", "x");

	Material *m = Material_Load("check_fall", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	// autumn's diffusemap is its own, and its normalmap and specularmap are summer's
	ck_assert_int_eq(Material_ResolveVariant(m, "autumn"), 1);

	ck_assert_str_eq(m->diffusemap.path, "check_fall-autumn.png");
	ck_assert_str_eq(m->normalmap.path, "check_fall_norm.png");
	ck_assert_str_eq(m->specularmap.path, "check_fall_spec.png");

	// spring's specularmap alone is its own
	ck_assert_int_eq(Material_ResolveVariant(m, "spring"), 1);

	ck_assert_str_eq(m->diffusemap.path, "check_fall.png");
	ck_assert_str_eq(m->normalmap.path, "check_fall_norm.png");
	ck_assert_str_eq(m->specularmap.path, "check_fall-spring_spec.png");

	// and winter has none of its own
	ck_assert_int_eq(Material_ResolveVariant(m, "winter"), 0);

	ck_assert_str_eq(m->diffusemap.path, "check_fall.png");
	ck_assert_str_eq(m->normalmap.path, "check_fall_norm.png");
	ck_assert_str_eq(m->specularmap.path, "check_fall_spec.png");

	Material_Free(m);

} END_TEST

START_TEST(check_Material_ResolveVariant_none) {

	Test_WriteFile("check_none.png", "x");
	Test_WriteFile("check_none_norm.png", "x");
	Test_WriteFile("check_none-winter.png", "x");
	Test_WriteFile("check_none-winter_norm.png", "x");
	Test_WriteFile("check_none-winter_spec.png", "x");

	Material *m = Material_Load("check_none", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	// no variant is the textures themselves, as they load without one
	ck_assert_int_eq(Material_ResolveVariant(m, NULL), 0);

	ck_assert_str_eq(m->diffusemap.path, "check_none.png");
	ck_assert_str_eq(m->normalmap.path, "check_none_norm.png");
	ck_assert_str_eq(m->specularmap.path, "");

	// a texture the material does not have has no variant: winter's specularmap is not taken
	ck_assert_int_eq(Material_ResolveVariant(m, "winter"), 2);

	ck_assert_str_eq(m->diffusemap.path, "check_none-winter.png");
	ck_assert_str_eq(m->normalmap.path, "check_none-winter_norm.png");
	ck_assert_str_eq(m->specularmap.path, "");

	// and back again, as a level in winter is followed by one in summer
	ck_assert_int_eq(Material_ResolveVariant(m, ""), 0);

	ck_assert_str_eq(m->diffusemap.path, "check_none.png");
	ck_assert_str_eq(m->normalmap.path, "check_none_norm.png");
	ck_assert_str_eq(m->specularmap.path, "");

	Material_Free(m);

} END_TEST

START_TEST(check_Material_ResolveVariant_named) {

	Test_WriteFile("check_ground.mat",
		"{\n"
		"	diffusemap check_ground_d\n"
		"	normalmap check_relief\n"
		"	{\n"
		"		texture check_detail\n"
		"		blend zero one_minus_src_color\n"
		"	}\n"
		"}\n"
	);

	Test_WriteFile("check_ground_d.png", "x");
	Test_WriteFile("check_ground-winter_d.png", "x");
	Test_WriteFile("check_relief.png", "x");
	Test_WriteFile("check_relief-winter.png", "x");
	Test_WriteFile("check_detail.png", "x");
	Test_WriteFile("check_detail-winter.png", "x");

	Material *m = Material_Load("check_ground", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert_ptr_nonnull(m->stages);

	ck_assert_str_eq(m->stages->asset.path, "check_detail.png");

	// the maps the material names, and its stage's texture, each take their variant
	ck_assert_int_eq(Material_ResolveVariant(m, "winter"), 3);

	ck_assert_str_eq(m->diffusemap.path, "check_ground-winter_d.png");
	ck_assert_str_eq(m->normalmap.path, "check_relief-winter.png");
	ck_assert_str_eq(m->stages->asset.path, "check_detail-winter.png");
	ck_assert_str_eq(m->stages->asset.name, "check_detail");

	// and save as they were written
	ck_assert(Material_Save(m));
	Material_Free(m);

	m = Material_Load("check_ground", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	ck_assert_str_eq(m->diffusemap.path, "check_ground_d.png");
	ck_assert_str_eq(m->normalmap.path, "check_relief.png");
	ck_assert_str_eq(m->stages->asset.path, "check_detail.png");

	Material_Free(m);

} END_TEST

START_TEST(check_Material_detail_stage_is_lit) {

	Test_WriteFile("check_roads.mat",
		"{\n"
		"	diffusemap check_roads\n"
		"	{\n"
		"		texture check_gravel\n"
		"		detail check_roads_detail 1000\n"
		"		blend src_alpha one_minus_src_alpha\n"
		"	}\n"
		"}\n"
	);

	Test_WriteFile("check_roads.png", "x");
	Test_WriteFile("check_gravel.png", "x");
	Test_WriteFile("textures/check_roads_detail.png", "x");

	Material *m = Material_Load("check_roads", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert_ptr_nonnull(m->stages);

	// the stage is the ground's surface, and takes the light and shadow that the ground does
	ck_assert(m->stages->flags & STAGE_DETAIL);
	ck_assert(m->stages->flags & STAGE_LIGHTING);
	ck_assert_float_eq(1.f, m->stages->lighting.intensity);

	Material_Free(m);

} END_TEST

START_TEST(check_Material_ResolveVariant_own) {

	Test_WriteFile("check_terrain.mat",
		"{\n"
		"	diffusemap check_terrain\n"
		"	variant summer\n"
		"	{\n"
		"		texture check_grain\n"
		"		blend zero one_minus_src_color\n"
		"	}\n"
		"}\n"
	);

	Test_WriteFile("check_terrain-summer.png", "x");
	Test_WriteFile("check_terrain-summer_norm.png", "x");
	Test_WriteFile("check_terrain-summer_spec.png", "x");
	Test_WriteFile("check_terrain-winter.png", "x");
	Test_WriteFile("check_terrain-winter_norm.png", "x");
	Test_WriteFile("check_grain.png", "x");

	Material *m = Material_Load("check_terrain", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);
	ck_assert_ptr_nonnull(m->stages);
	ck_assert_str_eq(m->variant, "summer");

	// with none asked for, its textures are its own variant's, for there are none of its own name
	ck_assert_str_eq(m->diffusemap.path, "check_terrain-summer.png");
	ck_assert_str_eq(m->normalmap.path, "check_terrain-summer_norm.png");
	ck_assert_str_eq(m->specularmap.path, "check_terrain-summer_spec.png");
	ck_assert_str_eq(m->stages->asset.path, "check_grain.png");

	// winter's are winter's where it has them, and its own variant's where it has not
	ck_assert_int_eq(Material_ResolveVariant(m, "winter"), 2);

	ck_assert_str_eq(m->diffusemap.path, "check_terrain-winter.png");
	ck_assert_str_eq(m->normalmap.path, "check_terrain-winter_norm.png");
	ck_assert_str_eq(m->specularmap.path, "check_terrain-summer_spec.png");
	ck_assert_str_eq(m->stages->asset.path, "check_grain.png");

	// its own variant asked for is its own, and none asked for is too
	ck_assert_int_eq(Material_ResolveVariant(m, "summer"), 3);
	ck_assert_str_eq(m->diffusemap.path, "check_terrain-summer.png");

	ck_assert_int_eq(Material_ResolveVariant(m, NULL), 0);
	ck_assert_str_eq(m->diffusemap.path, "check_terrain-summer.png");
	ck_assert_str_eq(m->normalmap.path, "check_terrain-summer_norm.png");

	// it saves its variant, and none of its maps' names, which it takes from its own
	ck_assert(Material_Save(m));
	Material_Free(m);

	m = Material_Load("check_terrain", ASSET_CONTEXT_NONE);
	ck_assert_ptr_nonnull(m);

	ck_assert_str_eq(m->variant, "summer");
	ck_assert_str_eq(m->diffusemap.path, "check_terrain-summer.png");
	ck_assert_str_eq(m->normalmap.path, "check_terrain-summer_norm.png");

	Material_Free(m);

} END_TEST

START_TEST(check_Material_Load_parallax_plane) {

	Test_WriteFile("check_plane.mat",
		"{\n"
		"	parallax 1.88\n"
		"	parallax_plane .714\n"
		"}\n"
	);

	Test_WriteFile("check_plane_range.mat",
		"{\n"
		"	parallax_plane 1.5\n"
		"	roughness 2\n"
		"}\n"
	);

	Test_WriteFile("check_plane_none.mat",
		"{\n"
		"	parallax 2\n"
		"}\n"
	);

	Material *m = Material_Load("check_plane", ASSET_CONTEXT_NONE);
	ck_assert_float_eq(m->parallax, 1.88f);
	ck_assert_float_eq(m->parallaxPlane, .714f);

	// it is saved, and read again as it was written
	ck_assert(Material_Save(m));
	Material_Free(m);

	m = Material_Load("check_plane", ASSET_CONTEXT_NONE);
	ck_assert_float_eq(m->parallaxPlane, .714f);
	Material_Free(m);

	// a plane out of range is the default, and what follows it is still read
	m = Material_Load("check_plane_range", ASSET_CONTEXT_NONE);
	ck_assert_float_eq(m->parallaxPlane, MATERIAL_PARALLAX_PLANE);
	ck_assert_float_eq(m->roughness, 2.f);
	Material_Free(m);

	// the default is the face itself, and it is not written
	m = Material_Load("check_plane_none", ASSET_CONTEXT_NONE);
	ck_assert_float_eq(m->parallaxPlane, 1.f);
	ck_assert(Material_Save(m));
	Material_Free(m);

	void *buf;
	ck_assert_int_ne(Fs_Load("check_plane_none.mat", &buf), -1);
	ck_assert_ptr_null(strstr((const char *) buf, "parallax_plane"));
	Fs_Free(buf);

} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

	Test_Init(argc, argv);

	TCase *tcase = tcase_create("check_material");
	tcase_add_checked_fixture(tcase, setup, teardown);

	tcase_add_test(tcase, check_Material_Load_light);
	tcase_add_test(tcase, check_Material_Save_light);
	tcase_add_test(tcase, check_Material_Load_parallax_plane);
	tcase_add_test(tcase, check_Material_Load_heightmap);
	tcase_add_test(tcase, check_Material_Resolve_heightmap);
	tcase_add_test(tcase, check_Material_Resolve_one_normalmap_for_every_season);
	tcase_add_test(tcase, check_Material_Load_envmap);
	tcase_add_test(tcase, check_Material_Load_pulse_drift_ignored);
	tcase_add_test(tcase, check_Material_Load_fade);
	tcase_add_test(tcase, check_Material_ResolveStageFlags);
	tcase_add_test(tcase, check_Material_Load_light_only_stage);
	tcase_add_test(tcase, check_Material_AddStage_RemoveStage);
	tcase_add_test(tcase, check_Material_VariantName);
	tcase_add_test(tcase, check_Material_ResolveVariant_preferred);
	tcase_add_test(tcase, check_Material_Load_jxl);
	tcase_add_test(tcase, check_Material_Load_jxl_last);
	tcase_add_test(tcase, check_Img_LoadSurface_jxl);
#if defined(HAVE_JXL)
	tcase_add_test(tcase, check_Img_LoadSurface_jxl_truncated);
	tcase_add_test(tcase, check_Img_LoadSurface_jxl_corrupt);
	tcase_add_test(tcase, check_Img_LoadSurface_jxl_absurd);
#endif
	tcase_add_test(tcase, check_Material_ResolveVariant_fallback);
	tcase_add_test(tcase, check_Material_ResolveVariant_none);
	tcase_add_test(tcase, check_Material_ResolveVariant_named);
	tcase_add_test(tcase, check_Material_ResolveVariant_own);
	tcase_add_test(tcase, check_Material_detail_stage_is_lit);

	Suite *suite = suite_create("check_material");
	suite_add_tcase(suite, tcase);

	int32_t failed = Test_Run(suite);

	Test_Shutdown();
	return failed;
}
