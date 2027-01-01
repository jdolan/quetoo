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
#include "bg_flight.h"
#include "cg_aces.h"

#include "AircraftViewerViewController.h"

#define _Class _AircraftViewerViewController

/**
 * @brief The names of the liveries of the aircraft shown, which the livery Select's options hold.
 */
static char liveries[MAX_AIRCRAFT_LIVERIES][MAX_QPATH];

#define MAX_VIEWER_MATERIALS 256

// how long a material selected from the list is shown in red, in milliseconds, and what shows it; while the list
// is open, the one under the mouse is shown in red for as long as it is there
#define VIEWER_FLASH_MILLIS 1000
#define VIEWER_FLASH_MATERIAL "viewer/flash"

/**
 * @brief The materials that the models shown wear, as of the last frame drawn, grouped so that a material and
 * its tinted copies are one, the most triangles first. Gathered anew each frame, since media may be freed.
 */
static struct {
  struct {
    RenderMaterial *material;
    int32_t group;
  } worn[MAX_VIEWER_MATERIALS];
  int32_t numWorn;

  struct {
    char name[MAX_QPATH];
    int32_t elements;
  } groups[MAX_VIEWER_MATERIALS];
  int32_t numGroups;

  // the names listed by the material Select, and the one selected
  char listed[MAX_VIEWER_MATERIALS][MAX_QPATH];
  int32_t numListed;
  char selected[MAX_QPATH];

  // set while the Sliders are set to a material's values, so that they do not set them back
  bool loading;

  // when a selected material stops being shown in red
  uint64_t flashUntil;

  // each material changed and not yet saved, with its finish as it now stands
  struct {
    char path[MAX_QPATH];       // its `.mat`
    char basename[MAX_QPATH];
    char diffuse[MAX_QPATH];    // its diffusemap's file, beside which a `.mat` that there is not is made
    float roughness, specularity;
  } unsaved[MAX_VIEWER_MATERIALS];
  int32_t numUnsaved;
} materials;

/**
 * @brief The name a material is listed by: its file's, without a tint's hex suffix.
 */
static void groupName(const char *basename, char *name, size_t size) {

  const char *slash = strrchr(basename, '/');
  Str_Format(name, size, "%s%s", strncmp(basename, "players/", 8) ? "" : "pilot/", slash ? slash + 1 : basename);

  const size_t length = strlen(name);
  if (length > 7 && name[length - 7] == '_' && strspn(name + length - 6, "0123456789abcdef") == 6) {
    name[length - 7] = '\0';
  }
}

/**
 * @brief Adds the material of one face, with its triangles, to its group.
 */
static void addMaterial(RenderMaterial *material, int32_t elements) {

  char name[MAX_QPATH];
  groupName(material->def->basename, name, sizeof(name));

  int32_t group = 0;
  while (group < materials.numGroups && strcmp(materials.groups[group].name, name)) {
    group++;
  }

  if (group == materials.numGroups) {
    if (group == MAX_VIEWER_MATERIALS) {
      return;
    }
    Str_Copy(materials.groups[group].name, name, sizeof(materials.groups[group].name));
    materials.groups[group].elements = 0;
    materials.numGroups++;
  }

  materials.groups[group].elements += elements;

  for (int32_t i = 0; i < materials.numWorn; i++) {
    if (materials.worn[i].material == material) {
      return;
    }
  }

  if (materials.numWorn < MAX_VIEWER_MATERIALS) {
    materials.worn[materials.numWorn].material = material;
    materials.worn[materials.numWorn].group = group;
    materials.numWorn++;
  }
}

/**
 * @brief Sets the Sliders to the finish of the selected material.
 */
static void loadFinish(AircraftViewerViewController *self) {

  for (int32_t i = 0; i < materials.numWorn; i++) {
    if (!strcmp(materials.groups[materials.worn[i].group].name, materials.selected)) {
      const Material *def = materials.worn[i].material->def;

      materials.loading = true;
      $(self->roughness, setValue, (double) def->roughness);
      $(self->specularity, setValue, (double) def->specularity);
      materials.loading = false;
      return;
    }
  }
}

/**
 * @brief Records a material's finish as changed, for the Save Button to write.
 */
static void recordFinish(const Material *def) {

  int32_t i = 0;
  while (i < materials.numUnsaved && strcmp(materials.unsaved[i].path, def->path)) {
    i++;
  }

  if (i == MAX_VIEWER_MATERIALS) {
    return;
  }

  if (i == materials.numUnsaved) {
    Str_Copy(materials.unsaved[i].path, def->path, sizeof(materials.unsaved[i].path));
    Str_Copy(materials.unsaved[i].basename, def->basename, sizeof(materials.unsaved[i].basename));
    Str_Copy(materials.unsaved[i].diffuse, def->diffusemap.path, sizeof(materials.unsaved[i].diffuse));
    materials.numUnsaved++;
  }

  materials.unsaved[i].roughness = def->roughness;
  materials.unsaved[i].specularity = def->specularity;
}

/**
 * @brief Puts `with` in place of the `length` characters at `at`, in text that has the room for it.
 */
static void replaceText(char *at, size_t length, const char *with) {

  memmove(at + strlen(with), at + length, strlen(at + length) + 1);
  memcpy(at, with, strlen(with));
}

/**
 * @brief Sets the value of a key of a `.mat`'s material, not of its stages, in the text of the file, adding the
 * key if it has none. The rest of the file stands as it was.
 */
static void setMaterialKey(char *text, const char *key, float value) {

  const float number = roundf(value * 100.f) / 100.f;

  int32_t depth = 0;
  char *open = NULL;

  for (char *line = text; line && *line; ) {
    char *next = strchr(line, '\n');

    char *word = line + strspn(line, " \t");

    if (*word == '{') {
      depth++;
      if (depth == 1) {
        open = next;
      }
    } else if (*word == '}') {
      depth--;
    } else if (depth == 1 && !strncmp(word, key, strlen(key)) && strchr(" \t", word[strlen(key)])) {
      char *at = word + strlen(key);
      at += strspn(at, " \t");

      replaceText(at, strcspn(at, " \t\r\n"), va("%g", number));
      return;
    }

    line = next ? next + 1 : NULL;
  }

  if (open) {
    replaceText(open + 1, 0, va("\t%s %g\n", key, number));
  }
}

/**
 * @brief Writes each material changed to the `.mat` that it was loaded from, wherever on the search path that is,
 * and so to the game's data itself, not to a copy in the write directory, which would override it.
 */
static void saveMaterials(void) {

  int32_t count = 0, kept = 0;

  for (int32_t i = 0; i < materials.numUnsaved; i++) {
    const char *path = materials.unsaved[i].path;

    // one that has no `.mat` is given one, beside its diffusemap
    char *loaded = NULL;
    const char *was = cgi.LoadFile(path, (void **) &loaded) > 0 ? loaded : va("{\n\tdiffusemap %s\n}\n", materials.unsaved[i].basename);

    // with room for the keys that it may gain
    char *text = malloc(strlen(was) + MAX_STRING_CHARS);
    assert(text);
    strcpy(text, was);

    if (loaded) {
      cgi.FreeFile(loaded);
    }

    setMaterialKey(text, "roughness", materials.unsaved[i].roughness);
    setMaterialKey(text, "specularity", materials.unsaved[i].specularity);

    const char *dir = cgi.RealDir(path) ?: cgi.RealDir(materials.unsaved[i].diffuse);

    char full[MAX_OS_PATH];
    Str_Format(full, sizeof(full), "%s/%s", dir ?: "", path);

    FILE *file = dir ? fopen(full, "wb") : NULL;
    if (file) {
      fwrite(text, 1, strlen(text), file);
      fclose(file);

      cgi.Print("Wrote %s\n", full);
      count++;
    } else {
      Cg_Warn("Failed to write %s\n", path);
      materials.unsaved[kept++] = materials.unsaved[i];
    }

    free(text);
  }

  materials.numUnsaved = kept;
  cgi.Print("Saved %d material(s)\n", count);
}

/**
 * @brief Offers the liveries of the aircraft, by their names, and selects the one named, or else its
 * default, which is the first.
 */
static void reloadLiveries(AircraftViewerViewController *self, int32_t aircraft, const char *livery) {

  $(self->livery, removeAllOptions);

  const int32_t count = aircraft < 0 ? 0 : Cg_EnumerateLiveries(aircraft, liveries, MAX_AIRCRAFT_LIVERIES);

  int32_t selected = 0;
  for (int32_t i = 0; i < count; i++) {
    $(self->livery, addOption, liveries[i], liveries[i]);
    if (livery && !Str_Compare(livery, liveries[i])) {
      selected = i;
    }
  }

  if (count) {
    $(self->livery, selectOptionWithValue, liveries[selected]);
  }

  $((View *) self->livery, updateBindings, NULL);
}

#pragma mark - Delegates

/**
 * @brief SelectDelegate for the aircraft, which shows it in its default livery.
 */
static void didSelectAircraft(Select *select, Option *option) {

  AircraftViewerViewController *this = select->delegate.self;

  const int32_t aircraft = (int32_t) (intptr_t) option->value;

  reloadLiveries(this, aircraft, NULL);

  $(this->model, setAircraft, Pm_Aircraft(aircraft)->name);
}

/**
 * @brief SelectDelegate for the livery.
 */
static void didSelectLivery(Select *select, Option *option) {

  AircraftViewerViewController *this = select->delegate.self;

  if (this->model->aircraft < 0) {
    return;
  }

  $(this->model, setAircraft, va("%s/%s", Pm_Aircraft(this->model->aircraft)->name, (const char *) option->value));
}

/**
 * @brief SliderDelegate for the time of day.
 */
static void didSetTime(Slider *slider, double value) {

  AircraftViewerViewController *this = slider->delegate.self;

  this->model->hour = (float) value;
}

/**
 * @brief SliderDelegate for the finish of the selected material, which it sets on each material of that name.
 */
static void didSetFinish(Slider *slider, double value) {

  AircraftViewerViewController *this = slider->delegate.self;

  if (materials.loading) {
    return;
  }

  for (int32_t i = 0; i < materials.numWorn; i++) {
    if (strcmp(materials.groups[materials.worn[i].group].name, materials.selected)) {
      continue;
    }

    Material *def = materials.worn[i].material->def;

    if (slider == this->roughness) {
      def->roughness = (float) value;
    } else {
      def->specularity = (float) value;
    }

    recordFinish(def);
  }
}

/**
 * @brief SelectDelegate for the material.
 */
static void didSelectMaterial(Select *select, Option *option) {

  AircraftViewerViewController *this = select->delegate.self;

  Str_Copy(materials.selected, materials.listed[(intptr_t) option->value], sizeof(materials.selected));
  loadFinish(this);

  materials.flashUntil = SDL_GetTicks() + VIEWER_FLASH_MILLIS;
}

/**
 * @brief Orders groups by their triangles, the most first.
 */
static int32_t compareGroups(const void *a, const void *b) {
  return materials.groups[*(const int32_t *) b].elements - materials.groups[*(const int32_t *) a].elements;
}

/**
 * @brief Gathers the materials that the scene wears, but for the crew's, and lists them again if they are others
 * than those listed.
 */
static void listMaterials(AircraftViewerViewController *this, const RenderView *scene) {

  materials.numWorn = materials.numGroups = 0;

  for (int32_t i = 0; i < scene->numEntities; i++) {
    const RenderEntity *e = &scene->entities[i];

    if (!e->model || !e->model->mesh) {
      continue;
    }

    const RenderMeshFace *face = e->model->mesh->faces;
    for (int32_t j = 0; j < e->model->mesh->numFaces; j++, face++) {
      RenderMaterial *material = e->hasSkins ? e->skins[j] : face->material;
      if (material && strncmp(material->def->basename, "players/", 8)) {
        addMaterial(material, face->numElements);
      }
    }
  }

  int32_t order[MAX_VIEWER_MATERIALS];
  for (int32_t i = 0; i < materials.numGroups; i++) {
    order[i] = i;
  }

  qsort(order, materials.numGroups, sizeof(*order), compareGroups);

  bool same = materials.numGroups == materials.numListed;
  for (int32_t i = 0; same && i < materials.numGroups; i++) {
    same = !strcmp(materials.listed[i], materials.groups[order[i]].name);
  }

  if (same) {
    return;
  }

  $(this->material, removeAllOptions);

  int32_t selected = 0;
  for (int32_t i = 0; i < materials.numGroups; i++) {
    Str_Copy(materials.listed[i], materials.groups[order[i]].name, sizeof(materials.listed[i]));
    $(this->material, addOption, materials.listed[i], (ident) (intptr_t) i);

    if (!strcmp(materials.listed[i], materials.selected)) {
      selected = i;
    }
  }

  materials.numListed = materials.numGroups;

  if (materials.numListed) {
    Str_Copy(materials.selected, materials.listed[selected], sizeof(materials.selected));
    $(this->material, selectOptionWithValue, (ident) (intptr_t) selected);
    loadFinish(this);
  }

  $((View *) this->material, updateBindings, NULL);
}

/**
 * @return The name of the material listed under the mouse, while the list is open, or NULL.
 */
static const char *pointedAt(const Select *select) {

  if (!$((Control *) select, isHighlighted)) {
    return NULL;
  }

  const SDL_Point point = MVC_MousePosition(((View *) select)->window);

  const Array *options = (Array *) select->options;
  for (size_t i = 0; i < options->count; i++) {
    const Option *option = $(options, objectAtIndex, i);
    if ($((View *) option, containsPoint, &point)) {
      return materials.listed[(intptr_t) option->value];
    }
  }

  return NULL;
}

/**
 * @brief Shows a material in red, by dressing each face that wears it in the flash's material.
 */
static void showInRed(RenderView *scene, const char *shown) {

  RenderMaterial *flash = cgi.LoadMaterial(VIEWER_FLASH_MATERIAL, ASSET_CONTEXT_MODELS);
  if (!flash) {
    return;
  }

  for (int32_t i = 0; i < scene->numEntities; i++) {
    RenderEntity *e = &scene->entities[i];

    if (!e->model || !e->model->mesh) {
      continue;
    }

    const RenderMeshFace *face = e->model->mesh->faces;
    for (int32_t j = 0; j < e->model->mesh->numFaces; j++, face++) {
      RenderMaterial *worn = e->hasSkins ? e->skins[j] : face->material;

      char name[MAX_QPATH] = "";
      if (worn) {
        groupName(worn->def->basename, name, sizeof(name));
      }

      e->skins[j] = strcmp(name, shown) ? worn : flash;
    }

    e->hasSkins = true;
  }
}

/**
 * @brief AircraftModelViewDelegate callback, as the scene is about to be drawn.
 */
static void willRender(AircraftModelView *view) {

  AircraftViewerViewController *this = view->delegate.self;

  listMaterials(this, &view->scene);

  const char *pointed = pointedAt(this->material);
  if (pointed) {
    showInRed(&view->scene, pointed);
  } else if (SDL_GetTicks() < materials.flashUntil) {
    showInRed(&view->scene, materials.selected);
  }
}

/**
 * @brief Closes the viewer, and so shows the menus that it stands over.
 */
static void dismiss(AircraftViewerViewController *self) {

  if (cgi.TopViewController() == (ViewController *) self) {
    cgi.PopViewController();
  }
}

/**
 * @brief ButtonDelegate for Save, which writes the materials changed; for Pilot, which takes the pilot out of the
 * cockpit and seats them again; for Animate, which moves what moves of the aircraft, and stops it where it is; for
 * Reset, which looks at the whole aircraft, with its moving parts at rest; for Turn, which turns it of itself again; and for Close.
 */
static void didClickButton(Button *button) {

  AircraftViewerViewController *this = button->delegate.self;

  if (button == this->save) {
    saveMaterials();
  } else if (button == this->pilot) {
    this->model->cockpit = !this->model->cockpit;
  } else if (button == this->animate) {
    this->model->animating = !this->model->animating;
    $(this->animate->title, setText, this->model->animating ? "Stop" : "Animate");
  } else if (button == this->reset) {
    $(this->model, reset);
  } else if (button == this->turn) {
    this->model->turning = true;
  } else if (button == this->close) {
    dismiss(this);
  }
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  AircraftViewerViewController *this = (AircraftViewerViewController *) self;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("model", &this->model),
    MakeOutlet("aircraft", &this->aircraft),
    MakeOutlet("livery", &this->livery),
    MakeOutlet("time", &this->time),
    MakeOutlet("material", &this->material),
    MakeOutlet("roughness", &this->roughness),
    MakeOutlet("specularity", &this->specularity),
    MakeOutlet("save", &this->save),
    MakeOutlet("pilot", &this->pilot),
    MakeOutlet("animate", &this->animate),
    MakeOutlet("reset", &this->reset),
    MakeOutlet("turn", &this->turn),
    MakeOutlet("close", &this->close)
  );

  View *view = $$(View, viewWithResourceName, "ui/respawn/AircraftViewerViewController.json", outlets);
  assert(view);

  this->model->daylight = true;
  this->model->still = true;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    $(this->aircraft, addOption, Pm_Aircraft(i)->title, (ident) (intptr_t) i);
  }

  this->aircraft->delegate.didSelectOption = didSelectAircraft;
  this->aircraft->delegate.self = self;

  this->livery->delegate.didSelectOption = didSelectLivery;
  this->livery->delegate.self = self;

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

  $(this->time, setValue, this->model->hour);
  $(this->time, formatLabel);

  this->time->delegate.didSetValue = didSetTime;
  this->time->delegate.self = this;

  this->material->delegate.didSelectOption = didSelectMaterial;
  this->material->delegate.self = this;

  Slider *finish[] = { this->roughness, this->specularity };
  for (size_t i = 0; i < lengthof(finish); i++) {
    finish[i]->delegate.didSetValue = didSetFinish;
    finish[i]->delegate.self = this;
  }

  this->model->delegate.self = this;
  this->model->delegate.willRender = willRender;

  // a view controller made anew finds nothing listed
  materials.numListed = 0;

  this->save->delegate.didClick = didClickButton;
  this->save->delegate.self = this;

  this->pilot->delegate.didClick = didClickButton;
  this->pilot->delegate.self = this;

  this->animate->delegate.didClick = didClickButton;
  this->animate->delegate.self = this;

  this->reset->delegate.didClick = didClickButton;
  this->reset->delegate.self = this;

  this->turn->delegate.didClick = didClickButton;
  this->turn->delegate.self = self;

  this->close->delegate.didClick = didClickButton;
  this->close->delegate.self = self;

  $(self, setView, view);
  release(view);

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/respawn/AircraftViewerViewController.css");
  assert(self->view->stylesheet);
}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 * @remarks Escape closes the viewer. With a level loaded, it never comes here: the client takes it to return to
 * the game, and Cg_UpdateAircraftViewer closes the viewer then.
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  if (super(ViewController, self, respondToEvent, event)) {
    return true;
  }

  if (event->type == SDL_EVENT_KEY_DOWN && event->key.key == SDLK_ESCAPE) {
    dismiss((AircraftViewerViewController *) self);
    return true;
  }

  return false;
}

#pragma mark - AircraftViewerViewController

/**
 * @fn void AircraftViewerViewController::setAircraft(AircraftViewerViewController *self, const char *aircraft)
 * @memberof AircraftViewerViewController
 */
static void setAircraft(AircraftViewerViewController *self, const char *aircraft) {

  $((ViewController *) self, loadViewIfNeeded);

  $(self->model, setAircraft, aircraft);

  const int32_t index = self->model->aircraft;
  if (index < 0) {
    reloadLiveries(self, -1, NULL);
    return;
  }

  $(self->aircraft, selectOptionWithValue, (ident) (intptr_t) index);

  reloadLiveries(self, index, *self->model->livery ? self->model->livery : NULL);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->respondToEvent = respondToEvent;

  ((AircraftViewerViewControllerInterface *) clazz->interface)->setAircraft = setAircraft;
}

/**
 * @fn Class *AircraftViewerViewController::_AircraftViewerViewController(void)
 * @memberof AircraftViewerViewController
 */
Class *_AircraftViewerViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AircraftViewerViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(AircraftViewerViewController),
      .interfaceSize = sizeof(AircraftViewerViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
