shadersdir = @PKGLIBDIR@/default/shaders

shaders_DATA = \
	bsp_fs.glsl \
	bsp_vs.glsl \
	common.glsl \
	decal_fs.glsl \
	decal_vs.glsl \
	depth_pass_fs.glsl \
	depth_pass_vs.glsl \
	detail.glsl \
	dither.glsl \
	draw_3d_fs.glsl \
	draw_3d_vs.glsl \
	gamma.glsl \
	instance.glsl \
	light.glsl \
	light_types.glsl \
	material.glsl \
	mesh_fs.glsl \
	mesh_vs.glsl \
	occlude_vs.glsl \
	post_fs.glsl \
	post_vs.glsl \
	shadow_clear_fs.glsl \
	shadow_clear_vs.glsl \
	shadow_directional_fs.glsl \
	shadow_directional_vs.glsl \
	shadow_fs.glsl \
	shadow_vs.glsl \
	sky_blend_fs.glsl \
	sky_far_vs.glsl \
	sky_fs.glsl \
	sky_vs.glsl \
	soften.glsl \
	sprite_fs.glsl \
	sprite_vs.glsl \
	ssao.glsl \
	ssao_fs.glsl \
	uniforms.glsl \
 	voxel.glsl

# SDL_gpu shader transpilation via glslc and SDL_shadercross. The output
# (.metal, .spv) is versioned, so your typical build does not need to worry
# about these. But for users who modify the .glsl sources, run
# `make -C src/client/renderer/shaders shaders` to transpile.
#
# DXIL is neither generated nor shipped: D3D12 is unusable pending an SDL_gpu
# fix, so only Vulkan and Metal are supported.

VERTEX_SHADERS = depth_pass_vs draw_3d_vs post_vs bsp_vs mesh_vs shadow_vs shadow_clear_vs shadow_directional_vs sky_vs sky_far_vs sprite_vs decal_vs occlude_vs
FRAGMENT_SHADERS = depth_pass_fs draw_3d_fs post_fs ssao_fs bsp_fs mesh_fs shadow_fs shadow_clear_fs shadow_directional_fs sky_fs sky_blend_fs sprite_fs decal_fs

# Fragment shaders with an ALPHA_TEST compile-time variant due to the implications of discard.
ALPHA_TEST_FRAGMENT_SHADERS = bsp_fs mesh_fs shadow_fs shadow_directional_fs

# Vertex shaders with an ALPHA_TEST compile-time variant that also passes
# through diffusemap texcoords for their fragment-stage counterpart.
ALPHA_TEST_VERTEX_SHADERS = shadow_vs shadow_directional_vs

# Shaders that draw a mesh once for each placement in a vertex buffer, compiled with INSTANCED.
# The variants of the alpha-tested ones are named for both, as in `mesh_fs_alpha_test_instanced`.
INSTANCED_VERTEX_SHADERS = mesh_vs shadow_vs shadow_directional_vs
INSTANCED_FRAGMENT_SHADERS = mesh_fs
INSTANCED_ALPHA_TEST_VERTEX_SHADERS = shadow_vs shadow_directional_vs
INSTANCED_ALPHA_TEST_FRAGMENT_SHADERS = mesh_fs

# Fragment shaders with a DETAIL variant, which holds the ground's detail stage and is drawn by the stages that have one.
DETAIL_FRAGMENT_SHADERS = bsp_fs

# Vertex shaders with a MESH variant, which draws a mesh entity's depth for the ambient occlusion's map.
MESH_VERTEX_SHADERS = depth_pass_vs

# Fragment shaders with a DARKEN variant, whose output multiplies the scene rather than adding to it.
DARKEN_FRAGMENT_SHADERS = sprite_fs

# Fragment shaders with a BLEND variant, whose output covers the scene by its alpha, and a BLEND and
# DEPTH variant, which writes the depth where it is all but opaque.
BLEND_FRAGMENT_SHADERS = sprite_fs

shaders_DATA += \
	$(VERTEX_SHADERS:=.spv) \
	$(VERTEX_SHADERS:=.metal) \
	$(FRAGMENT_SHADERS:=.spv) \
	$(FRAGMENT_SHADERS:=.metal) \
	$(ALPHA_TEST_FRAGMENT_SHADERS:=_alpha_test.spv) \
	$(ALPHA_TEST_FRAGMENT_SHADERS:=_alpha_test.metal) \
	$(ALPHA_TEST_VERTEX_SHADERS:=_alpha_test.spv) \
	$(ALPHA_TEST_VERTEX_SHADERS:=_alpha_test.metal) \
	$(INSTANCED_VERTEX_SHADERS:=_instanced.spv) \
	$(INSTANCED_VERTEX_SHADERS:=_instanced.metal) \
	$(INSTANCED_FRAGMENT_SHADERS:=_instanced.spv) \
	$(INSTANCED_FRAGMENT_SHADERS:=_instanced.metal) \
	$(INSTANCED_ALPHA_TEST_VERTEX_SHADERS:=_alpha_test_instanced.spv) \
	$(INSTANCED_ALPHA_TEST_VERTEX_SHADERS:=_alpha_test_instanced.metal) \
	$(INSTANCED_ALPHA_TEST_FRAGMENT_SHADERS:=_alpha_test_instanced.spv) \
	$(INSTANCED_ALPHA_TEST_FRAGMENT_SHADERS:=_alpha_test_instanced.metal) \
	$(DETAIL_FRAGMENT_SHADERS:=_detail.spv) \
	$(DETAIL_FRAGMENT_SHADERS:=_detail.metal) \
	$(MESH_VERTEX_SHADERS:=_mesh.spv) \
	$(MESH_VERTEX_SHADERS:=_mesh.metal) \
	$(DARKEN_FRAGMENT_SHADERS:=_darken.spv) \
	$(DARKEN_FRAGMENT_SHADERS:=_darken.metal) \
	$(BLEND_FRAGMENT_SHADERS:=_blend.spv) \
	$(BLEND_FRAGMENT_SHADERS:=_blend.metal) \
	$(BLEND_FRAGMENT_SHADERS:=_blend_depth.spv) \
	$(BLEND_FRAGMENT_SHADERS:=_blend_depth.metal)

EXTRA_DIST = $(shaders_DATA)

.PHONY: shaders
shaders:
	for s in $(VERTEX_SHADERS); do \
		$(GLSLC) -O -DVERTEX_SHADER -I$(srcdir) -fshader-stage=vertex $(srcdir)/$$s.glsl -o $$s.spv || exit 1; \
		$(SHADERCROSS) $$s.spv -s SPIRV -d MSL -t vertex --msl-version 2.2.0 -o $$s.metal || exit 1; \
	done
	for s in $(FRAGMENT_SHADERS); do \
		$(GLSLC) -O -DFRAGMENT_SHADER -I$(srcdir) -fshader-stage=fragment $(srcdir)/$$s.glsl -o $$s.spv || exit 1; \
		$(SHADERCROSS) $$s.spv -s SPIRV -d MSL -t fragment --msl-version 2.2.0 -o $$s.metal || exit 1; \
	done
	for s in $(ALPHA_TEST_FRAGMENT_SHADERS); do \
		$(GLSLC) -O -DFRAGMENT_SHADER -DALPHA_TEST -I$(srcdir) -fshader-stage=fragment $(srcdir)/$$s.glsl -o $${s}_alpha_test.spv || exit 1; \
		$(SHADERCROSS) $${s}_alpha_test.spv -s SPIRV -d MSL -t fragment --msl-version 2.2.0 -o $${s}_alpha_test.metal || exit 1; \
	done
	for s in $(ALPHA_TEST_VERTEX_SHADERS); do \
		$(GLSLC) -O -DVERTEX_SHADER -DALPHA_TEST -I$(srcdir) -fshader-stage=vertex $(srcdir)/$$s.glsl -o $${s}_alpha_test.spv || exit 1; \
		$(SHADERCROSS) $${s}_alpha_test.spv -s SPIRV -d MSL -t vertex --msl-version 2.2.0 -o $${s}_alpha_test.metal || exit 1; \
	done
	for s in $(INSTANCED_VERTEX_SHADERS); do \
		$(GLSLC) -O -DVERTEX_SHADER -DINSTANCED -I$(srcdir) -fshader-stage=vertex $(srcdir)/$$s.glsl -o $${s}_instanced.spv || exit 1; \
		$(SHADERCROSS) $${s}_instanced.spv -s SPIRV -d MSL -t vertex --msl-version 2.2.0 -o $${s}_instanced.metal || exit 1; \
	done
	for s in $(INSTANCED_FRAGMENT_SHADERS); do \
		$(GLSLC) -O -DFRAGMENT_SHADER -DINSTANCED -I$(srcdir) -fshader-stage=fragment $(srcdir)/$$s.glsl -o $${s}_instanced.spv || exit 1; \
		$(SHADERCROSS) $${s}_instanced.spv -s SPIRV -d MSL -t fragment --msl-version 2.2.0 -o $${s}_instanced.metal || exit 1; \
	done
	for s in $(INSTANCED_ALPHA_TEST_VERTEX_SHADERS); do \
		$(GLSLC) -O -DVERTEX_SHADER -DALPHA_TEST -DINSTANCED -I$(srcdir) -fshader-stage=vertex $(srcdir)/$$s.glsl -o $${s}_alpha_test_instanced.spv || exit 1; \
		$(SHADERCROSS) $${s}_alpha_test_instanced.spv -s SPIRV -d MSL -t vertex --msl-version 2.2.0 -o $${s}_alpha_test_instanced.metal || exit 1; \
	done
	for s in $(INSTANCED_ALPHA_TEST_FRAGMENT_SHADERS); do \
		$(GLSLC) -O -DFRAGMENT_SHADER -DALPHA_TEST -DINSTANCED -I$(srcdir) -fshader-stage=fragment $(srcdir)/$$s.glsl -o $${s}_alpha_test_instanced.spv || exit 1; \
		$(SHADERCROSS) $${s}_alpha_test_instanced.spv -s SPIRV -d MSL -t fragment --msl-version 2.2.0 -o $${s}_alpha_test_instanced.metal || exit 1; \
	done
	for s in $(DETAIL_FRAGMENT_SHADERS); do \
		$(GLSLC) -O -DFRAGMENT_SHADER -DDETAIL -I$(srcdir) -fshader-stage=fragment $(srcdir)/$$s.glsl -o $${s}_detail.spv || exit 1; \
		$(SHADERCROSS) $${s}_detail.spv -s SPIRV -d MSL -t fragment --msl-version 2.2.0 -o $${s}_detail.metal || exit 1; \
	done
	for s in $(MESH_VERTEX_SHADERS); do \
		$(GLSLC) -O -DVERTEX_SHADER -DMESH -I$(srcdir) -fshader-stage=vertex $(srcdir)/$$s.glsl -o $${s}_mesh.spv || exit 1; \
		$(SHADERCROSS) $${s}_mesh.spv -s SPIRV -d MSL -t vertex --msl-version 2.2.0 -o $${s}_mesh.metal || exit 1; \
	done
	for s in $(DARKEN_FRAGMENT_SHADERS); do \
		$(GLSLC) -O -DFRAGMENT_SHADER -DDARKEN -I$(srcdir) -fshader-stage=fragment $(srcdir)/$$s.glsl -o $${s}_darken.spv || exit 1; \
		$(SHADERCROSS) $${s}_darken.spv -s SPIRV -d MSL -t fragment --msl-version 2.2.0 -o $${s}_darken.metal || exit 1; \
	done
	for s in $(BLEND_FRAGMENT_SHADERS); do \
		$(GLSLC) -O -DFRAGMENT_SHADER -DBLEND -I$(srcdir) -fshader-stage=fragment $(srcdir)/$$s.glsl -o $${s}_blend.spv || exit 1; \
		$(SHADERCROSS) $${s}_blend.spv -s SPIRV -d MSL -t fragment --msl-version 2.2.0 -o $${s}_blend.metal || exit 1; \
		$(GLSLC) -O -DFRAGMENT_SHADER -DBLEND -DDEPTH -I$(srcdir) -fshader-stage=fragment $(srcdir)/$$s.glsl -o $${s}_blend_depth.spv || exit 1; \
		$(SHADERCROSS) $${s}_blend_depth.spv -s SPIRV -d MSL -t fragment --msl-version 2.2.0 -o $${s}_blend_depth.metal || exit 1; \
	done
