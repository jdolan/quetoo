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

#include "CreateServerViewController.h"
#include "MapListCollectionItemView.h"

#define _Class _CreateServerViewController

#pragma mark - Private

/**
 * @brief Selects or deselects AI players until `count` are selected. Players are added at
 * random, and removed from the end of the list.
 */
static void selectAiCount(CreateServerViewController *self, size_t count) {

  CollectionView *collectionView = (CollectionView *) self->aiList;

  Array *selection = $(collectionView, selectionIndexPaths);

  for (size_t i = count; i < selection->count; i++) {
    const IndexPath *indexPath = $(selection, objectAtIndex, i);
    $(collectionView, deselectItemAtIndexPath, indexPath);
  }

  if (count > selection->count) {

    size_t *candidates = calloc(self->aiList->numAi, sizeof(size_t));
    assert(candidates);

    size_t numCandidates = 0;
    for (size_t i = 0; i < self->aiList->numAi; i++) {
      IndexPath *indexPath = $(alloc(IndexPath), initWithIndex, i);

      const CollectionItemView *item = $(collectionView, itemAtIndexPath, indexPath);
      if (item && !item->isSelected) {
        candidates[numCandidates++] = i;
      }

      release(indexPath);
    }

    for (size_t i = selection->count; i < count && numCandidates; i++) {
      const size_t j = Randomu() % numCandidates;

      IndexPath *indexPath = $(alloc(IndexPath), initWithIndex, candidates[j]);
      $(collectionView, selectItemAtIndexPath, indexPath);
      release(indexPath);

      candidates[j] = candidates[--numCandidates];
    }

    free(candidates);
  }

  release(selection);
}

#pragma mark - Delegates

/**
 * @brief TextViewDelegate for the AI count field.
 * Stores (entered value + 1) into sv_minClients, accounting for the
 * player themselves occupying one client slot, and selects that many AI players. An empty
 * field defers to the level, and clears the selection.
 */
static void aiCountDidEndEditing(TextView *textView) {

  CreateServerViewController *this = textView->delegate.self;

  const String *string = (String *) textView->attributedText;
  if (string->length) {
    const size_t count = Mini(Maxi(0, atoi(string->chars)), (int32_t) this->aiList->numAi);

    $(textView, setAttributedText, va("%zu", count));
    cgi.SetCvarInteger("sv_minClients", (int32_t) count + 1);

    selectAiCount(this, count);
  } else {
    cgi.SetCvarString("sv_minClients", "0");
    $(textView, setDefaultText, NULL);

    $((CollectionView *) this->aiList, deselectAll);
  }
}

/**
 * @brief CollectionViewDelegate for the AI list, which sets the AI count field to the number
 * of AI players selected.
 */
static void aiListDidModifySelection(CollectionView *collectionView, const Array *selectionIndexPaths) {

  CreateServerViewController *this = collectionView->delegate.self;

  $(this->aiCount, setAttributedText, va("%zu", selectionIndexPaths->count));
  cgi.SetCvarInteger("sv_minClients", (int32_t) selectionIndexPaths->count + 1);
}

/**
 * @brief ButtonDelegate for the Create button.
 */
static void createServer(Button *button) {

  CreateServerViewController *this = button->delegate.self;

  PointerArray *selectedAi = $(this->aiList, selectedAi);

  String *ai = str("");
  assert(ai);

  for (size_t i = 0; i < selectedAi->count; i++) {
    const AiItemInfo *info = $(selectedAi, get, i);
    $(ai, appendFormat, "%s%s", i ? " " : "", info->name);
  }

  PointerArray *selectedMaps = $(this->mapList, selectedMaps);
  if (selectedMaps->count) {

    File *file = cgi.OpenFileWrite(MAP_LIST_UI);
    if (file) {

      String *string = str("");
      assert(string);

      for (size_t i = 0; i < selectedMaps->count; i++) {
        const MapListItemInfo *info = (MapListItemInfo *) $(selectedMaps, get, i);

        char name[MAX_QPATH];
        StripExtension(Basename(info->mapname), name, sizeof(name));

        // a scenario's tile plays its map with the scenario, which the entry names
        $(string, appendFormat, "{\n\tname %s\n", name);

        if (*info->scenario) {
          $(string, appendFormat, "\tscenario %s\n", info->scenario);
        }

        if (ai->length) {
          $(string, appendFormat, "\tai \"%s\"\n", ai->chars);
        }

        Cg_CreateServerWillWriteMapListEntry(this, string);

        $(string, appendCharacters, "}\n");
      }

      const int64_t len = cgi.WriteFile(file, string->chars, string->length, 1);

      if (len == -1) {
        Cg_Warn("Failed to write %s\n", MAP_LIST_UI);
      } else {
        Cg_Debug("Wrote %s %"PRId64" bytes\n", MAP_LIST_UI, len);
      }

      release(string);

      cgi.CloseFile(file);

      cgi.SetCvarInteger("sv_practice", 0);
      cgi.SetCvarString("sv_mapList", MAP_LIST_UI);
      cgi.Cbuf("nextMap");
    } else {
      Cg_Warn("Failed to create %s\n", MAP_LIST_UI);
    }
  } else {
    cgi.Print("No maps selected\n");
  }

  release(selectedMaps);
  release(selectedAi);
  release(ai);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  CreateServerViewController *this = (CreateServerViewController *) self;

  View *gameplayInput, *hookInput, *techsInput;

  Outlet outlets[] = MakeOutlets(
    MakeOutlet("hostname", &this->hostname),
    MakeOutlet("aiCount", &this->aiCount),
    MakeOutlet("gameplay", &this->gameplay),
    MakeOutlet("gameplayInput", &gameplayInput),
    MakeOutlet("movement", &this->movement),
    MakeOutlet("hookInput", &hookInput),
    MakeOutlet("techsInput", &techsInput),
    MakeOutlet("aiList", &this->aiList),
    MakeOutlet("mapList", &this->mapList),
    MakeOutlet("create", &this->create)
  );

  $(self->view, awakeWithResourceName, "ui/play/CreateServerViewController.json");
  $(self->view, resolve, outlets);

#if !defined(G_HOOK)
  $(hookInput, removeFromSuperview);
#endif
  
#if !defined(G_TECH)
  $(techsInput, removeFromSuperview);
#endif

  self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/play/CreateServerViewController.css");
  assert(self->view->stylesheet);

  const Cvar *svMinClients = cgi.GetCvar("sv_minClients");
  if (svMinClients && Str_Compare(svMinClients->string, "default")) {
    $(this->aiCount, setDefaultText, va("%d", Maxi(0, svMinClients->integer - 1)));
  }

  this->aiCount->delegate.self = this;
  this->aiCount->delegate.didEndEditing = aiCountDidEndEditing;

  this->aiList->collectionView.delegate.self = this;
  this->aiList->collectionView.delegate.didModifySelection = aiListDidModifySelection;

  $(this->gameplay, addOption, "Default", "default");

  size_t numModes;
  const GamePlay *modes = Cg_ListGamePlays(&numModes);
  if (numModes <= 1) {
    $(gameplayInput, removeFromSuperview);
  } else {
    for (size_t i = 0; i < numModes; i++) {
      $(this->gameplay, addOption, modes[i].label, (ident) modes[i].name);
    }
  }

  // "Default" defers to the level, as it does for gameplay
  $(this->movement, addOption, "Default", "default");

  for (size_t i = 0; i < Pm_MovementCount(); i++) {
    const PMovementInfo *movement = Pm_Movement((PMovement) i);
    $(this->movement, addOption, movement->label, (ident) movement->name);
  }

  this->create->delegate.didClick = createServer;
  this->create->delegate.self = this;

  Cg_CreateServerDidLoad(this);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
}

/**
 * @fn Class *CreateServerViewController::_CreateServerViewController(void)
 * @memberof CreateServerViewController
 */
Class *_CreateServerViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "CreateServerViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(CreateServerViewController),
      .interfaceSize = sizeof(CreateServerViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
