SUBDIRS = \
	@GAME_MODULES@

noinst_HEADERS = \
	cgame.h

# The client games' common UI and the engine chrome of the menus, which every client game loads from
# the default game's directory. They are installed whichever game modules are built, so that a build
# without the default module, such as Aces's, has them.

CGUI_DIR = $(top_srcdir)/src/cgame/common/ui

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
	$(CGUI_DIR)/logo.png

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

cguiviewerdir = \
	@PKGLIBDIR@/default/ui/viewer

cguiviewer_DATA = \
	$(CGUI_DIR)/viewer/ViewerViewController.css \
	$(CGUI_DIR)/viewer/ViewerViewController.json

cguivotedir = \
	@PKGLIBDIR@/default/ui/vote

cguivote_DATA = \
	$(CGUI_DIR)/vote/VoteViewController.css \
	$(CGUI_DIR)/vote/VoteViewController.json
