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

#include <Objectively/JSONContext.h>

#include "CreditsViewController.h"

#define _Class _CreditsViewController

/**
 * @brief The file in which a game's data credits those whose work it holds: an array of sections, in their order, each
 * `{ "section": "Aircraft", "credits": [ { "who": "...", "what": "...", "terms": "..." } ] }`, whose terms may be left out.
 */
#define CREDITS_FILE "docs/credits.json"

/**
 * @brief One line of a section.
 */
typedef struct {
  char who[MAX_STRING_CHARS];
  char what[MAX_STRING_CHARS];
  char terms[MAX_QPATH];
} CGameCredit;

/**
 * @brief Adds a label of the class to the row.
 */
static void addLabel(View *row, const char *className, const char *text) {

  Label *label = $(alloc(Label), initWithText, text, NULL);
  assert(label);

  $((View *) label, addClassName, className);

  $(row, addSubview, (View *) label);
  release(label);
}

/**
 * @brief Adds a section's Box to the container, after the one given.
 * @return The Box, which the container holds.
 */
static View *addSection(View *container, View *after, const Dictionary *section) {

  const JSONProperties properties = MakeJSONProperties(CGameCredit,
    MakeJSONProperty(CGameCredit, who, NULL, JSONDeserializeCharacters, NULL),
    MakeJSONProperty(CGameCredit, what, NULL, JSONDeserializeCharacters, NULL),
    MakeJSONProperty(CGameCredit, terms, NULL, JSONDeserializeCharacters, NULL)
  );

  const String *title = $(section, objectForKeyPath, "section");
  const Array *credits = $(section, objectForKeyPath, "credits");

  if (!title || !credits) {
    Cg_Warn("%s: a section lacks its name or its credits\n", CREDITS_FILE);
    return after;
  }

  Box *box = $(alloc(Box), initWithFrame, NULL);
  assert(box);

  $(box->label->text, setText, title->chars);

  JSONContext *context = $(alloc(JSONContext), init);

  for (size_t i = 0; i < credits->count; i++) {

    const Dictionary *entry = $(credits, objectAtIndex, i);

    CGameCredit credit = { 0 };
    if (!$(context, structFromDictionary, &properties, entry, &credit)) {
      Cg_Warn("%s: %s has a credit that can not be read\n", CREDITS_FILE, title->chars);
      continue;
    }

    StackView *row = $(alloc(StackView), initWithFrame, NULL);
    assert(row);

    $((View *) row, addClassName, "credit");
    $((View *) row, addClassName, "work");

    StackView *name = $(alloc(StackView), initWithFrame, NULL);
    assert(name);

    $((View *) name, addClassName, "name");
    addLabel((View *) name, "handle", credit.who);

    $((View *) row, addSubview, (View *) name);
    release(name);

    addLabel((View *) row, "role", credit.what);
    addLabel((View *) row, "terms", credit.terms);

    $((View *) box->contentView, addSubview, (View *) row);
    release(row);
  }

  release(context);

  $(container, addSubviewRelativeTo, (View *) box, after, ViewPositionAfter);
  release(box);

  return (View *) box;
}

/**
 * @brief Adds the credits that the game's data has of its own, after those who wrote the program.
 */
static void addSections(View *container) {

  void *buffer;
  const int64_t length = cgi.LoadFile(CREDITS_FILE, &buffer);
  if (length == -1) {
    return;
  }

  Data *data = $$(Data, dataWithConstMemory, buffer, (size_t) length);
  JSONContext *context = $(alloc(JSONContext), init);

  Array *sections = $(context, objectFromData, data, 0);
  if (sections && $((Object *) sections, isKindOfClass, _Array())) {

    View *after = $(container->subviews, firstObject);
    for (size_t i = 0; i < sections->count; i++) {
      const Dictionary *section = $(sections, objectAtIndex, i);
      after = addSection(container, after, section);
    }
  } else {
    Cg_Warn("%s must hold an array of sections\n", CREDITS_FILE);
  }

  release(sections);
  release(context);
  release(data);

  cgi.FreeFile(buffer);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

  super(ViewController, self, loadView);

  View *view = $$(View, viewWithResourceName, "ui/home/CreditsViewController.json", NULL);
  assert(view);

  view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/home/CreditsViewController.css");
  assert(view->stylesheet);

  ScrollView *scrollView = $(view->subviews, firstObject);
  addSections(scrollView->contentView);

  $(self, setView, view);
  release(view);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {
  ((ViewControllerInterface *) clazz->interface)->loadView = loadView;
}

/**
 * @fn Class *CreditsViewController::_CreditsViewController(void)
 * @memberof CreditsViewController
 */
Class *_CreditsViewController(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "CreditsViewController",
      .superclass = _ViewController(),
      .instanceSize = sizeof(CreditsViewController),
      .interfaceSize = sizeof(CreditsViewControllerInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class

