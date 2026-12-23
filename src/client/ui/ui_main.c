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

#include "ui_local.h"
#include "client.h"

#include "ConsoleViewController.h"

extern ClientStatic cls;
extern Client cl;

static WindowController *windowController;

/**
 * @brief The root holds three layers: the HUD, which cgame installs, beneath the menus, beneath
 * the console.
 */
static ViewController *rootViewController;
static ConsoleViewController *consoleViewController;

static ViewController *hudLayer;

static ViewController *hudViewController;

static NavigationViewController *navigationViewController;

/**
 * @brief True from `Ui_ViewWillAppear` until the next `Ui_Draw` sends `viewDidAppear`.
 */
static bool appearing;

/**
 * @brief The size of window, in points, that the menus fit in, centered beneath the menu bar.
 */
#define UI_MENUS_WIDTH 1500
#define UI_MENUS_HEIGHT 970

/**
 * @brief Scales the user interface as the user scales their desktop, but no larger than the menus fit the window.
 * @details On macOS and Wayland, the window's coordinates and its pixel density scale it already. On Windows and
 * X11 its coordinates are pixels, and nothing else does.
 */
static void Ui_UpdateContentScale(void) {

  SDL_Window *window = renderContext.window;

  const float density = SDL_GetWindowPixelDensity(window);
  const float desktop = density > 0.f ? SDL_GetWindowDisplayScale(window) / density : 1.f;

  const float fits = Minf(renderContext.windowBounds.w / (float) UI_MENUS_WIDTH,
                          renderContext.windowBounds.h / (float) UI_MENUS_HEIGHT);

  MVC_SetContentScale(window, Maxf(1.f, Minf(desktop, fits)));
}

/**
 * @brief Retain callback for Ui sounds.
 */
static bool Ui_RetainSample(SoundMedia *media) {
  return true;
}

/**
 * @brief Loads a sample for the Ui.
 */
static SoundSample *Ui_LoadSample(const char *name) {

  SoundSample *sample = S_LoadSample(name, ASSET_CONTEXT_UI);

  if (sample) {
    sample->media.Retain = Ui_RetainSample;
  }

  return sample;
}

/**
 * @brief Plays UI sound effects in response to view interaction events.
 */
static void Ui_HandleViewEvent(const View *view, ViewEvent event) {

  const char *attr = NULL;

  switch (event) {
    case ViewEventClick:
      attr = "-sound-on-click";
      break;
    case ViewEventChange:
      attr = "-sound-on-change";
      break;
    case ViewEventKeyDown:
      attr = "-sound-on-key-down";
      break;
    case ViewEventKeyUp:
      attr = "-sound-on-key-up";
      break;
    case ViewEventMouseEnter:
      attr = "-sound-on-mouse-enter";
      break;
    case ViewEventMouseLeave:
      attr = "-sound-on-mouse-leave";
      break;
    case ViewEventFocus:
      attr = "-sound-on-focus";
      break;
    case ViewEventBlur:
      attr = "-sound-on-blur";
      break;
    default:
      return;
  }

  const String *sound = $(view->computedStyle, attributeValue, attr);
  if (sound) {
    S_PlaySample(Ui_LoadSample(sound->chars));
  }
}

/**
 * @brief Dispatch events to the user interface.
 * @return True if the user interface consumed the event.
 */
bool Ui_HandleEvent(const SDL_Event *event) {

  if (windowController) {

    // paused demo playback frees the mouse for the transport controls while staying in KEY_GAME,
    // so pointer events have to reach the UI even though the menus aren't up
    const bool demoPaused = cls.demo.paused;

    if (cls.keyState.dest != KEY_UI && !demoPaused) {
      switch (event->type) {
        case SDL_EVENT_WINDOW_FIRST ... SDL_EVENT_WINDOW_LAST:
          break;
        case SDL_EVENT_KEY_DOWN:
          if (event->key.key == SDLK_D && (event->key.mod & SDL_KMOD_CTRL)) {
            break;
          }
          if (editor->value && cls.keyState.dest == KEY_GAME) {
            break;
          }
          // demo transport keys are owned by HudViewController, not the bind table
          if (cl.demoServer) {
            break;
          }
          if (event->key.key == SDLK_TAB || event->key.key == SDLK_KP_TAB) {
            return false;
          }
          __attribute__((fallthrough));
        case SDL_EVENT_KEY_UP:
        case SDL_EVENT_TEXT_INPUT:
          if (cls.keyState.dest == KEY_CHAT) {
            break;
          }
          __attribute__((fallthrough));
        default:
          return false;
      }
    }

    if (event->type >= SDL_EVENT_WINDOW_FIRST && event->type <= SDL_EVENT_WINDOW_LAST) {
      Ui_UpdateContentScale();
    }

    const bool consumed = $(windowController, respondToEvent, event);

    if (event->type == MVC_VIEW_EVENT) {
      Ui_HandleViewEvent(event->user.data1, event->user.code);
    }

    return consumed;
  } else {
    Com_Warn("windowController was NULL\n");
  }

  return false;
}

/**
 * @brief Binds every view again, so that views that hold media resolve it again after a load
 * frees the media the level does not use.
 * @remarks This sends no appearance callbacks. The menus are hidden during a load, and refresh
 * what they show when they next appear.
 */
void Ui_UpdateBindings(void) {

  if (windowController) {
    $(windowController->viewController->view, updateBindings, NULL);
  } else {
    Com_Warn("windowController was NULL\n");
  }
}

/**
 * @brief Notifies the UI that the active view controller is about to appear.
 * @details The next `Ui_Draw` notifies it that it did appear, once it is drawn.
 */
void Ui_ViewWillAppear(void) {

  if (windowController) {
    $(windowController->viewController->view, updateBindings, NULL);
    $(windowController->viewController, viewWillAppear);
    appearing = true;
  } else {
    Com_Warn("windowController was NULL\n");
  }
}

/**
 * @brief Notifies the UI that the active view controller is about to disappear, resigning
 * responders, and then that it did disappear.
 * @details Nothing is drawn in between, so both notifications are sent at once. An appearance
 * that was not drawn yet is abandoned, and does not complete.
 */
void Ui_ViewWillDisappear(void) {

  if (windowController) {
    View *keyResponder = $(windowController, keyResponder);
    if (keyResponder) {
      $(keyResponder, resignKeyResponder);
    }
    View *touchResponder = $(windowController, touchResponder);
    if (touchResponder) {
      $(touchResponder, resignTouchResponder);
    }
    $(windowController->viewController, viewWillDisappear);
    $(windowController->viewController, viewDidDisappear);
    appearing = false;
  } else {
    Com_Warn("windowControler was NULL\n");
  }
}

/**
 * @brief Shows the layers the client state calls for, updates the console and renders the UI.
 * @details The HUD exists only in play, beneath the menus, and stays beneath the editor so that
 * its crosshair shows what the editor selects; the menus show whenever asked for, while loading,
 * and whenever there is no game to show, except beneath the console.
 */
void Ui_Draw(void) {

  assert(windowController);

  const ClientKeyDest dest = cls.keyState.dest;

  const bool hud = cls.state == CL_ACTIVE && (dest != KEY_UI || editor->integer);
  const bool menus = dest == KEY_UI || cls.state == CL_LOADING || (cls.state != CL_ACTIVE && dest != KEY_CONSOLE);

  $(hudLayer->view, setVisibility, hud ? ViewVisibilityVisible : ViewVisibilityHidden);
  $(navigationViewController->viewController.view, setVisibility,
    menus ? ViewVisibilityVisible : ViewVisibilityHidden);

  $(consoleViewController, update);

  $(windowController, render);

  if (appearing) {
    appearing = false;
    $(windowController->viewController, viewDidAppear);
  }
}

/**
 * @brief Installs the HUD ViewController the client game draws beneath the menus, or `NULL`.
 */
void Ui_SetHudViewController(ViewController *viewController) {

  if (hudViewController) {
    $(hudViewController, removeFromParentViewController);
    hudViewController = release(hudViewController);
  }

  if (viewController) {
    hudViewController = retain(viewController);
    $(hudLayer, addChildViewController, hudViewController);
  }
}

/**
 * @brief Replaces the Theme with a new default one, so that the fonts, images, icons and
 * stylesheets that a client game resolved from its search path do not outlive it.
 */
void Ui_ResetTheme(void) {

  if (windowController) {
    $(windowController, setTheme, NULL);
  }
}

/**
 * @brief Returns the top-most view controller on the navigation stack.
 */
ViewController *Ui_TopViewController(void) {

  if (navigationViewController) {
    return $(navigationViewController, topViewController);
  } else {
    Com_Warn("navigationViewController was NULL\n");
    return NULL;
  }
}

/**
 * @brief Pushes a view controller onto the navigation stack.
 */
void Ui_PushViewController(ViewController *viewController) {

  if (navigationViewController) {
    if (viewController) {
      $(navigationViewController, pushViewController, viewController);
    } else {
      Com_Warn("viewController was NULL\n");
    }
  } else {
    Com_Warn("navigationViewController was NULL\n");
  }
}

/**
 * @brief Pops the navigation stack back to the specified view controller.
 */
void Ui_PopToViewController(ViewController *viewController) {

  if (navigationViewController) {
    if (viewController) {
      $(navigationViewController, popToViewController, viewController);
    } else {
      Com_Warn("viewController was NULL\n");
    }
  } else {
    Com_Warn("navigationViewController was NULL\n");
  }
}

/**
 * @brief Pops the top view controller from the navigation stack.
 */
void Ui_PopViewController(void) {

  if (navigationViewController) {
    $(navigationViewController, popViewController);
  } else {
    Com_Warn("navigationViewController was NULL\n");
  }
}

/**
 * @brief Pops all view controllers from the navigation stack, returning to the root.
 */
void Ui_PopAllViewControllers(void) {

  if (navigationViewController) {
    $(navigationViewController, popToRootViewController);
  } else {
    Com_Warn("navigationViewController was NULL\n");
  }
}

/**
 * @brief Initializes the user interface.
 */
void Ui_Init(void) {

  MVC_LogSetPriority(SDL_LOG_PRIORITY_DEBUG);

  Ui_UpdateContentScale();

  // MVC asset lookups resolve through the renderer's R_ResourceProvider, which
  // is registered for the lifetime of the device (see rContext.c); the old
  // Ui_Data provider was a redundant second bridge to Fs_Load.
  windowController = $(alloc(WindowController), initWithDevice, renderContext.device);

  rootViewController = $(alloc(ViewController), init);
  $(windowController, setViewController, rootViewController);

  hudLayer = $(alloc(ViewController), init);
  $(rootViewController, addChildViewController, hudLayer);
  $(hudLayer->view->style, addEnumAttribute, "pointer-events", ViewPointerEventsNames,
    ViewPointerEventsNone);

  navigationViewController = $(alloc(NavigationViewController), init);
  $(rootViewController, addChildViewController, (ViewController *) navigationViewController);

  consoleViewController = (ConsoleViewController *) $((ViewController *) alloc(ConsoleViewController), init);
  $(rootViewController, addChildViewController, (ViewController *) consoleViewController);

  for (int32_t i = 0; i < 10; i++) {
    const Color32 c = Color_Color32(ColorEsc(i));
    TextEscapeColors[i] = (SDL_Color) { c.r, c.g, c.b, c.a };
  }

  Ui_LoadSample("change");
  Ui_LoadSample("click");
  Ui_LoadSample("clack");
}

/**
 * @brief Shuts down the user interface.
 */
void Ui_Shutdown(void) {

  Ui_PopAllViewControllers();

  Ui_SetHudViewController(NULL);

  ViewController *layers[] = {
    (ViewController *) consoleViewController, (ViewController *) navigationViewController, hudLayer
  };

  for (size_t i = 0; i < lengthof(layers); i++) {
    $(layers[i], removeFromParentViewController);
    release(layers[i]);
  }

  consoleViewController = NULL;
  navigationViewController = NULL;
  hudLayer = NULL;

  rootViewController = release(rootViewController);

  windowController = release(windowController);

  Mem_FreeTag(MEM_TAG_UI);
}
