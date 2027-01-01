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
#include "bg_warmup.h"

#include "WarmupView.h"

#define _Class _WarmupView

/**
 * @return The text to show for the client in view, or `NULL` for none.
 */
static const char *textForStat(const PlayerState *ps) {

  const int16_t stat = ps->stats[STAT_WARMUP];

  switch (stat & 0xff) {
    case WARMUP_STAT_WAITING:
      return ps->stats[STAT_SPECTATOR] ? "WARMUP" : "WARMUP - Waiting for an opponent";
    case WARMUP_STAT_NOT_READY:
      return ps->stats[STAT_SPECTATOR] ? "WARMUP" : va("WARMUP - Press %s when ready", Cg_KeyBind("ready"));
    case WARMUP_STAT_READY:
      return ps->stats[STAT_SPECTATOR] ? "WARMUP" : "WARMUP - Waiting for everyone to be ready";
    case WARMUP_STAT_COUNTDOWN:
      return va("%d", stat >> 8);
    case WARMUP_STAT_FIGHT:
      return "FIGHT!";
    default:
      return NULL;
  }
}

#pragma mark - View

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return (View *) $((Text *) self, initWithText, NULL, NULL);
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  if (data == NULL) {
    return;
  }

  Text *this = (Text *) self;

  const PlayerState *ps = &((const ClientFrame *) data)->ps;

  const char *text = textForStat(ps);

  $(self, setVisibility, text ? ViewVisibilityVisible : ViewVisibilityHidden);

  if (text == NULL) {
    return;
  }

  if (this->text == NULL || Str_Compare(this->text, text)) {
    $(this, setText, text);
  }

  const int16_t stat = ps->stats[STAT_WARMUP] & 0xff;
  const bool countdown = stat == WARMUP_STAT_COUNTDOWN || stat == WARMUP_STAT_FIGHT;

  if (countdown != $(self, hasClassName, "countdown")) {
    if (countdown) {
      $(self, addClassName, "countdown");
    } else {
      $(self, removeClassName, "countdown");
    }
  }
}

#pragma mark - Class lifecycle

static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;
}

/**
 * @fn Class *WarmupView::_WarmupView(void)
 * @memberof WarmupView
 */
Class *_WarmupView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "WarmupView",
      .superclass = _Text(),
      .instanceSize = sizeof(WarmupView),
      .interfaceSize = sizeof(WarmupViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
