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

#include "cg_aces_menu.h"

#include "AcesMapListCollectionView.h"
#include "MapListCollectionItemView.h"

#define _Class _AcesMapListCollectionView

#pragma mark - Private

/**
 * @return The date that a scenario is set in, as its year and its season, from its title: winter
 * first, which is the year's January and February, then spring, summer and autumn. A scenario whose
 * title names no year follows those that do, and the map as it was built follows them all.
 */
static int32_t dateOf(const MapListItemInfo *info) {

  if (*info->scenario == '\0') {
    return INT32_MAX;
  }

  char title[MAX_TOKEN_CHARS];
  Str_Lower(info->message, title);

  int32_t year = 0;
  for (const char *c = title; *c; c++) {
    if (isdigit(c[0]) && isdigit(c[1]) && isdigit(c[2]) && isdigit(c[3])) {
      year = atoi(c);
      break;
    }
  }

  if (year == 0) {
    return INT32_MAX - 1;
  }

  static const char *seasons[] = { "winter", "spring", "summer", "autumn" };

  int32_t season = 0;
  for (int32_t i = 0; i < (int32_t) lengthof(seasons); i++) {
    if (Str_Find(title, seasons[i])) {
      season = i;
      break;
    }
  }

  return year * (int32_t) lengthof(seasons) + season;
}

/**
 * @brief Orders the maps by their titles, as Quetoo's map list does, and each map's scenarios by
 * their dates, then by their titles.
 */
static Order compare(const ident a, const ident b) {

  const MapListItemInfo *c = a, *d = b;

  const char *e = !Str_CompareN(c->mapMessage, "The ", 4) ? c->mapMessage + 4 : c->mapMessage;
  const char *f = !Str_CompareN(d->mapMessage, "The ", 4) ? d->mapMessage + 4 : d->mapMessage;

  int32_t order = Str_CaseCompare(e, f) ?: Str_CaseCompare(c->mapname, d->mapname);
  if (order == 0) {
    const int32_t g = dateOf(c), h = dateOf(d);
    order = g < h ? -1 : g > h ? 1 : Str_CaseCompare(c->message, d->message);
  }

  return order < 0 ? OrderAscending : order > 0 ? OrderDescending : OrderSame;
}

/**
 * @return True if `maps` holds `info`.
 */
static bool containsMap(const PointerArray *maps, const MapListItemInfo *info) {

  for (size_t i = 0; i < maps->count; i++) {
    if ($(maps, get, i) == info) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Rebuilds the maps and scenarios shown from those loaded, and reloads them, keeping those
 * that were selected selected.
 */
static void reloadMaps(AcesMapListCollectionView *self) {

  MapListCollectionView *this = (MapListCollectionView *) self;

  PointerArray *selected = $(this, selectedMaps);

  release(self->shown);
  self->shown = $(alloc(PointerArray), init);
  assert(self->shown);

  self->loaded = $(this->maps, count);

  for (size_t i = 0; i < self->loaded; i++) {
    MapListItemInfo *info = $(this->maps, get, i);

    // the Sortie tab's: its template, which holds all that a map has, and the copy that it rewrites to play
    if (!Str_Compare(info->scenario, CGAME_SCENARIO_TEMPLATE) || !Str_Compare(info->scenario, CGAME_SCENARIO_PLAYED)) {
      continue;
    }

    if (*self->map == '\0' || !Str_Compare(info->mapname, self->map)) {
      $(self->shown, add, info);
    }
  }

  $(self->shown, sort, compare);

  $((CollectionView *) self, reloadData);

  for (size_t i = 0; i < self->shown->count; i++) {
    if (containsMap(selected, $(self->shown, get, i))) {
      IndexPath *indexPath = $(alloc(IndexPath), initWithIndex, i);
      $((CollectionView *) self, selectItemAtIndexPath, indexPath);
      release(indexPath);
    }
  }

  release(selected);
}

#pragma mark - CollectionViewDataSource

/**
 * @see CollectionViewDataSource::numberOfItems(const CollectionView *)
 */
static size_t numberOfItems(const CollectionView *collectionView) {

  const AcesMapListCollectionView *this = (const AcesMapListCollectionView *) collectionView;

  return this->shown ? this->shown->count : 0;
}

/**
 * @see CollectionViewDataSource::objectForItemAtIndexPath(const CollectionView *, const IndexPath *)
 */
static ident objectForItemAtIndexPath(const CollectionView *collectionView, const IndexPath *indexPath) {

  const AcesMapListCollectionView *this = (const AcesMapListCollectionView *) collectionView;
  const size_t index = $(indexPath, indexAtPosition, 0);

  return $(this->shown, get, index);
}

#pragma mark - CollectionViewDelegate

/**
 * @see CollectionViewDelegate::itemForObjectAtIndexPath(const CollectionView *, const IndexPath *)
 */
static CollectionItemView *itemForObjectAtIndexPath(const CollectionView *collectionView, const IndexPath *indexPath) {

  MapListCollectionItemView *item = $(alloc(MapListCollectionItemView), initWithFrame, NULL);
  assert(item);

  $(item, setMapListItemInfo, objectForItemAtIndexPath(collectionView, indexPath));

  return (CollectionItemView *) item;
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  AcesMapListCollectionView *this = (AcesMapListCollectionView *) self;

  release(this->shown);

  super(Object, self, dealloc);
}

#pragma mark - View

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return (View *) $((MapListCollectionView *) self, initWithFrame, NULL);
}

/**
 * @see View::layoutIfNeeded(View *)
 * @remarks The maps load on a thread of their own, so they are shown as they come.
 */
static void layoutIfNeeded(View *self) {

  AcesMapListCollectionView *this = (AcesMapListCollectionView *) self;

  if (this->shown == NULL || $(this->mapListCollectionView.maps, count) != this->loaded) {
    reloadMaps(this);
  }

  // past MapListCollectionView's, which reloads whenever its items are fewer than its maps
  interfaceof(View, _CollectionView())->layoutIfNeeded(self);
}

#pragma mark - MapListCollectionView

/**
 * @see MapListCollectionView::initWithFrame(MapListCollectionView *, const SDL_Rect *)
 */
static MapListCollectionView *initWithFrame(MapListCollectionView *self, const SDL_Rect *frame) {

  self = super(MapListCollectionView, self, initWithFrame, frame);
  if (self) {
    self->collectionView.dataSource.numberOfItems = numberOfItems;
    self->collectionView.dataSource.objectForItemAtIndexPath = objectForItemAtIndexPath;
    self->collectionView.delegate.itemForObjectAtIndexPath = itemForObjectAtIndexPath;
  }

  return self;
}

#pragma mark - AcesMapListCollectionView

/**
 * @fn void AcesMapListCollectionView::setMap(AcesMapListCollectionView *self, const char *map)
 * @memberof AcesMapListCollectionView
 */
static void setMap(AcesMapListCollectionView *self, const char *map) {

  Str_Copy(self->map, map ?: "", sizeof(self->map));

  reloadMaps(self);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->layoutIfNeeded = layoutIfNeeded;

  ((MapListCollectionViewInterface *) clazz->interface)->initWithFrame = initWithFrame;

  ((AcesMapListCollectionViewInterface *) clazz->interface)->setMap = setMap;
}

/**
 * @fn Class *AcesMapListCollectionView::_AcesMapListCollectionView(void)
 * @memberof AcesMapListCollectionView
 */
Class *_AcesMapListCollectionView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesMapListCollectionView",
      .superclass = _MapListCollectionView(),
      .instanceSize = sizeof(AcesMapListCollectionView),
      .interfaceSize = sizeof(AcesMapListCollectionViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
