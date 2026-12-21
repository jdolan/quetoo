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

#include "cg_aces_goggles.h"

/**
 * @brief The alpha of the red about the edges of the view at the first wound, and as the pilot dies;
 * and of the haze over the whole of it, from the wound at which it begins, at its thickest.
 */
#define CG_WOUND_VIGNETTE_MIN .2f
#define CG_WOUND_VIGNETTE_MAX .85f
#define CG_WOUND_HAZE_ONSET .5f
#define CG_WOUND_HAZE_MAX .25f

/**
 * @brief The engine's health below which it leaks oil, and at which it leaks its worst. A bullet
 * through it takes some hundredths of its health, so that one or two start it leaking, a little.
 */
#define CG_OIL_HEALTHY .97f
#define CG_OIL_WORST .25f

/**
 * @brief The mean milliseconds between the spatters of an engine that leaks a little, and of one that
 * leaks its worst; and the thickness that each lands at. A spatter is one layer of oil, over a part
 * of the view, so that they land often, and no two alike.
 */
#define CG_OIL_INTERVAL_LEAST 8000.f
#define CG_OIL_INTERVAL_WORST 500.f
#define CG_OIL_THICKNESS_LEAST .35f
#define CG_OIL_THICKNESS_WORST .9f

/**
 * @brief The air, in metres, that must pass the goggles to wipe a spatter away, and the least and the
 * most milliseconds that it takes: the slipstream wipes it, slowly, where the aircraft is slow.
 */
#define CG_OIL_WIPE_AIR 60.f
#define CG_OIL_WIPE_MIN 1000
#define CG_OIL_WIPE_MAX 5000

/**
 * @brief The milliseconds a spatter takes to land.
 */
#define CG_OIL_LAND 60

/**
 * @brief How much further the view zooms in on a spatter as the wind runs it out, by the time the
 * last of it is wiped away.
 */
#define CG_OIL_RUN .15f

/**
 * @brief The width, in pixels, over which the edge of a drop is smoothed; and the share of its rim's
 * thickness that its middle has.
 */
#define CG_OIL_EDGE 1.2f
#define CG_OIL_MIDDLE .8f

/**
 * @see cg_aces_goggles.h
 */
float Cg_WoundVignette(float wound) {

  if (wound <= 0.f) {
    return 0.f;
  }

  return Mixf(CG_WOUND_VIGNETTE_MIN, CG_WOUND_VIGNETTE_MAX, Clampf01(wound));
}

/**
 * @see cg_aces_goggles.h
 */
float Cg_WoundHaze(float wound) {

  const float t = Clampf01((wound - CG_WOUND_HAZE_ONSET) / (1.f - CG_WOUND_HAZE_ONSET));

  return CG_WOUND_HAZE_MAX * t * t * (3.f - 2.f * t);
}

/**
 * @see cg_aces_goggles.h
 */
float Cg_OilLeak(float engine) {
  return Clampf01((CG_OIL_HEALTHY - engine) / (CG_OIL_HEALTHY - CG_OIL_WORST));
}

/**
 * @see cg_aces_goggles.h
 */
uint32_t Cg_OilInterval(float leak) {
  return (uint32_t) lroundf(CG_OIL_INTERVAL_LEAST * powf(CG_OIL_INTERVAL_WORST / CG_OIL_INTERVAL_LEAST, Clampf01(leak)));
}

/**
 * @see cg_aces_goggles.h
 */
float Cg_OilThickness(float leak) {
  return Mixf(CG_OIL_THICKNESS_LEAST, CG_OIL_THICKNESS_WORST, Clampf01(leak));
}

/**
 * @see cg_aces_goggles.h
 */
uint32_t Cg_OilWipe(float speed) {

  const float wipe = 1000.f * CG_OIL_WIPE_AIR / Maxf(speed, 1.f);

  return (uint32_t) Clampf(wipe, CG_OIL_WIPE_MIN, CG_OIL_WIPE_MAX);
}

/**
 * @see cg_aces_goggles.h
 */
float Cg_OilAlpha(uint32_t elapsed, float thickness, uint32_t wipe) {

  if (elapsed < CG_OIL_LAND) {
    return thickness * elapsed / (float) CG_OIL_LAND;
  }

  const float t = (elapsed - CG_OIL_LAND) / (float) Maxi(wipe, 1);
  if (t >= 1.f) {
    return 0.f;
  }

  // it clings a moment, and goes, faster as the wind gets under it, until the last of it is gone
  return thickness * (1.f - t * t * (3.f - 2.f * t));
}

/**
 * @brief The colors of oil, as they are seen against the sky: burnt oil, nearly black; dark brown;
 * amber castor oil; and a yellower film of it.
 */
static const float oilColors[][3] = {
  { .1f, .055f, .015f },
  { .3f, .16f, .04f },
  { .6f, .37f, .07f },
  { .78f, .6f, .14f },
};

/**
 * @return A number in [0, 1) from the spatter's own generator, so that a seed paints the same spatter
 * each time, and no other random state is touched.
 */
static float Cg_OilRandom(uint32_t *state) {
  *state = *state * 1664525u + 1013904223u;
  return (*state >> 8) / (float) (1 << 24);
}

/**
 * @return A number in (-1, 1), most often near 0, as a spread about a point is.
 */
static float Cg_OilSpread(uint32_t *state) {
  return Cg_OilRandom(state) + Cg_OilRandom(state) - 1.f;
}

/**
 * @brief The color of a drop: oftenest brown, then amber, then the yellower film, then black, a little
 * lighter or darker than its kind.
 */
static void Cg_OilColor(uint32_t *state, float color[3]) {

  const float r = Cg_OilRandom(state);
  const int32_t kind = r < .35f ? 1 : r < .67f ? 2 : r < .85f ? 3 : 0;
  const float shade = .85f + .3f * Cg_OilRandom(state);

  for (int32_t i = 0; i < 3; i++) {
    color[i] = Clampf01(oilColors[kind][i] * shade);
  }
}

/**
 * @brief Lays oil, of the color and the alpha, over the pixel, in the buffer of premultiplied color.
 */
static void Cg_OilBlend(float *pixel, const float color[3], float alpha) {

  for (int32_t i = 0; i < 3; i++) {
    pixel[i] = color[i] * alpha + pixel[i] * (1.f - alpha);
  }
  pixel[3] = alpha + pixel[3] * (1.f - alpha);
}

/**
 * @brief Paints a drop of oil, drawn out from its trail, at `a`, of radius `ra` and alpha `alphaA`, to
 * its head, at `b`, of radius `rb` and alpha `alphaB`. Its edge is smoothed over a pixel or so, and it
 * is thicker at its rim, where it beads, than in its middle.
 */
static void Cg_OilDrop(float *buffer, int32_t width, int32_t height, float ax, float ay, float bx, float by,
                       float ra, float rb, const float color[3], float alphaA, float alphaB) {

  const float r = Maxf(ra, rb) + 2.f;

  const int32_t x0 = Maxi(0, (int32_t) floorf(Minf(ax, bx) - r));
  const int32_t x1 = Mini(width - 1, (int32_t) ceilf(Maxf(ax, bx) + r));
  const int32_t y0 = Maxi(0, (int32_t) floorf(Minf(ay, by) - r));
  const int32_t y1 = Mini(height - 1, (int32_t) ceilf(Maxf(ay, by) + r));

  const float abx = bx - ax, aby = by - ay;
  const float length = abx * abx + aby * aby;

  for (int32_t y = y0; y <= y1; y++) {
    for (int32_t x = x0; x <= x1; x++) {

      const float px = x + .5f - ax, py = y + .5f - ay;
      const float t = length > 0.f ? Clampf01((px * abx + py * aby) / length) : 1.f;

      const float dx = px - t * abx, dy = py - t * aby;
      const float distance = sqrtf(dx * dx + dy * dy);
      const float radius = Mixf(ra, rb, t);

      const float coverage = Clampf01((radius - distance) / CG_OIL_EDGE + .5f);
      if (coverage <= 0.f) {
        continue;
      }

      const float rim = Clampf01(distance / Maxf(radius, .01f));
      const float alpha = Mixf(alphaA, alphaB, t) * Mixf(CG_OIL_MIDDLE, 1.f, rim * rim);

      Cg_OilBlend(&buffer[(y * width + x) * 4], color, alpha * coverage);
    }
  }
}

/**
 * @brief Paints a smear of oil, a film that the wind spreads, as an ellipse of the radii turned by the
 * angle, in radians, thinning to nothing at its edge.
 */
static void Cg_OilSmear(float *buffer, int32_t width, int32_t height, float cx, float cy, float rx, float ry,
                        float angle, const float color[3], float alpha) {

  const float r = Maxf(rx, ry);
  const float c = cosf(angle), s = sinf(angle);

  const int32_t x0 = Maxi(0, (int32_t) floorf(cx - r)), x1 = Mini(width - 1, (int32_t) ceilf(cx + r));
  const int32_t y0 = Maxi(0, (int32_t) floorf(cy - r)), y1 = Mini(height - 1, (int32_t) ceilf(cy + r));

  for (int32_t y = y0; y <= y1; y++) {
    for (int32_t x = x0; x <= x1; x++) {

      const float dx = x + .5f - cx, dy = y + .5f - cy;
      const float u = (dx * c + dy * s) / rx, v = (dy * c - dx * s) / ry;

      const float e = u * u + v * v;
      if (e < 1.f) {
        Cg_OilBlend(&buffer[(y * width + x) * 4], color, alpha * (1.f - e) * (1.f - e));
      }
    }
  }
}

/**
 * @brief Paints a drop that struck at the point, its size and its kind by chance, which the wind has
 * blown on out away from the middle of the view, the further the further out it struck, and which
 * leaves a thinning trail behind it; a large one wet, with a glint.
 */
static void Cg_OilDropAt(float *buffer, int32_t width, int32_t height, uint32_t *state, float x, float y, float scale) {

  float radius = scale * (1.4f + 4.5f * powf(Cg_OilRandom(state), 2.5f));
  if (Cg_OilRandom(state) < .07f) {
    radius = scale * (5.f + 5.f * Cg_OilRandom(state));
  }

  const float cx = .5f * width, cy = .5f * height;
  const float dx = x - cx, dy = y - cy;
  const float distance = sqrtf(dx * dx + dy * dy);

  const float turn = (Cg_OilRandom(state) - .5f) * .5f + (distance > 1.f ? atan2f(dy, dx) : 0.f);
  const float reach = Clampf01(distance / (.5f * width));
  const float run = radius * (1.f + 6.f * Cg_OilRandom(state)) * sqrtf(reach);

  const float hx = x + cosf(turn) * run, hy = y + sinf(turn) * run;

  float color[3];
  Cg_OilColor(state, color);

  const float alpha = Mixf(.6f, .95f, Cg_OilRandom(state));

  Cg_OilDrop(buffer, width, height, x, y, hx, hy, .35f * radius, radius, color, .4f * alpha, alpha);

  if (radius > 3.5f * scale) {
    const float glint[3] = { .9f, .8f, .5f };
    const float gx = hx - .3f * radius, gy = hy - .3f * radius;
    Cg_OilDrop(buffer, width, height, gx, gy, gx, gy, .25f * radius, .25f * radius, glint, .3f, .3f);
  }
}

/**
 * @brief Paints a streak that the wind has drawn out of the oil: thin, faint and long, out away from
 * the middle of the view.
 */
static void Cg_OilStreak(float *buffer, int32_t width, int32_t height, uint32_t *state, float x, float y, float scale) {

  const float cx = .5f * width, cy = .5f * height;
  const float turn = atan2f(y - cy, x - cx) + (Cg_OilRandom(state) - .5f) * .3f;
  const float length = scale * Mixf(20.f, 70.f, Cg_OilRandom(state));
  const float radius = scale * Mixf(.6f, 1.4f, Cg_OilRandom(state));

  float color[3];
  Cg_OilColor(state, color);

  const float alpha = Mixf(.2f, .4f, Cg_OilRandom(state));

  Cg_OilDrop(buffer, width, height, x, y, x + cosf(turn) * length, y + sinf(turn) * length, .4f * radius, radius,
             color, .1f * alpha, alpha);
}

/**
 * @brief Paints the film: smears of it, which the wind spreads out from the middle of the view, low
 * down, and the streaks it draws out of it.
 */
static void Cg_OilFilm(float *buffer, int32_t width, int32_t height, uint32_t *state, float scale) {

  const int32_t smears = 2 + (int32_t) (2.f * Cg_OilRandom(state));
  for (int32_t i = 0; i < smears; i++) {
    const float x = width * Mixf(.15f, .85f, Cg_OilRandom(state));
    const float y = height * Mixf(.62f, .95f, Cg_OilRandom(state));
    const float angle = atan2f(y - .5f * height, x - .5f * width);

    float color[3];
    memcpy(color, oilColors[2 + (int32_t) (2.f * Cg_OilRandom(state))], sizeof(color));

    // drawn in order, as an argument list's are not
    const float rx = scale * Mixf(90.f, 200.f, Cg_OilRandom(state));
    const float ry = scale * Mixf(30.f, 70.f, Cg_OilRandom(state));
    const float alpha = Mixf(.12f, .22f, Cg_OilRandom(state));

    Cg_OilSmear(buffer, width, height, x, y, rx, ry, angle, color, alpha);
  }

  const int32_t streaks = 25 + (int32_t) (25.f * Cg_OilRandom(state));
  for (int32_t i = 0; i < streaks; i++) {
    const float x = width * Cg_OilRandom(state);
    const float y = height * sqrtf(Cg_OilRandom(state));
    Cg_OilStreak(buffer, width, height, state, x, y, scale);
  }
}

/**
 * @brief Paints splashes of drops, more of them low in the view, where the engine throws them from.
 */
static void Cg_OilSplash(float *buffer, int32_t width, int32_t height, uint32_t *state, float scale) {

  const int32_t splashes = 4 + (int32_t) (3.f * Cg_OilRandom(state));
  for (int32_t i = 0; i < splashes; i++) {
    const float x = width * Mixf(.08f, .92f, Cg_OilRandom(state));
    const float y = height * Mixf(.3f, .95f, sqrtf(Cg_OilRandom(state)));
    const float spread = scale * Mixf(40.f, 110.f, Cg_OilRandom(state));

    const int32_t drops = 20 + (int32_t) (20.f * Cg_OilRandom(state));
    for (int32_t j = 0; j < drops; j++) {
      const float dx = spread * Cg_OilSpread(state), dy = spread * Cg_OilSpread(state);
      Cg_OilDropAt(buffer, width, height, state, x + dx, y + dy, scale);
    }
  }
}

/**
 * @brief Paints the spray: drops anywhere, fewer high in the view, and a fine mist of it.
 */
static void Cg_OilSpray(float *buffer, int32_t width, int32_t height, uint32_t *state, float scale) {

  const int32_t scattered = 30 + (int32_t) (20.f * Cg_OilRandom(state));
  for (int32_t i = 0; i < scattered; i++) {
    const float x = width * Cg_OilRandom(state);
    const float y = height * sqrtf(Cg_OilRandom(state));
    Cg_OilDropAt(buffer, width, height, state, x, y, scale);
  }

  const int32_t specks = 150 + (int32_t) (100.f * Cg_OilRandom(state));
  for (int32_t i = 0; i < specks; i++) {
    const float x = width * Cg_OilRandom(state);
    const float y = height * sqrtf(Cg_OilRandom(state));
    const float radius = scale * Mixf(.6f, 1.3f, Cg_OilRandom(state));

    float color[3];
    Cg_OilColor(state, color);

    const float alpha = Mixf(.25f, .5f, Cg_OilRandom(state));
    Cg_OilDrop(buffer, width, height, x, y, x, y, radius, radius, color, alpha, alpha);
  }
}

/**
 * @see cg_aces_goggles.h
 */
void Cg_OilSpatter(uint8_t *pixels, int32_t width, int32_t height, int32_t pitch, CGameOilLayer layer, uint32_t seed) {

  float *buffer = calloc((size_t) width * height * 4, sizeof(float));
  if (!buffer) {
    return;
  }

  uint32_t state = (seed * CG_OIL_LAYERS + layer) * 2654435761u + 0x9e3779b9u;
  Cg_OilRandom(&state);

  // the sizes are a 960 pixel wide painting's, scaled to this one's
  const float scale = width / (float) CG_OIL_WIDTH;

  switch (layer) {
    case CG_OIL_FILM:
      Cg_OilFilm(buffer, width, height, &state, scale);
      break;
    case CG_OIL_SPLASH:
      Cg_OilSplash(buffer, width, height, &state, scale);
      break;
    case CG_OIL_SPRAY:
    default:
      Cg_OilSpray(buffer, width, height, &state, scale);
      break;
  }

  for (int32_t y = 0; y < height; y++) {
    uint8_t *row = pixels + (size_t) y * pitch;

    for (int32_t x = 0; x < width; x++) {
      const float *in = &buffer[(y * width + x) * 4];
      uint8_t *out = &row[x * 4];

      // where there is none, it is brown, so that the edges of the drops are filtered toward oil
      const float alpha = Clampf01(in[3]);
      for (int32_t i = 0; i < 3; i++) {
        out[i] = (uint8_t) lroundf(255.f * (alpha > 0.f ? Clampf01(in[i] / alpha) : oilColors[1][i]));
      }
      out[3] = (uint8_t) lroundf(255.f * alpha);
    }
  }

  free(buffer);
}

/**
 * @see cg_aces_goggles.h
 */
CGameOilRegion Cg_OilRegion(int32_t width, int32_t height, float aspect, float zoom, float x, float y, float run) {

  // the most of the painting that the view's shape allows, zoomed in on
  float w = width, h = height;
  if (aspect > w / h) {
    h = w / aspect;
  } else {
    w = h * aspect;
  }

  w /= Maxf(zoom, 1.f);
  h /= Maxf(zoom, 1.f);

  // it lies wholly within the painting as it lands, and narrows about its middle as the oil runs
  const float cx = .5f * w + Clampf01(x) * (width - w);
  const float cy = .5f * h + Clampf01(y) * (height - h);

  const float narrow = 1.f + CG_OIL_RUN * Clampf01(run);
  w /= narrow;
  h /= narrow;

  return (CGameOilRegion) {
    .x = (int32_t) lroundf(cx - .5f * w),
    .y = (int32_t) lroundf(cy - .5f * h),
    .w = Maxi(1, (int32_t) lroundf(w)),
    .h = Maxi(1, (int32_t) lroundf(h)),
  };
}
