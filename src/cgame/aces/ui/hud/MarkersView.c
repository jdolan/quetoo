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

#include "cg_aces.h"

#include "MarkersView.h"

/**
 * @brief How far away, in metres, aircraft and balloons are grouped under one marker, and how near, in
 * points across and up the screen, two of their markers stand to be grouped: as near as their labels would
 * overlap.
 */
#define CG_MARKER_GROUP_DISTANCE 1000.f
#define CG_MARKER_GROUP_ACROSS 140.f
#define CG_MARKER_GROUP_UP 26.f

/**
 * @see MarkersView.h
 */
void Cg_Markers_f(void) {

  if (Cg_IsTurnedOff(REALISM_ICONS, "markers are")) {
    return;
  }

  cgi.SetCvarInteger(cg_markers->name, !cg_markers->integer);

  cgi.Print("Markers %s\n", cg_markers->integer ? "shown" : "hidden");
}

#define _Class _MarkersView

/**
 * @brief The level's landmarks, `info_landmark`, each at its origin, and of no team, and the level they
 * were found for, which are found once for each level.
 */
static CGameMarker landmarks[CG_MAX_PLACES];
static int32_t numLandmarks;
static char landmarksLevel[MAX_QPATH];

/**
 * @return The team with the id, or `NULL` for none: a team's id is not its index in the game's teams.
 */
static const CGameTeamInfo *teamById(int32_t id) {

  for (int32_t i = 0; i < cgameState.numTeams; i++) {
    if (cgameState.teams[i].id == id) {
      return &cgameState.teams[i];
    }
  }

  return NULL;
}

/**
 * @see MarkersView.h
 */
int32_t Cg_FindCaps(CGameCap *caps) {

  int32_t count = 0;

  for (int32_t i = 0; i < MAX_CAPS; i++) {
    const char *info = cgi.ConfigString(CS_CAPS + i);
    if (!*info) {
      continue;
    }

    CGameCap *cap = &caps[count++];
    memset(cap, 0, sizeof(*cap));

    char value[MAX_INFO_STRING_VALUE];

    InfoString_Get(info, "name", cap->name, sizeof(cap->name));

    InfoString_Get(info, "origin", value, sizeof(value));
    sscanf(value, "%f %f %f", &cap->origin.x, &cap->origin.y, &cap->origin.z);

    InfoString_Get(info, "radius", value, sizeof(value));
    cap->radius = strtof(value, NULL);

    InfoString_Get(info, "height", value, sizeof(value));
    cap->height = strtof(value, NULL);

    InfoString_Get(info, "team", value, sizeof(value));
    cap->team = *value ? teamById((int32_t) strtol(value, NULL, 10)) : NULL;

    InfoString_Get(info, "held", value, sizeof(value));
    cap->held = (int32_t) strtol(value, NULL, 10);
  }

  return count;
}

/**
 * @see MarkersView.h
 */
int32_t Cg_FindPlaces(CGameMarker *places, int32_t max) {

  const CollisionBsp *bsp = cgi.Bsp();
  const char *level = cgi.ConfigString(CS_BSP);

  if (!bsp || !bsp->numEntities || !*level) {
    return 0;
  }

  int32_t count = 0;

  int32_t numSpawnPlaces;
  const CGameSpawnPlace *spawnPlaces = Cg_SpawnPlaces(&numSpawnPlaces);

  for (int32_t i = 0; i < numSpawnPlaces && count < max; i++) {
    const CGameSpawnPlace *field = &spawnPlaces[i];
    if (field->air) {
      continue;
    }

    CGameMarker *place = &places[count++];
    *place = (CGameMarker) { .kind = CG_MARKER_PLACE, .center = field->center };

    // a field that the enemy's bombs have closed says so, until it is repaired
    if (field->closed) {
      Str_Format(place->name, sizeof(place->name), "%s (closed)", field->name);
    } else {
      Str_Copy(place->name, field->name, sizeof(place->name));
    }

    place->team = teamById(field->team);
  }

  // the combat air patrols, each by its name, and of the team that holds it, with how long it has
  CGameCap caps[MAX_CAPS];
  const int32_t numCaps = Cg_FindCaps(caps);

  for (int32_t i = 0; i < numCaps && count < max; i++) {
    const CGameCap *cap = &caps[i];

    CGameMarker *place = &places[count++];
    *place = (CGameMarker) { .kind = CG_MARKER_CAP, .center = cap->origin, .team = cap->team };

    const char *name = *cap->name ? va("%s CAP", cap->name) : "CAP";
    if (cap->team) {
      Str_Format(place->name, sizeof(place->name), "%s: %s %d:%02d", name, cap->team->name, cap->held / 60, cap->held % 60);
    } else {
      Str_Copy(place->name, name, sizeof(place->name));
    }
  }

  if (Str_Compare(level, landmarksLevel)) {
    Str_Copy(landmarksLevel, level, sizeof(landmarksLevel));
    numLandmarks = 0;

    for (int32_t i = 0; i < bsp->numEntities && numLandmarks < CG_MAX_PLACES; i++) {
      const Entity *def = bsp->entities[i];

      if (Str_Compare(cgi.EntityValue(def, "classname")->string, "info_landmark")) {
        continue;
      }

      const char *name = cgi.EntityValue(def, "name")->string;
      if (!*name) {
        continue;
      }

      CGameMarker *landmark = &landmarks[numLandmarks++];
      *landmark = (CGameMarker) { .kind = CG_MARKER_PLACE, .center = cgi.EntityValue(def, "origin")->vec3 };
      Str_Copy(landmark->name, name, sizeof(landmark->name));
    }
  }

  for (int32_t i = 0; i < numLandmarks && count < max; i++) {
    places[count++] = landmarks[i];
  }

  return count;
}

/**
 * @brief A team's vehicle, or a car of its train, as the frame has it: where it stands, what it stands on and whose it is, by
 * its skin.
 */
typedef struct {
  Vec3 origin;
  int32_t kind, team;
} CGameVehicleMark;

/**
 * @brief Marks the trains and the convoys among the vehicles, one marker each, at the middle of the cars or the lorries that stand
 * together: the entities are in every client's frame, seen or not, so that a train is marked wherever it runs. Cars that a train
 * has left behind where they stand are a train of their own.
 * @return `count`, and the markers that this adds.
 */
static int32_t Cg_FindVehicles(const CGameVehicleMark *vehicles, int32_t numVehicles, CGameMarker *markers, int32_t count) {

  Vec3 origins[PM_MAX_VEHICLES];
  int32_t keys[PM_MAX_VEHICLES], groups[PM_MAX_VEHICLES], members[PM_MAX_VEHICLES] = { 0 };

  // a train's cars and a convoy's lorries are grouped by their own reach, which is why a pass over each kind
  for (int32_t pass = PM_VEHICLE_ROAD; pass <= PM_VEHICLE_RAIL; pass++) {

    int32_t n = 0;
    for (int32_t i = 0; i < numVehicles; i++) {
      if (vehicles[i].kind == pass) {
        origins[n] = vehicles[i].origin;
        keys[n++] = vehicles[i].team;
      }
    }

    Pm_VehicleGroups(origins, keys, n, pass == PM_VEHICLE_RAIL ? PM_VEHICLE_TRAIN_REACH : PM_VEHICLE_CONVOY_REACH, groups);

    memset(members, 0, sizeof(members));
    for (int32_t i = 0; i < n; i++) {
      members[groups[i]]++;
    }

    for (int32_t i = 0; i < n && count < CG_MAX_MARKERS; i++) {
      if (groups[i] != i) {
        continue;
      }

      // the middle of the group, and how far its farthest car is from it
      Vec3 middle = Vec3_Zero();
      for (int32_t j = 0; j < n; j++) {
        if (groups[j] == i) {
          middle = Vec3_Add(middle, origins[j]);
        }
      }
      middle = Vec3_Scale(middle, 1.f / members[i]);

      float radius = 3.f;
      for (int32_t j = 0; j < n; j++) {
        if (groups[j] == i) {
          radius = Maxf(radius, Vec3_Distance(middle, origins[j]) + 3.f);
        }
      }

      CGameMarker *marker = &markers[count++];
      *marker = (CGameMarker) { .kind = pass == PM_VEHICLE_RAIL ? CG_MARKER_TRAIN : CG_MARKER_CONVOY };
      Str_Copy(marker->name, pass == PM_VEHICLE_RAIL ? "Train" : members[i] > 1 ? "Convoy" : "Truck", sizeof(marker->name));
      marker->center = Vec3_Add(middle, MakeVec3(0.f, 0.f, 2.f));
      marker->radius = radius;
      marker->team = teamById(keys[i] - 1);
    }
  }

  return count;
}

/**
 * @see MarkersView.h
 */
int32_t Cg_FindThings(const ClientFrame *frame, CGameMarker *markers, int32_t count, bool withSelf) {

  const ClientEntity *self = Cg_Self();

  CGameVehicleMark vehicles[PM_MAX_VEHICLES];
  size_t numVehicles = 0;

  for (int32_t i = 0; i < frame->numEntities && count < CG_MAX_MARKERS; i++) {

    const EntityState *s = &cgi.client->entityStates[(frame->entityState + i) & ENTITY_STATE_MASK];
    const ClientEntity *ent = &cgi.client->entities[s->number];

    if ((ent == self && !withSelf) || (s->effects & EF_CORPSE)) {
      continue;
    }

    if (s->effects & EF_CLIENT) {
      if (s->model1 != MODEL_CLIENT) {
        continue;
      }

      const CGameClientInfo *client = Cg_ClientInfo(ent);

      CGameMarker *marker = &markers[count++];
      *marker = (CGameMarker) { .kind = CG_MARKER_AIRCRAFT, .yaw = ent->angles.y, .self = ent == self, .number = s->number };
      Str_Copy(marker->name, Cg_AircraftPilotName(ent), sizeof(marker->name));
      marker->center = ent->origin;
      const int32_t index = Cg_AircraftIndex(ent);
      marker->radius = index >= 0 ? .5f * Pm_Wingspan(Pm_Aircraft(index)) : 5.f;
      marker->team = client->team;
      marker->hostile = Cg_ClientRelation(client) == CG_TEAM_ENEMY;
      continue;
    }

    // a team's vehicle that is not a wreck, which a train or a convoy is made of, and is one marker
    const int32_t kind = s->model1 ? Cg_VehicleKind(s->model1) : -1;
    if (kind == PM_VEHICLE_ROAD || kind == PM_VEHICLE_RAIL) {
      if ((s->VEHICLE_SKIN == VEHICLE_SKIN_TEAM1 || s->VEHICLE_SKIN == VEHICLE_SKIN_TEAM2) && numVehicles < lengthof(vehicles)) {
        vehicles[numVehicles++] = (CGameVehicleMark) { .origin = ent->origin, .kind = kind, .team = s->VEHICLE_SKIN };
      }
      continue;
    }

    const RenderModel *model = s->model1 ? cgi.client->models[s->model1] : NULL;
    if (model && model == Cg_BalloonModel() && !(s->effects & EF_ENGINE_FIRE)) {

      // the middle of its model, which is not its origin, turned as it is
      Vec3 forward, right, up;
      Vec3_Vectors(ent->angles, &forward, &right, &up);
      const Vec3 middle = Box3_Center(model->bounds);

      CGameMarker *marker = &markers[count++];
      *marker = (CGameMarker) { .kind = CG_MARKER_BALLOON };
      Str_Copy(marker->name, "Balloon", sizeof(marker->name));
      marker->center = Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(ent->origin, middle.x, forward), -middle.y, right), middle.z, up);
      marker->radius = model->radius;
      marker->team = (s->BALLOON_LIVERY == 1 || s->BALLOON_LIVERY == 2) && s->BALLOON_LIVERY <= cgameState.numTeams ? &cgameState.teams[s->BALLOON_LIVERY - 1] : NULL;
    }
  }

  // the artillery pieces, which stand where the server published them, seen or not
  int32_t numArtillery;
  const CGameArtillery *artillery = Cg_Artillery(&numArtillery);

  for (int32_t i = 0; i < numArtillery && count < CG_MAX_MARKERS; i++) {
    const CGameArtillery *a = &artillery[i];
    if (a->destroyed) {
      continue;
    }

    CGameMarker *marker = &markers[count++];
    *marker = (CGameMarker) { .kind = CG_MARKER_ARTILLERY };
    Str_Copy(marker->name, *a->name ? a->name : a->title, sizeof(marker->name));
    marker->named = *a->name != '\0';
    marker->role = a->role;
    marker->center = Vec3_Add(a->origin, MakeVec3(0.f, 0.f, 1.f));
    marker->radius = 2.5f;
    marker->team = teamById(a->team);
  }

  return Cg_FindVehicles(vehicles, (int32_t) numVehicles, markers, count);
}

/**
 * @return Where the marker of the thing stands on the screen, in points: the foot of its label, over the
 * thing where the thing is seen, up the screen, clear of its size as it is seen, by the gap; and where it
 * is not, at the region's edge, on the line from the screen's middle toward it.
 */
static SDL_FPoint project(const MarkersView *self, const Vec3 center, float radius, const SDL_Size size, const SDL_Rect region) {

  const RenderView *view = cgi.view;

  const float cx = size.w * .5f, cy = size.h * .5f;

  // a point's bearing on the screen, by the tangents of the field of view, whose angles the view holds
  // from the middle to the edge, as the renderer's frustum takes them
  const float tx = tanf(Radians(view->fov.x));
  const float ty = tanf(Radians(view->fov.y));

  // the thing's offset from the middle of the screen: ahead of us, where it is seen, and behind us, only
  // the way that it lies
  const Vec3 delta = Vec3_Subtract(center, view->origin);
  const float forward = Vec3_Dot(delta, view->forward);
  const float right = Vec3_Dot(delta, view->right);
  const float down = -Vec3_Dot(delta, view->up);

  float x, y;

  if (forward > 1.f) {
    x = right / (forward * tx) * cx;
    y = down / (forward * ty) * cy;

    const bool seen = cx + x >= region.x && cx + x <= region.x + region.w && cy + y >= region.y && cy + y <= region.y + region.h;
    if (seen) {
      return (SDL_FPoint) { cx + x, cy + y - (radius / (forward * ty) * cy + self->gap) };
    }
  } else {
    x = right / tx * cx;
    y = down / ty * cy;
    if (fabsf(x) < 1.f && fabsf(y) < 1.f) {
      y = 1.f;
    }
  }

  // off the screen, it stands at the edge, on the line from the middle toward the thing
  const float across = x < 0.f ? cx - region.x : region.x + region.w - cx;
  const float along = y < 0.f ? cy - region.y : region.y + region.h - cy;
  const float scale = Minf(fabsf(x) > .01f ? across / fabsf(x) : FLT_MAX, fabsf(y) > .01f ? along / fabsf(y) : FLT_MAX);

  return (SDL_FPoint) { cx + x * scale, cy + y * scale };
}

/**
 * @return The name of a group of the marker's kind and team, as the player in view sees it: friendly or
 * the enemy's to one who flies for a team, the team's own name to a spectator, and with no team, none.
 */
static const char *groupName(const CGameMarker *marker, int32_t count) {

  const int32_t index = cgi.client->frame.ps.stats[STAT_TEAM];

  const char *team = "";
  if (marker->team && index >= 0 && index < cgameState.numTeams) {
    team = marker->team == &cgameState.teams[index] ? "Friendly " : "Enemy ";
  } else if (marker->team) {
    team = va("%s ", marker->team->name);
  } else if (marker->hostile) {
    team = "Enemy ";
  }

  const char *things = marker->kind == CG_MARKER_AIRCRAFT ? "Aircraft" : marker->kind == CG_MARKER_ARTILLERY ? "Guns" :
                       marker->kind == CG_MARKER_TRAIN ? "Trains" : marker->kind == CG_MARKER_CONVOY ? "Convoys" : "Balloons";

  return va("%d %s%s", count, team, things);
}

/**
 * @return A group's root, by its parents, which are set as the groups join.
 */
static int32_t groupRoot(int32_t *parents, int32_t i) {

  while (parents[i] != i) {
    parents[i] = parents[parents[i]];
    i = parents[i];
  }

  return i;
}

/**
 * @brief Groups the aircraft and the balloons far off, each with those of the same kind and the same team
 * whose markers it would stand on, and so with any they would: a group is one marker, of how many there
 * are, at their middle and the radius of the largest, as far off as the nearest. A place, or a thing that
 * is near, or alone, is a marker of its own.
 * @return The number of markers, written over the things'.
 */
static int32_t group(const MarkersView *self, CGameMarker *markers, float *distances, int32_t count, const SDL_Size size, const SDL_Rect region) {

  SDL_FPoint points[CG_MAX_MARKERS];
  int32_t parents[CG_MAX_MARKERS];

  for (int32_t i = 0; i < count; i++) {
    points[i] = project(self, markers[i].center, markers[i].radius, size, region);
    parents[i] = i;
  }

  for (int32_t i = 0; i < count; i++) {
    const CGameMarker *a = &markers[i];
    if (a->kind == CG_MARKER_PLACE || a->kind == CG_MARKER_CAP || distances[i] < CG_MARKER_GROUP_DISTANCE) {
      continue;
    }

    for (int32_t j = i + 1; j < count; j++) {
      const CGameMarker *b = &markers[j];
      if (b->kind != a->kind || b->team != a->team || b->hostile != a->hostile || distances[j] < CG_MARKER_GROUP_DISTANCE) {
        continue;
      }

      if (fabsf(points[i].x - points[j].x) < CG_MARKER_GROUP_ACROSS && fabsf(points[i].y - points[j].y) < CG_MARKER_GROUP_UP) {
        parents[groupRoot(parents, j)] = groupRoot(parents, i);
      }
    }
  }

  // each group's members, gathered at its root, which is its first
  int32_t members[CG_MAX_MARKERS] = { 0 };
  Vec3 sums[CG_MAX_MARKERS];
  float radii[CG_MAX_MARKERS], nearest[CG_MAX_MARKERS];

  for (int32_t i = 0; i < count; i++) {
    const int32_t root = groupRoot(parents, i);
    if (members[root]++ == 0) {
      sums[root] = Vec3_Zero();
      radii[root] = 0.f;
      nearest[root] = FLT_MAX;
    }
    sums[root] = Vec3_Add(sums[root], markers[i].center);
    radii[root] = Maxf(radii[root], markers[i].radius);
    nearest[root] = Minf(nearest[root], distances[i]);
  }

  int32_t grouped = 0;

  for (int32_t i = 0; i < count; i++) {
    if (parents[i] != i) {
      continue;
    }

    CGameMarker marker = markers[i];
    float distance = distances[i];

    if (members[i] > 1) {
      Str_Copy(marker.name, groupName(&marker, members[i]), sizeof(marker.name));
      marker.center = Vec3_Scale(sums[i], 1.f / members[i]);
      marker.radius = radii[i];
      distance = nearest[i];
    }

    markers[grouped] = marker;
    distances[grouped] = distance;
    grouped++;
  }

  return grouped;
}

/**
 * @return The color escape of the marker: of friend or foe, or of enemy for a hostile thing of no team,
 * or, for a thing of no team, -1, for the stylesheet's color.
 */
static int32_t colorOf(const CGameMarker *marker) {

  CGameTeamRelation relation = Cg_TeamRelation(marker->team);
  if (relation == CG_TEAM_NEUTRAL && marker->hostile) {
    relation = CG_TEAM_ENEMY;
  }

  return Cg_RelationEscape(relation);
}

#pragma mark - View

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  MarkersView *this = (MarkersView *) self;

  const bool show = data && cg_markers->integer && Cg_Allows(REALISM_ICONS);

  CGameMarker markers[CG_MAX_MARKERS];
  int32_t count = 0;

  if (show) {
    count = Cg_FindPlaces(markers, CG_MAX_PLACES);
    count = Cg_FindThings((const ClientFrame *) data, markers, count, false);
  }

  // the screen, whose middle the bearings are from, and within its padding, where a marker stands
  const SDL_Size size = $(self, size);
  const SDL_Rect region = $(self, bounds);

  float distances[CG_MAX_MARKERS];
  for (int32_t i = 0; i < count; i++) {
    distances[i] = Vec3_Distance(markers[i].center, cgi.view->origin);
  }

  count = group(this, markers, distances, count, size, region);

  const bool imperial = Cg_ImperialUnits();

  for (int32_t i = 0; i < CG_MAX_MARKERS; i++) {

    if (i >= count) {
      if (this->labels[i]) {
        $((View *) this->labels[i], setVisibility, ViewVisibilityHidden);
      }
      continue;
    }

    if (!this->labels[i]) {
      this->labels[i] = $(alloc(Label), initWithText, "", NULL);
      $((View *) this->labels[i], addClassName, "marker");
      $(self, addSubview, (View *) this->labels[i]);
      release(this->labels[i]);
    }

    Label *label = this->labels[i];
    const CGameMarker *marker = &markers[i];

    // in the color of friend or foe, by its escape, so that the text changes as the color does
    char text[sizeof(this->texts[i])];
    const int32_t color = colorOf(marker);
    if (color < 0) {
      snprintf(text, sizeof(text), "%s %s", marker->name, Cg_DistanceText(distances[i], imperial));
    } else {
      snprintf(text, sizeof(text), "^%d%s %s", color, marker->name, Cg_DistanceText(distances[i], imperial));
    }

    if (Str_Compare(text, this->texts[i])) {
      Str_Copy(this->texts[i], text, sizeof(this->texts[i]));
      $(label->text, setText, text);
    }

    $((View *) label, setVisibility, ViewVisibilityVisible);

    // the label stands with its foot on the point, centered on it, and wholly within the region, by its
    // frame, which is within the view's padding
    const SDL_FPoint point = project(this, marker->center, marker->radius, size, region);
    const SDL_Size labelSize = $((View *) label, size);

    this->points[i] = (SDL_Point) {
      .x = Clampf(point.x - labelSize.w * .5f - region.x, 0.f, Maxf(0.f, region.w - labelSize.w)),
      .y = Clampf(point.y - labelSize.h - region.y, 0.f, Maxf(0.f, region.h - labelSize.h)),
    };
  }

  self->needsLayout = true;
}

/**
 * @see View::applyStyle(View *, const Style *)
 */
static void applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  MarkersView *this = (MarkersView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("x-aces-marker-gap", InletTypeInteger, &this->gap, NULL)
  );

  $(self, bind, inlets, style->attributes);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {
  return $(self, initWithFrame, NULL);
}

/**
 * @see View::layoutSubviews(View *)
 */
static void layoutSubviews(View *self) {

  super(View, self, layoutSubviews);

  const MarkersView *this = (MarkersView *) self;

  for (int32_t i = 0; i < CG_MAX_MARKERS; i++) {
    if (this->labels[i]) {
      ((View *) this->labels[i])->frame.x = this->points[i].x;
      ((View *) this->labels[i])->frame.y = this->points[i].y;
    }
  }
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->applyStyle = applyStyle;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->layoutSubviews = layoutSubviews;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;
}

/**
 * @fn Class *MarkersView::_MarkersView(void)
 * @memberof MarkersView
 */
Class *_MarkersView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "MarkersView",
      .superclass = _View(),
      .instanceSize = sizeof(MarkersView),
      .interfaceSize = sizeof(MarkersViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
