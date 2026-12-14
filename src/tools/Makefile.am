EXTRA_DIST = \
	README.md \
	__init__.py \
	ai_profile.py \
	aircraftfu.py \
	test_aircraftfu.py \
	brushfu.py \
	test_brushfu.py \
	grassfu.py \
	test_grassfu.py \
	groundfu.py \
	test_groundfu.py \
	heightfu.py \
	test_heightfu.py \
	mapfile.py \
	test_mapfile.py \
	overlayfu.py \
	test_overlayfu.py \
	sceneryfu.py \
	test_sceneryfu.py \
	terrainfu.py \
	test_terrainfu.py \
	tools-env.sh \
	matfu.py \
	test_matfu.py \
	unpak.py \
	mdl2obj.py \
	md22obj.py \
	md32obj.py \
	test_md32obj.py \
	md3.py \
	md3fu.py \
	objfu.py \
	test_objfu.py \
	playerfu.py \
 	pyproject.toml \
	skyfu.py \
	tintfu.py \
	symbolicate_dmp.py \
	verify_projects.py

.PHONY: install-tools
install-tools:
	python3 -m venv .venv
	PYTHONDONTWRITEBYTECODE=1 .venv/bin/python3 -m pip install -e .
	@echo "Tools installed. Activate with: source src/tools/tools-env.sh"
