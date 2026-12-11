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

#include "g_local.h"

/**
 * @brief Emits the ripple, and optional splash effect, for a trace that struck a liquid surface.
 * @param tr The trace, with `brushSide` set to the liquid surface it struck.
 * @param size The ripple size.
 * @param splash True to emit a splash effect, false otherwise.
 */
static void G_Ripple_emit(const CollisionTrace *tr, float size, bool splash) {

  const Vec3 pos = Vec3_Add(tr->end, Vec3_Up());
  const Vec3 dir = tr->plane.normal;

  gi.WriteByte(SV_CMD_TEMP_ENTITY);
  gi.WriteByte(TE_RIPPLE);
  gi.WritePosition(pos);
  gi.WriteDir(dir);
  gi.WriteLong((int32_t) (ptrdiff_t) (tr->brushSide - gi.Bsp()->brushSides));
  gi.WriteByte((uint8_t) size);
  gi.WriteByte((uint8_t) splash);

  gi.Multicast(pos, MULTICAST_PVS);

  if (!(tr->contents & CONTENTS_TRANSLUCENT)) {

    gi.WriteByte(SV_CMD_TEMP_ENTITY);
    gi.WriteByte(TE_RIPPLE);
    gi.WritePosition(Vec3_Add(pos, Vec3_Down()));
    gi.WriteDir(Vec3_Negate(dir));
    gi.WriteLong((int32_t) (ptrdiff_t) (tr->brushSide - gi.Bsp()->brushSides));
    gi.WriteByte((uint8_t) size);
    gi.WriteByte((uint8_t) false);

    gi.Multicast(pos, MULTICAST_PVS);
  }
}

/**
 * @brief Emit a water ripple and optional splash effect.
 * @details The caller must pass either an entity, or two points to trace between.
 * @param ent The entity entering the water, or `NULL`.
 * @param pos1 The start position to trace for liquid from.
 * @param pos2 The end position to trace for liquid to.
 * @param size The ripple size, or 0.0 to use the entity's size.
 * @param splash True to emit a splash effect, false otherwise.
 */
void G_Ripple(GameEntity *ent, const Vec3 pos1, const Vec3 pos2, float size, bool splash) {

  CollisionTrace tr = gi.Trace(pos1, pos2, Box3_Zero(), ent, CONTENTS_MASK_LIQUID);
  if (!tr.brushSide) {
    tr = gi.Trace(pos2, pos1, Box3_Zero(), ent, CONTENTS_MASK_LIQUID);
  }
  if (!tr.brushSide) {
    return;
  }

  if (ent) {
    if (gameLevel.time - ent->rippleTime < 400) {
      return;
    }
    
    ent->rippleTime = gameLevel.time;

    if (size == 0.f) {
      if (ent->rippleSize) {
        size = ent->rippleSize;
      } else {
        size = Clampf(Box3_Distance(ent->bounds), 12.0, 64.0);
      }
    }
  }

  G_Ripple_emit(&tr, size, splash);
}

/**
 * @brief Emits a ripple and splash where a blast of the given radius breaks the surface of a liquid.
 * @details The ripple is sized to the circle the blast's sphere cuts through the surface.
 * @param origin The center of the blast.
 * @param radius The blast radius.
 */
void G_BlastRipple(const Vec3 origin, float radius) {

  if (radius <= 0.f) {
    return;
  }

  const CollisionTrace up = gi.Trace(origin, Vec3_Fmaf(origin, radius, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);
  if (up.fraction == 0.f) {
    return;
  }

  const CollisionTrace down = gi.Trace(up.end, origin, Box3_Zero(), NULL, CONTENTS_MASK_LIQUID);
  if (down.fraction == 0.f || !down.brushSide) {
    return;
  }

  const float size = radius - (down.end.z - origin.z);

  G_Ripple_emit(&down, size, true);
}

/**
 * @brief Traces the specified projectile's box from the entity's origin to the projectile's spawn
 * origin, against the specified contents.
 */
CollisionTrace G_ImmediateTrace(GameEntity *ent, GameEntity *projectile, int32_t contents) {
  return gi.Trace(ent->s.origin, projectile->s.origin, projectile->bounds, ent, contents);
}

/**
 * @brief Returns true if the entity is facing a wall at too close proximity
 * for the specified projectile.
 */
bool G_ImmediateWall(GameEntity *ent, GameEntity *projectile) {
  return G_ImmediateTrace(ent, projectile, CONTENTS_MASK_SOLID).fraction < 1.0;
}
