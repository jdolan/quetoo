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

#include "AcesJoinViewController.h"

#define _Class _AcesJoinViewController

#pragma mark - Private

/**
 * @brief Titles the server list's column `identifier` as `title`. The column keeps its identifier,
 * by which the list fills and sorts it.
 */
static void titleColumn(TableView *tableView, const char *identifier, const char *title) {

  TableColumn *column = $(tableView, columnWithIdentifier, identifier);
  assert(column);

  $(((TableCellView *) column->headerCell)->text, setText, title);
}

/**
 * @return The row of the details pane that holds `value`.
 */
static View *detailRow(Label *value) {
  return ((View *) value)->superview;
}

/**
 * @brief Captions the row of the details pane that holds `value` as `caption`.
 */
static void captionDetail(Label *value, const char *caption) {

  Label *label = $((Array *) detailRow(value)->subviews, firstObject);
  assert(label);

  $(label->text, setText, caption);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  JoinServerViewController *this = (JoinServerViewController *) self;

  // every server is an aces server, so the game goes, and the map is its scenario
  TableColumn *game = $(this->serversTableView, columnWithIdentifier, "Game");
  assert(game);

  $(this->serversTableView, removeColumn, game);

  titleColumn(this->serversTableView, "Map", "Scenario");
  titleColumn(this->serversTableView, "Players", "Pilots");

  // and each plays team deathmatch, in aircraft
  $(detailRow(this->gameplayLabel), setVisibility, ViewVisibilityHidden);
  $(detailRow(this->movementLabel), setVisibility, ViewVisibilityHidden);

  captionDetail(this->mapLabel, "Scenario");
  captionDetail(this->playersLabel, "Pilots");
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
}

/**
 * @fn Class *AcesJoinViewController::_AcesJoinViewController(void)
 * @memberof AcesJoinViewController
 */
Class *_AcesJoinViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "AcesJoinViewController",
      .superclass = _JoinServerViewController(),
      .instanceSize = sizeof(AcesJoinViewController),
      .interfaceSize = sizeof(AcesJoinViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
