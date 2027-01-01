EXTRA_DIST = \
	README.md \
	check_platform_syntax.sh \
	check_tools.sh \
	requirements.txt \
	__init__.py \
	ai_profile.py \
	aces_lines.py \
	test_aces_lines.py \
	aces_traffic.py \
	test_aces_traffic.py \
	blockfu.py \
	londonfu.py \
	test_londonfu.py \
	brushfu.py \
	test_blockfu.py \
	test_brushfu.py \
	grassfu.py \
	test_grassfu.py \
	mapfile.py \
	test_mapfile.py \
	sceneryfu.py \
	test_sceneryfu.py \
	skinfu.py \
	test_skinfu.py \
	standinfu.py \
	test_standinfu.py \
	terracefu.py \
	test_terracefu.py \
	terrainfu/aerodromes.py \
	terrainfu/bridges.py \
	terrainfu/__init__.py \
	terrainfu/__main__.py \
	terrainfu/brushes.py \
	terrainfu/borders.py \
	terrainfu/chart.py \
	terrainfu/country.py \
	terrainfu/dem.py \
	terrainfu/detail.py \
	terrainfu/front.py \
	terrainfu/landcover.py \
	terrainfu/ringvalleys.py \
	terrainfu/grade.py \
	terrainfu/ground.py \
	terrainfu/heights.py \
	terrainfu/london.py \
	terrainfu/mask.py \
	terrainfu/pack.py \
	terrainfu/par.py \
	terrainfu/plan.py \
	terrainfu/railgrade.py \
	terrainfu/railshift.py \
	terrainfu/raillayer.py \
	terrainfu/roadmap.py \
	terrainfu/railnet.py \
	terrainfu/ring.py \
	terrainfu/ringedge.py \
	terrainfu/ringheights.py \
	terrainfu/ringlines.py \
	terrainfu/ringworld.py \
	terrainfu/tiled.py \
	terrainfu/treeline.py \
	terrainfu/rails.py \
	terrainfu/roadnet.py \
	terrainfu/roads.py \
	terrainfu/roadwidths.py \
	terrainfu/streets.py \
	terrainfu/teams.py \
	terrainfu/terrainmap.py \
	terrainfu/town.py \
	terrainfu/water.py \
	terrainfu/window.py \
	terrainfu/detailmap.py \
	terrainfu/xcf.py \
	test_terrainfu.py \
	test_roadnet.py \
	test_railgrade.py \
	test_railshift.py \
	test_railnet.py \
	test_ring.py \
	test_ringvalleys.py \
	test_rails.py \
	test_bridges.py \
	test_par.py \
	test_aerodromes.py \
	test_dem.py \
	bridgefu.py \
	tools-env.sh \
	matfu.py \
	test_matfu.py \
	media_farm.py \
	unpak.py \
	mdl2obj.py \
	md22obj.py \
	md32obj.py \
	test_md32obj.py \
	md3.py \
	md3fu.py \
	normalize_player_scale.py \
	objfu.py \
	test_objfu.py \
	aofu.py \
	test_aofu.py \
	jxlfu.py \
	test_jxlfu.py \
	playerfu.py \
 	pyproject.toml \
	skyfu.py \
	tintfu.py \
	toolcommon.py \
	test_toolcommon.py \
	symbolicate_dmp.py \
	verify_projects.py \
	check_manifests.py \
	check_published_maps.py \
	check_roads.py

.PHONY: install-tools
install-tools:
	python3 -m venv .venv
	PYTHONDONTWRITEBYTECODE=1 .venv/bin/python3 -m pip install -e .
	@echo "Tools installed. Activate with: source src/tools/tools-env.sh"

# `make check` runs the tools' tests when a Python with their dependencies is found, and says
# so when it skips them. requirements.txt lists the dependencies.
check-local:
	@$(SHELL) $(srcdir)/check_tools.sh $(abs_srcdir)
