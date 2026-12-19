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

/**
 * @file
 * @brief What breaks and falls: the parts shot or torn off an aircraft, which tumble down; its wings and
 * its tail, which separate as pieces of their own; and the bursts of bombs and the crashes of aircraft,
 * which leave craters.
 */

/**
 * @brief The most pieces shed from aircraft that fall at once; the fastest a piece falls, tumbling, in
 * metres per second; and how long one lies where it fell, in milliseconds.
 */
#define CG_MAX_DEBRIS 64
#define CG_DEBRIS_DESCENT 20.f
#define CG_DEBRIS_LIFETIME 20000

/**
 * @brief The longest, in milliseconds, that anything shed from an aircraft falls: long enough to fall
 * to the ground from any height an aircraft flies at, at the slowest that anything falls, so that only
 * what falls where there is no ground beneath it is ever lost in the air.
 */
#define CG_DEBRIS_FALL 600000

/**
 * @brief A piece shot or torn off an aircraft, a control surface, which tumbles down and lies where
 * it falls for a while.
 */
typedef struct {
  RenderEntity e;
  Vec3 velocity, spin;
  uint32_t time, landedTime;
  bool landed;
} CGameDebris;

static CGameDebris debris[CG_MAX_DEBRIS];
static int32_t nextDebris;

/**
 * @brief The most structures that are in the air or lie on the ground at once, as pieces, which a
 * collision sheds several of at once, and which may fall for minutes; the fastest a piece falls, in
 * metres per second; how long, in milliseconds, one lies where it landed and how much of that it fades
 * away in; how long a landed piece takes to settle flat; how far a piece is taken to drift, in seconds
 * of its speed, while the ground below its path is found; and how often, in milliseconds, the ground
 * is found again below a falling piece, which the wind carries from over where it was found.
 */
#define CG_MAX_PIECES 32
#define CG_PIECE_MEMBERS 12
#define CG_PIECE_DESCENT 30.f
#define CG_PIECE_LIFETIME 30000
#define CG_PIECE_FADE 3000
#define CG_PIECE_SETTLE .4f
#define CG_PIECE_DRIFT 4.f
#define CG_PIECE_SOUNDING 1000

/**
 * @brief A structure that separated from an aircraft, in the air or on the ground: its model, and the
 * models of the control surfaces and wheels nested in it, each with where it was, from the structure's
 * pivot, in the aircraft's axes as it came apart, which the piece carries rigidly as it tumbles.
 * Pieces are cosmetic, and the client game's alone: no entity of the server's is one.
 */
typedef struct {
  RenderEntity e;
  Vec3 axes[3];
  Vec3 translation;
} CGamePieceMember;

typedef struct {
  CGamePieceMember members[CG_PIECE_MEMBERS];
  int32_t numMembers;

  /**
   * @brief The pivot, in the world, and the piece's forward, left and up, which turn as it tumbles.
   */
  Vec3 origin, velocity;
  Vec3 axes[3];

  /**
   * @brief The angular velocity, in radians per second about the world's axes.
   */
  Vec3 spin;

  /**
   * @brief How far the pivot is above the lowest point of the piece as it lies flat, and the height of
   * the ground that it falls to, found as it separated, and again each CG_PIECE_SOUNDING as it falls,
   * or -FLT_MAX if there is none.
   */
  float rest, ground;

  /**
   * @brief When it separated, when the ground was last found below it, and when it landed.
   */
  uint32_t time, soundingTime, landedTime;
  bool landed;
  Vec3 landedOrigin, landedAxes[3];
} CGamePiece;

static CGamePiece pieces[CG_MAX_PIECES];
static int32_t nextPiece;

/**
 * @see cg_aces.h
 */
void Cg_ClearDebris(void) {

  // the debris and the pieces shed on the last level hold its models, which are gone
  memset(debris, 0, sizeof(debris));
  memset(pieces, 0, sizeof(pieces));
  nextPiece = 0;
}

/**
 * @see cg_aces.h
 */
void Cg_ShedPart(const RenderEntity *part, const Vec3 velocity) {

  CGameDebris *d = &debris[nextDebris];
  nextDebris = (nextDebris + 1) % CG_MAX_DEBRIS;

  *d = (CGameDebris) {
    .e = *part,
    .velocity = Vec3_Add(velocity, MakeVec3(RandomRangef(-3.f, 3.f), RandomRangef(-3.f, 3.f), RandomRangef(1.f, 4.f))),
    .spin = MakeVec3(RandomRangef(-360.f, 360.f), RandomRangef(-360.f, 360.f), RandomRangef(-360.f, 360.f)),
    .time = cgi.client->unclampedTime,
  };

  d->e.id = d;
  d->e.effects &= ~EF_SELF;
}

/**
 * @see cg_aces.h
 */
int32_t Cg_StructureBit(CGameBreak structure) {

  switch (structure) {
    case CG_BREAK_LEFT:
      return PM_LOST_WING_LEFT;
    case CG_BREAK_RIGHT:
      return PM_LOST_WING_RIGHT;
    case CG_BREAK_TAIL:
      return PM_LOST_TAIL;
    default:
      return 0;
  }
}

/**
 * @see cg_aces.h
 */
int32_t Cg_PartOwner(const CGameParts *parts, int32_t i) {

  for (; i >= 0; i = parts->parts[i].parent) {
    if (parts->parts[i].structure) {
      return i;
    }
  }

  return -1;
}

/**
 * @see cg_aces.h
 */
void Cg_SeparatePiece(const CGameParts *parts, const RenderModel *const *models, int32_t owner, const RenderEntity *aircraft,
                      const CGameModelSkin *livery, const float deflections[CG_NUM_DEFLECTIONS], const float *rolls,
                      const Vec3 velocity, const Vec3 kick) {

  CGamePiece *piece = &pieces[nextPiece];
  nextPiece = (nextPiece + 1) % CG_MAX_PIECES;

  memset(piece, 0, sizeof(*piece));

  const CGamePart *structure = &parts->parts[owner];

  Vec3 forward, right, up;
  Vec3_Vectors(aircraft->angles, &forward, &right, &up);
  const Vec3 left = Vec3_Negate(right);

  piece->axes[0] = forward;
  piece->axes[1] = left;
  piece->axes[2] = up;

  piece->origin = Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(aircraft->origin, structure->pivot.x, forward), structure->pivot.y, left), structure->pivot.z, up);
  piece->rest = structure->rest;

  for (int32_t i = 0; i < parts->numParts && piece->numMembers < CG_PIECE_MEMBERS; i++) {
    if (!models[i] || Cg_PartOwner(parts, i) != owner) {
      continue;
    }

    CGamePieceMember *member = &piece->members[piece->numMembers++];

    member->e = *aircraft;
    member->e.model = models[i];
    member->e.effects &= ~EF_SELF;
    Cg_ApplyModelSkin(livery, &member->e);

    Cg_PartFrame(parts, i, deflections, rolls, member->axes, &member->translation);
    member->translation = Vec3_Subtract(member->translation, structure->pivot);
  }

  // it leaves at the aircraft's speed, thrown off it, and tumbles about a random axis, mostly its own
  // length, as a wing's lift and drag turn it
  piece->velocity = Vec3_Add(velocity, Vec3_Add(Vec3_Add(Vec3_Scale(forward, kick.x), Vec3_Scale(left, kick.y)), Vec3_Scale(up, kick.z)));
  piece->spin = Vec3_Add(Vec3_Scale(forward, RandomRangef(-6.f, 6.f)), Vec3_RandomRange(-3.f, 3.f));
  piece->time = cgi.client->unclampedTime;

  // the ground below it, where it will have drifted to as its drag takes its speed: one trace
  const float tau = CG_PIECE_DESCENT * CG_PIECE_DESCENT / PM_GRAVITY;
  const Vec3 horizontal = MakeVec3(piece->velocity.x, piece->velocity.y, 0.f);
  const float drift = tau * logf(1.f + PM_GRAVITY * Vec3_Length(horizontal) * CG_PIECE_DRIFT / (CG_PIECE_DESCENT * CG_PIECE_DESCENT));
  const Vec3 bound = Vec3_Fmaf(piece->origin, drift, Vec3_Normalize(horizontal));
  const Vec3 above = Vec3_Fmaf(bound, Minf(structure->radius, 3.f) + 1.f, Vec3_Up());
  const CollisionTrace tr = cgi.Trace(above, Vec3_Fmaf(above, -8192.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);

  // one that starts in the ground, as a wreck's do, is already down, and is thrown up from it
  piece->ground = tr.startSolid ? piece->origin.z - piece->rest : (tr.fraction < 1.f ? tr.end.z : -FLT_MAX);
  piece->soundingTime = piece->time;
}

/**
 * @brief Finds the ground again below the falling piece, now and then, as the wind carries it from over
 * where it was found as it separated: a piece that falls from high up drifts far, over a hill or into
 * a valley. Its speed has fallen to the wind's by then, which it falls with, straight down. The trace
 * begins a sounding's fall above it, so that a piece that has fallen into rising ground since the last
 * finds the ground above it, and lands on it.
 */
static void Cg_SoundPiece(CGamePiece *piece, uint32_t now) {

  if (now - piece->soundingTime < CG_PIECE_SOUNDING) {
    return;
  }

  piece->soundingTime = now;

  const float fall = CG_PIECE_DESCENT * CG_PIECE_SOUNDING / 1000.f;
  const Vec3 above = Vec3_Fmaf(piece->origin, piece->rest + fall + 1.f, Vec3_Up());
  const CollisionTrace tr = cgi.Trace(above, Vec3_Fmaf(above, -8192.f, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);

  if (!tr.startSolid && tr.fraction < 1.f) {
    piece->ground = tr.end.z;
  }
}

/**
 * @brief Falls a velocity through the air for `dt` seconds, at `origin`: gravity pulls it down, drag
 * that grows as the square of its speed through the air holds it to its `descent`, the speed in
 * metres per second at which it falls steadily, and the air carries it downwind.
 */
static void Cg_FallThroughAir(Vec3 *velocity, const Vec3 origin, float descent, float dt) {

  velocity->z -= PM_GRAVITY * dt;

  const Vec3 wind = Cg_WindAt(origin);
  *velocity = Vec3_Subtract(*velocity, wind);

  const float drag = PM_GRAVITY * Vec3_Length(*velocity) / (descent * descent);
  *velocity = Vec3_Add(Vec3_Scale(*velocity, Maxf(0.f, 1.f - drag * dt)), wind);
}

/**
 * @see cg_aces.h
 */
void Cg_AddPieces(void) {

  const float dt = cgi.client->worldMsec / 1000.f;
  const uint32_t now = cgi.client->unclampedTime;

  for (int32_t i = 0; i < CG_MAX_PIECES; i++) {
    CGamePiece *piece = &pieces[i];
    if (!piece->numMembers) {
      continue;
    }

    // it falls all the way to the ground, however high it came apart, and lies there a while; only one
    // with no ground beneath it is lost in the air
    const uint32_t age = now - (piece->landed ? piece->landedTime : piece->time);
    if (age > (piece->landed ? CG_PIECE_LIFETIME : CG_DEBRIS_FALL)) {
      piece->numMembers = 0;
      continue;
    }

    if (!piece->landed) {
      Cg_SoundPiece(piece, now);

      Cg_FallThroughAir(&piece->velocity, piece->origin, CG_PIECE_DESCENT, dt);

      piece->spin = Vec3_Scale(piece->spin, Maxf(0.f, 1.f - .15f * dt));

      piece->origin = Vec3_Fmaf(piece->origin, dt, piece->velocity);

      float rate;
      const Vec3 axis = Vec3_NormalizeLength(piece->spin, &rate);
      if (rate > 0.f) {
        for (int32_t j = 0; j < 3; j++) {
          piece->axes[j] = Vec3_Normalize(Vec3_RotateAxis(piece->axes[j], axis, rate * dt));
        }
      }

      if (piece->velocity.z <= 0.f && piece->origin.z - piece->rest <= piece->ground) {
        piece->landed = true;
        piece->landedTime = now;
        piece->landedOrigin = piece->origin;
        memcpy(piece->landedAxes, piece->axes, sizeof(piece->axes));
        piece->velocity = Vec3_Zero();
      }
    } else {

      // it settles, flat, upright, at the heading that it fell with, onto the ground
      const float t = Smoothf(Clampf01((now - piece->landedTime) / (1000.f * CG_PIECE_SETTLE)), 0.f, 1.f);

      Vec3 level = piece->landedAxes[0];
      level.z = 0.f;
      if (Vec3_Length(level) < .2f) {
        level = piece->landedAxes[1];
        level.z = 0.f;
        level = Vec3_Cross(Vec3_Up(), level);
      }
      level = Vec3_Normalize(level);

      const Vec3 flat[3] = { level, Vec3_Cross(Vec3_Up(), level), Vec3_Up() };

      piece->axes[2] = Vec3_Normalize(Vec3_Mix(piece->landedAxes[2], flat[2], t));
      piece->axes[0] = Vec3_Normalize(Vec3_Subtract(Vec3_Mix(piece->landedAxes[0], flat[0], t), Vec3_Scale(piece->axes[2], Vec3_Dot(Vec3_Mix(piece->landedAxes[0], flat[0], t), piece->axes[2]))));
      piece->axes[1] = Vec3_Cross(piece->axes[2], piece->axes[0]);

      piece->origin.z = Mixf(piece->landedOrigin.z, piece->ground + piece->rest, t);
    }

    // in its last moments on the ground it fades
    const uint32_t left = piece->landed ? CG_PIECE_LIFETIME - age : CG_PIECE_LIFETIME;
    const float fade = left < CG_PIECE_FADE ? (float) left / CG_PIECE_FADE : 1.f;

    for (int32_t j = 0; j < piece->numMembers; j++) {
      CGamePieceMember *member = &piece->members[j];

      member->e.id = member;
      Cg_PartPlace(member->axes, member->translation, piece->axes[0], piece->axes[1], piece->axes[2], piece->origin,
                   &member->e.origin, &member->e.angles);

      if (fade < 1.f) {
        member->e.color.w = fade;
        member->e.effects |= EF_BLEND | EF_NO_SHADOW;
      }

      cgi.AddEntity(cgi.view, &member->e);
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AddDebris(void) {

  const float dt = cgi.client->worldMsec / 1000.f;

  for (int32_t i = 0; i < CG_MAX_DEBRIS; i++) {
    CGameDebris *d = &debris[i];
    if (!d->e.model) {
      continue;
    }

    // it falls all the way to the ground, and lies there a while
    const uint32_t now = cgi.client->unclampedTime;
    if (d->landed ? now - d->landedTime > CG_DEBRIS_LIFETIME : now - d->time > CG_DEBRIS_FALL) {
      d->e.model = NULL;
      continue;
    }

    if (!d->landed) {
      Cg_FallThroughAir(&d->velocity, d->e.origin, CG_DEBRIS_DESCENT, dt);

      d->e.angles = Vec3_ClampEuler(Vec3_Fmaf(d->e.angles, dt, d->spin));

      const Vec3 end = Vec3_Fmaf(d->e.origin, dt, d->velocity);
      const CollisionTrace tr = cgi.Trace(d->e.origin, end, Box3f(.2f, .2f, .2f), NULL, CONTENTS_MASK_SOLID);

      d->e.origin = tr.end;
      d->landed = tr.fraction < 1.f || tr.startSolid;
      if (d->landed) {
        d->landedTime = now;
      }
    }

    cgi.AddEntity(cgi.view, &d->e);
  }
}

/**
 * @brief A crater in the ground at the origin, of the radius, in metres, that its thrown earth
 * reaches; its bowl is about a third of that. It is seen from the air long after the smoke has gone,
 * and fades after a few minutes.
 */
static void Cg_Crater(const Vec3 origin, float radius) {

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.crater[Randomi() % lengthof(cgameMedia.decals.crater)],
    .origin = origin,
    .radius = radius,
    .color = COLOR_RGB_WHITE,
    .lifetime = 120000 + Randomf() * 60000,
    .rotation = RandomRadian(),
  });
}

/**
 * @see cg_aces.h
 */
void Cg_Burst(const Vec3 origin) {

  const Vec3 center = Vec3_Add(origin, MakeVec3(0.f, 0.f, 2.f));

  Cg_AddLight(&(const CGameLight) {
    .origin = center,
    .radius = 40.f,
    .color = MakeVec3(1.f, .6f, .3f),
    .intensity = 3.f,
    .decay = 600,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosion,
    .origin = center,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 30),
    .size = 10.f,
    .sizeVelocity = 4.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(1.f, 1.f, 1.f),
  });

  // the shockwave races out along the ground, as the rocket's ring does, to the edge of the blast
  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosionRing02,
    .origin = Vec3_Add(origin, MakeVec3(0.f, 0.f, .5f)),
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosionRing02, 20),
    .size = 6.f,
    .sizeVelocity = 160.f,
    .sizeAcceleration = -160.f,
    .rotation = RandomRadian(),
    .dir = Vec3_Up(),
    .color = MakeVec3(.6f, .55f, .5f),
  });

  // and leaves a crater, seen from the air long after the smoke has gone
  Cg_Crater(origin, RandomRangef(9.f, 12.f));

  for (int32_t i = 0; i < 8; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, Vec3_RandomRange(-2.f, 2.f)),
      .velocity = MakeVec3(RandomRangef(-3.f, 3.f), RandomRangef(-3.f, 3.f), RandomRangef(4.f, 12.f)),
      .size = RandomRangef(3.f, 5.f),
      .sizeVelocity = 2.f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangef(3000.f, 5000.f),
      .color = MakeVec3(.25f, .22f, .18f),
      .lighting = 1.f,
    });
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = origin,
    .sample = cgameMedia.sounds.explosion,
  });
}

/**
 * @see cg_aces.h
 */
void Cg_Crash(const Vec3 origin) {

  const Vec3 center = Vec3_Add(origin, MakeVec3(0.f, 0.f, 1.f));

  Cg_AddLight(&(const CGameLight) {
    .origin = center,
    .radius = 25.f,
    .color = MakeVec3(1.f, .55f, .25f),
    .intensity = 2.f,
    .decay = 800,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosion,
    .origin = center,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 30),
    .size = 6.f,
    .sizeVelocity = 3.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(1.f, 1.f, 1.f),
  });

  Cg_Crater(origin, RandomRangef(5.f, 7.f));

  for (int32_t i = 0; i < 6; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, Vec3_RandomRange(-1.5f, 1.5f)),
      .velocity = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), RandomRangef(3.f, 8.f)),
      .size = RandomRangef(2.f, 3.5f),
      .sizeVelocity = 1.5f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangef(2500.f, 4000.f),
      .color = MakeVec3(.08f, .07f, .06f),
      .lighting = 1.f,
    });
  }

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = origin,
    .sample = cgameMedia.sounds.explosion,
  });
}
