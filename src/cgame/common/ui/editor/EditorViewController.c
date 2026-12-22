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

#include "EditorViewController.h"
#include "EntityViewController.h"
#include "MaterialViewController.h"
#include "StageViewController.h"

#pragma mark - Delegates

/**
 * @brief ButtonDelegate for Save .map, .mat, and mesh configs.
 */
static void didClickSave(Button *button) {

  cgi.Cbuf("saveEditorMap\n");
  cgi.Cbuf("r_saveMaterials\n");
  cgi.Cbuf("r_saveMeshConfigs\n");
}

/**
 * @brief ButtonDelegate for Import, which imports the part selected into the scenario that is edited.
 */
static void didClickImport(Button *button) {

  const EditorViewController *this = button->delegate.self;

  const Option *option = $(this->part, selectedOption);
  if (option && option->value) {
    cgi.Cbuf(va("editorImport %s\n", (const char *) option->value));
  }
}

/**
 * @brief FsEnumerator for the parts of a scenario, `scenarios/<map>/_<part>.ent`.
 */
static void enumerateParts(const char *path, void *data) {

  Select *select = data;

  char part[MAX_QPATH];
  StripExtension(Basename(path), part, sizeof(part));

  // the option does not own its value, so the name is kept as long as the level is
  char *name = cgi.Malloc(Str_Length(part) + 1, MEM_TAG_CGAME_LEVEL);
  strcpy(name, part);

  $(select, addOption, name + 1, name);
}

#define _Class _EditorViewController

#pragma mark - Object

static void dealloc(Object *self) {

  EditorViewController *this = (EditorViewController *) self;

  release(this->tabViewController);
  release(this->entityViewController);
  release(this->materialViewController);
  release(this->stageViewController);

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  EditorViewController *this = (EditorViewController *) self;

  View *view = $$(View, viewWithResourceName, "ui/editor/EditorViewController.json", NULL);
  assert(view);

  view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/editor/editor.css");
  assert(view->stylesheet);

  $(self, setView, view);
  release(view);

  this->tabViewController = $(alloc(TabViewController), init);
  assert(this->tabViewController);

  this->entityViewController = $(alloc(EntityViewController), init);
  assert(this->entityViewController);

  this->materialViewController = $(alloc(MaterialViewController), init);
  assert(this->materialViewController);

  this->stageViewController = $(alloc(StageViewController), init);
  assert(this->stageViewController);

  ViewController *tabViewController = (ViewController *) this->tabViewController;

  $(tabViewController, addChildViewController, (ViewController *) this->entityViewController);
  $(tabViewController, addChildViewController, (ViewController *) this->materialViewController);
  $(tabViewController, addChildViewController, (ViewController *) this->stageViewController);

  $(self, addChildViewController, tabViewController);
  $((View *) ((Panel *) self->view)->contentView, addSubview, tabViewController->view);

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("save", &this->save),
    MakeOutlet("part", &this->part),
    MakeOutlet("import", &this->import)
  );

  $(self->view, resolve, outlets);

  this->save->delegate.self = this;
  this->save->delegate.didClick = didClickSave;

  this->import->delegate.self = this;
  this->import->delegate.didClick = didClickImport;
}

/**
 * @see ViewController::respondToEvent(ViewController *, const SDL_Event *)
 * @remarks The entity hotkeys and notifications apply on every tab, and while the editor is
 * hidden, so the entity tab receives events even when another tab is selected.
 */
static bool respondToEvent(ViewController *self, const SDL_Event *event) {

  EditorViewController *this = (EditorViewController *) self;

  ViewController *entityViewController = (ViewController *) this->entityViewController;

  if (this->tabViewController->selectedViewController != entityViewController) {
    if ($(entityViewController, respondToEvent, event)) {
      return true;
    }
  }

  return super(ViewController, self, respondToEvent, event);
}

/**
 * @see ViewController::viewWillAppear(ViewController *)
 * @details Each tab edits what is in front of the view when the editor opens, and keeps its
 * selection while the user changes tabs.
 */
static void viewWillAppear(ViewController *self) {

  EditorViewController *this = (EditorViewController *) self;

  $(this->entityViewController, selectFromView);

  // the parts of the map's scenarios that can be imported
  $(this->part, removeAllOptions);

  char map[MAX_QPATH];
  StripExtension(Basename(cgi.ConfigString(CS_BSP)), map, sizeof(map));
  if (*map) {
    cgi.EnumerateFiles(va("scenarios/%s/_*.ent", map), enumerateParts, this->part);
  }

  const Vec3 start = cgi.view->origin;
  const Vec3 end = Vec3_Fmaf(start, MAX_WORLD_DIST, cgi.view->forward);

  RenderMaterial *material = NULL;

  const CGameEditorTrace tr = Cg_MaterialSelectionTrace(start, end);
  if (tr.trace.fraction < 1.f && tr.trace.material) {
    material = cgi.LoadMaterial(tr.trace.material->name, tr.trace.material->context);
  }

  $(this->materialViewController, setMaterial, material);
  $(this->stageViewController, setMaterial, material);

  super(ViewController, self, viewWillAppear);
}

/**
 * @see ViewController::viewWillDisappear(ViewController *)
 */
static void viewWillDisappear(ViewController *self) {

  cgameEditor.selected = -1;

  super(ViewController, self, viewWillDisappear);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
  ((ViewControllerInterface *) clazz->interface)->respondToEvent = respondToEvent;
  ((ViewControllerInterface *) clazz->interface)->viewWillAppear = viewWillAppear;
  ((ViewControllerInterface *) clazz->interface)->viewWillDisappear = viewWillDisappear;
}

/**
 * @fn Class *EditorViewController::_EditorViewController(void)
 * @memberof EditorViewController
 */
Class *_EditorViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "EditorViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(EditorViewController),
      .interfaceSize = sizeof(EditorViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
