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

#include "MaterialView.h"
#include "ModelView.h"
#include "ViewerViewController.h"

#define _Class _ViewerViewController

/**
 * @brief The frames drawn before a batch's first picture, for the window to settle to its size.
 */
#define VIEWER_BATCH_FRAMES 10

/**
 * @brief The name of a model's own look, which no `.skin` file need give.
 */
#define VIEWER_SKIN_DEFAULT "default"

/**
 * @brief FsEnumerator for `reloadSkins`.
 */
static void addSkin(const char *path, void *data) {

  Vector *skins = data;

  AssetName name;
  StripExtension(Basename(path), name, sizeof(name));

  if (!Str_Compare(name, VIEWER_SKIN_DEFAULT)) {
    return;
  }

  // one that overrides another is found as well as it, in each directory of the search path that holds one
  for (size_t i = 0; i < skins->count; i++) {
    if (!Str_Compare(VectorValue(skins, AssetName, i), name)) {
      return;
    }
  }

  $(skins, add, name);
}

/**
 * @brief Orders the names of skins.
 */
static int compareSkins(const void *a, const void *b) {
  return Str_Compare(a, b);
}

/**
 * @brief Finds the name of the folder whose model is the one shown, which its skins are in.
 * @return False if the model has a name of its own alone, as the others in a folder do.
 */
static bool modelFolder(const ModelView *view, AssetName folder) {

  Dirname(view->path, folder);

  const size_t length = strlen(folder);
  if (length < 2) {
    return false;
  }

  folder[length - 1] = '\0';

  if (Str_HasPrefix(folder, "models/")) {
    memmove(folder, folder + strlen("models/"), strlen(folder + strlen("models/")) + 1);
  }

  char path[MAX_QPATH];
  return Cg_FindModel(folder, path, sizeof(path)) && !Str_Compare(path, view->path);
}

/**
 * @brief Offers the skins of the model shown, and selects the one that it wears.
 */
static void reloadSkins(ViewerViewController *self) {

  const ModelView *view = (ModelView *) self->assetView;

  $(self->skin, removeAllOptions);
  $(self->skins, removeAll);

  AssetName folder;
  if (modelFolder(view, folder)) {
    cgi.EnumerateFiles(va("%s/*.skin", Cg_ModelAsset(folder)), addSkin, self->skins);
  }

  if (self->skins->count) {
    qsort(self->skins->elements, self->skins->count, self->skins->size, compareSkins);

    $(self->skin, addOption, VIEWER_SKIN_DEFAULT, VIEWER_SKIN_DEFAULT);
    $(self->skin, selectOptionWithValue, VIEWER_SKIN_DEFAULT);

    for (size_t i = 0; i < self->skins->count; i++) {
      char *name = VectorValue(self->skins, AssetName, i);
      $(self->skin, addOption, name, name);

      if (!Str_Compare(name, view->skin)) {
        $(self->skin, selectOptionWithValue, name);
      }
    }

    $(((ViewController *) self)->view, addClassName, "skinned");
  } else {
    $(((ViewController *) self)->view, removeClassName, "skinned");
  }

  $((View *) self->skin, updateBindings, NULL);
}

/**
 * @brief Shows the asset of the name, with what the game adds for it.
 */
static void showAsset(ViewerViewController *self, const char *name) {

  $(self->controls, removeAllSubviews);

  if (!$(self->assetView, setAsset, name)) {
    Cg_Warn("%s\n", instanceof(ModelView, self->assetView) ? va("Failed to load %s", name) : va("%s has no diffusemap", name));
    return;
  }

  if (instanceof(ModelView, self->assetView)) {
    Cg_PrepareModelView((ModelView *) self->assetView, self->controls);
  }
}

/**
 * @brief Shows the asset of the name, and offers its skins.
 */
static void chooseAsset(ViewerViewController *self, const char *name) {

  showAsset(self, name);

  if (instanceof(ModelView, self->assetView)) {
    reloadSkins(self);
  }
}

#pragma mark - Batch

/**
 * @brief Shows the next asset of the batch's list, or ends the batch.
 */
static void nextPicture(ViewerViewController *self) {

  while (*self->line) {

    char *line = self->line;
    char *end = line + strcspn(line, "\r\n");

    self->line = *end ? end + 1 : end;
    *end = '\0';

    Parser parser = Parse_Init(line, PARSER_C_LINE_COMMENTS | PARSER_POUND_LINE_COMMENTS);

    char name[MAX_QPATH];
    if (!Parse_Token(&parser, PARSE_DEFAULT, name, sizeof(name))) {
      continue;
    }

    float values[5];
    const int32_t count = (int32_t) Parse_Primitive(&parser, PARSE_DEFAULT, PARSE_FLOAT, values, lengthof(values));

    showAsset(self, name);

    $(self->assetView, reset);
    $(self->assetView, look, values, count);

    if (instanceof(MaterialView, self->assetView)) {
      MaterialView *view = (MaterialView *) self->assetView;
      view->lightYaw = count > 3 ? values[3] : cg_viewMaterialLightYaw->value;
      view->lightPitch = count > 4 ? values[4] : cg_viewMaterialLightPitch->value;
    }

    // named for the asset, and for the values that the line gives, so that a list may have one from several sides
    for (char *c = name; *c; c++) {
      *c = *c == '/' ? '_' : *c;
    }

    Str_Format(self->picture, sizeof(self->picture), "%s/%s", self->folder, name);
    for (int32_t i = 0; i < count; i++) {
      Str_Append(self->picture, va("_%g", values[i]), sizeof(self->picture));
    }
    Str_Append(self->picture, ".png", sizeof(self->picture));
    return;
  }

  cgi.Print("Wrote %d pictures to %s in %.1f seconds\n", self->pictures, self->folder, (SDL_GetTicks() - self->time0) / 1000.f);

  free(self->list);
  self->list = self->line = NULL;

  // not now, while the viewer is drawn
  cgi.Cbuf(self->quit ? "quit\n" : "viewMaterial exit\n");
}

/**
 * @brief AssetViewDelegate, as the next frame is to be drawn: writes the picture that the last one is, and goes on to the batch's next.
 */
static void willDraw(AssetView *assetView) {

  ViewerViewController *this = assetView->delegate.self;

  // it was left open over the menus as a game began; not now, while the viewer is drawn
  if (*cgi.state != CL_DISCONNECTED) {
    cgi.Cbuf("viewMaterial exit\n");
    return;
  }

  if (this->list == NULL || this->frames++ < VIEWER_BATCH_FRAMES) {
    return;
  }

  if (cgi.SaveScreenshot(this->picture)) {
    this->pictures++;
  }

  nextPicture(this);
}

#pragma mark - Delegates

/**
 * @brief SelectDelegate for the asset.
 */
static void didSelectAsset(Select *select, Option *option) {

  ViewerViewController *this = select->delegate.self;

  chooseAsset(this, option->value);
}

/**
 * @brief SelectDelegate for the skin.
 */
static void didSelectSkin(Select *select, Option *option) {

  ViewerViewController *this = select->delegate.self;

  AssetName folder;
  if (modelFolder((ModelView *) this->assetView, folder)) {
    const char *skin = option->value;

    AssetName name;
    Str_Format(name, sizeof(name), Str_Compare(skin, VIEWER_SKIN_DEFAULT) ? "%s/%s" : "%s", folder, skin);

    showAsset(this, name);
  }
}

/**
 * @brief SliderDelegate for the time of day.
 */
static void didSetTime(Slider *slider, double value) {

  ViewerViewController *this = slider->delegate.self;

  ((ModelView *) this->assetView)->hour = (float) value;
}

/**
 * @brief Closes the viewer, and so shows the menus that it stands over.
 */
static void dismiss(ViewerViewController *self) {

  if (cgi.TopViewController() == (ViewController *) self) {
    cgi.PopViewController();
  }
}

/**
 * @brief ButtonDelegate for the viewer's own.
 */
static void didClickButton(Button *button) {

  ViewerViewController *this = button->delegate.self;

  if (button == this->reload) {
    $(this->assetView, reload);
  } else if (button == this->reset) {
    $(this->assetView, reset);
  } else if (button == this->turn) {
    this->assetView->turning = true;
  } else if (button == this->close) {
    dismiss(this);
  }
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  ViewerViewController *this = (ViewerViewController *) self;

  free(this->list);

  release(this->assetView);
  release(this->names);
  release(this->skins);

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  ViewerViewController *this = (ViewerViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("asset", &this->asset),
    MakeOutlet("skin", &this->skin),
    MakeOutlet("time", &this->time),
    MakeOutlet("controls", &this->controls),
    MakeOutlet("reload", &this->reload),
    MakeOutlet("reset", &this->reset),
    MakeOutlet("turn", &this->turn),
    MakeOutlet("close", &this->close)
  );

  View *view = $$(View, viewWithResourceName, "ui/viewer/ViewerViewController.json", outlets);
  assert(view);

  $(self, setView, view);
  release(view);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/viewer/ViewerViewController.css");
  assert(self->view->stylesheet);

  // beneath the panel
  View *panel = $((Array *) view->subviews, firstObject);
  $(view, addSubviewRelativeTo, (View *) this->assetView, panel, ViewPositionBefore);

  const bool isModel = instanceof(ModelView, this->assetView);
  $(view, addClassName, isModel ? "model" : "material");

  this->assetView->delegate.self = this;
  this->assetView->delegate.willDraw = willDraw;

  this->asset->delegate.didSelectOption = didSelectAsset;
  this->asset->delegate.self = this;

  this->skin->delegate.didSelectOption = didSelectSkin;
  this->skin->delegate.self = this;

  if (isModel) {

    // the time of day, in quarter hours, labelled as a clock reads it
    Vector *hours = $(alloc(Vector), initWithSize, sizeof(double));
    Array *labels = $(alloc(Array), initWithCapacity, 24 * 4);

    for (int32_t i = 0; i < 24 * 4; i++) {
      const double hour = i / 4.0;
      $(hours, add, (ident) &hour);

      String *label = $$(String, stringWithFormat, "%02d:%02d", i / 4, (i % 4) * 15);
      $(labels, addObject, label);
      release(label);
    }

    this->time->values = hours;
    this->time->labels = labels;

    $(this->time, setValue, ((ModelView *) this->assetView)->hour);
    $(this->time, formatLabel);

    this->time->delegate.didSetValue = didSetTime;
    this->time->delegate.self = this;
  }

  Button *buttons[] = { this->reload, this->reset, this->turn, this->close };
  for (size_t i = 0; i < lengthof(buttons); i++) {
    buttons[i]->delegate.didClick = didClickButton;
    buttons[i]->delegate.self = this;
  }
}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 * @remarks Escape closes the viewer.
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  if (super(ViewController, self, respondToEvent, event)) {
    return true;
  }

  if (event->type == SDL_EVENT_KEY_DOWN && event->key.key == SDLK_ESCAPE) {
    dismiss((ViewerViewController *) self);
    return true;
  }

  return false;
}

#pragma mark - ViewerViewController

/**
 * @fn ViewerViewController *ViewerViewController::initWithModels(ViewerViewController *self, bool models)
 * @memberof ViewerViewController
 */
static ViewerViewController *initWithModels(ViewerViewController *self, bool models) {

  self = (ViewerViewController *) super(ViewController, self, init);
  if (self) {

    self->skins = $(alloc(Vector), initWithSize, sizeof(AssetName));

    if (models) {
      self->assetView = (AssetView *) $((View *) alloc(ModelView), init);
      self->assetView->tonemap = true;
    } else {
      self->assetView = (AssetView *) $((View *) alloc(MaterialView), init);
    }
  }

  return self;
}

/**
 * @fn void ViewerViewController::setAssets(ViewerViewController *self, Vector *names)
 * @memberof ViewerViewController
 */
static void setAssets(ViewerViewController *self, Vector *names) {

  $((ViewController *) self, loadViewIfNeeded);

  release(self->names);
  self->names = retain(names);

  $(self->asset, removeAllOptions);

  for (size_t i = 0; i < names->count; i++) {
    char *name = VectorValue(names, AssetName, i);
    $(self->asset, addOption, name, name);
  }

  $((View *) self->asset, updateBindings, NULL);

  chooseAsset(self, VectorValue(names, AssetName, 0));
}

/**
 * @fn bool ViewerViewController::batch(ViewerViewController *self, const char *list, const char *folder, bool quit)
 * @memberof ViewerViewController
 */
static bool batch(ViewerViewController *self, const char *list, const char *folder, bool quit) {

  void *buffer;
  if (cgi.LoadFile(list, &buffer) > -1) {
    self->list = strdup(buffer);
    cgi.FreeFile(buffer);
  } else if ((buffer = SDL_LoadFile(list, NULL))) {
    self->list = strdup(buffer);
    SDL_free(buffer);
  } else {
    Cg_Warn("Failed to load %s\n", list);
    return false;
  }

  $((ViewController *) self, loadViewIfNeeded);
  $(((ViewController *) self)->view, addClassName, "batch");

  self->line = self->list;
  Str_Copy(self->folder, folder, sizeof(self->folder));
  self->quit = quit;
  self->time0 = (uint32_t) SDL_GetTicks();

  self->assetView->turning = false;
  self->assetView->still = true;

  nextPicture(self);

  return true;
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->respondToEvent = respondToEvent;

  ((ViewerViewControllerInterface *) clazz->interface)->initWithModels = initWithModels;
  ((ViewerViewControllerInterface *) clazz->interface)->setAssets = setAssets;
  ((ViewerViewControllerInterface *) clazz->interface)->batch = batch;
}

/**
 * @fn Class *ViewerViewController::_ViewerViewController(void)
 * @memberof ViewerViewController
 */
Class *_ViewerViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "ViewerViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(ViewerViewController),
      .interfaceSize = sizeof(ViewerViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
