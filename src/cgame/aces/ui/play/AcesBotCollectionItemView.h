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

#pragma once

#include "cg_types.h"

#include <ObjectivelyMVC.h>

/**
 * @file
 * @brief A bot of aces's Create tab.
 */

typedef struct AcesBotCollectionItemView AcesBotCollectionItemView;
typedef struct AcesBotCollectionItemViewInterface AcesBotCollectionItemViewInterface;

/**
 * @brief The AcesBotCollectionItemView type.
 * @details A bot as a card: their name, the aircraft that they fly first, and their skill. Every
 * pilot wears the same figure, so the card shows no portrait.
 * @extends CollectionItemView
 */
struct AcesBotCollectionItemView {

  /**
   * @brief The superclass.
   * @private
   */
  CollectionItemView collectionItemView;

  /**
   * @brief The interface type.
   * @private
   */
  AcesBotCollectionItemViewInterface *interface[0];

  /**
   * @brief The card's name, aircraft and skill, one above another.
   */
  StackView *card;

  /**
   * @brief The bot's name.
   */
  Text *name;

  /**
   * @brief The aircraft that the bot flies first.
   */
  Text *aircraft;

  /**
   * @brief The bot's skill.
   */
  ProgressBar *skill;
};

/**
 * @brief The AcesBotCollectionItemView interface.
 */
struct AcesBotCollectionItemViewInterface {

  /**
   * @brief The superclass interface.
   */
  CollectionItemViewInterface collectionItemViewInterface;

  /**
   * @fn AcesBotCollectionItemView *AcesBotCollectionItemView::initWithFrame(AcesBotCollectionItemView *self, const SDL_Rect *frame)
   * @brief Initializes this AcesBotCollectionItemView with the given frame.
   * @param self The AcesBotCollectionItemView.
   * @param frame The frame, or `NULL`.
   * @return The initialized AcesBotCollectionItemView, or `NULL` on error.
   * @memberof AcesBotCollectionItemView
   */
  AcesBotCollectionItemView *(*initWithFrame)(AcesBotCollectionItemView *self, const SDL_Rect *frame);

  /**
   * @fn void AcesBotCollectionItemView::setBot(AcesBotCollectionItemView *self, const char *name, const char *aircraft, float skill)
   * @brief Shows a bot.
   * @param self The AcesBotCollectionItemView.
   * @param name The bot's name.
   * @param aircraft The title of the aircraft that the bot flies first, or `NULL`.
   * @param skill The bot's skill, from 0 to 1.
   * @memberof AcesBotCollectionItemView
   */
  void (*setBot)(AcesBotCollectionItemView *self, const char *name, const char *aircraft, float skill);
};

/**
 * @fn Class *AcesBotCollectionItemView::_AcesBotCollectionItemView(void)
 * @brief The AcesBotCollectionItemView archetype.
 * @return The AcesBotCollectionItemView Class.
 * @memberof AcesBotCollectionItemView
 */
CGAME_EXPORT Class *_AcesBotCollectionItemView(void);
