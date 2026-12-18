CGAME_COMMON_DIR = $(top_srcdir)/src/cgame/common

GAME_DIR = $(top_srcdir)/src/game/default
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

CGUI_DIR = $(CGAME_COMMON_DIR)/ui

cguidir = \
	@PKGLIBDIR@/default/ui

cgui_DATA = \
	$(CGUI_DIR)/DialogViewController.css \
	$(CGUI_DIR)/DialogViewController.json \
	$(CGUI_DIR)/change.wav \
	$(CGUI_DIR)/clack.wav \
	$(CGUI_DIR)/click.wav \
	$(CGUI_DIR)/common.css \
	$(CGUI_DIR)/conback.png \
	$(CGUI_DIR)/loading.png \
	$(CGUI_DIR)/logo.png \
	$(CGUI_DIR)/progress_bar.png

cguibackgroundsdir = \
	@PKGLIBDIR@/default/ui/backgrounds

cguibackgrounds_DATA = \
	$(CGUI_DIR)/backgrounds/0.png \
	$(CGUI_DIR)/backgrounds/1.png \
	$(CGUI_DIR)/backgrounds/2.png \
	$(CGUI_DIR)/backgrounds/3.png \
	$(CGUI_DIR)/backgrounds/4.png \
	$(CGUI_DIR)/backgrounds/5.png

cguifontsdir = \
	@PKGLIBDIR@/default/ui/fonts

cguifonts_DATA = \
	$(CGUI_DIR)/fonts/BarlowCondensed-OFL.txt \
	$(CGUI_DIR)/fonts/BarlowCondensed-SemiBold.ttf \
	$(CGUI_DIR)/fonts/MPlusU-Bold.ttf \
	$(CGUI_DIR)/fonts/MPlusU-OFL.txt \
	$(CGUI_DIR)/fonts/Rajdhani-Bold.ttf \
	$(CGUI_DIR)/fonts/Rajdhani-OFL.txt

cguicontrolsdir = \
	@PKGLIBDIR@/default/ui/controls

cguicontrols_DATA = \
	$(CGUI_DIR)/controls/CommunicationCaptureViewController.css \
	$(CGUI_DIR)/controls/CommunicationCaptureViewController.json \
	$(CGUI_DIR)/controls/ControlsViewController.json \
	$(CGUI_DIR)/controls/CrosshairHudViewController.css \
	$(CGUI_DIR)/controls/CrosshairHudViewController.json \
	$(CGUI_DIR)/controls/HeadTrackingViewController.json \
	$(CGUI_DIR)/controls/JoystickViewController.css \
	$(CGUI_DIR)/controls/JoystickViewController.json \
	$(CGUI_DIR)/controls/MovementCombatViewController.css \
	$(CGUI_DIR)/controls/MovementCombatViewController.json

cguieditordir = \
	@PKGLIBDIR@/default/ui/editor

cguieditor_DATA = \
	$(CGUI_DIR)/editor/EditorViewController.json \
	$(CGUI_DIR)/editor/EntityView.json \
	$(CGUI_DIR)/editor/EntityViewController.css \
	$(CGUI_DIR)/editor/EntityViewController.json \
	$(CGUI_DIR)/editor/MaterialViewController.css \
	$(CGUI_DIR)/editor/MaterialViewController.json \
	$(CGUI_DIR)/editor/StageView.json \
	$(CGUI_DIR)/editor/StageViewController.css \
	$(CGUI_DIR)/editor/StageViewController.json \
	$(CGUI_DIR)/editor/editor.css

cguihuddir = \
	@PKGLIBDIR@/default/ui/hud

cguihud_DATA = \
	$(CGUI_DIR)/hud/CameraControlsView.json \
	$(CGUI_DIR)/hud/ChatView.json \
	$(CGUI_DIR)/hud/VoiceView.json \
	$(CGUI_DIR)/hud/CounterView.json \
	$(CGUI_DIR)/hud/DemoControlsView.json \
	$(CGUI_DIR)/hud/PickupView.json \
	$(CGUI_DIR)/hud/PowerupView.json \
	$(CGUI_DIR)/hud/RespawnTimerView.json \
	$(CGUI_DIR)/hud/ScoreView.json \
	$(CGUI_DIR)/hud/StatView.json

cguihuddefaultdir = \
	@PKGLIBDIR@/default/ui/hud/default

cguihuddefault_DATA = \
	$(CGUI_DIR)/hud/default/hud.css \
	$(CGUI_DIR)/hud/default/hud.json \
	$(CGUI_DIR)/hud/default/intermission.css \
	$(CGUI_DIR)/hud/default/intermission.json \
	$(CGUI_DIR)/hud/default/scoreboard.css \
	$(CGUI_DIR)/hud/default/scoreboard.json

cguihudchromedir = \
	@PKGLIBDIR@/default/ui/hud/chrome

cguihudchrome_DATA = \
	$(CGUI_DIR)/hud/chrome/hud.css \
	$(CGUI_DIR)/hud/chrome/hud.json \
	$(CGUI_DIR)/hud/chrome/intermission.css \
	$(CGUI_DIR)/hud/chrome/intermission.json \
	$(CGUI_DIR)/hud/chrome/scoreboard.css \
	$(CGUI_DIR)/hud/chrome/scoreboard.json

cguihomedir = \
	@PKGLIBDIR@/default/ui/home

cguihome_DATA = \
	$(CGUI_DIR)/home/CreditsViewController.css \
	$(CGUI_DIR)/home/CreditsViewController.json \
	$(CGUI_DIR)/home/DemosViewController.css \
	$(CGUI_DIR)/home/DemosViewController.json \
	$(CGUI_DIR)/home/HomeViewController.css \
	$(CGUI_DIR)/home/HomeViewController.json \
	$(CGUI_DIR)/home/LeaderboardViewController.css \
	$(CGUI_DIR)/home/LeaderboardViewController.json \
	$(CGUI_DIR)/home/StatsViewController.css \
	$(CGUI_DIR)/home/StatsViewController.json

cguimaindir = \
	@PKGLIBDIR@/default/ui/main

cguimain_DATA = \
	$(CGUI_DIR)/main/GamesViewController.css \
	$(CGUI_DIR)/main/GamesViewController.json \
	$(CGUI_DIR)/main/LoadingViewController.css \
	$(CGUI_DIR)/main/LoadingViewController.json \
	$(CGUI_DIR)/main/MainView.css \
	$(CGUI_DIR)/main/MainView.json \
	$(CGUI_DIR)/main/UpdateViewController.css \
	$(CGUI_DIR)/main/UpdateViewController.json

cguiplaydir = \
	@PKGLIBDIR@/default/ui/play

cguiplay_DATA = \
	$(CGUI_DIR)/play/CreateServerViewController.css \
	$(CGUI_DIR)/play/CreateServerViewController.json \
	$(CGUI_DIR)/play/JoinServerViewController.css \
	$(CGUI_DIR)/play/JoinServerViewController.json \
	$(CGUI_DIR)/play/PlayViewController.json \
	$(CGUI_DIR)/play/PlayerSetupViewController.css \
	$(CGUI_DIR)/play/PlayerSetupViewController.json \
	$(CGUI_DIR)/play/PracticeViewController.css \
	$(CGUI_DIR)/play/PracticeViewController.json

cguisettingsdir = \
	@PKGLIBDIR@/default/ui/settings

cguisettings_DATA = \
	$(CGUI_DIR)/settings/GraphicsSettings.json \
	$(CGUI_DIR)/settings/SettingsViewController.json \
	$(CGUI_DIR)/settings/SoundSettings.json

cguiteamsdir = \
	@PKGLIBDIR@/default/ui/teams

cguiteams_DATA = \
	$(CGUI_DIR)/teams/TeamPlayerView.json \
	$(CGUI_DIR)/teams/TeamView.json \
	$(CGUI_DIR)/teams/TeamsViewController.css \
	$(CGUI_DIR)/teams/TeamsViewController.json

cguivotedir = \
	@PKGLIBDIR@/default/ui/vote

cguivote_DATA = \
	$(CGUI_DIR)/vote/VoteViewController.css \
	$(CGUI_DIR)/vote/VoteViewController.json

cgamelibdir = \
	@PKGLIBDIR@/default

cgamelib_LTLIBRARIES = \
	cgame.la

cgame_la_SOURCES = \
	bg_item.c \
	bg_nav.c \
	bg_pmove.c \
	bg_pmove_quake.c \
	bg_pmove_quake2.c \
	bg_pmove_quake3.c \
	bg_pmove_quetoo.c \
	bg_pmove_race.c \
	bg_weather.c \
	cg_client.c \
	cg_discord.c \
	cg_editor.c \
	cg_effect.c \
	cg_entity.c \
	cg_entity_effect.c \
	cg_entity_event.c \
	cg_entity_grass.c \
	cg_entity_instance.c \
	cg_entity_misc.c \
	cg_entity_trail.c \
	cg_entity_vegetation.c \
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
	ui/CvarCheckbox.c \
	ui/CvarSelect.c \
	ui/CvarSlider.c \
	ui/CvarTextView.c \
	ui/DialogViewController.c \
	ui/ImageQueue.c \
	ui/MapshotThumbnailView.c \
	ui/controls/CommunicationCaptureViewController.c \
	ui/controls/ControlsViewController.c \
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
