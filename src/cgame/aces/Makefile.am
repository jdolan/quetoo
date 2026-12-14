CGAME_COMMON_DIR = $(top_srcdir)/src/cgame/common

GAME_DIR = $(top_srcdir)/src/game/aces
GAME_COMMON_DIR = $(top_srcdir)/src/game/common

vpath %.c $(srcdir):$(CGAME_COMMON_DIR):$(GAME_DIR):$(GAME_COMMON_DIR)

AM_CPPFLAGS = \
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
	-I$(srcdir)/ui/respawn \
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

cguihuddefaultdir = \
	@PKGLIBDIR@/aces/ui/hud/default

cguihuddefault_DATA = \
	ui/hud/default/hud.json \
	ui/hud/default/scoreboard.json

cguihudchromedir = \
	@PKGLIBDIR@/aces/ui/hud/chrome

cguihudchrome_DATA = \
	ui/hud/chrome/hud.json \
	ui/hud/chrome/scoreboard.json

cguicontrolsdir = \
	@PKGLIBDIR@/aces/ui/controls

cguicontrols_DATA = \
	ui/controls/EngineTab.json \
	ui/controls/FlightControlsViewController.css \
	ui/controls/FlightTab.json \
	ui/controls/ViewTab.json \
	ui/controls/WeaponsTab.json

cguirespawndir = \
	@PKGLIBDIR@/aces/ui/respawn

cguirespawn_DATA = \
	ui/respawn/RespawnViewController.css \
	ui/respawn/RespawnViewController.json

cgamelibdir = \
	@PKGLIBDIR@/aces

cgamelib_LTLIBRARIES = \
	cgame.la

cgame_la_SOURCES = \
	bg_flight.c \
	bg_item.c \
	bg_nav.c \
	bg_pmove.c \
	cg_client.c \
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
	ui/BindTextView.c \
	ui/CvarCheckbox.c \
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
	ui/main/GameCollectionItemView.c \
	ui/main/GamesViewController.c \
	ui/main/LoadingViewController.c \
	ui/main/MainView.c \
	ui/main/MainViewController.c \
	ui/main/UpdateViewController.c \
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
	ui/settings/SettingsViewController.c \
	ui/teams/TeamPlayerView.c \
	ui/teams/TeamView.c \
	ui/respawn/AircraftModelView.c \
	ui/respawn/AircraftModelView.h \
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
