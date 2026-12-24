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

  // each material changed, by its name, with its finish as it now stands
  struct {
    char name[MAX_QPATH];
    float roughness, hardness, specularity;
  } tuned[MAX_VIEWER_MATERIALS];
  int32_t numTuned;
  char path[MAX_QPATH];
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
      $(self->hardness, setValue, (double) def->hardness);
      $(self->specularity, setValue, (double) def->specularity);
      materials.loading = false;
      return;
    }
  }
}

/**
 * @brief Records a material's finish as changed, and writes all that has been changed to this session's file.
 */
static void recordFinish(const Material *def) {

  int32_t i = 0;
  while (i < materials.numTuned && strcmp(materials.tuned[i].name, def->basename)) {
    i++;
  }

  if (i == MAX_VIEWER_MATERIALS) {
    return;
  }

  if (i == materials.numTuned) {
    Str_Copy(materials.tuned[i].name, def->basename, sizeof(materials.tuned[i].name));
    materials.numTuned++;
  }

  materials.tuned[i].roughness = def->roughness;
  materials.tuned[i].hardness = def->hardness;
  materials.tuned[i].specularity = def->specularity;
}

/**
 * @brief Writes the materials changed in this session, one a line.
 */
static void writeTuned(void) {

  if (!*materials.path) {
    Str_Format(materials.path, sizeof(materials.path), "tuned-materials-%u.txt", (uint32_t) time(NULL));
  }

  File *file = cgi.OpenFileWrite(materials.path);
  if (!file) {
    return;
  }

  for (int32_t i = 0; i < materials.numTuned; i++) {
    const char *line = va("%s roughness %g hardness %g specularity %g\n", materials.tuned[i].name,
                          materials.tuned[i].roughness, materials.tuned[i].hardness, materials.tuned[i].specularity);
    cgi.WriteFile(file, line, 1, strlen(line));
  }

  cgi.CloseFile(file);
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
 * @brief SliderDelegate for the light, which is the viewer's own: the time of day, where the sun stands about
 * the aircraft, and the strengths of its light and of the sky's.
 */
static void didSetLight(Slider *slider, double value) {

  AircraftViewerViewController *this = slider->delegate.self;

  if (slider == this->time) {
    this->model->hour = (float) value;
  } else if (slider == this->sunYaw) {
    this->model->sunYaw = (float) value;
  } else if (slider == this->sunlight) {
    this->model->sunlight = (float) value;
  } else if (slider == this->skylight) {
    this->model->skylight = (float) value;
  }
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
    } else if (slider == this->hardness) {
      def->hardness = (float) value;
    } else {
      def->specularity = (float) value;
    }

    recordFinish(def);
  }

  writeTuned();
}

/**
 * @brief SelectDelegate for the material.
 */
static void didSelectMaterial(Select *select, Option *option) {

  AircraftViewerViewController *this = select->delegate.self;

  Str_Copy(materials.selected, materials.listed[(intptr_t) option->value], sizeof(materials.selected));
  loadFinish(this);
}

/**
 * @brief Orders groups by their triangles, the most first.
 */
static int32_t compareGroups(const void *a, const void *b) {
  return materials.groups[*(const int32_t *) b].elements - materials.groups[*(const int32_t *) a].elements;
}

/**
 * @brief AircraftModelViewDelegate callback, which gathers the materials that the scene wears, and lists them
 * again if they are others than those listed.
 */
static void didRender(AircraftModelView *view) {

  AircraftViewerViewController *this = view->delegate.self;

  materials.numWorn = materials.numGroups = 0;

  const RenderView *scene = &view->scene;
  for (int32_t i = 0; i < scene->numEntities; i++) {
    const RenderEntity *e = &scene->entities[i];

    if (!e->model || !e->model->mesh) {
      continue;
    }

    const RenderMeshFace *face = e->model->mesh->faces;
    for (int32_t j = 0; j < e->model->mesh->numFaces; j++, face++) {
      RenderMaterial *material = e->hasSkins ? e->skins[j] : face->material;
      if (material) {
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
 * @brief Closes the viewer, and so shows the menus that it stands over.
 */
static void dismiss(AircraftViewerViewController *self) {

  if (cgi.TopViewController() == (ViewController *) self) {
    cgi.PopViewController();
  }
}

/**
 * @brief ButtonDelegate for Pilot, which takes the pilot out of the cockpit and seats them again; for Reset, which
 * looks at the whole aircraft; for Turn, which turns it of itself again; and for Close.
 */
static void didClickButton(Button *button) {

  AircraftViewerViewController *this = button->delegate.self;

  if (button == this->pilot) {
    this->model->cockpit = !this->model->cockpit;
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
    MakeOutlet("sunYaw", &this->sunYaw),
    MakeOutlet("sunlight", &this->sunlight),
    MakeOutlet("skylight", &this->skylight),
    MakeOutlet("material", &this->material),
    MakeOutlet("roughness", &this->roughness),
    MakeOutlet("hardness", &this->hardness),
    MakeOutlet("specularity", &this->specularity),
    MakeOutlet("pilot", &this->pilot),
    MakeOutlet("reset", &this->reset),
    MakeOutlet("turn", &this->turn),
    MakeOutlet("close", &this->close)
  );

  View *view = $$(View, viewWithResourceName, "ui/respawn/AircraftViewerViewController.json", outlets);
  assert(view);

  this->model->daylight = true;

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

  $(this->sunYaw, setValue, this->model->sunYaw);
  $(this->sunlight, setValue, this->model->sunlight);
  $(this->skylight, setValue, this->model->skylight);

  Slider *lights[] = { this->time, this->sunYaw, this->sunlight, this->skylight };
  for (size_t i = 0; i < lengthof(lights); i++) {
    lights[i]->delegate.didSetValue = didSetLight;
    lights[i]->delegate.self = this;
  }

  this->material->delegate.didSelectOption = didSelectMaterial;
  this->material->delegate.self = this;

  Slider *finish[] = { this->roughness, this->hardness, this->specularity };
  for (size_t i = 0; i < lengthof(finish); i++) {
    finish[i]->delegate.didSetValue = didSetFinish;
    finish[i]->delegate.self = this;
  }

  this->model->delegate.self = this;
  this->model->delegate.didRender = didRender;

  // a view controller made anew finds nothing listed
  materials.numListed = 0;

  this->pilot->delegate.didClick = didClickButton;
  this->pilot->delegate.self = this;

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
