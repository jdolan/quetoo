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

#include <Objectively/Null.h>

#include "cg_local.h"

#include "HudViewController.h"
#include "CrosshairView.h"
#include "FpsView.h"
#include "PingView.h"
#include "ScoreboardView.h"
#include "SpectatorView.h"

#define _Class _HudViewController

#define HUD_DEFAULT "default"

#if defined(G_ACES)
/**
 * @brief Aces draws its own HUD, an aviator's: its instruments, its consumables and the score of the
 * war, whatever `cg_hud` names for Quetoo's game modules.
 */
#define HUD_ACES "aces"
#endif

HudViewController *cgameHudViewController;

/**
 * @return The name of the HUD variant to load: aces' own, else the one `cg_hud` names.
 */
static const char *hudName(void) {
#if defined(G_ACES)
  return HUD_ACES;
#else
  return cg_hud->string;
#endif
}

AtlasImage *Cg_HudImage(const char *name) {

  if (cgameHudViewController) {
    return $(cgameHudViewController, image, name);
  }

  return NULL;
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  HudViewController *this = (HudViewController *) self;

  if (cgameHudViewController == this) {
    cgameHudViewController = NULL;
  }

  release(this->hud);
  release(this->scoreboard);
  release(this->intermission);
  release(this->notify);
  release(this->chat);
  release(this->voice);
  release(this->demoControls);
  release(this->cameraControls);
  release(this->diagnostics);
  release(this->images);

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::init(ViewController *)
 */
static ViewController *init(ViewController *self) {

  self = super(ViewController, self, init);
  if (self) {
    HudViewController *this = (HudViewController *) self;

    this->images = $$(Dictionary, dictionary);
    assert(this->images);
  }

  return self;
}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 * @remarks Demo transport keys are handled here rather than through the bind table: they are
 * meaningful only while viewing a demo, so making them rebindable would mean either overloading
 * a movement bind or spending global keys on commands that do nothing the rest of the time.
 * ViewController::respondToEvent recurses into child view controllers and never descends into a
 * view hierarchy, so this is the hook - a View would only see keys as the window's key responder,
 * and DemoControlsView is hidden during playback anyway, which is exactly when pause must work.
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  HudViewController *this = (HudViewController *) self;

  if (event->type == SDL_EVENT_KEY_DOWN) {
    if (cgi.client->demoServer && cgi.GetKeyDest() == KEY_GAME) {
      if ($((View *) this->demoControls, respondToEvent, event)) {
        return true;
      }
    }
  }

  return super(ViewController, self, respondToEvent, event);
}

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  HudViewController *this = (HudViewController *) self;

  View *view = $(alloc(View), initWithFrame, NULL);
  assert(view);

  $(view->style, addEnumAttribute, "autoresizing-mask", ViewAutoresizingNames, ViewAutoresizingFill);

  $(self, setView, view);
  release(view);

  this->notify = (NotifyView *) $((View *) alloc(NotifyView), init);
  assert(this->notify);

  $(view, addSubview, (View *) this->notify);

  this->chat = (ChatView *) $((View *) alloc(ChatView), init);
  assert(this->chat);

  $(view, addSubview, (View *) this->chat);

  this->voice = (VoiceView *) $((View *) alloc(VoiceView), init);
  assert(this->voice);

  $(view, addSubview, (View *) this->voice);

  this->demoControls = $(alloc(DemoControlsView), initWithFrame, NULL);
  assert(this->demoControls);

  $(view, addSubview, (View *) this->demoControls);
  $((View *) this->demoControls, setVisibility, ViewVisibilityHidden);

  this->cameraControls = (CameraControlsView *) $((View *) alloc(CameraControlsView), init);
  assert(this->cameraControls);

  $(view, addSubview, (View *) this->cameraControls);
  $((View *) this->cameraControls, setVisibility, ViewVisibilityHidden);

  this->diagnostics = (DiagnosticsView *) $((View *) alloc(DiagnosticsView), init);
  assert(this->diagnostics);

  $(this, reload);
}

#pragma mark - HudViewController

/**
 * @fn AtlasImage *HudViewController::image(HudViewController *self, const char *name)
 * @memberof HudViewController
 */
static AtlasImage *image(HudViewController *self, const char *name) {

  assert(name);

  Theme *theme = cgi.Theme();
  if (theme == NULL) {
    return NULL;
  }

  AtlasImage *image = $(theme, icon, name);
  if (image) {
    return image;
  }

  Object *cached = $(self->images, objectForKeyPath, name);
  if (cached == NULL) {

    Image *loaded = Cg_LoadImage(name);
    if (loaded) {
      cached = (Object *) $($(theme, icons), addImageWithName, name, loaded);
      release(loaded);

      self->atlasDirty = true;
    } else {
      Cg_Warn("Failed to load %s\n", name);
      cached = (Object *) $$(Null, null);
    }

    $(self->images, setObjectForKeyPath, cached, name);
  }

  return $(cached, isKindOfClass, _AtlasImage()) ? (AtlasImage *) cached : NULL;
}

/**
 * @brief The name of `file` in `hud`, if the hud provides it, else in the default
 * hud. A hud overrides only the files it ships; the rest it inherits.
 */
static const char *hudResource(const char *hud, const char *file) {

  const char *name = va("ui/hud/%s/%s", hud, file);
  if (cgi.StatFile(name, NULL)) {
    return name;
  }

  return va("ui/hud/%s/%s", HUD_DEFAULT, file);
}

/**
 * @brief Warns when `hud` ships no file of its own, which is what a misspelled `cg_hud` looks
 * like: every file falls back to the default, and the fallback is otherwise silent.
 */
static void checkHud(const char *hud) {

  if (!Str_Compare(hud, HUD_DEFAULT)) {
    return;
  }

  const char *files[] = {
    "hud.json", "hud.css", "scoreboard.json", "scoreboard.css",
    "intermission.json", "intermission.css"
  };

  for (size_t i = 0; i < lengthof(files); i++) {
    if (cgi.StatFile(va("ui/hud/%s/%s", hud, files[i]), NULL)) {
      return;
    }
  }

  Cg_Warn("No ui/hud/%s, using the %s HUD\n", hud, HUD_DEFAULT);
}

/**
 * @brief Loads the hud's View and Stylesheet, or `NULL` if either is missing.
 */
static View *loadHud(const char *hud) {

  const char *json = hudResource(hud, "hud.json");

  View *view = $$(View, viewWithResourceName, json, NULL);
  if (view == NULL) {
    Cg_Warn("Failed to load %s\n", json);
    return NULL;
  }

  const char *css = hudResource(hud, "hud.css");

  view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, css);
  if (view->stylesheet == NULL) {
    Cg_Warn("Failed to load %s\n", css);
    release(view);
    return NULL;
  }

  return view;
}

/**
 * @brief Loads the hud's scoreboard, which a module MAY name a ScoreboardView subclass in.
 */
static ScoreboardView *loadScoreboard(const char *hud) {

  const char *json = hudResource(hud, "scoreboard.json");

  View *scoreboard = $$(View, viewWithResourceName, json, NULL);
  if (scoreboard == NULL || !$((Object *) scoreboard, isKindOfClass, _ScoreboardView())) {
    Cg_Warn("%s did not yield a ScoreboardView\n", json);
    release(scoreboard);
    scoreboard = $((View *) alloc(ScoreboardView), init);
  }

  const char *css = hudResource(hud, "scoreboard.css");

  scoreboard->stylesheet = $$(Stylesheet, stylesheetWithResourceName, css);
  if (scoreboard->stylesheet == NULL) {
    Cg_Warn("Failed to load %s\n", css);
  }

  return (ScoreboardView *) scoreboard;
}

/**
 * @brief Loads the hud's intermission, which a module MAY name an IntermissionView subclass in.
 */
static IntermissionView *loadIntermission(const char *hud) {

  const char *json = hudResource(hud, "intermission.json");

  View *intermission = $$(View, viewWithResourceName, json, NULL);
  if (intermission == NULL || !$((Object *) intermission, isKindOfClass, _IntermissionView())) {
    Cg_Warn("%s did not yield an IntermissionView\n", json);
    release(intermission);
    intermission = $((View *) alloc(IntermissionView), init);
  }

  const char *css = hudResource(hud, "intermission.css");

  intermission->stylesheet = $$(Stylesheet, stylesheetWithResourceName, css);
  if (intermission->stylesheet == NULL) {
    Cg_Warn("Failed to load %s\n", css);
  }

  return (IntermissionView *) intermission;
}

/**
 * @fn void HudViewController::reload(HudViewController *self)
 * @memberof HudViewController
 */
static void reload(HudViewController *self) {

  const char *name = hudName();

  checkHud(name);

  if (self->hud) {
    $((View *) self->hud, removeFromSuperview);
    self->hud = release(self->hud);
  }

  // The scoreboard belongs to the hud, but shows through the intermission and with the
  // HUD off, so it is swapped before the hud and survives a hud that fails to load
  if (self->scoreboard) {
    $((View *) self->scoreboard, removeFromSuperview);
    self->scoreboard = release(self->scoreboard);
  }

  if (self->intermission) {
    $((View *) self->intermission, removeFromSuperview);
    self->intermission = release(self->intermission);
  }

  self->scoreboard = loadScoreboard(name);
  $(self->viewController.view, addSubview, (View *) self->scoreboard);

  self->intermission = loadIntermission(name);
  $(self->viewController.view, addSubview, (View *) self->intermission);

  View *hud = loadHud(name);
  if (hud == NULL && Str_Compare(name, HUD_DEFAULT)) {
    Cg_Warn("Falling back to the %s HUD\n", HUD_DEFAULT);
    hud = loadHud(HUD_DEFAULT);
  }

  if (hud == NULL) {
    Cg_Warn("No HUD\n");
    return;
  }

  // beneath the notify lines, the chat, the scoreboard and the demo controls
  $(self->viewController.view, addSubview, hud);
  $(self->viewController.view, bringSubviewToFront, (View *) self->notify);
  $(self->viewController.view, bringSubviewToFront, (View *) self->chat);
  $(self->viewController.view, bringSubviewToFront, (View *) self->voice);
  $(self->viewController.view, bringSubviewToFront, (View *) self->scoreboard);
  $(self->viewController.view, bringSubviewToFront, (View *) self->intermission);
  $(self->viewController.view, bringSubviewToFront, (View *) self->demoControls);
  self->hud = hud;

  // a new hud has hidden nothing for the editor, which hides its elements as it next updates
  self->editing = false;

  // The diagnostics join the hud's layout so that its stylesheet and inset apply to them
  View *layout = $(hud, descendantWithIdentifier, "layout") ?: hud;
  $(layout, addSubview, (View *) self->diagnostics);

  $(self, warm);

  $(self->viewController.view, updateBindings, NULL);
}

/**
 * @return True if the view shows in the editor: the crosshair to select with, the frame rate
 * and ping that a material edit can change, and the spectator view, which reads "Editing".
 */
static bool isEditorView(const View *view) {
#if !defined(G_ACES)
  return $((Object *) view, isKindOfClass, _CrosshairView())
    || $((Object *) view, isKindOfClass, _FpsView())
    || $((Object *) view, isKindOfClass, _PingView())
    || $((Object *) view, isKindOfClass, _SpectatorView());
#else
  return $((Object *) view, isKindOfClass, _FpsView())
    || $((Object *) view, isKindOfClass, _PingView())
    || $((Object *) view, isKindOfClass, _SpectatorView());
#endif
}

/**
 * @return True if the view is a wrapper, such as the layout or an anchor: a plain View that
 * holds other views. A plain View with no subviews draws itself.
 */
static bool isWrapperView(const View *view) {
  return ((Object *) view)->clazz == _View() && view->subviews->count;
}

/**
 * @brief ViewEnumerator for holdsEditorView.
 */
static void holdsEditorView_enumerate(View *view, ident data) {
  *(bool *) data |= isEditorView(view);
}

/**
 * @return True if an editor view lives in the view.
 */
static bool holdsEditorView(const View *view) {

  bool holds = false;
  $(view, enumerateDescendants, holdsEditorView_enumerate, &holds);

  return holds;
}

/**
 * @brief ViewEnumerator for updateWithFrame, as the editor opens, or closes, as `data` says: in
 * the editor, only the editor views show. A wrapper that an editor view lives in is looked
 * through, and every other element hides, a wrapper with a background of its own among them.
 * As the editor closes, each is shown, and its visibility is given back to the stylesheet:
 * View::setVisibility writes the view's own style, which outranks every rule, so an element
 * left visible that way could never again be hidden by one. An element that hides itself does
 * so again as the hierarchy next updates, which this precedes. The editor views keep whatever
 * visibility they give themselves.
 */
static void hideForEditor(View *view, ident data) {

  if (isWrapperView(view) && holdsEditorView(view)) {
    $(view, enumerateSubviews, hideForEditor, data);
    return;
  }

  if (isEditorView(view)) {
    return;
  }

  if (*(const bool *) data) {
    $(view, setVisibility, ViewVisibilityHidden);
  } else {
    $(view, setVisibility, ViewVisibilityVisible);
    $(view->style, removeAttribute, "visibility");
    $(view, invalidateStyle);
  }
}

/**
 * @brief ViewEnumerator for updateWithFrame: in the editor, only the editor views take the
 * frame, so that no other element shows itself again. A wrapper is looked through.
 */
static void updateEditorViews(View *view, ident data) {

  if (isWrapperView(view)) {
    $(view, enumerateSubviews, updateEditorViews, data);
    return;
  }

  if (isEditorView(view)) {
    $(view, updateBindings, data);
  }
}

/**
 * @fn void HudViewController::warm(HudViewController *self)
 * @memberof HudViewController
 */
static void warm(HudViewController *self) {

#if !defined(G_ACES) // aces shows no item or health icon, and warms none
  for (GameItemTag t = ITEM_NONE + 1; t < ITEM_TOTAL; t++) {
    if (gameItemDefs[t].icon) {
      $(self, image, gameItemDefs[t].icon);
    }
  }

  const char *pics[] = {
    "pics/health_large", "pics/health_medium", "pics/health", "pics/health_mega"
  };

  for (size_t i = 0; i < lengthof(pics); i++) {
    $(self, image, pics[i]);
  }
#endif

  Theme *theme = cgi.Theme();
  if (theme && self->atlasDirty) {
    self->atlasDirty = false;

    if (!$($(theme, icons), compile)) {
      Cg_Warn("Failed to compile the icon atlas\n");
    }
  }
}

/**
 * @fn void HudViewController::updateWithFrame(HudViewController *self, const ClientFrame *frame)
 * @memberof HudViewController
 */
static void updateWithFrame(HudViewController *self, const ClientFrame *frame) {

  assert(frame);

#if !defined(G_ACES)
  if (cg_hud->modified) {
    cg_hud->modified = false;
    $(self, reload);
  }
#endif

  const PlayerState *ps = &frame->ps;

  $((View *) self->notify, updateBindings, (ident) frame);
  $((View *) self->chat, updateBindings, (ident) frame);
  $((View *) self->voice, updateBindings, (ident) frame);

  // The scoreboard outlives the HUD: it shows through the intermission, and with the HUD off.
  // Only what shows takes the frame, since some elements trace the world to fill themselves in.
  const bool scores = ps->stats[STAT_SCORES];

  $((View *) self->scoreboard, setVisibility,
    scores ? ViewVisibilityVisible : ViewVisibilityHidden);

  if (scores) {
    $((View *) self->scoreboard, updateBindings, (ident) frame);
  }

  // The maps are published only during the intermission, so their presence is what says
  // there is one; like the scoreboard, this shows when the hud does not
  const bool intermission = cgameState.nextMap.active;

  $((View *) self->intermission, setVisibility,
    intermission ? ViewVisibilityVisible : ViewVisibilityHidden);

  if (intermission) {
    $((View *) self->intermission, updateBindings, (ident) frame);
  }

  // demo transport controls: only while paused, never during active playback, so they never
  // intrude on a video capture the way an always-on overlay would; nor while demoCamera aims the
  // view, when a script, and not a viewer, is driving playback
  const bool demoControls = cgi.client->demoServer && cgi.demo->paused && !Cg_DemoCameraActive();

  $((View *) self->demoControls, setVisibility,
    demoControls ? ViewVisibilityVisible : ViewVisibilityHidden);

  // a recorded frame carries the level's time, and the scrubber counts from the demo's start
  if (demoControls) {
    $(self->demoControls, update, (int32_t) frame->time - cgi.demo->startTime, cgi.demo->duration);
  }

  // the camera announcement shows itself only while spectating or watching a demo, and only
  // just after the camera changes, which it decides for itself in updateBindings
  if (cgi.client->demoServer || ps->stats[STAT_SPECTATOR]) {
    $((View *) self->cameraControls, updateBindings, (ident) frame);
  } else {
    $((View *) self->cameraControls, setVisibility, ViewVisibilityHidden);
  }

  const bool hidden = !editor->integer && (!cg_drawHud->integer || !ps->stats[STAT_TIME]);

  if (self->hud) {
    $(self->hud, setVisibility, hidden ? ViewVisibilityHidden : ViewVisibilityVisible);

    // a free spectator has no counts of its own, so the stylesheet hides them
    const bool spectating = ps->stats[STAT_SPECTATOR] && !ps->stats[STAT_CHASE];

    if (spectating != $(self->hud, hasClassName, "spectating")) {
      if (spectating) {
        $(self->hud, addClassName, "spectating");
      } else {
        $(self->hud, removeClassName, "spectating");
      }
    }

    if (cgi.client->paused != $(self->hud, hasClassName, "paused")) {
      if (cgi.client->paused) {
        $(self->hud, addClassName, "paused");
      } else {
        $(self->hud, removeClassName, "paused");
      }
    }

    // the editor shows only its own views: the others hide as it opens, and as it closes are
    // given back to the stylesheet, which alone decides them otherwise, so that its rules hold.
    // This precedes the hierarchy's update, so that an element that hides itself still can
    const bool editing = editor->integer;

    if (editing != self->editing) {
      self->editing = editing;
      $(self->hud, enumerateSubviews, hideForEditor, &self->editing);
    }

    if (!hidden) {
      if (editing) {
        $(self->hud, enumerateSubviews, updateEditorViews, (ident) frame);
      } else {
        $(self->hud, updateBindings, (ident) frame);
      }
    }
  }

  if (self->atlasDirty) {
    $(self, warm);
  }
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewControllerInterface *) clazz->interface)->init = init;
  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->respondToEvent = respondToEvent;

  ((HudViewControllerInterface *) clazz->interface)->image = image;
  ((HudViewControllerInterface *) clazz->interface)->reload = reload;
  ((HudViewControllerInterface *) clazz->interface)->updateWithFrame = updateWithFrame;
  ((HudViewControllerInterface *) clazz->interface)->warm = warm;
}

/**
 * @fn Class *HudViewController::_HudViewController(void)
 * @memberof HudViewController
 */
Class *_HudViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "HudViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(HudViewController),
      .interfaceSize = sizeof(HudViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
