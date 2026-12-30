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

#include "cg_aces.h"

/**
 * @file
 * @brief The markers of the places, the balloons, the artillery and the aircraft, on the screen.
 */

/**
 * @brief The most places that the markers mark, the combat air patrols among them, and the most markers:
 * the places, the balloons, the trains and the convoys, the artillery and the aircraft.
 */
#define CG_MAX_PLACES (16 + MAX_CAPS)
#define CG_MAX_MARKERS (CG_MAX_PLACES + MAX_CLIENTS + MAX_ARTILLERY + 64)

/**
 * @brief The kinds of thing that markers mark: a place, or a combat air patrol, which are never grouped,
 * and aircraft, balloons and artillery, which are, far off; and a train, or a convoy of lorries, which are one
 * marker wherever it is, and are grouped again, far off, with others of its kind and team.
 */
typedef enum {
  CG_MARKER_PLACE,
  CG_MARKER_CAP,
  CG_MARKER_AIRCRAFT,
  CG_MARKER_BALLOON,
  CG_MARKER_ARTILLERY,
  CG_MARKER_TRAIN,
  CG_MARKER_CONVOY,
} CGameMarkerKind;

/**
 * @brief A thing that a marker marks: its kind and its name; its middle, and the radius, in metres, of a
 * sphere about it that holds it, which the marker stands clear of; its team, if it belongs to one;
 * whether it is an enemy though of no team, as every other aircraft is in a game without teams to a
 * pilot who flies in it, by Cg_ClientRelation, and not to a free spectator; and,
 * for an aircraft, its heading, in degrees, whether it is the player's own, which the chart shows, and its
 * entity's number, which is its client's, one higher;
 * and, for an artillery piece, whether its name is its own, which the chart labels it by, and what it is
 * for, which the chart draws it by.
 */
typedef struct {
  CGameMarkerKind kind;
  char name[MAX_QPATH];
  bool named;
  GameArtilleryRole role;
  Vec3 center;
  float radius;
  const CGameTeamInfo *team;
  bool hostile;
  float yaw;
  bool self;
  int32_t number;
} CGameMarker;

/**
 * @brief A combat air patrol, as the server publishes it in `CS_CAPS`: its name, or none; its cylinder of
 * sky, about its origin; the team that holds it now, or `NULL`; and the whole seconds that team has held
 * it since it took it.
 */
typedef struct {
  char name[MAX_QPATH];
  Vec3 origin;
  float radius, height;
  const CGameTeamInfo *team;
  int32_t held;
} CGameCap;

typedef struct MarkersView MarkersView;
typedef struct MarkersViewInterface MarkersViewInterface;

/**
 * @brief The markers: a label, with a name and a distance, for each place that the level names, which are
 * its aerodromes and its other `func_` entities, for each balloon aloft, for each artillery piece standing,
 * by its name or what it is, and for each aircraft but our own.
 * A marker is drawn in the color of friend or foe, as Cg_TeamColor resolves the thing's team, or the
 * enemy's for an aircraft in a game without teams, or the stylesheet's for a thing of no team. Where the thing is on the screen,
 * the marker stands just above it, up the screen, however the view is rolled: clear of its size as it
 * is seen, by the stylesheet's `x-aces-marker-gap`, in points, so that it hugs a distant speck and
 * stands over a near aircraft's wingtips. Where it is not, the marker stands at the screen's edge,
 * toward it. Far off, aircraft, balloons, and artillery, of a team whose markers would stand on one
 * another are one marker, of how many there are: "3 Enemy Aircraft", "2 Enemy Guns".
 * @extends View
 */
struct MarkersView {

  /**
   * @brief The superclass.
   * @private
   */
  View view;

  /**
   * @brief The interface type.
   * @private
   */
  MarkersViewInterface *interface[0];

  /**
   * @brief The space, in points, between a thing on the screen and its marker, from the stylesheet.
   */
  int32_t gap;

  /**
   * @brief The Label of each marker, with the text it shows, in the color escape of friend or foe or
   * in none, and where it is to be, in points.
   */
  Label *labels[CG_MAX_MARKERS];
  char texts[CG_MAX_MARKERS][MAX_QPATH + 16];
  SDL_Point points[CG_MAX_MARKERS];
};

/**
 * @brief The MarkersView interface.
 */
struct MarkersViewInterface {

  /**
   * @brief The superclass interface.
   */
  ViewInterface viewInterface;
};

/**
 * @fn Class *MarkersView::_MarkersView(void)
 * @brief The MarkersView archetype.
 * @return The MarkersView Class.
 * @memberof MarkersView
 */
CGAME_EXPORT Class *_MarkersView(void);

/**
 * @brief Shows or hides the markers, which the server may forbid.
 */
void Cg_Markers_f(void);

/**
 * @brief Finds the level's combat air patrols, as the server publishes them.
 * @return The number of them, up to `MAX_CAPS`.
 */
int32_t Cg_FindCaps(CGameCap *caps);

/**
 * @brief Finds the places of the level: its fields, the aerodromes on the ground that the server
 * publishes, each at its middle, and of its team, if any; its combat air patrols, by their names, with
 * who holds each, and for how long, of the team that holds it; and its landmarks. An aerodrome aloft is
 * no place on the ground, and is not marked. A level with none has none.
 * @return The number of places, up to `max`.
 */
int32_t Cg_FindPlaces(CGameMarker *places, int32_t max);

/**
 * @return The things to mark in the frame, after the places: the balloons aloft, by the team their
 * livery is; the artillery pieces standing, wherever they are, by their name, or what they are, and
 * their team; and every aircraft by its pilot's team, with its heading; but our own, or the one we watch,
 * only for `withSelf`, as the chart shows it. Wrecks, burning balloons and destroyed pieces are not marked.
 */
int32_t Cg_FindThings(const ClientFrame *frame, CGameMarker *markers, int32_t count, bool withSelf);
