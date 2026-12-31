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

#include "ChartView.h"
#include "HudViewController.h"

/**
 * @brief The ranges, in metres of its height, at which the chart in flight follows the aircraft, nearest
 * first, which cg_chartZoom picks among; the last, 0, is as far out as the chart fills its sheet, to which
 * the others are held too. And the nearest range that the pointer zooms the chart on the spawn menu to.
 */
static const float chartRanges[] = { 2500.f, 5000.f, 10000.f, 0.f };
#define CG_CHART_NEAREST 1000.f

/**
 * @brief How far, in points, a thing may be beyond the sheet's edge and still have its icon drawn, so
 * that an icon on the edge is cut by it rather than vanishing.
 */
#define CG_CHART_MARGIN 24

/**
 * @brief How far, in points, below the top of the blank sheet its notice is.
 */
#define CG_CHART_NOTICE 48

/**
 * @brief How far, in points, the pointer may move while it is pressed on the spawn menu's chart, and
 * still choose the place it is on, rather than drag the chart.
 */
#define CG_CHART_CLICK 6.f

/**
 * @brief The chart's icons, by the table that names them.
 */
typedef enum {
  CHART_ICON_ROUNDEL,
  CHART_ICON_CROSS,
  CHART_ICON_BALLOON,
  CHART_ICON_AIRCRAFT,
  CHART_ICON_AIRSTART,
  CHART_ICON_ARTILLERY,
  CHART_ICON_AA_GUN,
  CHART_ICON_MACHINE_GUN,
  CHART_ICON_TRAIN,
  CHART_ICON_LORRY,
  CHART_ICON_COUNT
} ChartIcon;

/**
 * @brief The chart's icons, which are put in the HUD's icon atlas as a level loads. The HUD builds the
 * atlas anew with an icon as it first draws one, but the spawn menu draws its chart before the HUD
 * draws a frame, and while it is up the HUD does not draw.
 */
static const char *chartIcons[] = {
  [CHART_ICON_ROUNDEL] = "pics/chart/roundel",
  [CHART_ICON_CROSS] = "pics/chart/cross",
  [CHART_ICON_BALLOON] = "pics/chart/balloon",
  [CHART_ICON_AIRCRAFT] = "pics/chart/aircraft",
  [CHART_ICON_AIRSTART] = "pics/chart/airstart",
  [CHART_ICON_ARTILLERY] = "pics/chart/artillery",
  [CHART_ICON_AA_GUN] = "pics/chart/aaa",
  [CHART_ICON_MACHINE_GUN] = "pics/chart/machine-gun",
  [CHART_ICON_TRAIN] = "pics/chart/train",
  [CHART_ICON_LORRY] = "pics/chart/lorry"
};

/**
 * @see ChartView.h
 */
void Cg_Chart_f(void) {

  if (Cg_IsTurnedOff(REALISM_CHART, "chart is")) {
    return;
  }

  cgi.SetCvarInteger(cg_chart->name, !cg_chart->integer);
}

/**
 * @brief Zooms the chart in flight in or out by a step.
 */
static void Cg_ChartZoom(int32_t step) {
  const int32_t zoom = Clampf(cg_chartZoom->integer + step, 0, lengthof(chartRanges) - 1);
  cgi.SetCvarInteger(cg_chartZoom->name, zoom);
}

/**
 * @see ChartView.h
 */
void Cg_ChartZoomIn_f(void) {
  Cg_ChartZoom(-1);
}

/**
 * @see ChartView.h
 */
void Cg_ChartZoomOut_f(void) {
  Cg_ChartZoom(1);
}

#define _Class _ChartView

/**
 * @brief Loads the chart of the level, and finds its places, when the level changes.
 */
static void load(ChartView *self) {

  // a level is loaded once its entities are, and its name is known: the view is first bound as it loads
  const CollisionBsp *bsp = cgi.Bsp();
  const char *level = cgi.ConfigString(CS_BSP);

  if (!bsp || !bsp->numEntities || !*level || !Str_Compare(level, self->level)) {
    return;
  }

  Str_Copy(self->level, level, sizeof(self->level));
  self->loaded = false;

  $(self->chart, setImage, NULL);

  // the world rectangle the chart spans, which the map's build writes into its worldspawn; or for a level
  // with none, its extent, for the blank sheet of the spawn menu
  const char *bounds = NULL;
  for (int32_t i = 0; i < bsp->numEntities && !bounds; i++) {
    if (!Str_Compare(cgi.EntityValue(bsp->entities[i], "classname")->string, "worldspawn")) {
      bounds = cgi.EntityValue(bsp->entities[i], "chart_bounds")->string;
    }
  }

  float *b = self->bounds;
  if (!bounds || sscanf(bounds, "%f %f %f %f", &b[0], &b[1], &b[2], &b[3]) != 4 || b[2] <= b[0] || b[3] <= b[1]) {
    const Box3 world = bsp->models[0].bounds;
    b[0] = world.mins.x;
    b[1] = world.mins.y;
    b[2] = world.maxs.x;
    b[3] = world.maxs.y;

    if (b[2] <= b[0] || b[3] <= b[1]) {
      return;
    }
  } else {
    char path[MAX_QPATH];
    Cg_LevelFile(path, sizeof(path), "charts", "chart.jpg");

    if (*path && cgi.StatFile(path, NULL)) {
      Image *image = $$(Image, imageWithResourceName, path, 1.f);
      if (image) {
        $(self->chart, setImage, image);
        release(image);
      } else {
        Cg_Warn("Failed to load %s\n", path);
      }
    }
  }

  self->loaded = true;

  for (size_t i = 0; i < CHART_ICON_COUNT; i++) {
    Cg_HudImage(chartIcons[i]);
  }

  if (cgameHudViewController && cgameHudViewController->atlasDirty) {
    $(cgameHudViewController, warm);
  }

  // the spawn menu's chart starts zoomed out as far as the chart fills it, which its first drawing finds
  self->x = (b[0] + b[2]) * .5f;
  self->y = (b[1] + b[3]) * .5f;
  self->range = 0.f;
}

/**
 * @return The next of the icons, showing the image, tinted and turned as given.
 */
static ImageView *nextIcon(ChartView *self, ChartIcon which, const char *className, const SDL_Color *color, float rotation) {

  if (self->numIcons == CG_MAX_MARKERS) {
    return NULL;
  }

  ImageView *icon = self->icons[self->numIcons++];

  Image *image = (Image *) Cg_HudImage(chartIcons[which]);
  if (icon->image != image) {
    $(icon, setImage, image);
  }

  // what kind of icon it is styles its size
  View *view = (View *) icon;
  if (!$(view, hasClassName, className)) {
    $(view, removeClassName, "mark");
    $(view, removeClassName, "thing");
    $(view, removeClassName, "formation");
    $(view, addClassName, className);
  }

  icon->color = *color;
  icon->rotation = rotation;

  $(view, setVisibility, ViewVisibilityVisible);
  return icon;
}

static bool flightClaimable(int32_t number);

/**
 * @brief Gives the view the class, or takes it away, restyling it if that changes it.
 */
static void setClassName(View *view, const char *className, bool on) {

  if (on != $(view, hasClassName, className)) {
    if (on) {
      $(view, addClassName, className);
    } else {
      $(view, removeClassName, className);
    }
  }
}

/**
 * @return The next of the labels, showing the text, of the class given; and of a place to spawn at, if
 * it is one, and chosen, if it is.
 * @remarks A label is a Label, a wash about its Text, and not a bare Text, because a Text discards its
 * padding: Text::sizeThatFits returns the glyph size alone.
 */
static Label *nextLabel(ChartView *self, const char *text, const char *className, bool spawn, bool selected) {

  if (self->numLabels == CG_MAX_MARKERS) {
    return NULL;
  }

  Label *label = self->labels[self->numLabels++];

  // what kind of label it is styles it, and transforms its text, so a change of kind sets the text anew
  View *view = (View *) label;
  if (!$(view, hasClassName, className)) {
    $(view, removeClassName, "aerodrome");
    $(view, removeClassName, "landmark");
    $(view, removeClassName, "airStart");
    $(view, removeClassName, "artillery");
    $(view, addClassName, className);
    $(label->text, setText, NULL);
  }

  setClassName(view, "spawn", spawn);
  setClassName(view, "selected", selected);

  if (!label->text->text || Str_Compare(label->text->text, text)) {
    $(label->text, setText, text);
  }

  // sized now, about its text and within its padding, as it is placed by its size this frame
  $(view, sizeToFit);

  $(view, setVisibility, ViewVisibilityVisible);
  return label;
}

/**
 * @return The place to spawn at of the name, an aerodrome's, or `NULL`.
 */
static const CGameSpawnPlace *aerodrome(const char *name) {

  int32_t count;
  const CGameSpawnPlace *places = Cg_SpawnPlaces(&count);

  for (int32_t i = 0; i < count; i++) {
    if (!places[i].air && places[i].spawns && !places[i].closed && !Str_Compare(places[i].name, name)) {
      return &places[i];
    }
  }

  return NULL;
}

/**
 * @brief Offers the place to spawn at, by its icon and its label, to the pointer.
 */
static void offer(ChartView *self, const CGameSpawnPlace *place, ImageView *icon, Label *label) {

  if (self->numSpawnPlaces < MAX_AERODROMES) {
    self->spawnPlaces[self->numSpawnPlaces] = place;
    self->spawnIcons[self->numSpawnPlaces] = (View *) icon;
    self->spawnLabels[self->numSpawnPlaces] = (View *) label;
    self->numSpawnPlaces++;
  }
}

/**
 * @brief Centers the view on the point of the sheet, or with its top on it, for a label under an icon.
 */
static void placeView(View *view, float x, float y, bool below) {
  const SDL_Size size = $(view, size);
  view->frame.x = x - size.w * .5f;
  view->frame.y = below ? y : y - size.h * .5f;
}

/**
 * @brief Keeps the world point at the middle of the sheet where the chart, at the scale, fills the sheet
 * about it, wherever the chart is larger than the sheet's view; and where it is not, at the chart's middle.
 */
static void keepOnChart(const ChartView *self, int32_t w, int32_t h, float scale, float *x, float *y) {

  const float *b = self->bounds;
  const float halfWidth = w / scale * .5f, halfHeight = h / scale * .5f;

  *x = b[2] - b[0] > 2.f * halfWidth ? Clampf(*x, b[0] + halfWidth, b[2] - halfWidth) : (b[0] + b[2]) * .5f;
  *y = b[3] - b[1] > 2.f * halfHeight ? Clampf(*y, b[1] + halfHeight, b[3] - halfHeight) : (b[1] + b[3]) * .5f;
}

/**
 * @return True if the chart may be shown: always on the spawn menu, but to a pilot who looks at that in flight, whose
 * chart the match may have turned off.
 */
static bool isAllowed(const ChartView *self) {
  return Cg_Allows(REALISM_CHART) || (self->fullscreen && !Cg_IsFlying());
}

#pragma mark - View

/**
 * @see View::awakeWithDictionary(View *, const Dictionary *)
 */
static void awakeWithDictionary(View *self, const Dictionary *dictionary) {

  super(View, self, awakeWithDictionary, dictionary);

  ChartView *this = (ChartView *) self;

  const Inlet inlets[] = MakeInlets(
    MakeInlet("fullscreen", InletTypeBool, &this->fullscreen, NULL)
  );

  $(self, bind, inlets, dictionary);
}

/**
 * @see View::applyStyle(View *, const Style *)
 */
static void applyStyle(View *self, const Style *style) {

  super(View, self, applyStyle, style);

  Cg_BindTeamColors(self, style, &((ChartView *) self)->teamColors);
}

/**
 * @see View::init(View *)
 */
static View *init(View *self) {

  self = super(View, self, initWithFrame, NULL);
  if (self) {
    ChartView *this = (ChartView *) self;

    this->sheet = $(alloc(View), initWithFrame, NULL);
    $(this->sheet, addClassName, "sheet");
    $(self, addSubview, this->sheet);
    release(this->sheet);

    this->chart = $(alloc(ImageView), initWithImage, NULL);
    this->chart->mipmaps = true;
    $((View *) this->chart, addClassName, "chart");
    $(this->sheet, addSubview, (View *) this->chart);
    release(this->chart);

    this->caps = (CapsView *) $((View *) alloc(CapsView), init);
    $((View *) this->caps, addClassName, "caps");
    $(this->sheet, addSubview, (View *) this->caps);
    release(this->caps);

    // the icons and the labels are all made at once, and hidden until they are needed: the hierarchy
    // is not changed as it is drawn
    for (int32_t i = 0; i < CG_MAX_MARKERS; i++) {
      this->icons[i] = $(alloc(ImageView), initWithImage, NULL);
      $((View *) this->icons[i], addClassName, "icon");
      $((View *) this->icons[i], setVisibility, ViewVisibilityHidden);
      $(this->sheet, addSubview, (View *) this->icons[i]);
      release(this->icons[i]);
    }

    for (int32_t i = 0; i < CG_MAX_MARKERS; i++) {
      this->labels[i] = $(alloc(Label), initWithText, NULL, NULL);
      $((View *) this->labels[i], addClassName, "label");
      $((View *) this->labels[i], setVisibility, ViewVisibilityHidden);
      $(this->sheet, addSubview, (View *) this->labels[i]);
      release(this->labels[i]);
    }

    this->notice = $(alloc(Text), initWithText, "The chart is turned off in this match", NULL);
    $((View *) this->notice, addClassName, "notice");
    $((View *) this->notice, setVisibility, ViewVisibilityHidden);
    $(this->sheet, addSubview, (View *) this->notice);
    release(this->notice);

    self->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/hud/aces/chart.css");
  }

  return self;
}

/**
 * @brief Draws the chart: the region of it that the sheet shows, and the icons and the labels of
 * what is on it, where they are this frame.
 * @see View::render(View *, Renderer *)
 */
static void render(View *self, Renderer *renderer) {

  ChartView *this = (ChartView *) self;

  if (!this->loaded) {
    super(View, self, render, renderer);
    return;
  }

  const SDL_Size size = $(self, size);
  const float *b = this->bounds;

  // the sheet: the screen, on the spawn menu; or in flight, at the foot of the left of the bounds, which
  // the stylesheet keeps above the instruments, as tall as cg_chartSize's share of the screen, and in the
  // chart's own proportion, so that the whole chart fills it, and the aircraft is as far from the edge
  // of the sheet ahead as it is abeam
  const SDL_Rect bounds = $(self, bounds);

  SDL_Rect sheet = MakeRect(0, 0, bounds.w, bounds.h);
  if (!this->fullscreen) {
    const float h = Minf(Clampf(cg_chartSize->value, .1f, 1.f) * size.h, bounds.h);
    const float w = Minf(h * (b[2] - b[0]) / (b[3] - b[1]), bounds.w);
    sheet = MakeRect(0, bounds.h - h, w, h);
  }

  this->sheet->frame = sheet;

  // a sheet with no area has nothing to scale to: before the first layout, or on a screen with no height
  if (sheet.w <= 0 || sheet.h <= 0) {
    super(View, self, render, renderer);
    return;
  }

  // the chart in flight is as translucent as the pilot likes, so that it hides little of the world
  this->sheet->alpha = this->fullscreen ? 1.f : Clampf(cg_chartAlpha->value, 0.f, 1.f);

  // the widest range, of the sheet's height, at which the chart still fills the sheet, both ways: as
  // wide as the chart, on a sheet wider than it is, which a screen is; and no wider than that, so that
  // the sheet is never barred with the paper beyond the chart's edges
  const float fill = Minf(b[3] - b[1], (b[2] - b[0]) * sheet.h / (float) Maxi(sheet.w, 1));
  this->fill = fill;

  // what it shows: on the spawn menu, where the pointer has moved it; in flight, around the aircraft, at
  // the range picked; and the chart kept under the sheet wherever it is larger than the sheet's view
  float x, y, range;
  if (this->fullscreen) {
    x = this->x;
    y = this->y;
    range = this->range > 0.f ? Minf(this->range, fill) : fill;
  } else {
    const int32_t zoom = Clampf(cg_chartZoom->integer, 0, lengthof(chartRanges) - 1);
    x = cgi.view->origin.x;
    y = cgi.view->origin.y;
    range = chartRanges[zoom] ? Minf(chartRanges[zoom], fill) : fill;
  }

  const float scale = sheet.h / range;

  keepOnChart(this, sheet.w, sheet.h, scale, &x, &y);

  this->x = x;
  this->y = y;
  this->range = range;
  this->scale = scale;

  // the chart's rectangle on the sheet, cut to it, and the region of the image beneath that, where the
  // chart may be shown; else the sheet is blank
  const bool charted = isAllowed(this);

  const float left = (b[0] - x) * scale + sheet.w * .5f, top = (y - b[3]) * scale + sheet.h * .5f;
  const float width = (b[2] - b[0]) * scale, height = (b[3] - b[1]) * scale;

  const float x0 = Maxf(left, 0.f), y0 = Maxf(top, 0.f);
  const float x1 = Minf(left + width, sheet.w), y1 = Minf(top + height, sheet.h);

  if (charted && this->chart->image && x1 > x0 && y1 > y0) {
    const SDL_Surface *surface = this->chart->image->surface;

    ((View *) this->chart)->frame = MakeRect(x0, y0, x1 - x0, y1 - y0);
    this->chart->region = MakeRect((x0 - left) / width * surface->w, (y0 - top) / height * surface->h,
                                   (x1 - x0) / width * surface->w, (y1 - y0) / height * surface->h);
  } else {
    ((View *) this->chart)->frame = MakeRect(0, 0, 0, 0);
  }

  // the blank sheet says why it is blank, or it would look as if the chart had failed to load
  $((View *) this->notice, setVisibility, charted ? ViewVisibilityHidden : ViewVisibilityVisible);
  placeView((View *) this->notice, sheet.w * .5f, CG_CHART_NOTICE, false);

  // the combat air patrols, across the sheet, where the server allows the chart's things
  ((View *) this->caps)->frame = MakeRect(0, 0, sheet.w, sheet.h);
  this->caps->x = x;
  this->caps->y = y;
  this->caps->scale = charted && Cg_Allows(REALISM_ICONS) ? scale : 0.f;

  // what is on it: the places, and the balloons, the artillery, the trains and the convoys and the aircraft, the player's own
  // always; and on the spawn menu, in team play, the places to spawn at, which the pointer chooses among
  CGameMarker markers[CG_MAX_MARKERS];
  const int32_t count = Cg_FindThings(&cgi.client->frame, markers, Cg_FindPlaces(markers, CG_MAX_PLACES), true);

  const bool things = charted && Cg_Allows(REALISM_ICONS);
  const SDL_Color white = Colors.White;

  const bool offers = this->fullscreen && cgameState.numTeams;
  const CGameSpawnPlace *chosen = offers ? Cg_ChosenSpawnPlace() : NULL;

  this->numIcons = this->numLabels = this->numSpawnPlaces = this->numClaims = 0;

  for (int32_t i = 0; i < count; i++) {
    const CGameMarker *marker = &markers[i];

    const float px = (marker->center.x - x) * scale + sheet.w * .5f;
    const float py = (y - marker->center.y) * scale + sheet.h * .5f;

    if (px < -CG_CHART_MARGIN || px > sheet.w + CG_CHART_MARGIN || py < -CG_CHART_MARGIN || py > sheet.h + CG_CHART_MARGIN) {
      continue;
    }

    SDL_Color color = white;
    if (!marker->self && !Cg_TeamColor(marker->team, &this->teamColors, &color) && marker->hostile) {
      color = this->teamColors.enemy;
    }

    switch (marker->kind) {
      case CG_MARKER_PLACE: {
        const CGameSpawnPlace *spawn = offers ? aerodrome(marker->name) : NULL;
        if (marker->team || spawn) {
          // an aerodrome, with its team's mark, and its name beneath
          const bool entente = spawn ? spawn->team == TEAM_RED : marker->team == &cgameState.teams[0];
          ImageView *icon = nextIcon(this, entente ? CHART_ICON_ROUNDEL : CHART_ICON_CROSS, "mark", &white, 0.f);
          if (icon) {
            placeView((View *) icon, px, py, false);
            Label *label = nextLabel(this, marker->name, "aerodrome", spawn != NULL, spawn && spawn == chosen);
            if (label) {
              placeView((View *) label, px, py + $((View *) icon, size).h * .5f, true);
              if (spawn) {
                offer(this, spawn, icon, label);
              }
            }
          }
        } else if (charted) {
          Label *label = nextLabel(this, marker->name, "landmark", false, false);
          if (label) {
            placeView((View *) label, px, py, false);
          }
        }
      }
        break;

      case CG_MARKER_CAP:
        if (things) {
          // a combat air patrol's name, with who holds it, at its middle: CapsView draws its disc
          Label *label = nextLabel(this, marker->name, "cap", false, false);
          if (label) {
            placeView((View *) label, px, py, false);
          }
        }
        break;

      case CG_MARKER_BALLOON:
        if (things) {
          ImageView *icon = nextIcon(this, CHART_ICON_BALLOON, "thing", &color, 0.f);
          if (icon) {
            placeView((View *) icon, px, py, false);
          }
        }
        break;

      case CG_MARKER_ARTILLERY:
        if (things) {
          // a piece, by what it is for, in the color of friend or foe, and its name beneath, if it has one
          const ChartIcon which = marker->role == ARTILLERY_FLAK ? CHART_ICON_AA_GUN :
                                  marker->role == ARTILLERY_MACHINE_GUN ? CHART_ICON_MACHINE_GUN : CHART_ICON_ARTILLERY;
          ImageView *icon = nextIcon(this, which, "thing", &color, 0.f);
          if (icon) {
            placeView((View *) icon, px, py, false);
            if (marker->named) {
              Label *label = nextLabel(this, marker->name, "artillery", false, false);
              if (label) {
                placeView((View *) label, px, py + $((View *) icon, size).h * .5f, true);
              }
            }
          }
        }
        break;

      case CG_MARKER_TRAIN:
      case CG_MARKER_CONVOY:
        if (things) {
          // a train, or a convoy of lorries, in the color of friend or foe: one icon for the cars together
          const ChartIcon kind = marker->kind == CG_MARKER_TRAIN ? CHART_ICON_TRAIN : CHART_ICON_LORRY;
          ImageView *icon = nextIcon(this, kind, "thing", &color, 0.f);
          if (icon) {
            placeView((View *) icon, px, py, false);
          }
        }
        break;

      case CG_MARKER_AIRCRAFT:
        if (things || marker->self) {
          // a plane of a flight that a bot pilots, and its team's player may take over, pulses
          const bool claimable = !marker->self && !marker->hostile && flightClaimable(marker->number);

          SDL_Color tint = color;
          if (claimable) {
            tint.a = (uint8_t) (150.f + 105.f * sinf(cgi.client->unclampedTime * .008f));
          }

          // its icon points north, and a yaw of 90 degrees is north
          ImageView *icon = nextIcon(this, CHART_ICON_AIRCRAFT, "thing", &tint, 90.f - marker->yaw);
          if (icon) {
            placeView((View *) icon, px, py, false);

            if (claimable && this->numClaims < CG_MAX_MARKERS) {
              this->claimIcons[this->numClaims] = (View *) icon;
              this->claimClients[this->numClaims++] = marker->number - 1;
            }
          }
        }
        break;
    }
  }

  // the teams' aerodromes aloft, each a vic of aircraft in the color of friend or foe, and labelled
  if (offers) {
    int32_t numPlaces;
    const CGameSpawnPlace *places = Cg_SpawnPlaces(&numPlaces);

    for (int32_t i = 0; i < numPlaces; i++) {
      const CGameSpawnPlace *place = &places[i];
      if (!place->air || !place->spawns) {
        continue;
      }

      const float px = (place->center.x - x) * scale + sheet.w * .5f;
      const float py = (y - place->center.y) * scale + sheet.h * .5f;

      if (px < -CG_CHART_MARGIN || px > sheet.w + CG_CHART_MARGIN || py < -CG_CHART_MARGIN || py > sheet.h + CG_CHART_MARGIN) {
        continue;
      }

      SDL_Color color = white;
      for (int32_t t = 0; t < cgameState.numTeams; t++) {
        if (cgameState.teams[t].id == place->team) {
          Cg_TeamColor(&cgameState.teams[t], &this->teamColors, &color);
        }
      }

      ImageView *icon = nextIcon(this, CHART_ICON_AIRSTART, "formation", &color, 0.f);
      if (icon) {
        placeView((View *) icon, px, py, false);
        Label *label = nextLabel(this, place->name, "airStart", true, place == chosen);
        if (label) {
          placeView((View *) label, px, py + $((View *) icon, size).h * .5f, true);
          offer(this, place, icon, label);
        }
      }
    }
  }

  // the pointer's label, which the stylesheet rings: Selector's :hover is evaluated only as a label's
  // style is applied, and nothing applies it as the pointer moves, so the ring would lag the pointer
  const SDL_Point pointer = MVC_MousePosition(((View *) this)->window);

  for (int32_t i = 0; i < this->numSpawnPlaces; i++) {
    setClassName(this->spawnLabels[i], "hover", this->fullscreen && $(this->spawnLabels[i], containsPoint, &pointer));
  }

  for (int32_t i = this->numIcons; i < CG_MAX_MARKERS; i++) {
    $((View *) this->icons[i], setVisibility, ViewVisibilityHidden);
  }

  for (int32_t i = this->numLabels; i < CG_MAX_MARKERS; i++) {
    $((View *) this->labels[i], setVisibility, ViewVisibilityHidden);
  }

  super(View, self, render, renderer);
}

/**
 * @return True if the entity is the plane of a scripted flight that a bot pilots, and a human may take over, as the
 * server publishes them in `CS_FLIGHTS`, by their clients' numbers: an entity's number is its client's, one higher.
 */
static bool flightClaimable(int32_t number) {

  for (const char *s = cgi.ConfigString(CS_FLIGHTS); *s;) {
    char *end;
    const long client = strtol(s, &end, 10);
    if (end == s) {
      break;
    }

    if (client + 1 == number) {
      return true;
    }

    s = end;
  }

  return false;
}

/**
 * @brief Takes over the plane whose icon is at the point, if any is, and otherwise chooses the place to spawn at
 * whose icon or label is, if any is.
 */
static void choose(ChartView *self, const SDL_Point *point) {

  for (int32_t i = 0; i < self->numClaims; i++) {
    if ($(self->claimIcons[i], containsPoint, point)) {
      char command[MAX_QPATH];
      snprintf(command, sizeof(command), "claim %d\n", self->claimClients[i]);
      cgi.Cbuf(command);
      return;
    }
  }

  for (int32_t i = 0; i < self->numSpawnPlaces; i++) {
    if ($(self->spawnIcons[i], containsPoint, point) || $(self->spawnLabels[i], containsPoint, point)) {
      Cg_ChooseSpawnPlace(self->spawnPlaces[i]);
      return;
    }
  }
}

/**
 * @brief Zooms the spawn menu's chart, its range by the ratio, within the ranges it may show, about the
 * point, in the window's points: the place on the chart under the point stays under it, as far as the
 * chart can be moved, which it never is beyond its edges. A point off the sheet is taken at its edge.
 */
static void zoomAbout(ChartView *self, float ratio, SDL_FPoint point) {

  const SDL_Rect sheet = $(self->sheet, renderFrame);
  if (sheet.w <= 0 || sheet.h <= 0) {
    return;
  }

  const float range = Clampf(self->range * ratio, Minf(CG_CHART_NEAREST, self->fill), self->fill);
  const float scale = sheet.h / range;

  // the point, from the middle of the sheet, is a metre for every `scale` points of it: at the scale the
  // chart was last drawn at, and at the new one, the middle moves by the difference, so that the place
  // under the point does not
  const float dx = Clampf(point.x, sheet.x, sheet.x + sheet.w) - (sheet.x + sheet.w * .5f);
  const float dy = Clampf(point.y, sheet.y, sheet.y + sheet.h) - (sheet.y + sheet.h * .5f);

  self->x += dx / self->scale - dx / scale;
  self->y -= dy / self->scale - dy / scale;

  keepOnChart(self, sheet.w, sheet.h, scale, &self->x, &self->y);

  // as it will be drawn, so that the next turn of the wheel before it is drawn zooms from there
  self->range = range;
  self->scale = scale;
}

/**
 * @brief On the spawn menu, the pointer drags the chart, and its wheel, or a pinch, zooms it about the
 * pointer; and a press that does not drag it chooses the place to spawn at that it is on.
 * @remarks A pinch has no point of its own, and so reaches no view under the pointer, as a turn of the
 * wheel does: the spawn menu hands it to the chart.
 * @see View::respondToEvent(View *, const SDL_Event *)
 */
static bool respondToEvent(View *self, const SDL_Event *event) {

  ChartView *this = (ChartView *) self;

  if (this->fullscreen && this->loaded && this->scale > 0.f) {
    switch (event->type) {
      case SDL_EVENT_MOUSE_BUTTON_DOWN:
        if (event->button.button == SDL_BUTTON_LEFT) {
          const SDL_Point point = MakePoint(event->button.x, event->button.y);
          this->pressed = $(this->sheet, containsPoint, &point);
          this->moved = 0.f;
        }
        break;
      case SDL_EVENT_MOUSE_BUTTON_UP:
        if (this->pressed && event->button.button == SDL_BUTTON_LEFT) {
          this->pressed = false;
          if (this->moved < CG_CHART_CLICK) {
            const SDL_Point point = MakePoint(event->button.x, event->button.y);
            choose(this, &point);
            return true;
          }
        }
        break;
      case SDL_EVENT_MOUSE_MOTION:
        if (this->pressed) {
          this->moved += fabsf(event->motion.xrel) + fabsf(event->motion.yrel);
          this->x -= event->motion.xrel / this->scale;
          this->y += event->motion.yrel / this->scale;
          return true;
        }
        break;
      case SDL_EVENT_MOUSE_WHEEL:
        zoomAbout(this, powf(.85f, event->wheel.y), (SDL_FPoint) { event->wheel.mouse_x, event->wheel.mouse_y });
        return true;
      case SDL_EVENT_PINCH_UPDATE:
        if (event->pinch.scale > 0.f) {
          const SDL_Point pointer = MVC_MousePosition(self->window);
          zoomAbout(this, 1.f / event->pinch.scale, (SDL_FPoint) { pointer.x, pointer.y });
        }
        return true;
      default:
        break;
    }
  }

  return super(View, self, respondToEvent, event);
}

/**
 * @brief Loads the level's chart, and shows it where it may be shown.
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  ChartView *this = (ChartView *) self;

  load(this);

  // in flight, the chart, where there is one and it is allowed; on the spawn menu, the sheet, always
  const bool charted = isAllowed(this) && this->chart->image;
  const bool shown = this->loaded && (this->fullscreen || (charted && data && cg_chart->integer));

  $(self, setVisibility, shown ? ViewVisibilityVisible : ViewVisibilityHidden);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->applyStyle = applyStyle;
  ((ViewInterface *) clazz->interface)->awakeWithDictionary = awakeWithDictionary;
  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->render = render;
  ((ViewInterface *) clazz->interface)->respondToEvent = respondToEvent;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;
}

/**
 * @fn Class *ChartView::_ChartView(void)
 * @memberof ChartView
 */
Class *_ChartView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "ChartView",
      .superclass = _View(),
      .instanceSize = sizeof(ChartView),
      .interfaceSize = sizeof(ChartViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
