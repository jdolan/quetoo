GAME_COMMON_DIR = $(top_srcdir)/src/game/common

vpath %.c $(srcdir):$(GAME_COMMON_DIR)

AM_CPPFLAGS = \
	-I$(top_srcdir)/src \
	-I$(GAME_COMMON_DIR)

AM_CFLAGS = \
	-ffp-contract=off \
	-fms-extensions \
	-Wno-microsoft-anon-tag \
	@SO_CFLAGS@ \
	@BASE_CFLAGS@ \
	@OBJECTIVELY_CFLAGS@ \
	@SDL3_CFLAGS@

gamelibdir = \
	@PKGLIBDIR@/aces

gamelib_LTLIBRARIES = \
	game.la

gamelib_DATA = \
	game.lst

game_la_SOURCES = \
	bg_aircraft.c \
	bg_clouds.c \
	bg_flight.c \
	bg_item.c \
	bg_nav.c \
	bg_pmove.c \
	bg_vegetation.c \
	bg_vehicle.c \
	bg_weather.c \
	g_aces_aerodrome.c \
	g_aces_ai.c \
	g_aces_antiaircraft.c \
	g_aces_artillery.c \
	g_aces_aircraft.c \
	g_aces_balloon.c \
	g_aces_searchlight.c \
	g_aces_client.c \
	g_aces_damage.c \
	g_aces_engine.c \
	g_aces_flight.c \
	g_aces_level.c \
	g_aces_mission.c \
	g_aces_objective.c \
	g_aces_scenario.c \
	g_aces_road.c \
	g_aces_vegetation.c \
	g_aces_vehicle.c \
	g_aces_weapon.c \
	g_aces_wreck.c \
	g_ai_combat.c \
	g_ai_goal.c \
	g_ai_grid.c \
	g_ai_info.c \
	g_ai_item.c \
	g_ai_main.c \
	g_ai_node.c \
	g_ai_profile.c \
	g_ai_state.c \
	g_client.c \
	g_client_chase.c \
	g_client_stats.c \
	g_client_view.c \
	g_cmd.c \
	g_combat.c \
	g_effect.c \
	g_entity.c \
	g_entity_func.c \
	g_entity_info.c \
	g_entity_misc.c \
	g_entity_target.c \
	g_entity_trigger.c \
	g_intermission.c \
	g_item.c \
	g_main.c \
	g_module.c \
	g_physics.c \
	g_rules.c \
	g_sound.c \
	g_util.c \
	g_vote.c \
	g_weapon.c \
	g_weather.c

game_la_LDFLAGS = \
	-avoid-version \
	-module \
	-no-undefined \
	-shared

game_la_LIBADD = \
	$(top_builddir)/src/shared/libshared.la \
	@OBJECTIVELY_LIBS@
