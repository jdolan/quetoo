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

#include "cg_local.h"

#include "ui/DialogViewController.h"
#include "ui/controls/ControlsViewController.h"
#include "ui/main/MainViewController.h"
#include "ui/main/LoadingViewController.h"
#include "ui/main/UpdateViewController.h"
#include "ui/teams/TeamsViewController.h"
#include "ui/hud/HudViewController.h"

static MainViewController *mainViewController;
static UpdateViewController *updateViewController;
static Stylesheet *stylesheet;

Image *Cg_LoadImageScaled(const char *name, float scale) {

  char path[MAX_OS_PATH];
  snprintf(path, sizeof(path), "%s.svg", name);

  void *svg;
  const int64_t length = cgi.LoadFile(path, &svg);
  if (length > 0) {
    const float density = SDL_GetWindowPixelDensity(cgi.context->window) * scale;

    Image *image = $$(Image, imageWithSVG, svg, (size_t) length, density);
    cgi.FreeFile(svg);

    if (image) {
      return image;
    }
  }

  SDL_Surface *surface = cgi.LoadSurface(name);
  if (surface) {
    Image *image = $$(Image, imageWithSurface, surface);
    SDL_DestroySurface(surface);
    return image;
  }

  return NULL;
}

Image *Cg_LoadImage(const char *name) {
  return Cg_LoadImageScaled(name, 1.f);
}

/**
 * @brief `FsEnumerator` registering one emoji with the Theme's icon atlas, so that `:name:`
 * in any Text draws it inline.
 */
static void Cg_AddEmoji(const char *path, void *data) {

  char name[MAX_OS_PATH];
  StripExtension(Basename(path), name, sizeof(name));

  char resource[MAX_OS_PATH];
  StripExtension(path, resource, sizeof(resource));

  Image *image = Cg_LoadImage(resource);
  if (image) {
    $((ImageAtlas *) data, addImageWithName, name, image);
    release(image);
  } else {
    Cg_Warn("Failed to load %s\n", path);
  }
}

#if !defined(G_ACES)
/**
 * @brief `FsEnumerator` registering one image with the Theme's icon atlas under its resource
 * name, e.g. `pics/game_ctf`, for Views that fetch app art by `Theme::icon`.
 */
static void Cg_AddIcon(const char *path, void *data) {

  char resource[MAX_OS_PATH];
  StripExtension(path, resource, sizeof(resource));

  Image *image = Cg_LoadImage(resource);
  if (image) {
    $((ImageAtlas *) data, addImageWithName, resource, image);
    release(image);
  } else {
    Cg_Warn("Failed to load %s\n", path);
  }
}
#endif

/**
 * @brief Registers a TTF from the game filesystem with MVC under the given family, so that
 * stylesheets can name it.
 */
static void Cg_CacheFont(const char *path, const char *family) {

  void *ttf;
  const int64_t length = cgi.LoadFile(path, &ttf);
  if (length > 0) {
    Data *data = $(alloc(Data), initWithBytes, ttf, (size_t) length);
    assert(data);

    $$(Font, cacheFont, data, family);

    release(data);
    cgi.FreeFile(ttf);
  } else {
    Cg_Warn("Failed to load %s\n", path);
  }
}

/**
 * @brief The tail of the `Cg_MainMenuDidLoad` chain: a notification, so it does nothing.
 */
static void Cg_MainMenuDidLoad_Common(MainViewController *mainMenu) {
}

CGameMainMenuDidLoadHook Cg_MainMenuDidLoad = Cg_MainMenuDidLoad_Common;

/**
 * @brief The tail of the `Cg_SettingsDidLoad` chain: a notification, so it does nothing.
 */
static void Cg_SettingsDidLoad_Common(SettingsViewController *settings) {
}

CGameSettingsDidLoadHook Cg_SettingsDidLoad = Cg_SettingsDidLoad_Common;

/**
 * @brief The tail of the `Cg_CreateServerDidLoad` chain: a notification, so it does nothing.
 */
static void Cg_CreateServerDidLoad_Common(CreateServerViewController *createServer) {
}

CGameCreateServerDidLoadHook Cg_CreateServerDidLoad = Cg_CreateServerDidLoad_Common;

/**
 * @brief The tail of the `Cg_CreateServerWillWriteMapListEntry` chain: a notification, so it
 * writes nothing.
 */
static void Cg_CreateServerWillWriteMapListEntry_Common(CreateServerViewController *createServer, String *entry) {
}

CGameCreateServerWillWriteMapListEntryHook Cg_CreateServerWillWriteMapListEntry = Cg_CreateServerWillWriteMapListEntry_Common;

/**
 * @brief The default of `Cg_ControlsViewController`: the common controls.
 */
static Class *Cg_ControlsViewController_Common(void) {
  return _ControlsViewController();
}

CGameControlsViewControllerHook Cg_ControlsViewController = Cg_ControlsViewController_Common;

/**
 * @brief The default of `Cg_TeamsViewController`: a new common teams menu.
 */
static ViewController *Cg_TeamsViewController_Common(void) {
  return $((ViewController *) alloc(TeamsViewController), init);
}

CGameTeamsViewControllerHook Cg_TeamsViewController = Cg_TeamsViewController_Common;

void Cg_InitUi(void) {

  // The HUD's faces: M PLUS U for numbers, tabular digits and an unmarked zero; Barlow
  // Condensed for captions; Rajdhani for variants that want the concept mockups' numerals
  Cg_CacheFont("ui/fonts/MPlusU-Bold.ttf", "M PLUS U");
  Cg_CacheFont("ui/fonts/BarlowCondensed-SemiBold.ttf", "Barlow Condensed");
  Cg_CacheFont("ui/fonts/Rajdhani-Bold.ttf", "Rajdhani");

  stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/common.css");
  assert(stylesheet);

  Theme *theme = cgi.Theme();
  assert(theme);

  $(theme, addStylesheet, stylesheet);

  // Registered directly rather than through Theme::addIcon, which would repack the atlas
  // once per emoji; one compile covers them all
  ImageAtlas *icons = $(theme, icons);
  cgi.EnumerateFiles("pics/emoji/*", Cg_AddEmoji, icons);
#if !defined(G_ACES) // the badges are Quetoo's games', and aces is none of them
  cgi.EnumerateFiles("pics/game_*", Cg_AddIcon, icons);
#endif

  if (!$(icons, compile)) {
    Cg_Warn("Failed to compile the icon atlas\n");
  }

  mainViewController = $(alloc(MainViewController), init);
  assert(mainViewController);

  cgi.PushViewController((ViewController *) mainViewController);
}

void Cg_InitHudUi(void) {

  cgameHudViewController = (HudViewController *) $((ViewController *) alloc(HudViewController), init);
  assert(cgameHudViewController);

  cgi.SetHudViewController((ViewController *) cgameHudViewController);
}

/**
 * @brief Shuts down the user interface.
 */
void Cg_ShutdownUi(void) {

  cgi.PopAllViewControllers();
  cgi.PopViewController();

  cgi.SetHudViewController(NULL);
  release(cgameHudViewController);

  $(cgi.Theme(), removeStylesheet, stylesheet);

  updateViewController = release(updateViewController);
  mainViewController = release(mainViewController);
  stylesheet = release(stylesheet);
}

/**
 * @brief Pops to the main view controller.
 */
void Cg_ClearUi(void) {

  if (mainViewController) {
    cgi.PopToViewController((ViewController *) mainViewController);
  }
}

/**
 * @brief Dialog callback that reconnects to the dropped server.
 */
static void Cg_Reconnect(ident data) {
  cgi.Cbuf(va("connect %s\n", (const char *) data));
}

/**
 * @brief Tells the player why the connection was lost, so that they need not read the console.
 */
void Cg_Drop(const char *message, const char *address) {
  static char dropMessage[MAX_STRING_CHARS], dropAddress[MAX_OS_PATH];

  if (!mainViewController) {
    return;
  }

  // the drop answers any question that a dialog asked, and that dialog may hold dropAddress
  const Array *children = (Array *) ((ViewController *) mainViewController)->childViewControllers;
  for (size_t i = children->count; i > 0; i--) {
    ViewController *child = children->elements[i - 1];
    if ($((Object *) child, isKindOfClass, _DialogViewController())) {
      $(child, removeFromParentViewController);
    }
  }

  Str_Copy(dropMessage, message, sizeof(dropMessage));

  if (address) {
    Str_Copy(dropAddress, address, sizeof(dropAddress));

    $(mainViewController, presentDialog, &(const Dialog) {
      .data = dropAddress,
      .message = dropMessage,
      .ok = "Reconnect",
      .okFunction = Cg_Reconnect,
      .cancel = "Ok"
    });
  } else {
    $(mainViewController, presentDialog, &(const Dialog) {
      .message = dropMessage,
      .ok = "Ok"
    });
  }
}

/**
 * @brief Updates the loading screen
 */
void Cg_UpdateLoading(const ClientLoading loading) {
  static LoadingViewController *loadingViewController;

  if (loading.percent == 0) {
    loadingViewController = $(alloc(LoadingViewController), init);
    cgi.PushViewController((ViewController *) loadingViewController);
  } else if (loading.percent == 100) {
    cgi.PopToViewController((ViewController *) mainViewController);
    loadingViewController = release(loadingViewController);
  }

  if (loadingViewController) {
    $(loadingViewController, setProgress, loading);
  }
}

/**
 * @brief Whether the player has answered each of the installer's questions, so that a Dialog
 * is presented once rather than every frame the installer spends waiting for the answer.
 */
static bool askedToInstall, askedToRestart, acceptedRestart;

/**
 * @brief Dialog callbacks answering the installer.
 */
static void Cg_AcceptUpdate(ident data) {
  cgi.InstallerConsent(true);
}

static void Cg_DeclineUpdate(ident data) {
  cgi.InstallerConsent(false);
}

static void Cg_AcceptRestart(ident data) {
  acceptedRestart = true;
  cgi.InstallerConsent(true);
}

/**
 * @brief Presents a Dialog over the update screen.
 */
static void Cg_InstallerDialog(const char *message, const char *ok, void (*okFunction)(ident data)) {

  ViewController *dialog = (ViewController *) $(alloc(DialogViewController), initWithDialog, &(const Dialog) {
    .message = message,
    .ok = ok,
    .cancel = "Not now",
    .okFunction = okFunction,
    .cancelFunction = Cg_DeclineUpdate
  });

  $((ViewController *) updateViewController, addChildViewController, dialog);
  release(dialog);
}

/**
 * @brief Manages the UpdateViewController lifecycle and routes installer progress to it.
 * Pushes UpdateViewController when updating, pops it on completion.
 */
int32_t Cg_UpdateInstaller(const InstallerStatus *in) {

  if (updateViewController == NULL) {
    updateViewController = $(alloc(UpdateViewController), init);
    cgi.PushViewController((ViewController *) updateViewController);
  }

  $(updateViewController, setStatus, in);

  if (in->state == INSTALLER_BIN_AVAILABLE) {

    if (!askedToInstall) {
      askedToInstall = true;

      static char message[MAX_STRING_CHARS];
      Str_Format(message, sizeof(message), PRODUCT_SHORT_NAME " %s is available. Install it?", in->currentFile);

      Cg_InstallerDialog(message, "Install", Cg_AcceptUpdate);
    }

    return 0;
  }

  if (in->state == INSTALLER_BIN_STAGED) {

    if (!askedToRestart) {
      askedToRestart = true;
      Cg_InstallerDialog("The update has been downloaded. Restart to apply it now?",
                        "Restart", Cg_AcceptRestart);
    }

    return 0;
  }

  if (in->state == INSTALLER_DONE || in->state == INSTALLER_ERROR) {
    static uint64_t doneAt = 0;
    if (doneAt == 0) {
      doneAt = SDL_GetTicks();
    }
    if (acceptedRestart || SDL_GetTicks() - doneAt > 2000) {
      cgi.PopViewController();
      release(updateViewController);
      updateViewController = NULL;
      doneAt = 0;
      return 1;
    }
  }

  return 0;
}

/**
 * @brief Inlet binding for `Cvar *`.
 */
void Cg_BindCvar(const Inlet *inlet, ident obj) {

  const char *name = cast(String, obj)->chars;
  Cvar *var = cgi.GetCvar(name);

  if (var == NULL) {
    Cg_Debug("%s not found\n", name);
  }

  *(Cvar **) inlet->dest = var;
}

/**
 * @see cg_ui.h
 */
void Cg_ReleasePreviewFramebuffer(Framebuffer **framebuffer, ImageView *view) {

  if (view) {
    view->texture = release(view->texture);
  }

  cgi.DestroyFramebuffer(*framebuffer);
  *framebuffer = NULL;
}

/**
 * @see cg_ui.h
 */
void Cg_ResizePreviewFramebuffer(Framebuffer **framebuffer, ImageView *view, SDL_Size size) {

  if (*framebuffer && ((*framebuffer)->size.w != size.w || (*framebuffer)->size.h != size.h)) {
    Cg_ReleasePreviewFramebuffer(framebuffer, view);
  }

  if (*framebuffer == NULL) {
    *framebuffer = cgi.CreateFramebuffer(&(GPU_FramebufferCreateInfo) {
      .size = size,
      .colorAttachments = {
        { .format = SDL_GPU_TEXTUREFORMAT_R11G11B10_UFLOAT, .clearColor = { .031f, .082f, .102f, 1.f } },
        { .format = SDL_GPU_TEXTUREFORMAT_R32_FLOAT, .clearColor = { DEPTH_FAR, DEPTH_FAR, DEPTH_FAR, 1.f }, .doubleBuffered = true },
      },
      .numColorTargets = 2,
      .depthAttachment = { .format = SDL_GPU_TEXTUREFORMAT_D32_FLOAT, .clearDepth = DEPTH_FAR },
    });
  }
}

/**
 * @see cg_ui.h
 */
void Cg_PresentPreview(Framebuffer *framebuffer, ImageView *view) {

  Texture *texture = $(framebuffer, resolveColorTexture, 0);
  if (view->texture != texture) {
    view->texture = release(view->texture);
    view->texture = retain(texture);
  }
}
