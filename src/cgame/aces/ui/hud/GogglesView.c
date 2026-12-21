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
#include "cg_aces_goggles.h"

#include "GogglesView.h"

#define _Class _GogglesView

/**
 * @brief The seconds in which the red deepens most of the way to a new wound, so that it is seen to
 * land.
 */
#define GOGGLES_WOUND_DEEPEN .15f

/**
 * @brief The share of its speed at full throttle in level flight that the engine must turn at to throw
 * oil: one that has stopped, or only windmills, throws none.
 */
#define GOGGLES_OIL_TURNING .25f

/**
 * @brief The least and the most that the view is zoomed in on a spatter's painting, so that each is
 * seen a region of its own, and its drops larger than the painting's; and the share of the interval
 * between spatters, at the least and the most, that the next lands after, so that they land
 * irregularly.
 */
#define GOGGLES_OIL_ZOOM_LEAST 1.2f
#define GOGGLES_OIL_ZOOM_MOST 1.8f
#define GOGGLES_OIL_IRREGULAR_LEAST .25f
#define GOGGLES_OIL_IRREGULAR_MOST 1.75f

/**
 * @brief The layers of oil, each painted three times over by aces-data's goggles_oil.py: a film of it
 * that the wind smears, with its streaks; splashes of drops, where the engine threw a gout of it; and
 * a spray of drops and a mist of it everywhere.
 */
static const char *oilLayers[GOGGLES_OIL_LAYERS] = { "film", "splash", "spray" };

/**
 * @brief The red of the wounds, which the haze and the edges are drawn in.
 */
static const SDL_Color woundColor = { 255, 30, 20, 0 };

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  GogglesView *this = (GogglesView *) self;

  for (size_t i = 0; i < lengthof(this->oil); i++) {
    release(this->oil[i]);
  }

  release(this->haze);
  release(this->wound);

  super(Object, self, dealloc);
}

#pragma mark - GogglesView

/**
 * @return A full-screen ImageView of the surface, which is destroyed, added to the view.
 */
static ImageView *addImage(View *self, SDL_Surface *surface) {

  ImageView *view = $(alloc(ImageView), initWithFrame, NULL);
  assert(view);

  if (surface) {
    $(view, setImageWithSurface, surface);
    SDL_DestroySurface(surface);
  }

  $((View *) view, setVisibility, ViewVisibilityHidden);
  $(self, addSubview, (View *) view);

  return view;
}

/**
 * @return A white surface, which an ImageView tints to a color of its own.
 */
static SDL_Surface *whiteSurface(void) {

  SDL_Surface *surface = SDL_CreateSurface(4, 4, SDL_PIXELFORMAT_RGBA32);
  if (surface) {
    SDL_FillSurfaceRect(surface, NULL, SDL_MapSurfaceRGBA(surface, 255, 255, 255, 255));
  }

  return surface;
}

/**
 * @brief Shows the image at the alpha, scaled by `cg_drawBlendDamage`, or hides it at none.
 */
static void setAlpha(ImageView *view, float alpha) {

  alpha = Clampf01(alpha * cg_drawBlendDamage->value);

  $((View *) view, setVisibility, alpha > 0.f ? ViewVisibilityVisible : ViewVisibilityHidden);
  view->color.a = (Uint8) lroundf(alpha * 255.f);
}

/**
 * @brief Reddens the view by the deepest wound of the flight seen, our own or the pilot's whom we
 * chase, which deepens with each wound and never lifts while they fly: another's flight, or a new
 * one, begins unhurt, and the dead are wounded no further, so that their flight's red stays as it
 * ended until they fly again. A spectator who chases no one sees none.
 */
static void updateWound(GogglesView *this, const PlayerState *ps, uint32_t now) {

  const int16_t health = ps->stats[STAT_HEALTH];
  const int16_t chase = ps->stats[STAT_CHASE];

  // our own flight is known by our client's number, and a chased pilot's by their entity's
  const int32_t seen = chase ? chase : -1 - ps->client;

  if (seen != this->seen || (ps->stats[STAT_SPECTATOR] && !chase) || health >= PM_PILOT_HEALTH) {
    this->seen = seen;
    this->deepest = this->drawn = 0.f;
  }

  if (health > 0) {
    this->deepest = Maxf(this->deepest, Clampf01(1.f - health / PM_PILOT_HEALTH));
  }

  const float seconds = now > this->time ? (now - this->time) / 1000.f : 0.f;
  this->drawn += (this->deepest - this->drawn) * (1.f - expf(-seconds / GOGGLES_WOUND_DEEPEN));

  setAlpha(this->wound, Cg_WoundVignette(this->drawn));
  setAlpha(this->haze, Cg_WoundHaze(this->drawn));
}

/**
 * @return The spatter to land next: one at random of those that are not on the goggles, or, if all
 * are, the one that landed longest ago.
 */
static size_t nextSpatter(const GogglesView *this) {

  size_t idle[GOGGLES_SPATTERS], count = 0, oldest = 0;
  for (size_t i = 0; i < lengthof(this->oil); i++) {
    if (!this->oilTime[i]) {
      idle[count++] = i;
    }
    if (this->oilTime[i] < this->oilTime[oldest]) {
      oldest = i;
    }
  }

  return count ? idle[RandomRangei(0, (int32_t) count)] : oldest;
}

/**
 * @brief Lands a spatter of oil on our goggles from time to time, as our engine leaks, and wipes each
 * away as the wind does. Each is a layer of oil, seen zoomed in on a region of its painting of its
 * own, which the wind runs out from the middle of the view as it wipes it away.
 */
static void updateOil(GogglesView *this, const PlayerState *ps, uint32_t now) {

  const PMoveAircraft *a = Pm_Aircraft(ps->stats[STAT_AIRCRAFT]);

  const bool flying = ps->pmState.type == PM_NORMAL && !ps->stats[STAT_SPECTATOR];
  const bool turning = a->rpm > 0.f && ps->stats[STAT_ENGINE_RPM] > GOGGLES_OIL_TURNING * a->rpm;

  const bool rotary = a->engine == PM_ENGINE_ROTARY || a->engine == PM_ENGINE_COUNTER_ROTARY;
  const float leak = flying && turning ? Cg_OilLeak(ps->stats[STAT_ENGINE_HEALTH] / 1000.f, rotary) : 0.f;

  if (leak <= 0.f) {
    this->nextOil = 0;
  } else if (!this->nextOil) {
    this->nextOil = now + (uint32_t) (Cg_OilInterval(leak) * Randomf());
  } else if (now >= this->nextOil) {

    const size_t spatter = nextSpatter(this);

    this->oilTime[spatter] = now ?: 1;
    this->oilThickness[spatter] = Clampf01(Cg_OilThickness(leak) * Mixf(.8f, 1.15f, Randomf()));
    this->oilZoom[spatter] = Mixf(GOGGLES_OIL_ZOOM_LEAST, GOGGLES_OIL_ZOOM_MOST, Randomf());
    this->oilPlace[spatter] = MakeVec2(Randomf(), Randomf());

    const float irregular = Mixf(GOGGLES_OIL_IRREGULAR_LEAST, GOGGLES_OIL_IRREGULAR_MOST, Randomf());
    this->nextOil = now + (uint32_t) (Cg_OilInterval(leak) * irregular);
  }

  // the air past the goggles wipes the oil away, and in the chase camera, or a demo's free camera,
  // there are none to see it on
  const uint32_t wipe = Cg_OilWipe(Vec3_Length(ps->pmState.velocity));
  const bool cockpit = Cg_ViewIsSelf();

  const SDL_Rect frame = ((View *) this)->frame;
  const float aspect = frame.w > 0 && frame.h > 0 ? frame.w / (float) frame.h : 16.f / 9.f;

  for (size_t i = 0; i < lengthof(this->oil); i++) {

    float alpha = 0.f;
    if (this->oilTime[i]) {
      if (now >= this->oilTime[i]) {
        const uint32_t elapsed = now - this->oilTime[i];
        alpha = Cg_OilAlpha(elapsed, this->oilThickness[i], wipe);

        if (this->oil[i]->image) {
          const SDL_Size size = $(this->oil[i]->image, size);
          const float run = elapsed / (float) Maxi(wipe, 1);
          const CGameOilRegion r = Cg_OilRegion(size.w, size.h, aspect, this->oilZoom[i],
                                                this->oilPlace[i].x, this->oilPlace[i].y, run);
          this->oil[i]->region = (SDL_Rect) { .x = r.x, .y = r.y, .w = r.w, .h = r.h };
        }
      }
      if (alpha <= 0.f && now != this->oilTime[i]) {
        this->oilTime[i] = 0;
      }
    }

    setAlpha(this->oil[i], cockpit ? alpha : 0.f);
  }
}

#pragma mark - View

/**
 * @see View::init(View *)
 */
static View *init(View *self) {

  self = $(self, initWithFrame, NULL);
  if (self) {
    GogglesView *this = (GogglesView *) self;

    // the oil is on the goggles, and the red is in the pilot's eye, over everything
    for (size_t i = 0; i < lengthof(this->oil); i++) {
      this->oil[i] = addImage(self, NULL);
      this->oil[i]->color = Colors.White;
    }

    this->haze = addImage(self, whiteSurface());
    this->haze->color = woundColor;

    this->wound = addImage(self, NULL);
    this->wound->color = Colors.White;

    this->seen = INT32_MIN;
  }

  return self;
}

/**
 * @see View::updateBindings(View *, ident)
 */
static void updateBindings(View *self, ident data) {

  super(View, self, updateBindings, data);

  GogglesView *this = (GogglesView *) self;

  if (data == NULL) {
    SDL_Surface *surface = cgi.LoadSurface("pics/damage");
    if (surface) {
      $(this->wound, setImageWithSurface, surface);
      SDL_DestroySurface(surface);
    } else {
      Cg_Warn("Failed to load pics/damage\n");
    }

    for (size_t i = 0; i < lengthof(this->oil); i++) {
      const char *name = va("pics/oil/%s-%zu", oilLayers[i % GOGGLES_OIL_LAYERS], i / GOGGLES_OIL_LAYERS + 1);
      surface = cgi.LoadSurface(name);
      if (surface) {
        $(this->oil[i], setImageWithSurface, surface);
        SDL_DestroySurface(surface);
      } else {
        Cg_Warn("Failed to load %s\n", name);
      }
    }
    return;
  }

  const PlayerState *ps = &((const ClientFrame *) data)->ps;
  const uint32_t now = cgi.client->unclampedTime;

  $(self, setVisibility, cg_drawBlend->value ? ViewVisibilityVisible : ViewVisibilityHidden);

  if (cg_drawBlend->value) {
    updateWound(this, ps, now);
    updateOil(this, ps, now);
  }

  this->time = now;
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ObjectInterface *) clazz->interface)->dealloc = dealloc;

  ((ViewInterface *) clazz->interface)->init = init;
  ((ViewInterface *) clazz->interface)->updateBindings = updateBindings;
}

/**
 * @fn Class *GogglesView::_GogglesView(void)
 * @memberof GogglesView
 */
Class *_GogglesView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "GogglesView",
      .superclass = _View(),
      .instanceSize = sizeof(GogglesView),
      .interfaceSize = sizeof(GogglesViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
