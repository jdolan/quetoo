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

#include "g_aces.h"

/**
 * @file
 * @brief The searchlights that stand about a target by night, sweep the sky for the enemy's aircraft, and hold one
 * that they find. An aircraft in a beam is lit, and is seen as by day, by the guns' crews and the bots alike.
 */

/**
 * @brief The most searchlights of a level.
 */
#define G_MAX_SEARCHLIGHTS 64

/**
 * @brief The light of the sky, of `G_Light`, below which a searchlight is lit.
 */
#define G_SEARCHLIGHT_DUSK .5f

/**
 * @brief How far, in metres, a searchlight shows an aircraft in its beam, unless its `range` says otherwise; and how
 * far its crew hear one, by their sound locator, which tells them only about where it is.
 */
#define G_SEARCHLIGHT_RANGE 4500.f
#define G_SEARCHLIGHT_HEARS 7000.f

/**
 * @brief Half the angle of the beam, in degrees; how far off, in degrees, the crew are at the most as they search about
 * an aircraft that they hear; and how long, in seconds, they take to close on it.
 */
#define G_SEARCHLIGHT_BEAM 1.2f
#define G_SEARCHLIGHT_SEARCH 9.f
#define G_SEARCHLIGHT_CLOSE 14.f

/**
 * @brief How fast the crew turn the light, in degrees a second, as they search, and as they follow what they hold, by
 * which one that turns hard close by slips out of it; and the least that they raise it above the horizon, in degrees.
 */
#define G_SEARCHLIGHT_SWEEP 7.f
#define G_SEARCHLIGHT_FOLLOW 14.f
#define G_SEARCHLIGHT_LEAST 12.f

/**
 * @brief The most searchlights that hold one aircraft, so that the rest go on searching; how long, in milliseconds, a
 * crew follow where they think that it is once it slips out of their beam; and how often they turn their light.
 */
#define G_SEARCHLIGHT_CONE 4
#define G_SEARCHLIGHT_LOST 2500
#define G_SEARCHLIGHT_TICK 50

/**
 * @brief How long, in milliseconds, an aircraft that a beam has passed over is still seen by it.
 */
#define G_SEARCHLIGHT_LIT 400

/**
 * @brief A searchlight.
 */
typedef struct {

  /**
   * @brief Its entity, whose angles are where it points, and its team, or NULL for no team's.
   */
  GameEntity *ent;
  const GameTeam *team;

  /**
   * @brief How far it shows an aircraft, in metres, and the bearing that it faces, about which it sweeps when its crew
   * hear nothing.
   */
  float range, bearing;

  /**
   * @brief The aircraft that it holds, if any, and when it was last in the beam.
   */
  const GameClient *held;
  uint32_t seen;

  /**
   * @brief Where it is in its sweep, so that no two sweep alike.
   */
  float phase;
} GameSearchlight;

static GameSearchlight searchlights[G_MAX_SEARCHLIGHTS];
static int32_t numSearchlights;

/**
 * @see g_aces.h
 */
void G_ClearSearchlights(void) {

  memset(searchlights, 0, sizeof(searchlights));
  numSearchlights = 0;
}

/**
 * @see g_aces.h
 */
bool G_SearchlightLit(const GameClient *cl) {

  const uint32_t lit = gameAircraft[cl->ps.client].litTime;

  return lit && gameLevel.time - lit < G_SEARCHLIGHT_LIT;
}

/**
 * @return True if the aircraft is one that the searchlight looks for: in the air, and not of its own team's.
 */
static bool G_Searchlight_Seeks(const GameSearchlight *s, const GameClient *cl) {

  if (!G_IsFlying(cl) || (cl->ps.pmState.flags & PMF_ON_GROUND)) {
    return false;
  }

  return !gameLevel.teams || !s->team || cl->persistent.team != s->team;
}

/**
 * @return How many searchlights hold the aircraft.
 */
static int32_t G_Searchlight_Holding(const GameClient *cl) {

  int32_t count = 0;
  for (int32_t i = 0; i < numSearchlights; i++) {
    count += searchlights[i].held == cl;
  }

  return count;
}

/**
 * @return Where the searchlight points.
 */
static Vec3 G_Searchlight_Beam(const GameSearchlight *s) {

  Vec3 forward;
  Vec3_Vectors(s->ent->s.angles, &forward, NULL, NULL);

  return forward;
}

/**
 * @return True if the searchlight's beam is on the aircraft, any part of it, with nothing between them.
 */
static bool G_Searchlight_Lights(const GameSearchlight *s, const GameClient *cl) {

  const Vec3 origin = s->ent->s.origin, point = cl->entity->s.origin;

  float distance;
  const Vec3 dir = Vec3_NormalizeLength(Vec3_Subtract(point, origin), &distance);

  if (distance > s->range) {
    return false;
  }

  // the beam, and the aircraft's own breadth across it
  const float reach = Pm_Aircraft(gameAircraft[cl->ps.client].index)->radius * .5f;
  const float cone = Radians(G_SEARCHLIGHT_BEAM) + atanf(reach / Maxf(distance, 1.f));

  if (Vec3_Dot(G_Searchlight_Beam(s), dir) < cosf(cone) || !G_WeatherClear(origin, point)) {
    return false;
  }

  return gi.Trace(origin, point, Box3_Zero(), s->ent, CONTENTS_MASK_SOLID).fraction == 1.f;
}

/**
 * @return The aircraft that the searchlight's crew hear the best, the nearest that too few others hold, or NULL.
 */
static const GameClient *G_Searchlight_Hears(const GameSearchlight *s) {

  const GameClient *best = NULL;
  float nearest = G_SEARCHLIGHT_HEARS;

  G_ForEachClient(cl, {
    if (!G_Searchlight_Seeks(s, cl) || (s->held != cl && G_Searchlight_Holding(cl) >= G_SEARCHLIGHT_CONE)) {
      continue;
    }

    const float distance = Vec3_Distance(s->ent->s.origin, cl->entity->s.origin);
    if (distance < nearest) {
      nearest = distance;
      best = cl;
    }
  });

  return best;
}

/**
 * @brief Turns the searchlight toward the direction, at the rate, in degrees a second.
 */
static void G_Searchlight_Turn(GameSearchlight *s, float pitch, float yaw, float rate) {

  const float step = rate * G_SEARCHLIGHT_TICK * .001f;
  Vec3 angles = s->ent->s.angles;

  const float p = AngleDelta(angles.x, pitch), y = AngleDelta(angles.y, yaw);

  // the higher it points, the less of the sky it crosses for each degree that it turns
  const float wide = Minf(step / Maxf(cosf(Radians(angles.x)), .1f), 4.f * step);

  angles.x += Clampf(p, -step, step);
  angles.y = AngleMod(angles.y + Clampf(y, -wide, wide));

  s->ent->s.angles = angles;
}

/**
 * @brief The searchlight's crew go about their work: they follow the aircraft that they hold, or search about one that
 * they hear, or sweep the sky before them.
 */
static void G_Searchlight_Think(GameEntity *ent) {

  GameSearchlight *s = NULL;
  for (int32_t i = 0; i < numSearchlights && !s; i++) {
    if (searchlights[i].ent == ent) {
      s = &searchlights[i];
    }
  }

  if (!s) {
    return;
  }

  // by day it is out
  if (G_Light() > G_SEARCHLIGHT_DUSK) {
    s->held = NULL;
    ent->s.trail = TRAIL_NONE;
    ent->nextThink = gameLevel.time + 1000;
    return;
  }

  ent->s.trail = TRAIL_SEARCHLIGHT;
  ent->nextThink = gameLevel.time + G_SEARCHLIGHT_TICK;

  // whatever its beam falls on is lit, and it holds the first that it finds
  G_ForEachClient(cl, {
    if (G_Searchlight_Seeks(s, cl) && G_Searchlight_Lights(s, cl)) {
      gameAircraft[cl->ps.client].litTime = gameLevel.time;

      if (cl == s->held) {
        s->seen = gameLevel.time;
      } else if (!s->held && G_Searchlight_Holding(cl) < G_SEARCHLIGHT_CONE) {
        s->held = cl;
        s->seen = gameLevel.time;
      }
    }
  });

  if (s->held && (!G_Searchlight_Seeks(s, s->held) || gameLevel.time - s->seen > G_SEARCHLIGHT_LOST)) {
    s->held = NULL;
  }

  const float t = gameLevel.time * .001f + s->phase;
  const GameClient *quarry = s->held ?: G_Searchlight_Hears(s);

  float pitch = -45.f - 25.f * sinf(t * .11f), yaw = s->bearing + 70.f * sinf(t * .07f), rate = G_SEARCHLIGHT_SWEEP;

  if (quarry) {
    const Vec3 euler = Vec3_Euler(Vec3_Normalize(Vec3_Subtract(quarry->entity->s.origin, ent->s.origin)));

    // where they hear it is only about where it is: they search about there, and close on it, and widen their search
    // again, until the beam falls on it
    const float off = s->held ? 0.f : G_SEARCHLIGHT_SEARCH * fabsf(sinf(t * (float) M_PI / G_SEARCHLIGHT_CLOSE));

    pitch = AngleDelta(0.f, euler.x) + off * sinf(t * .53f);
    yaw = euler.y + 1.6f * off * sinf(t * .37f + 1.f);
    rate = s->held ? G_SEARCHLIGHT_FOLLOW : G_SEARCHLIGHT_SWEEP;
  }

  G_Searchlight_Turn(s, Clampf(pitch, -89.f, -G_SEARCHLIGHT_LEAST), yaw, rate);
}

/*QUAKED misc_searchlight (.9 .9 .7) (-1 -1 0) (1 1 2.5)
 Aces: a searchlight, which by night sweeps the sky for the enemy's aircraft, and holds one that its beam finds. Its crew hear an aircraft within 7 km, by their sound locator, and search about where they hear it; and once it is in their beam they follow it, until it slips out, by turning hard close by, or by a cloud. An aircraft in a beam is lit: the anti-aircraft guns, the machine guns and the bots see it as they would by day. No more than four hold one aircraft, and the rest go on searching. By day it is out. Place it on the ground, or above it: the game stands it on the ground beneath it. This one belongs to no team, and lights every aircraft; misc_searchlight_team1 is the Entente's, and lights the Central Powers', and misc_searchlight_team2 the Central Powers', and lights the Entente's.

 -------- Keys --------
 angle : The bearing that it faces, in degrees (default 0, east), about which it sweeps while its crew hear nothing.
 range : How far it shows an aircraft in its beam, in metres (default 4500).
*/
void G_misc_searchlight(GameEntity *ent, const GameTeam *team) {

  if (numSearchlights == G_MAX_SEARCHLIGHTS) {
    G_Warn("Too many searchlights: %s @ %s\n", ent->classname, vtos(ent->s.origin));
    G_FreeEntity(ent);
    return;
  }

  // it stands on the ground beneath it, its lamp two metres up
  const Vec3 origin = ent->s.origin;
  const CollisionTrace tr = gi.Trace(origin, Vec3_Fmaf(origin, -8000.f, Vec3_Up()), Box3_Zero(), ent, CONTENTS_MASK_SOLID);
  if (tr.fraction < 1.f && !tr.startSolid) {
    ent->s.origin = Vec3_Fmaf(tr.end, 2.f, Vec3_Up());
  } else {
    G_Warn("%s @ %s has no ground beneath it\n", ent->classname, vtos(origin));
  }

  const Entity *angle = gi.EntityValue(ent->def, "angle");
  const Entity *range = gi.EntityValue(ent->def, "range");

  GameSearchlight *s = &searchlights[numSearchlights++];

  *s = (GameSearchlight) {
    .ent = ent,
    .team = team,
    .range = (range->parsed & ENTITY_FLOAT) && range->value > 0.f ? range->value : G_SEARCHLIGHT_RANGE,
    .bearing = (angle->parsed & ENTITY_FLOAT) ? angle->value : 0.f,
    .phase = RandomRangef(0.f, 600.f),
  };

  // its trailer, by which the client game knows it, by day too, and draws the rest of it upon that
  ent->s.model1 = gi.ModelIndex(SEARCHLIGHT_MODEL);
  ent->s.angles = MakeVec3(-45.f, s->bearing, 0.f);
  ent->solid = SOLID_NOT;
  ent->moveType = MOVE_TYPE_NONE;
  ent->Think = G_Searchlight_Think;
  ent->nextThink = gameLevel.time + G_SEARCHLIGHT_TICK;

  gi.LinkEntity(ent);
}
