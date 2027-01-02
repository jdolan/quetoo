if BUILD_TESTS

TESTS_CFLAGS = \
	-I$(top_srcdir)/src \
	@BASE_CFLAGS@ \
	@CHECK_CFLAGS@ \
	@OBJECTIVELY_CFLAGS@ \
	@SDL3_CFLAGS@
	
TESTS_LIBS = \
	libtests.la \
	@BASE_LIBS@ \
	@CHECK_LIBS@ \
	@OBJECTIVELY_LIBS@ \
	@SDL3_LIBS@

noinst_LTLIBRARIES = \
	libtests.la

noinst_HEADERS = \
	tests.h

libtests_la_SOURCES = \
	tests.c
libtests_la_CFLAGS = \
	$(TESTS_CFLAGS)
libtests_la_LDFLAGS = \
	-shared
libtests_la_LIBADD = \
	$(top_builddir)/src/common/libcommon.la

TESTS = \
	check_aces \
	check_aces_menu \
	check_aces_placement \
	check_archive \
	check_atlas \
	check_box \
	check_cm_test \
	check_cmd \
	check_color \
	check_cvar \
	check_demo \
	check_entity \
	check_entity_brushes \
	check_filesystem \
	check_g_aces \
	check_g_ai \
	check_g_duel \
	check_g_race \
	check_http \
	check_installer \
	check_manifest \
	check_master \
	check_material \
	check_mem \
	check_net_chan \
	check_net_message \
	check_pmove \
	check_r_instance \
	check_r_media \
	check_shared \
	check_sv_connect \
	check_vector \
	check_weather \
	check_winding

noinst_PROGRAMS = $(TESTS)

check_aces_SOURCES = \
	check_aces.c \
	check_aces_ai.c \
	check_aces_airship.c \
	check_aces_damage.c \
	check_aces_data.c \
	check_aces_engine.c \
	check_aces_flight.c \
	check_aces_ground.c \
	check_aces_guns.c \
	check_aces_handling.c \
	check_aces_names.c \
	check_aces_parts.c \
	check_aces_turf.c \
	check_aces_units.c \
	check_aces_weather.c \
	check_aces_wind.c \
	tests_aces.c \
	tests_aces.h \
	$(top_srcdir)/src/cgame/aces/cg_aces_ambience.c \
	$(top_srcdir)/src/cgame/aces/cg_aces_flare.c \
	$(top_srcdir)/src/cgame/aces/cg_aces_goggles.c \
	$(top_srcdir)/src/cgame/aces/cg_aces_names.c \
	$(top_srcdir)/src/cgame/aces/cg_aces_turf.c \
	$(top_srcdir)/src/cgame/aces/cg_aces_units.c \
	$(top_srcdir)/src/cgame/aces/cg_aces_windsock.c \
	$(top_srcdir)/src/cgame/aces/cg_parts.c \
	$(top_srcdir)/src/game/aces/bg_aircraft.c \
	$(top_srcdir)/src/game/aces/bg_clouds.c \
	$(top_srcdir)/src/game/aces/bg_flight.c \
	$(top_srcdir)/src/game/aces/bg_pmove.c \
	$(top_srcdir)/src/game/aces/bg_vehicle.c \
	$(top_srcdir)/src/game/common/bg_weather.c \
	$(top_srcdir)/src/game/aces/g_aces_flight.c
check_aces_CFLAGS = \
	-I$(top_srcdir)/src \
	-I$(top_srcdir)/src/cgame/aces \
	-I$(top_srcdir)/src/game/aces \
	-I$(top_srcdir)/src/game/common \
	-ffp-contract=off \
	-fms-extensions \
	-Wno-microsoft-anon-tag \
	-DACES_DATA_DEFAULT='"$(abs_top_srcdir)/../aces-data/target/aces"' \
	$(TESTS_CFLAGS)
check_aces_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_aces_menu_SOURCES = \
	check_aces_menu.c \
	$(top_srcdir)/src/cgame/aces/cg_aces_menu.c
check_aces_menu_CFLAGS = \
	-I$(top_srcdir)/src \
	-I$(top_srcdir)/src/cgame/aces \
	$(TESTS_CFLAGS)
check_aces_menu_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_aces_placement_SOURCES = \
	check_aces_placement.c \
	$(top_srcdir)/src/cgame/aces/cg_aces_placement.c \
	$(top_srcdir)/src/game/aces/bg_hedges.c \
	$(top_srcdir)/src/game/aces/bg_vegetation.c
check_aces_placement_CFLAGS = \
	-I$(top_srcdir)/src \
	-I$(top_srcdir)/src/cgame/aces \
	-I$(top_srcdir)/src/game/aces \
	$(TESTS_CFLAGS)
check_aces_placement_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_archive_SOURCES = \
	check_archive.c
check_archive_CFLAGS = \
	$(TESTS_CFLAGS)
check_archive_LDADD = \
	$(TESTS_LIBS)

check_atlas_SOURCES = \
	check_atlas.c
check_atlas_CFLAGS = \
	$(TESTS_CFLAGS)
check_atlas_LDADD = \
	$(TESTS_LIBS)

check_box_SOURCES = \
	check_box.c
check_box_CFLAGS = \
	$(TESTS_CFLAGS)
check_box_LDADD = \
	$(TESTS_LIBS)

check_cm_test_SOURCES = \
	check_cm_test.c
check_cm_test_CFLAGS = \
	$(TESTS_CFLAGS)
check_cm_test_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_cmd_SOURCES = \
	check_cmd.c
check_cmd_CFLAGS = \
	$(TESTS_CFLAGS)
check_cmd_LDADD = \
	$(TESTS_LIBS)

check_color_SOURCES = \
	check_color.c
check_color_CFLAGS = \
	$(TESTS_CFLAGS)
check_color_LDADD = \
	$(TESTS_LIBS)

check_cvar_SOURCES = \
	check_cvar.c
check_cvar_CFLAGS = \
	$(TESTS_CFLAGS)
check_cvar_LDADD = \
	$(TESTS_LIBS)

check_demo_SOURCES = \
	check_demo.c \
	$(top_srcdir)/src/client/cl_demo.c \
	$(top_srcdir)/src/server/sv_demo.c
check_demo_CFLAGS = \
	-I$(top_srcdir)/src \
	@OPENAL_CFLAGS@ \
	@SNDFILE_CFLAGS@ \
	$(TESTS_CFLAGS)
check_demo_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/net/libnet.la

check_entity_SOURCES = \
	check_entity.c
check_entity_CFLAGS = \
	$(TESTS_CFLAGS)
check_entity_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_entity_brushes_SOURCES = \
	check_entity_brushes.c
check_entity_brushes_CFLAGS = \
	$(TESTS_CFLAGS)
check_entity_brushes_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_filesystem_SOURCES = \
	check_filesystem.c
check_filesystem_CFLAGS = \
	$(TESTS_CFLAGS)
check_filesystem_LDADD = \
	$(TESTS_LIBS)

check_g_aces_SOURCES = \
	check_g_aces.c \
	check_g_aces_ai.c \
	check_g_aces_ai_landing.c \
	check_g_aces_balloon.c \
	check_g_aces_engine.c \
	check_g_aces_flight.c \
	check_g_aces_ground_guns.c \
	check_g_aces_mission.c \
	check_g_aces_objective.c \
	check_g_aces_parked.c \
	check_g_aces_roster.c \
	check_g_aces_scenario.c \
	check_g_aces_score.c \
	check_g_aces_spawn.c \
	check_g_aces_tree.c \
	check_g_aces_vehicle.c \
	check_g_aces_weapon.c \
	check_g_aces_wreck.c \
	tests_aces.c \
	tests_aces.h \
	tests_g_aces.c \
	tests_g_aces.h \
	$(top_srcdir)/src/game/aces/bg_aircraft.c \
	$(top_srcdir)/src/game/aces/bg_clouds.c \
	$(top_srcdir)/src/game/aces/bg_flight.c \
	$(top_srcdir)/src/game/aces/bg_pmove.c \
	$(top_srcdir)/src/game/aces/bg_vegetation.c \
	$(top_srcdir)/src/game/aces/bg_vehicle.c \
	$(top_srcdir)/src/game/common/bg_weather.c \
	$(top_srcdir)/src/game/aces/g_aces_aerodrome.c \
	$(top_srcdir)/src/game/aces/g_aces_ai.c \
	$(top_srcdir)/src/game/aces/g_aces_aircraft.c \
	$(top_srcdir)/src/game/aces/g_aces_antiaircraft.c \
	$(top_srcdir)/src/game/aces/g_aces_artillery.c \
	$(top_srcdir)/src/game/aces/g_aces_balloon.c \
	$(top_srcdir)/src/game/aces/g_aces_client.c \
	$(top_srcdir)/src/game/aces/g_aces_engine.c \
	$(top_srcdir)/src/game/aces/g_aces_flight.c \
	$(top_srcdir)/src/game/aces/g_aces_mission.c \
	$(top_srcdir)/src/game/aces/g_aces_objective.c \
	$(top_srcdir)/src/game/aces/g_aces_scenario.c \
	$(top_srcdir)/src/game/aces/g_aces_searchlight.c \
	$(top_srcdir)/src/game/aces/g_aces_vegetation.c \
	$(top_srcdir)/src/game/aces/g_aces_road.c \
	$(top_srcdir)/src/game/aces/g_aces_vehicle.c \
	$(top_srcdir)/src/game/aces/g_aces_weapon.c \
	$(top_srcdir)/src/game/aces/g_aces_wreck.c
check_g_aces_CFLAGS = \
	-I$(top_srcdir)/src \
	-I$(top_srcdir)/src/game/aces \
	-I$(top_srcdir)/src/game/common \
	-ffp-contract=off \
	-fms-extensions \
	-Wno-microsoft-anon-tag \
	-DACES_DATA_DEFAULT='"$(abs_top_srcdir)/../aces-data/target/aces"' \
	$(TESTS_CFLAGS)
check_g_aces_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_g_ai_SOURCES = \
	check_g_ai.c \
	$(top_srcdir)/src/game/common/g_ai_info.c
check_g_ai_CFLAGS = \
	-I$(top_srcdir)/src \
	-I$(top_srcdir)/src/game/default \
	-I$(top_srcdir)/src/game/common \
	-fms-extensions \
	-Wno-microsoft-anon-tag \
	$(TESTS_CFLAGS)
check_g_ai_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_g_duel_SOURCES = \
	check_g_duel.c \
	$(top_srcdir)/src/game/common/g_duel.c \
	$(top_srcdir)/src/game/common/g_warmup.c \
	$(top_srcdir)/src/game/default/bg_item.c
check_g_duel_CFLAGS = \
	-I$(top_srcdir)/src \
	-I$(top_srcdir)/src/game/default \
	-I$(top_srcdir)/src/game/common \
	-fms-extensions \
	-Wno-microsoft-anon-tag \
	$(TESTS_CFLAGS)
check_g_duel_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_g_race_SOURCES = \
	check_g_race.c \
	$(top_srcdir)/src/game/common/bg_pmove.c \
	$(top_srcdir)/src/game/common/bg_pmove_quake.c \
	$(top_srcdir)/src/game/common/bg_pmove_quake2.c \
	$(top_srcdir)/src/game/common/bg_pmove_quake3.c \
	$(top_srcdir)/src/game/common/bg_pmove_quetoo.c \
	$(top_srcdir)/src/game/common/bg_pmove_race.c \
	$(top_srcdir)/src/game/race/g_race_records.c \
	$(top_srcdir)/src/game/race/g_race_replay.c
check_g_race_CFLAGS = \
	-I$(top_srcdir)/src \
	-I$(top_srcdir)/src/game/common \
	-I$(top_srcdir)/src/game/race \
	-ffp-contract=off \
	-fms-extensions \
	-Wno-microsoft-anon-tag \
	$(TESTS_CFLAGS)
check_g_race_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_http_SOURCES = \
	check_http.c
check_http_CFLAGS = \
	$(TESTS_CFLAGS) \
	@OBJECTIVELY_CFLAGS@
check_http_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/net/libnet.la

check_installer_SOURCES = \
	check_installer.c
check_installer_CFLAGS = \
	$(TESTS_CFLAGS)
check_installer_LDADD = \
	$(TESTS_LIBS)

check_manifest_SOURCES = \
	check_manifest.c
check_manifest_CFLAGS = \
	$(TESTS_CFLAGS)
check_manifest_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_master_SOURCES = \
	check_master.c
check_master_CFLAGS = \
	$(TESTS_CFLAGS)
check_master_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/net/libnet.la

check_material_SOURCES = \
	check_material.c
check_material_CFLAGS = \
	$(TESTS_CFLAGS)
check_material_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_mem_SOURCES = \
	check_mem.c
check_mem_CFLAGS = \
	$(TESTS_CFLAGS)
check_mem_LDADD = \
	$(TESTS_LIBS)

check_net_chan_SOURCES = \
	check_net_chan.c
check_net_chan_CFLAGS = \
	$(TESTS_CFLAGS)
check_net_chan_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/net/libnet.la

check_net_message_SOURCES = \
	check_net_message.c
check_net_message_CFLAGS = \
	-I$(top_srcdir)/src \
	$(TESTS_CFLAGS)
check_net_message_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/net/libnet.la

check_pmove_SOURCES = \
	check_pmove.c \
	$(top_srcdir)/src/game/common/bg_pmove.c \
	$(top_srcdir)/src/game/common/bg_pmove_quake.c \
	$(top_srcdir)/src/game/common/bg_pmove_quake2.c \
	$(top_srcdir)/src/game/common/bg_pmove_quake3.c \
	$(top_srcdir)/src/game/common/bg_pmove_quetoo.c \
	$(top_srcdir)/src/game/common/bg_pmove_race.c
check_pmove_CFLAGS = \
	-I$(top_srcdir)/src \
	-fms-extensions \
	-Wno-microsoft-anon-tag \
	$(TESTS_CFLAGS)
check_pmove_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_r_instance_SOURCES = \
	check_r_instance.c
check_r_instance_CFLAGS = \
	-I$(top_srcdir)/src/client/renderer \
	$(TESTS_CFLAGS)
check_r_instance_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/client/renderer/librenderer.la \
	$(top_builddir)/src/collision/libcollision.la

check_r_media_SOURCES = \
	check_r_media.c
check_r_media_CFLAGS = \
	-I$(top_srcdir)/src/client/renderer \
	$(TESTS_CFLAGS)
check_r_media_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/client/renderer/librenderer.la \
	$(top_builddir)/src/collision/libcollision.la

check_shared_SOURCES = \
	check_shared.c
check_shared_CFLAGS = \
	-I$(top_srcdir)/src \
	$(TESTS_CFLAGS)
check_shared_LDADD = \
	$(TESTS_LIBS)

check_sv_connect_SOURCES = \
	check_sv_connect.c \
	$(top_srcdir)/src/server/sv_main.c \
	$(top_srcdir)/src/server/sv_send.c
check_sv_connect_CFLAGS = \
	-I$(top_srcdir)/src \
	$(TESTS_CFLAGS)
check_sv_connect_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/net/libnet.la

check_vector_SOURCES = \
	check_vector.c
check_vector_CFLAGS = \
	$(TESTS_CFLAGS)
check_vector_LDADD = \
	$(TESTS_LIBS)

check_weather_SOURCES = \
	check_weather.c \
	$(top_srcdir)/src/game/common/bg_weather.c
check_weather_CFLAGS = \
	-I$(top_srcdir)/src/game/common \
	$(TESTS_CFLAGS)
check_weather_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

check_winding_SOURCES = \
	check_winding.c
check_winding_CFLAGS = \
	$(TESTS_CFLAGS)
check_winding_LDADD = \
	$(TESTS_LIBS) \
	$(top_builddir)/src/collision/libcollision.la

endif
