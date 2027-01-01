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

#pragma once

#include "cg_types.h"
#include "bg_vote.h"

#if defined(__CG_LOCAL_H__)

/**
 * @brief The contract every client game module implements for the common sources,
 * and the single authoritative list of the client's variation points.
 *
 * @details This is the client half of `g_module.h`, and it works the same way:
 * common code calls these, each module defines them, and a variation point that
 * several optional features may each want a say in is a chainable hook rather
 * than a named function. Common holds the default behaviour as a `_Common` tail
 * in the domain file that calls it; a feature installs itself over the top in its
 * own `_Init`, keeping the value it displaced to call as `previous`.
 *
 * A hook MUST be installed from `Cg_Init`, behind a `static bool installed`, and
 * never from anything per-level or per-connection. `Cg_Init` runs more than once
 * per process: the client calls it at startup, when the `game` cvar changes, when
 * a server reports a different game directory, and on `r_restart` - which
 * re-initializes the *same* module image. `dlclose` does not unload the client
 * game on macOS, so the file statics survive all four, and installing a second
 * time would set `previous.X` to this feature's own function and spin the first call
 * forever.
 *
 * @remarks A guard MUST name a feature - `G_CTF`, `G_HOOK`, `G_TECH` - and never
 * a module, and the client game MUST be built with the same feature defines as
 * its game module. The two sides share that module's `g_types.h`, so a define set
 * that differs between them shifts the wire layout and presents as a network
 * fault rather than a build failure.
 */

/**
 * @defgroup cg-module-contract Module contract
 * @brief What every client game module defines for itself. A missing definition is
 * a link error, which is how a new module learns what it owes.
 * @{
 */

/**
 * @brief The module's own initialization, called from `Cg_Init` after the features
 * common ships have installed themselves.
 * @details This is where a module installs the hooks for behaviour that is its own
 * rather than one of common's features. It exists because a mod Quetoo does not
 * ship can only add files to its own directory: it cannot add a call to `Cg_Init`,
 * and a guard named after it could never be committed here, so without this seam
 * its only way to install a hook would be to fork `cg_main.c`.
 *
 * Every module MUST define it, even if the body is empty. Being called last means
 * a module's hooks sit at the head of every chain, so they may wrap a shipped
 * feature rather than only precede the tail.
 */
void Cg_Module_Init(void);

/**
 * @brief The module's own shutdown, called from `Cg_Shutdown` before the client
 * game's memory tags are freed, so that a module may still touch what it
 * allocated.
 * @details Every module MUST define it, even if the body is empty.
 *
 * This is for what a module allocated or opened, and **MUST NOT uninstall
 * hooks**. `Cg_Init` and `Cg_Shutdown` run on every client game initialization,
 * while a hook installs exactly once per module image, behind a `static bool
 * installed` - so uninstalling here would tear a link out of a chain that the next
 * `Cg_Init` declines to rebuild. Chains are not unwound; they are built once and
 * left.
 */
void Cg_Module_Shutdown(void);

/**
 * @}
 * @defgroup cg-hooks-hud Heads up display
 * @brief What the HUD is made of, and how it is arranged. Tail in cg_hud.c.
 * @{
 */

/**
 * @brief Formats text that the HUD shows, and that may name players, as the module would have
 * their names read: the lines of the console that the notify lines and the chat show, whom the
 * camera follows, who speaks, and who called a vote. `text` is in its color escapes, and each
 * name in it in its player's own; the hook writes the text to show to `out`, which is never
 * `text`, of `size` bytes, to which it is cut.
 * @details Chainable. The tail copies the text as it is. A module whose players are told apart
 * otherwise, such as by friend and foe, colors their names so.
 */
typedef void (*CGameFormatNamesHook)(const char *text, char *out, size_t size);

extern CGameFormatNamesHook Cg_FormatNames;

/**
 * @}
 * @defgroup cg-hooks-gameplay Gameplay
 * @brief What modes this module offers in the create-server menu. Tail in cg_main.c.
 * @{
 */

typedef struct MapListItemInfo MapListItemInfo;

/**
 * @}
 * @defgroup cg-hooks-input Input
 * @brief The keys this module binds by default. Tail in cg_input.c.
 * @{
 */

/**
 * @brief Binds the keys this module's commands expect, with `cgi.BindDefault`, so
 * that a key the player has bound keeps its bind. The client calls it when a different
 * client game loads, and not on `r_restart`, so that a key the player cleared stays clear.
 * @details Chainable. A module adding a command binds its own key and defers to
 * previous. A module whose keys differ binds its own first, or replaces the tail.
 * The client binds only the console and the screenshot keys.
 */
typedef void (*CGameBindKeysHook)(void);

extern CGameBindKeysHook Cg_BindKeys;

/**
 * @brief An analog function that an axis may be bound to: its name, by which `bindAxis` binds it;
 * its title, for the controls menu; and whether it is a lever, such as a throttle, which rests at
 * one end of its travel and reads from 0 to 1 across all of it.
 */
typedef struct {
  const char *name;
  const char *title;
  bool lever;
} CGameAnalogAxis;

/**
 * @brief Describes the analog function at the index: the client's own, below `ANALOG_GAME`, or the
 * module's, from it; or `NULL` for none.
 * @details Chainable. A module that defines its own describes them, from `ANALOG_GAME`, and
 * defers to previous for the rest. The client's own are the tail's.
 */
typedef const CGameAnalogAxis *(*CGameAnalogAxisHook)(int32_t analog);

extern CGameAnalogAxisHook Cg_AnalogAxis;

/**
 * @}
 * @defgroup cg-hooks-movement Movement
 * @brief How the client predicts movement. Tails in cg_predict.c.
 * @{
 */

/**
 * @brief Decides whether `ent` clips a trace made on behalf of `mover`, after the
 * client has applied its own skip rules. There is no tail: the chain is `NULL`
 * until a feature installs a link, and the client does not call an empty one.
 * @details Chainable, and the reciprocal of the game's `ClipEntity`, under a
 * typedef of its own so that no one translation unit may ever meet both: a feature
 * installs the same rule on both sides, or prediction disagrees with the server.
 * Prediction traces on behalf of `cgi.client->entity`; `mover` is `NULL` for a
 * trace with no entity behind it. An implementation MUST be pure.
 */
typedef bool (*CGameClipClientEntityHook)(const ClientEntity *mover, const ClientEntity *ent);

extern CGameClipClientEntityHook Cg_ClipEntity;

/**
 * @brief Whether the client predicts its own movement this frame. The default
 * says no for demos, the third person view, a dead or frozen player, a frame
 * with nothing to delta from, or when `cg_predict` is off.
 * @details Chainable. A feature that cannot vouch for its prediction - one whose
 * physics the server has not yet confirmed, say - answers false and otherwise
 * defers to previous.
 * @return True to predict.
 */
typedef bool (*CGameUsePredictionHook)(void);

extern CGameUsePredictionHook Cg_UsePrediction;

/**
 * @brief Builds the movement command from the client's input: the movement,
 * the buttons, and the muzzle for an attack. The default reads the bound keys.
 * @details Chainable. A feature adding an input reads its own key, sets what it
 * sets on `cmd` and defers to previous.
 */
typedef void (*CGameMoveHook)(PMoveCmd *cmd);

extern CGameMoveHook Cg_Move;

/**
 * @brief Sets the buttons that are the game's own, those but attack and the scores, on the command
 * `Cg_Move` builds. The default sets walk and the grapple's hook, which Quetoo's movement reads.
 * @details Replaceable. A game whose movement reads none of them gives their bits its own meaning,
 * and does not defer to previous, which would set them for walking and the hook.
 */
typedef void (*CGameEncodeButtonsHook)(PMoveCmd *cmd);

extern CGameEncodeButtonsHook Cg_EncodeButtons;

/**
 * @brief Augments the view angles for the command, which the client has turned
 * by the mouse, before they are written to it as `cgi.client->angles`. It runs
 * every frame, so that the command is predicted as soon as it is begun, where
 * `Cg_Move` runs only as the command is sent. The default adds the view and
 * weapon kick.
 * @details Chainable. A feature that reads the mouse otherwise, such as a flight
 * stick, replaces `cgi.client->angles` after deferring to previous.
 */
typedef void (*CGameLookHook)(PMoveCmd *cmd);

extern CGameLookHook Cg_Look;

/**
 * @brief Moves the view out of the subject's eyes, for a third person or a chase
 * camera, and sets `cgi.client->thirdPerson` to say whether it did. The view's
 * origin and angles are the subject's when it is called. The default places the
 * camera at the `cg_thirdPerson*` offset, or where the follow camera holds it.
 * Tail in cg_view.c.
 * @details Chainable. A module whose subjects are seen otherwise, such as an
 * aircraft that rolls, places its own camera and does not defer to previous.
 */
typedef void (*CGameUpdateThirdPersonHook)(const PlayerState *ps);

extern CGameUpdateThirdPersonHook Cg_UpdateThirdPerson;

/**
 * @brief Bobs the first person view, after the camera is placed, and sets `cgameView.bob`,
 * which the weapon bobs by. The default bobs to the player's gait, as `cg_bob` scales it, and
 * holds the view steady in a module without `G_WALKING`. Tail in cg_view.c.
 * @details Chainable. A module whose camera holds steady, such as a cockpit's, zeroes
 * `cgameView.bob` and does not defer to previous.
 */
typedef void (*CGameUpdateBobHook)(const PlayerState *ps);

extern CGameUpdateBobHook Cg_UpdateBob;

/**
 * @brief Turns and moves the first person view by the player's head, as a head tracker reads
 * it, after the camera is placed. The default applies `cgi.client->headPose` by
 * Cg_ApplyHeadPose, at a unit to the inch, and not to a third person view. Tail in cg_view.c.
 * @details Chainable. A module of another scale, such as one whose unit is a metre, applies
 * the pose itself and does not defer to previous.
 */
typedef void (*CGameUpdateHeadPoseHook)(const PlayerState *ps);

extern CGameUpdateHeadPoseHook Cg_UpdateHeadPose;

/**
 * @brief A pending command with time is about to be run through `Pm_Move` for
 * prediction. The move is set up once from the last server frame and carried
 * through every pending command, so whatever a feature sets on it here stays
 * set for the commands that follow.
 * @details Notification; the tail does nothing.
 */
typedef void (*CGameMoveCommandWillRunHook)(PMove *pm, const ClientCmd *cmd);

extern CGameMoveCommandWillRunHook Cg_MoveCommandWillRun;

/**
 * @brief A pending command with time has been run through `Pm_Move` for
 * prediction.
 * @details Notification; the tail does nothing.
 */
typedef void (*CGameMoveCommandDidRunHook)(const PMove *pm, const ClientCmd *cmd);

extern CGameMoveCommandDidRunHook Cg_MoveCommandDidRun;

/**
 * @brief Every pending command has been predicted and `pm` holds the result
 * the view will be rendered from.
 * @details Notification; the tail does nothing.
 */
typedef void (*CGamePredictionDidCompleteHook)(const PMove *pm);

extern CGamePredictionDidCompleteHook Cg_PredictionDidComplete;

/**
 * @}
 * @defgroup cg-hooks-messages Messages
 * @brief What the server sends. Tails in cg_main.c.
 * @{
 */

/**
 * @brief Parses a server command, ahead of the built-in ones. A module numbers
 * its commands from `SV_CMD_CGAME` in its `g_types.h`.
 * @details Chainable. A feature reads the payload of the commands it owns and
 * answers true; it defers to previous for the rest. The tail parses nothing, so
 * an unclaimed command falls through to the built-in ones. A feature that
 * answers true for a built-in command replaces its parsing entirely. A feature
 * MUST read exactly the payload its game half wrote, or every message after it
 * is misparsed.
 * @return True if the command was parsed.
 */
typedef bool (*CGameParseServerCommandHook)(int32_t cmd);

extern CGameParseServerCommandHook Cg_ParseServerCommand;

/**
 * @brief Applies a config string that changed, ahead of the built-in handling.
 * A module's config strings start at `CS_GAME` in its `g_types.h`.
 * @details Chainable. A feature applies the indices it owns and answers true;
 * it defers to previous for the rest. The tail applies nothing.
 * @return True if the config string was applied.
 */
typedef bool (*CGameParseConfigStringHook)(int32_t index);

extern CGameParseConfigStringHook Cg_ParseConfigString;

/**
 * @}
 * @defgroup cg-hooks-lifecycle Lifecycle
 * @brief The client game's life across connections and frames. Tails in
 * cg_main.c and cg_media.c.
 *
 * These are notifications: the module is told what happened and MUST NOT try
 * to change it.
 * @{
 */

/**
 * @brief The client game state was cleared, on connecting to a server or
 * leaving one. A feature drops what it knew about the last server here.
 * @details Notification; the tail does nothing.
 */
typedef void (*CGameStateDidClearHook)(void);

extern CGameStateDidClearHook Cg_StateDidClear;

/**
 * @brief The level's media are loaded. A feature loads its own here.
 * @details Notification; the tail does nothing.
 */
typedef void (*CGameMediaDidLoadHook)(void);

extern CGameMediaDidLoadHook Cg_MediaDidLoad;

/**
 * @brief The bounds a player's model is culled, shadowed and lit by, in the model's own space.
 * @param model The player's legs model, whose own bounds the loader measured.
 * @details The default's player box, `PM_BOUNDS`, which the stock player models are
 * built to; a module whose player is another size, or in other units, answers with its own.
 */
typedef Box3 (*CGameClientBoundsHook)(const RenderModel *model);

extern CGameClientBoundsHook Cg_ClientBounds;

/**
 * @brief Loads the sounds the default module plays: Quetoo's weapons, ambients and the like, into
 * `cgameMedia`. The sounds every module plays are loaded around it.
 * @details A module with none of them replaces it, and loads its own.
 */
typedef void (*CGameLoadSoundsHook)(void);

extern CGameLoadSoundsHook Cg_LoadSounds;

/**
 * @brief Loads the images the default module draws as sprites and beams, into `cgameMedia`.
 * @param atlas The sprite atlas, which is compiled once the hook returns.
 * @details As `Cg_LoadSounds`.
 */
typedef void (*CGameLoadSpritesHook)(RenderAtlas *atlas);

extern CGameLoadSpritesHook Cg_LoadSprites;

/**
 * @brief Loads the images the default module draws as decals, into `cgameMedia`.
 * @param atlas The decal atlas, which is compiled once the hook returns.
 * @details As `Cg_LoadSounds`.
 */
typedef void (*CGameLoadDecalsHook)(RenderAtlas *atlas);

extern CGameLoadDecalsHook Cg_LoadDecals;

/**
 * @brief Whether the Player tab offers a player model.
 * @param model The model's name, a directory under `players/`.
 * @details The default offers every model the game's search path resolves, including those that
 * `default` supplies beneath every game; a game that wants only its own says so.
 */
typedef bool (*CGameOffersPlayerModelHook)(const char *model);

extern CGameOffersPlayerModelHook Cg_OffersPlayerModel;

typedef struct PlayerModelView PlayerModelView;

/**
 * @brief The player preview's figure is loaded: give it what goes with it, and frame the view.
 * @param view The preview, its `client`, `legs`, `torso` and `head` set.
 * @details Sets the view's `height` and `middle`, and gives `weapon`, `platformBase` and
 * `platformCenter` the models that the preview draws with the figure, if any. Replace it; it does not
 * chain, because a game's figure stands on its own terms. Defaults to Quetoo's, a marine with a rocket
 * launcher on a podium, in PlayerModelView.c.
 */
typedef void (*CGamePreparePlayerModelViewHook)(PlayerModelView *view);

extern CGamePreparePlayerModelViewHook Cg_PreparePlayerModelView;

typedef struct ModelView ModelView;

/**
 * @brief The viewer of `viewModel` shows another model: give it what goes with it.
 * @param view The view, its `path`, `skin` and `bounds` set. Set its `bounds` and its `Populate`, to frame and to add a model that is
 * rigged from several, or that is animated.
 * @param controls The View, in the viewer's panel, to add the model's own controls to. It is emptied before each model.
 * @details Replace it, and call the previous for a model that is not the game's own. Defaults to one that shows the model as it is,
 * in ModelView.c.
 */
typedef void (*CGamePrepareModelViewHook)(ModelView *view, View *controls);

extern CGamePrepareModelViewHook Cg_PrepareModelView;

typedef struct MainViewController MainViewController;

/**
 * @brief The main menu: the root of the client game's menus, which holds the primary and secondary
 * menus, the page between them and its dialogs. A game whose menus differ from Quetoo's returns a
 * subclass of MainViewController of its own, which builds its buttons in `loadMenus`, and may
 * answer `teamsViewController` with its own.
 * @return A new reference, which the client game keeps, and releases as it shuts down.
 * @details Replace it; it does not chain, because there is one main menu. Defaults to a new
 * common MainViewController, in cg_ui.c.
 */
typedef MainViewController *(*CGameMainViewControllerHook)(void);

extern CGameMainViewControllerHook Cg_MainViewController;

typedef struct Stylesheet Stylesheet;

/**
 * @brief The game's own look: a stylesheet that the Theme applies over `ui/common.css`, with the
 * palette and the faces of its menus. Register each font it names with `Cg_CacheFont` first.
 * @return A new reference, which the client game adds to the Theme just after `ui/common.css`,
 * and removes and releases as it shuts down; or `NULL`, for Quetoo's look.
 * @details Replace it; it does not chain. Defaults to `NULL`, in cg_ui.c.
 * @remarks The Theme applies its stylesheets in the order they were added, and a later one wins
 * whatever the specificity of its selectors. This one wins over `ui/common.css`, then, but not over
 * a View's own stylesheet, which the View adds later, as it moves to the window. A color that a
 * game restyles belongs in `ui/common.css`, not in a View's stylesheet.
 */
typedef Stylesheet *(*CGameStylesheetHook)(void);

extern CGameStylesheetHook Cg_Stylesheet;

/**
 * @brief The view is prepared for this frame, and the scene is about to be
 * populated. Called on the main thread each frame the client is active, with
 * a menu up or not, so a feature that opens, updates or closes a menu of its
 * own does so here; the scene is populated on another thread.
 * @details Notification; the tail does nothing.
 */
typedef void (*CGameSceneWillPopulateHook)(const ClientFrame *frame);

extern CGameSceneWillPopulateHook Cg_SceneWillPopulate;

/**
 * @brief The scene holds every entity, effect, flare, sprite and light the
 * client game adds for this frame. A feature adds its own here.
 * @details Notification; the tail does nothing.
 */
typedef void (*CGameSceneDidPopulateHook)(const ClientFrame *frame);

extern CGameSceneDidPopulateHook Cg_SceneDidPopulate;

/**
 * @brief The HUD, the scoreboard and the editor are drawn for this frame. A
 * feature that draws an overlay of its own does so here, over the top.
 * @details Notification; the tail does nothing.
 */
typedef void (*CGameScreenDidUpdateHook)(const ClientFrame *frame);

extern CGameScreenDidUpdateHook Cg_ScreenDidUpdate;

/**
 * @}
 * @defgroup cg-hooks-world World
 * @brief How the level's world looks: its textures, and the entities that the client game makes from
 * the level's own. Tails in cg_media.c and cg_entity.c.
 * @{
 */

/**
 * @brief The variant of the materials' textures that the level loads in, such as a season's,
 * `"winter"`: the renderer loads each texture `<name>` as `<name>-<variant>`, and its normalmap and
 * specularmap as `<name>-<variant>_norm` and `<name>-<variant>_spec`, where those exist, and as
 * itself, or as its material's own variant, where they do not. A module that reads a texture as an
 * image of its own, as aces's grass reads the ground's colours, may load it in the variant too.
 * @details Replace it; it does not chain, because the textures load in one variant. The client asks
 * as each load pass begins, before any of the level's media load, so a module answers from the
 * config strings it has. The tail answers `NULL`, for none, and the textures load as themselves.
 * @return A static string, or `NULL` for none.
 */
typedef const char *(*CGameMaterialVariantHook)(void);

extern CGameMaterialVariantHook Cg_MaterialVariant;

/**
 * @brief The classes of the entities that the client game makes from the level's, by which
 * `Cg_LoadEntities` and the editor find a classname's. A module that makes entities of its own, as
 * aces makes its grass and its trees, answers the previous classes and its own.
 * @details Chainable: a feature answers the previous list with its own added, in an array that lives
 * as long as the module. The tail answers Quetoo's. It is asked as each level's entities load.
 * @param count The number of classes, out.
 * @return The classes.
 */
typedef const CGameEntityClass *const *(*CGameEntityClassesHook)(size_t *count);

extern CGameEntityClassesHook Cg_EntityClasses;

/**
 * @brief The distance from the view, in world units, beyond which a map's model (`misc_model`) is not
 * drawn, dissolving over the last eighth of it, or 0 to draw it at any distance: its
 * `RenderEntity::fadeDistance`.
 * @details Chainable: a feature answers for the models it knows, as aces answers for its buildings,
 * and asks the previous for the rest. The tail answers 0. It is asked each frame that the model, or
 * the instanced entity that draws it, is added, so that an answer may follow a cvar.
 * @param model The model.
 * @return The distance, or 0.
 */
typedef float (*CGameModelDistanceHook)(const RenderModel *model);

extern CGameModelDistanceHook Cg_ModelDistance;

/**
 * @}
 * @defgroup cg-hooks-weather Weather
 * @brief The air that the rain, the snow and the ash fall through. Tails in cg_weather.c.
 * @{
 */

/**
 * @brief The velocity of the air, in world units per second, at the point: the wind, which carries
 * the rain, the snow and the ash as they fall.
 * @details Replace it; it does not chain, because the air has one velocity. The tail answers still
 * air. A module whose levels have a wind, as aces's do, answers it.
 */
typedef Vec3 (*CGameWindAtHook)(const Vec3 point);

extern CGameWindAtHook Cg_WindAt;

/**
 * @brief The height, in world units, above which nothing falls: the base of the clouds that the rain,
 * the snow and the ash fall from, above which the sky is clear.
 * @details Replace it; it does not chain. It is asked each frame. The tail answers `MAX_WORLD_DIST`:
 * the precipitation falls from above the world. A module with clouds of its own, as aces has,
 * answers their base, while there are any.
 */
typedef float (*CGamePrecipitationCeilingHook)(void);

extern CGamePrecipitationCeilingHook Cg_PrecipitationCeiling;

/**
 * @brief How much of the sky an overcast of the module's own covers, from 0 to 1, whether or not it
 * rains: it hides the sun and the moon, as the precipitation's does, at every height.
 * @details Replace it; it does not chain. It is asked each frame. The tail answers none: the sky is
 * overcast only where the precipitation falls. A module with clouds of its own, as aces has, answers
 * their overcast.
 */
typedef float (*CGameSkyOvercastHook)(void);

extern CGameSkyOvercastHook Cg_SkyOvercast;

/**
 * @}
 * @defgroup cg-hooks-entities Entities
 * @brief The entities the server sends. Tails in cg_entity.c.
 * @{
 */

/**
 * @brief Presents an entity the server sent: its trail, and the render entities
 * its model and effects call for. The default presents everything as the server
 * described it.
 * @details Chainable. A feature that hides an entity - another player's ghost,
 * say - returns without calling previous; one that augments what an entity shows
 * adds around the call. Sounds and events are not decided here; they have played
 * by the time the scene is populated.
 */
typedef void (*CGameAddEntityHook)(ClientEntity *ent);

extern CGameAddEntityHook Cg_AddEntity;

/**
 * @brief Places an entity the server sent, once a frame, before anything reads where it is: the sounds and events that
 * the frame brings, the camera of a demo, the effects that are added to it and the scene's culling. The engine has set
 * its `origin`, `angles` and `absBounds` by the interpolation of its last two server frames, which a module may replace
 * with where it draws the entity instead, for one whose states come less often than frames. Its `current`, `prev` and
 * `matrix`, which the traces of the client and of its prediction use, are the server's, and are left as they are.
 * @details Chainable. The default places nothing; a feature that draws an entity elsewhere calls previous first.
 */
typedef void (*CGameInterpolateEntityHook)(ClientEntity *ent);

extern CGameInterpolateEntityHook Cg_InterpolateEntity;

/**
 * @brief Augments the renderer entity for an entity the server sent, from its
 * effects: rotation, bobbing, lights, the shells. The default maps the effects
 * common knows.
 * @details Chainable. A feature that defines an effect of its own calls previous
 * and then reads its flag, as `EF_GAME` leaves it room to.
 */
typedef void (*CGameEntityEffectsHook)(ClientEntity *ent, RenderEntity *e);

extern CGameEntityEffectsHook Cg_EntityEffects;

/**
 * @brief The client info that dresses an entity wearing a player model: its
 * models, skins and colors. The default is the info of the client slot the
 * entity names.
 * @details Chainable. A feature whose entity is a player that is not a client -
 * a ghost, a dummy - answers its own info for it and defers to previous for
 * the rest.
 */
typedef CGameClientInfo *(*CGameClientInfoHook)(const ClientEntity *ent);

extern CGameClientInfoHook Cg_ClientInfo;

/**
 * @brief The share, from 0 to 1, of its gain that an ambient `misc_sound` keeps this frame, over what
 * its own keys give it: the sun, the weather, the height above the ground and the distance. A module
 * with a reason to quiet a sound that the level's keys cannot say, as aces has for the season, which a
 * sound's `seasons` key names, and for an engine that drowns it out, answers it. It is asked each
 * frame, of each such sound. The default answers 1.
 * @details Replace it; it does not chain.
 */
typedef float (*CGameAmbientGainHook)(const struct CGameEntity *self);

extern CGameAmbientGainHook Cg_AmbientGain;

/**
 * @}
 * @defgroup cg-hooks-presentation Presentation
 * @brief What the client game says about the game. Tails in cg_discord.c and
 * cg_score.c.
 * @{
 */

/**
 * @brief Describes the game being played, for Discord and the like: "Arena",
 * "2-Team CTF".
 * @details Chainable so that a feature can qualify what it was handed, but a
 * feature that names its mode outright does not defer to previous.
 * @return A static or `va` string.
 */
typedef const char *(*CGameDescribeGamePlayHook)(void);

extern CGameDescribeGamePlayHook Cg_DescribeGamePlay;

/**
 * @brief The team that is ahead of every other, by what the game wins a match on: whether a practice match
 * is won, and so clears its ladder's entry.
 * @details Replaceable: a module that decides a match otherwise answers for it. The tail compares captures
 * where the module has flags, and else frags.
 * @param teams The teams' aggregate scores.
 * @param count The number of teams.
 * @return The index of the team in `teams`, or -1 if none is ahead alone.
 */
typedef int32_t (*CGameWinningTeamHook)(const GameScore *teams, size_t count);

extern CGameWinningTeamHook Cg_WinningTeam;

/**
 * @brief The kinds of vote the Vote screen offers. The default is the common
 * list in `bg_vote.h`.
 * @details Not chained: a module with votes of its own returns a list holding
 * the common ones and its own, so that the screen shows everything the game
 * accepts, and the game's `PrepareVote` chain must accept every name listed.
 * The list MUST be static storage; the screen keeps pointers into it.
 */
typedef const GameVoteType *(*CGameListVoteTypesHook)(size_t *count);

extern CGameListVoteTypesHook Cg_ListVoteTypes;

/**
 * @}
 */
#endif
