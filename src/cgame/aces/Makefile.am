CGAME_COMMON_DIR = $(top_srcdir)/src/cgame/common

GAME_DIR = $(top_srcdir)/src/game/aces
GAME_COMMON_DIR = $(top_srcdir)/src/game/common

vpath %.c $(srcdir):$(CGAME_COMMON_DIR):$(GAME_DIR):$(GAME_COMMON_DIR)

AM_CPPFLAGS = \
	-DG_ACES \
	-I$(top_srcdir)/src \
	-I$(top_srcdir)/src/cgame \
	-I$(CGAME_COMMON_DIR) \
	-I$(CGAME_COMMON_DIR)/ui \
	-I$(CGAME_COMMON_DIR)/ui/controls \
	-I$(CGAME_COMMON_DIR)/ui/editor \
	-I$(CGAME_COMMON_DIR)/ui/home \
	-I$(CGAME_COMMON_DIR)/ui/hud \
	-I$(CGAME_COMMON_DIR)/ui/main \
	-I$(CGAME_COMMON_DIR)/ui/play \
	-I$(CGAME_COMMON_DIR)/ui/settings \
	-I$(CGAME_COMMON_DIR)/ui/teams \
	-I$(CGAME_COMMON_DIR)/ui/vote \
	-I$(srcdir)/ui/controls \
	-I$(srcdir)/ui/hud \
	-I$(srcdir)/ui/main \
	-I$(srcdir)/ui/play \
	-I$(srcdir)/ui/respawn \
	-I$(srcdir)/ui/settings \
	-I$(GAME_DIR) \
	-I$(GAME_COMMON_DIR)

AM_CFLAGS = \
	-ffp-contract=off \
	@SO_CFLAGS@ \
	@BASE_CFLAGS@ \
	@OBJECTIVELY_CFLAGS@ \
	@OBJECTIVELYMVC_CFLAGS@ \
	@OPENAL_CFLAGS@ \
	@SDL3_CFLAGS@ \
	@SNDFILE_CFLAGS@

cguidir = \
	@PKGLIBDIR@/aces/ui

cgui_DATA = \
	ui/aces.css

cguihudacesdir = \
	@PKGLIBDIR@/aces/ui/hud/aces

cguihudaces_DATA = \
	ui/hud/aces/chart.css \
	ui/hud/aces/hud.css \
	ui/hud/aces/hud.json \
	ui/hud/aces/scoreboard.css \
	ui/hud/aces/scoreboard.json

cguicontrolsdir = \
	@PKGLIBDIR@/aces/ui/controls

cguicontrols_DATA = \
	ui/controls/DevicesTab.json \
	ui/controls/FlightControlsViewController.css \
	ui/controls/FlightTab.json \
	ui/controls/GeneralTab.json \
	ui/controls/ViewTab.json

cguiplaydir = \
	@PKGLIBDIR@/aces/ui/play

cguiplay_DATA = \
	ui/play/AcesCampaignViewController.css \
	ui/play/AcesCreateServerViewController.css \
	ui/play/AcesCreateServerViewController.json \
	ui/play/AcesSortieViewController.css \
	ui/play/AcesSortieViewController.json

cguirespawndir = \
	@PKGLIBDIR@/aces/ui/respawn

cguirespawn_DATA = \
	ui/respawn/AircraftViewerViewController.css \
	ui/respawn/AircraftViewerViewController.json \
	ui/respawn/RespawnViewController.css \
	ui/respawn/RespawnViewController.json

cguisettingsdir = \
	@PKGLIBDIR@/aces/ui/settings

cguisettings_DATA = \
	ui/settings/AcesSettingsViewController.css \
	ui/settings/DistanceSettings.json \
	ui/settings/LiverySettings.json \
	ui/settings/VegetationSettings.json

cgamelibdir = \
	@PKGLIBDIR@/aces

cgamelib_LTLIBRARIES = \
	cgame.la

cgame_la_SOURCES = \
	bg_aircraft.c \
	bg_clouds.c \
	bg_flight.c \
	bg_item.c \
	bg_nav.c \
	bg_pmove.c \
	bg_weather.c \
	cg_aces.h \
	cg_aces_aircraft.c \
	cg_aces_ambience.c \
	cg_aces_ambience.h \
	cg_aces_artillery.c \
	cg_aces_balloon.c \
	cg_aces_bullet.c \
	cg_aces_controls.c \
	cg_aces_debris.c \
	cg_aces_engine.c \
	cg_aces_entity.c \
	cg_aces_flare.c \
	cg_aces_flare.h \
	cg_aces_goggles.c \
	cg_aces_goggles.h \
	cg_aces_names.c \
	cg_aces_names.h \
	cg_aces_menu.c \
	cg_aces_menu.h \
	cg_aces_scatter.c \
	cg_aces_scatter.h \
	cg_aces_scenery.c \
	cg_aces_team.c \
	cg_aces_turf.c \
	cg_aces_turf.h \
	cg_aces_vegetation.c \
	cg_aces_view.c \
	cg_aces_weather.c \
	cg_aces_windsock.c \
	cg_aces_windsock.h \
	cg_client.c \
	cg_demo.c \
	cg_discord.c \
	cg_editor.c \
	cg_effect.c \
	cg_entity.c \
	cg_entity_effect.c \
	cg_entity_event.c \
	cg_entity_misc.c \
	cg_entity_trail.c \
	cg_flare.c \
	cg_hud.c \
	cg_hud_draw.c \
	cg_input.c \
	cg_intermission.c \
	cg_inventory.c \
	cg_light.c \
	cg_main.c \
	cg_media.c \
	cg_module.c \
	cg_parts.c \
	cg_muzzle_flash.c \
	cg_nav.c \
	cg_portal.c \
	cg_practice.c \
	cg_predict.c \
	cg_score.c \
	cg_sound.c \
	cg_sprite.c \
	cg_temp_entity.c \
	cg_ui.c \
	cg_view.c \
	cg_vote.c \
	cg_weapon.c \
	cg_weather.c \
	ui/BindTextView.c \
	ui/CvarToggleSwitch.c \
	ui/CvarButtonSelect.c \
	ui/CvarSelect.c \
	ui/CvarSlider.c \
	ui/CvarTextView.c \
	ui/DialogViewController.c \
	ui/ImageQueue.c \
	ui/MapshotThumbnailView.c \
	ui/controls/CommunicationCaptureViewController.c \
	ui/controls/ControlsViewController.c \
	ui/controls/FlightControlsViewController.c \
	ui/controls/FlightControlsViewController.h \
	ui/controls/CrosshairHudViewController.c \
	ui/controls/CrosshairPreviewView.c \
	ui/controls/HeadTrackingAxisView.c \
	ui/controls/HeadTrackingViewController.c \
	ui/controls/JoystickAxisView.c \
	ui/controls/JoystickViewController.c \
	ui/controls/MovementCombatViewController.c \
	ui/editor/EditorViewController.c \
	ui/editor/EntityView.c \
	ui/editor/EntityViewController.c \
	ui/editor/MaterialViewController.c \
	ui/editor/StageView.c \
	ui/editor/StageViewController.c \
	ui/home/CreditsViewController.c \
	ui/home/DemoList.c \
	ui/home/DemosCollectionItemView.c \
	ui/home/DemosCollectionView.c \
	ui/home/DemosViewController.c \
	ui/home/HomeViewController.c \
	ui/home/LeaderboardViewController.c \
	ui/home/StatsViewController.c \
	ui/hud/CameraControlsView.c \
	ui/hud/BlendView.c \
	ui/hud/CenterPrintView.c \
	ui/hud/ChatView.c \
	ui/hud/ConsoleText.c \
	ui/hud/ChaseView.c \
	ui/hud/CounterView.c \
	ui/hud/CrosshairView.c \
	ui/hud/DemoControlsView.c \
	ui/hud/DiagnosticsView.c \
	ui/hud/FpsView.c \
	ui/hud/HudViewController.c \
	ui/hud/IntermissionView.c \
	ui/hud/ItemTimerView.c \
	ui/hud/NotifyView.c \
	ui/hud/OverlayText.c \
	ui/hud/PickupView.c \
	ui/hud/PingView.c \
	ui/hud/PowerupView.c \
	ui/hud/RespawnTimerView.c \
	ui/hud/ScoreView.c \
	ui/hud/ScoreboardView.c \
	ui/hud/SpectatorView.c \
	ui/hud/StatView.c \
	ui/hud/TargetNameView.c \
	ui/hud/TeamBannerView.c \
	ui/hud/TeamScoreView.c \
	ui/hud/TimeView.c \
	ui/hud/VoiceView.c \
	ui/hud/VoteView.c \
	ui/hud/WeaponBarView.c \
	ui/hud/AcesScoreboardView.c \
	ui/hud/AcesScoreboardView.h \
	ui/hud/AcesTargetNameView.c \
	ui/hud/AcesTargetNameView.h \
	ui/hud/AcesTeamScoreView.c \
	ui/hud/AcesTeamScoreView.h \
	ui/hud/CapsView.c \
	ui/hud/CapsView.h \
	ui/hud/ChartView.c \
	ui/hud/ChartView.h \
	ui/hud/ConsumableView.c \
	ui/hud/ConsumableView.h \
	ui/hud/GaugeView.c \
	ui/hud/GaugeView.h \
	ui/hud/BombSightView.c \
	ui/hud/BombSightView.h \
	ui/hud/GogglesView.c \
	ui/hud/GogglesView.h \
	ui/hud/InstrumentView.c \
	ui/hud/InstrumentView.h \
	ui/hud/MarkersView.c \
	ui/hud/MarkersView.h \
	ui/hud/TeamStripeView.c \
	ui/hud/TeamStripeView.h \
	ui/hud/WindArrowView.c \
	ui/hud/WindArrowView.h \
	ui/hud/WindView.c \
	ui/hud/WindView.h \
	ui/main/AcesMainViewController.c \
	ui/main/AcesMainViewController.h \
	ui/main/GameCollectionItemView.c \
	ui/main/GamesViewController.c \
	ui/main/LoadingViewController.c \
	ui/main/MainView.c \
	ui/main/MainViewController.c \
	ui/main/UpdateViewController.c \
	ui/play/AcesBotCollectionItemView.c \
	ui/play/AcesBotCollectionItemView.h \
	ui/play/AcesCampaignViewController.c \
	ui/play/AcesCampaignViewController.h \
	ui/play/AcesCreateServerViewController.c \
	ui/play/AcesCreateServerViewController.h \
	ui/play/AcesSortieViewController.c \
	ui/play/AcesSortieViewController.h \
	ui/play/AcesFlyViewController.c \
	ui/play/AcesFlyViewController.h \
	ui/play/AcesJoinViewController.c \
	ui/play/AcesJoinViewController.h \
	ui/play/AcesMapListCollectionView.c \
	ui/play/AcesMapListCollectionView.h \
	ui/play/AcesPilotViewController.c \
	ui/play/AcesPilotViewController.h \
	ui/play/AiCollectionItemView.c \
	ui/play/AiCollectionView.c \
	ui/play/CreateServerViewController.c \
	ui/play/JoinServerViewController.c \
	ui/play/MapList.c \
	ui/play/MapListCollectionItemView.c \
	ui/play/MapListCollectionView.c \
	ui/play/PlayViewController.c \
	ui/play/PlayerModelView.c \
	ui/play/PlayerSetupViewController.c \
	ui/play/PracticeViewController.c \
	ui/settings/CaptureLevelView.c \
	ui/settings/CaptureLevelView.h \
	ui/settings/AcesSettingsViewController.c \
	ui/settings/AcesSettingsViewController.h \
	ui/settings/SettingsViewController.c \
	ui/teams/TeamPlayerView.c \
	ui/teams/TeamView.c \
	ui/respawn/AircraftModelView.c \
	ui/respawn/AircraftModelView.h \
	ui/respawn/AircraftViewerViewController.c \
	ui/respawn/AircraftViewerViewController.h \
	ui/respawn/RespawnViewController.c \
	ui/respawn/RespawnViewController.h \
	ui/teams/TeamsViewController.c \
	ui/vote/VoteViewController.c

cgame_la_LDFLAGS = \
	-avoid-version \
	-module \
	-no-undefined \
	-shared

cgame_la_LIBADD = \
	$(top_builddir)/src/shared/libshared.la \
	$(top_builddir)/deps/discord-rpc/src/libdiscord-rpc.la \
	@OBJECTIVELY_LIBS@ \
	@OBJECTIVELYMVC_LIBS@

if APPLE
cgame_la_LIBADD += -lc++
cgame_la_LDFLAGS += -framework AppKit
else
cgame_la_LIBADD += -lstdc++
endif
