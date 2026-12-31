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
 * @brief What breaks and falls: the parts shot or torn off an aircraft, and its wings, its tail, its
 * wheels and its propeller, which come away as pieces of their own, tumble, strike the ground, bounce
 * and skid along it, and lie where they come to rest, some of them burning; the bursts of bombs; and
 * the crashes of aircraft, which throw up fire and earth, leave craters, and burn.
 */

/**
 * @brief The most pieces that are in the air or lie on the ground at once, which a crash throws several
 * of at once, and which may fall for minutes; the most models in one; the speed, in metres per second,
 * at which a structure, and a part shed from it, falls steadily; how long, in milliseconds, one lies
 * where it came to rest, and how much of that it fades away in; and the longest anything falls: long
 * enough to fall to the ground from any height an aircraft flies at, at the slowest that anything
 * falls, so that only what falls where there is no ground beneath it is ever lost in the air.
 */
#define CG_MAX_PIECES 96
#define CG_PIECE_MEMBERS 12
#define CG_PIECE_DESCENT 30.f
#define CG_PART_DESCENT 20.f
#define CG_PIECE_LIFETIME 30000
#define CG_PART_LIFETIME 20000
#define CG_PIECE_FADE 3000
#define CG_PIECE_FALL 600000

/**
 * @brief A model of a piece, which it carries rigidly as it tumbles: the model's axes and where its
 * origin is, from the piece's middle, in the piece's axes.
 */
typedef struct {
  RenderEntity e;
  Vec3 axes[3];
  Vec3 translation;
} CGamePieceMember;

/**
 * @brief A piece of an aircraft, a structure with what is nested in it, or a part, as a fragment, which
 * moves as `Cg_MoveFragment` moves it: when it came away, when it came to rest, and how long it lies
 * there; and how long it burns, how fiercely, and when it next trails its flame and smoke, and throws
 * up dust where it strikes the ground.
 */
typedef struct {
  CGamePieceMember members[CG_PIECE_MEMBERS];
  int32_t numMembers;

  CGameFragment fragment;

  uint32_t time, restTime, lifetime;

  uint32_t burnTime, burnLength;
  uint32_t trailTime, dustTime;
} CGamePiece;

static CGamePiece pieces[CG_MAX_PIECES];
static int32_t nextPiece;

/**
 * @brief The most fires that burn on the ground at once, where crashes spilled their fuel.
 */
#define CG_MAX_FIRES 16

/**
 * @brief A fire of spilled fuel on the ground, where an aircraft crashed: where, how large, in metres,
 * when it began, how long it burns, in milliseconds, and when it next puffs its flames and smoke.
 */
typedef struct {
  Vec3 origin;
  float size;
  uint32_t time, lifetime, trailTime;
} CGameFire;

static CGameFire fires[CG_MAX_FIRES];
static int32_t nextFire;

/**
 * @brief The speed, in metres per second, of a crash of full violence, about 150 km/h, to which a crash's
 * fire, earth and wreckage are scaled, and the least and most of that scale.
 */
#define CG_CRASH_SPEED 42.f
#define CG_CRASH_SCALE_MIN .25f
#define CG_CRASH_SCALE_MAX 1.f

/**
 * @brief How far, in metres, below where an aircraft struck the ground is sought, under its fire; and
 * how long after our own crash, as we predicted it, in milliseconds, and how near it, in metres, the
 * server's of our wreck is the same one, which we saw as we struck.
 */
#define CG_CRASH_REACH 10.f
#define CG_CRASH_PREDICTED_MILLIS 1500
#define CG_CRASH_PREDICTED_DISTANCE 12.f

/**
 * @brief An airframe breaking up against the ground, and its fuel and wood burning, a loop: aces-data's
 * own, synthesized by its `scripts/aces/crash.py`.
 */
#define CG_CRASH_SAMPLE "aircraft/crash/crunch"
#define CG_FIRE_SAMPLE "aircraft/crash/fire"

/**
 * @brief An aircraft striking water: a body entering it, played half an octave down, for its weight.
 */
#define CG_SPLASH_SAMPLE "misc/water_in"

static SoundSample *crashSample, *fireSample, *splashSample;

/**
 * @brief An aircraft's meeting a tree, of recordings: a trunk struck, and the boughs and leaves of a crown, a few of each, one of which
 * is heard at random. See `sounds/aircraft/tree/SOURCES.md` in the game's data.
 */
#define CG_TREE_SAMPLES 3
static SoundSample *trunkSamples[CG_TREE_SAMPLES], *crownSamples[CG_TREE_SAMPLES];

/**
 * @brief The gain of a fire of spilled fuel, as it roars at its height, which dies down with it.
 */
#define CG_FIRE_GAIN .8f

/**
 * @brief Our own crash, as our prediction saw it, ahead of the server: whether it has been, when, where,
 * and what it scattered from our aircraft.
 */
static struct {
  bool predicted;
  uint32_t time;
  Vec3 origin;
  int32_t scattered;
} ownCrash;

/**
 * @see cg_aces.h
 */
void Cg_ClearDebris(void) {

  // the pieces shed on the last level hold its models, which are gone
  memset(pieces, 0, sizeof(pieces));
  nextPiece = 0;

  memset(fires, 0, sizeof(fires));
  nextFire = 0;

  memset(&ownCrash, 0, sizeof(ownCrash));
}

/**
 * @see cg_aces.h
 */
void Cg_LoadDebris(void) {

  crashSample = cgi.LoadSample(CG_CRASH_SAMPLE, ASSET_CONTEXT_SOUNDS);
  fireSample = cgi.LoadSample(CG_FIRE_SAMPLE, ASSET_CONTEXT_SOUNDS);
  splashSample = cgi.LoadSample(CG_SPLASH_SAMPLE, ASSET_CONTEXT_SOUNDS);

  for (int32_t i = 0; i < CG_TREE_SAMPLES; i++) {
    trunkSamples[i] = cgi.LoadSample(va("aircraft/tree/trunk-%d", i + 1), ASSET_CONTEXT_SOUNDS);
    crownSamples[i] = cgi.LoadSample(va("aircraft/tree/crown-%d", i + 1), ASSET_CONTEXT_SOUNDS);
  }
}

/**
 * @see cg_aces.h
 */
void Cg_TreeStruck(const Vec3 point, bool trunk, float speed) {

  SoundSample *sample = (trunk ? trunkSamples : crownSamples)[Randomu() % CG_TREE_SAMPLES];
  if (!sample) {
    return;
  }

  // a touch is quiet, and a fighter at speed through the crown of an oak is loud
  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = point,
    .sample = sample,
    .pitch = RandomRangef(.94f, 1.06f),
    .gain = Clampf(.35f + speed / 70.f, .4f, 1.f),
  });
}

/**
 * @see cg_aces.h
 */
float Cg_CrashScale(float speed) {
  return Clampf(speed / CG_CRASH_SPEED, CG_CRASH_SCALE_MIN, CG_CRASH_SCALE_MAX);
}

/**
 * @brief Traces a piece's point through the world.
 */
static CollisionTrace Cg_PieceTrace(const Vec3 start, const Vec3 end) {
  return cgi.Trace(start, end, Box3_Zero(), NULL, CONTENTS_MASK_SOLID);
}

/**
 * @return The next piece, emptied: the oldest, if every one is taken.
 */
static CGamePiece *Cg_AllocPiece(void) {

  CGamePiece *piece = &pieces[nextPiece];
  nextPiece = (nextPiece + 1) % CG_MAX_PIECES;

  memset(piece, 0, sizeof(*piece));

  piece->time = cgi.client->unclampedTime;
  piece->lifetime = CG_PIECE_LIFETIME;

  return piece;
}

/**
 * @return The box of the model that a piece lies on, which its rigging's wires reach out of.
 */
static Box3 Cg_PieceBounds(const RenderModel *model) {

  const RenderMeshModel *mesh = model->mesh;
  CGameSolid solid = { .bounds = model->bounds };

  for (int32_t i = 0; mesh && i < mesh->numFaces; i++) {
    const RenderMeshFace *face = &mesh->faces[i];

    for (int32_t j = 0; j + 2 < face->numElements; j += 3) {
      const uint32_t *e = &face->elements[j];
      Cg_SolidTriangle(&solid, face->vertexes[e[0]].position, face->vertexes[e[1]].position, face->vertexes[e[2]].position);
    }
  }

  return Cg_SolidBounds(&solid);
}

/**
 * @brief Readies the piece, whose members are placed about the pivot, in the axes: its fragment's box is
 * its members' models' box, whose middle it tumbles about, and from which its members are placed again.
 * It begins where that is, or short of it if that is in the world, as seen from `from`, which is not.
 */
static void Cg_ReadyPiece(CGamePiece *piece, const Vec3 from, const Vec3 pivot, const Vec3 axes[3], const Vec3 velocity,
                          const Vec3 spin, float descent) {

  Box3 bounds = Box3_Null();

  for (int32_t i = 0; i < piece->numMembers; i++) {
    const CGamePieceMember *member = &piece->members[i];

    Vec3 corners[8];
    Box3_ToPoints(Cg_PieceBounds(member->e.model), corners);

    for (size_t j = 0; j < lengthof(corners); j++) {
      const Vec3 c = corners[j];
      const Vec3 p = Vec3_Add(member->translation, Vec3_Add(Vec3_Add(Vec3_Scale(member->axes[0], c.x),
                                                                       Vec3_Scale(member->axes[1], c.y)),
                                                              Vec3_Scale(member->axes[2], c.z)));
      bounds = Box3_Append(bounds, p);
    }
  }

  if (bounds.mins.x > bounds.maxs.x) {
    bounds = Box3f(.2f, .2f, .2f);
  }

  const Vec3 middle = Box3_Center(bounds);

  for (int32_t i = 0; i < piece->numMembers; i++) {
    piece->members[i].translation = Vec3_Subtract(piece->members[i].translation, middle);
  }

  CGameFragment *f = &piece->fragment;

  f->bounds = MakeBox3(Vec3_Subtract(bounds.mins, middle), Vec3_Subtract(bounds.maxs, middle));
  memcpy(f->axes, axes, sizeof(f->axes));

  const Vec3 origin = Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(pivot, middle.x, axes[0]), middle.y, axes[1]), middle.z, axes[2]);
  const CollisionTrace tr = Cg_PieceTrace(from, origin);
  f->origin = tr.fraction < 1.f && !tr.startSolid ? Vec3_Fmaf(tr.end, .05f, tr.plane.normal) : origin;

  f->velocity = velocity;
  f->spin = spin;
  f->descent = descent;
}

/**
 * @see cg_aces.h
 */
void Cg_SeparatePiece(const CGameParts *parts, const RenderModel *const *models, int32_t owner, const RenderEntity *aircraft,
                      const CGameModelSkin *livery, const float deflections[CG_NUM_DEFLECTIONS], const float *rolls,
                      const Vec3 velocity, const Vec3 spin, uint32_t burn) {

  CGamePiece *piece = Cg_AllocPiece();

  const CGamePart *structure = &parts->parts[owner];

  Vec3 forward, right, up;
  Vec3_Vectors(aircraft->angles, &forward, &right, &up);

  const Vec3 axes[3] = { forward, Vec3_Negate(right), up };

  const Vec3 pivot = Vec3_Fmaf(Vec3_Fmaf(Vec3_Fmaf(aircraft->origin, structure->pivot.x, axes[0]), structure->pivot.y, axes[1]),
                               structure->pivot.z, axes[2]);

  for (int32_t i = 0; i < parts->numParts && piece->numMembers < CG_PIECE_MEMBERS; i++) {
    if (!models[i] || Cg_PartOwner(parts, i) != owner) {
      continue;
    }

    CGamePieceMember *member = &piece->members[piece->numMembers++];

    member->e = *aircraft;
    member->e.parent = NULL; // it is no part of the aircraft's entry, which is gone with the frame
    member->e.model = models[i];
    member->e.effects &= ~EF_SELF;
    Cg_ApplyModelSkin(livery, &member->e);

    Cg_PartFrame(parts, i, deflections, rolls, member->axes, &member->translation);
    member->translation = Vec3_Subtract(member->translation, structure->pivot);
  }

  Cg_ReadyPiece(piece, aircraft->origin, pivot, axes, velocity, spin, CG_PIECE_DESCENT);

  piece->burnTime = burn ? piece->time + burn : 0;
  piece->burnLength = burn;
}

/**
 * @see cg_aces.h
 */
void Cg_ThrowParts(const RenderEntity *parts, int32_t count, const Vec3 from, const Vec3 velocity, const Vec3 spin, uint32_t burn) {

  if (count <= 0) {
    return;
  }

  CGamePiece *piece = Cg_AllocPiece();

  // the first part's pose is the piece's, and each other's is placed from it
  Vec3 forward, right, up;
  Vec3_Vectors(parts[0].angles, &forward, &right, &up);

  const Vec3 axes[3] = { forward, Vec3_Negate(right), up };

  for (int32_t i = 0; i < count && piece->numMembers < CG_PIECE_MEMBERS; i++) {
    if (!parts[i].model) {
      continue;
    }

    CGamePieceMember *member = &piece->members[piece->numMembers++];

    member->e = parts[i];
    member->e.parent = NULL; // see Cg_SeparatePiece
    member->e.effects &= ~EF_SELF;

    Vec3 f, r, u;
    Vec3_Vectors(parts[i].angles, &f, &r, &u);
    const Vec3 l = Vec3_Negate(r);

    // its axes and its place, in the first's
    for (int32_t j = 0; j < 3; j++) {
      const Vec3 a = j == 0 ? f : j == 1 ? l : u;
      member->axes[j] = MakeVec3(Vec3_Dot(a, axes[0]), Vec3_Dot(a, axes[1]), Vec3_Dot(a, axes[2]));
    }

    const Vec3 d = Vec3_Subtract(parts[i].origin, parts[0].origin);
    member->translation = MakeVec3(Vec3_Dot(d, axes[0]), Vec3_Dot(d, axes[1]), Vec3_Dot(d, axes[2]));
  }

  if (!piece->numMembers) {
    return;
  }

  Cg_ReadyPiece(piece, from, parts[0].origin, axes, velocity, spin, CG_PART_DESCENT);

  piece->lifetime = CG_PART_LIFETIME;
  piece->burnTime = burn ? piece->time + burn : 0;
  piece->burnLength = burn;
}

/**
 * @see cg_aces.h
 */
void Cg_ShedPart(const RenderEntity *part, const Vec3 velocity) {

  const Vec3 kick = MakeVec3(RandomRangef(-3.f, 3.f), RandomRangef(-3.f, 3.f), RandomRangef(1.f, 4.f));
  const Vec3 spin = Vec3_RandomRange(-6.f, 6.f);

  Cg_ThrowParts(part, 1, part->origin, Vec3_Add(velocity, kick), spin, 0);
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
 * @brief Dust and clods of earth where a piece strikes the ground, as hard as it struck it.
 */
static void Cg_PieceDust(const Vec3 point, float speed) {

  const float k = Clampf(speed / 10.f, .3f, 1.5f);

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.puffCloud,
    .origin = Vec3_Add(point, MakeVec3(0.f, 0.f, .3f)),
    .velocity = MakeVec3(RandomRangef(-.5f, .5f), RandomRangef(-.5f, .5f), RandomRangef(.3f, 1.f)),
    .friction = 1.f,
    .size = RandomRangef(1.f, 1.8f) * k,
    .sizeVelocity = 1.5f * k,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.3f, .3f),
    .lifetime = RandomRangeu(1500, 2500),
    .color = MakeVec3(.42f, .36f, .27f),
    .lighting = 1.f,
  });

  for (int32_t i = 0; i < (int32_t) (4 * k); i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = Vec3_Add(point, MakeVec3(0.f, 0.f, .1f)),
      .velocity = MakeVec3(RandomRangef(-2.f, 2.f) * k, RandomRangef(-2.f, 2.f) * k, RandomRangef(2.f, 5.f) * k),
      .acceleration.z = -PM_GRAVITY,
      .size = RandomRangef(.06f, .14f),
      .lifetime = RandomRangeu(500, 900),
      .color = MakeVec3(.22f, .18f, .13f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }
}

/**
 * @brief The flame and the smoke of a burning piece, or a fire, at the point, as fierce as `heat`, from
 * 0 to 1, over `size` metres.
 */
static void Cg_Flames(const Vec3 point, float heat, float size, bool light) {

  if (heat <= 0.f) {
    return;
  }

  if (light) {
    Cg_AddLight(&(const CGameLight) {
      .origin = Vec3_Add(point, MakeVec3(0.f, 0.f, 1.f)),
      .radius = 6.f + 10.f * size * heat,
      .color = MakeVec3(1.f, .55f, .25f),
      .intensity = 1.5f * heat,
      .decay = 160,
    });
  }

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.flame,
    .origin = Vec3_Add(point, Vec3_RandomRange(-.5f * size, .5f * size)),
    .velocity = MakeVec3(RandomRangef(-.4f, .4f), RandomRangef(-.4f, .4f), RandomRangef(1.5f, 3.5f)),
    .lifetime = RandomRangeu(300, 600),
    .size = RandomRangef(.8f, 1.6f) * Maxf(size, .5f) * (.5f + .5f * heat),
    .sizeVelocity = -.8f,
    .rotation = RandomRadian(),
    .color = ColorHSV(RandomRangef(15.f, 45.f), 1.f, 1.f).vec3,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(point, MakeVec3(RandomRangef(-.3f, .3f) * size, RandomRangef(-.3f, .3f) * size, .5f * size + .5f)),
    .velocity = MakeVec3(RandomRangef(-.5f, .5f), RandomRangef(-.5f, .5f), RandomRangef(2.f, 4.f)),
    .size = RandomRangef(1.f, 2.f) * Maxf(size, .6f),
    .sizeVelocity = 1.2f + .6f * size,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.3f, .3f),
    .lifetime = RandomRangeu(3500, 6000),
    .color = MakeVec3(.07f, .06f, .05f),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });
}

/**
 * @brief Burns a piece that was set alight: its flame and black smoke trail from it, in the air and
 * where it lies, dying down over its last seconds.
 */
static void Cg_BurnPiece(CGamePiece *piece, uint32_t now) {

  if (!piece->burnTime || now >= piece->burnTime) {
    return;
  }

  if (!Cg_TrailDue(&piece->trailTime, 45)) {
    return;
  }

  const CGameFragment *f = &piece->fragment;
  const float left = (piece->burnTime - now) / 2000.f;
  const float heat = Clampf01(left);
  const float size = Clampf(Box3_Radius(f->bounds) * .5f, .4f, 1.5f);

  // anywhere along it, as it burns from end to end
  const Vec3 c = MakeVec3(RandomRangef(f->bounds.mins.x, f->bounds.maxs.x), RandomRangef(f->bounds.mins.y, f->bounds.maxs.y),
                          RandomRangef(f->bounds.mins.z, f->bounds.maxs.z));
  const Vec3 point = Vec3_Add(f->origin, Vec3_Add(Vec3_Add(Vec3_Scale(f->axes[0], c.x), Vec3_Scale(f->axes[1], c.y)),
                                                  Vec3_Scale(f->axes[2], c.z)));

  Cg_Flames(point, heat, size, Randomf() < .3f);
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

    CGameFragment *f = &piece->fragment;

    // it falls all the way to the ground, however high it came apart, and lies there a while; only one
    // with no ground beneath it is lost in the air
    if (piece->restTime ? now - piece->restTime > piece->lifetime : now - piece->time > CG_PIECE_FALL) {
      piece->numMembers = 0;
      continue;
    }

    Cg_MoveFragment(f, Cg_WindAt(f->origin), dt, Cg_PieceTrace);

    if (f->resting && !piece->restTime) {
      piece->restTime = now ?: 1;
    }

    // it throws up dust where it strikes the ground, and bounces on
    if (f->impactSpeed > 3.f && now - piece->dustTime > 120) {
      piece->dustTime = now;
      Cg_PieceDust(f->impact, f->impactSpeed);
    }

    Cg_BurnPiece(piece, now);

    // what burned is charred, the more the longer it burned
    float shade = 1.f;
    if (piece->burnLength) {
      const uint32_t burned = (now < piece->burnTime ? now : piece->burnTime) - piece->time;
      shade = 1.f - .7f * Clampf01((float) burned / piece->burnLength);
    }

    // in its last moments on the ground it fades
    const uint32_t lain = piece->restTime ? now - piece->restTime : 0;
    const uint32_t left = lain < piece->lifetime ? piece->lifetime - lain : 0;
    const float fade = left < CG_PIECE_FADE ? (float) left / CG_PIECE_FADE : 1.f;

    for (int32_t j = 0; j < piece->numMembers; j++) {
      CGamePieceMember *member = &piece->members[j];

      member->e.id = member;
      Cg_PartPlace(member->axes, member->translation, f->axes[0], f->axes[1], f->axes[2], f->origin,
                   &member->e.origin, &member->e.angles);

      member->e.color = MakeVec4(shade, shade, shade, fade);
      if (fade < 1.f) {
        member->e.effects |= EF_BLEND | EF_NO_SHADOW;
      }

      // not on the piece's own effects, which last as it does, and the eye may come near again
      RenderEntity *added = cgi.AddEntity(cgi.view, &member->e);
      if (added && Cg_BeyondShadows(member->e.origin)) {
        added->effects |= EF_NO_SHADOW;
      }
    }
  }
}

/**
 * @brief Lights a fire of spilled fuel on the ground at the point, as large as the crash was violent.
 */
static void Cg_AddFire(const Vec3 origin, float k) {

  CGameFire *fire = &fires[nextFire];
  nextFire = (nextFire + 1) % CG_MAX_FIRES;

  *fire = (CGameFire) {
    .origin = origin,
    .size = Clampf(1.f + 1.5f * k, 1.f, 3.f),
    .time = cgi.client->unclampedTime,
    .lifetime = (uint32_t) (RandomRangef(12000.f, 20000.f) * Clampf(k, .5f, 1.5f)),
  };
}

/**
 * @see cg_aces.h
 */
void Cg_AddFires(void) {

  const uint32_t now = cgi.client->unclampedTime;

  for (int32_t i = 0; i < CG_MAX_FIRES; i++) {
    CGameFire *fire = &fires[i];
    if (!fire->lifetime) {
      continue;
    }

    const uint32_t age = now - fire->time;
    if (age > fire->lifetime) {
      fire->lifetime = 0;
      continue;
    }

    // it roars up, and dies down over its last third
    const float life = (float) age / fire->lifetime;
    const float heat = life < .67f ? 1.f : (1.f - life) / .33f;

    // a gain of none is the sound system's whole gain: a fire too low to be heard is not played
    const float gain = CG_FIRE_GAIN * heat * Clampf(fire->size / 2.5f, .5f, 1.f);
    if (fireSample && gain > .01f) {
      Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
        .sample = fireSample,
        .origin = fire->origin,
        .entity = fire,
        .flags = S_PLAY_LOOP | S_PLAY_FRAME,
        .gain = gain,
      });
    }

    if (!Cg_TrailDue(&fire->trailTime, 50)) {
      continue;
    }

    const Vec3 point = Vec3_Add(fire->origin, MakeVec3(RandomRangef(-1.f, 1.f) * fire->size, RandomRangef(-1.f, 1.f) * fire->size, .3f));
    Cg_Flames(point, heat, fire->size * .6f, Randomf() < .5f);
  }
}

/**
 * @brief Finds the ground where an aircraft struck, below where it was, within CG_CRASH_REACH.
 * @return True if there was ground there, its point in `ground` and its normal in `normal`.
 */
static bool Cg_CrashGround(const Vec3 origin, Vec3 *ground, Vec3 *normal) {

  const CollisionTrace tr = cgi.Trace(origin, Vec3_Fmaf(origin, -CG_CRASH_REACH, Vec3_Up()), Box3_Zero(), NULL, CONTENTS_MASK_SOLID);

  if (tr.startSolid || tr.fraction == 1.f) {
    return false;
  }

  *ground = tr.end;
  *normal = tr.plane.normal;
  return true;
}

/**
 * @return True if the crash at the origin is in water, whose surface it struck, beneath it or about
 * it, is then `surface`: water that it is in, or that lies beneath it before the ground does, as it
 * does where an aircraft's wheels or wingtip struck it, its middle still above it.
 */
static bool Cg_CrashWater(const Vec3 origin, Vec3 *surface) {

  // sought from above, so that the surface of water that it is already in is found
  const Vec3 above = Vec3_Fmaf(origin, CG_CRASH_REACH, Vec3_Up());
  const Vec3 below = Vec3_Fmaf(origin, -CG_CRASH_REACH, Vec3_Up());

  const CollisionTrace tr = cgi.Trace(above, below, Box3_Zero(), NULL, CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);

  if (tr.startSolid || tr.fraction == 1.f || !(tr.contents & CONTENTS_MASK_LIQUID)) {
    return false;
  }

  *surface = tr.end;
  return true;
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
void Cg_Burst(const Vec3 origin, float scale, bool earth) {

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = origin,
    .sample = cgameMedia.sounds.explosion,
  });

  if (!earth) {
    Cg_WaterSpray(origin, scale);
    return;
  }

  const Vec3 center = Vec3_Add(origin, MakeVec3(0.f, 0.f, 2.f * scale));

  Cg_AddLight(&(const CGameLight) {
    .origin = center,
    .radius = 40.f * scale,
    .color = MakeVec3(1.f, .6f, .3f),
    .intensity = 3.f,
    .decay = 600,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosion,
    .origin = center,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 30),
    .size = 10.f * scale,
    .sizeVelocity = 4.f * scale,
    .rotation = RandomRadian(),
    .color = MakeVec3(1.f, 1.f, 1.f),
  });

  // the shockwave races out along the ground, as the rocket's ring does, to the edge of the blast
  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosionRing02,
    .origin = Vec3_Add(origin, MakeVec3(0.f, 0.f, .5f)),
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosionRing02, 20),
    .size = 6.f * scale,
    .sizeVelocity = 160.f * scale,
    .sizeAcceleration = -160.f * scale,
    .rotation = RandomRadian(),
    .dir = Vec3_Up(),
    .color = MakeVec3(.6f, .55f, .5f),
  });

  // and leaves a crater, seen from the air long after the smoke has gone
  Cg_Crater(origin, RandomRangef(9.f, 12.f) * scale);

  // a larger bomb throws more of it, and higher
  const int32_t puffs = (int32_t) lroundf(8.f * scale);

  for (int32_t i = 0; i < puffs; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, Vec3_RandomRange(-2.f * scale, 2.f * scale)),
      .velocity = Vec3_Scale(MakeVec3(RandomRangef(-3.f, 3.f), RandomRangef(-3.f, 3.f), RandomRangef(4.f, 12.f)), scale),
      .size = RandomRangef(3.f, 5.f) * scale,
      .sizeVelocity = 2.f * scale,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangef(3000.f, 5000.f),
      .color = MakeVec3(.4f, .36f, .31f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }
}

/**
 * @see cg_aces.h
 */
void Cg_BlastFlash(const Vec3 middle, float radius, uint32_t decay) {

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = middle,
    .sample = cgameMedia.sounds.explosion,
  });

  Cg_AddLight(&(const CGameLight) {
    .origin = middle,
    .radius = radius,
    .color = MakeVec3(1.f, .6f, .3f),
    .intensity = 3.f,
    .decay = decay,
  });
}

/**
 * @see cg_aces.h
 */
void Cg_HangarDestroyed(const Vec3 middle, float halfX, float halfY) {

  // a hangar of 30 by 23 m is 1.3, and the bombers' of 45 by 52 m is 2.1
  const float k = Clampf(sqrtf(halfX * halfY) / 12.f, 1.f, 3.f);

  Cg_BlastFlash(middle, 70.f * k, 1200);

  // fireballs, over the whole of its footprint, and above it: each is dim, as they lie over one another, and their light adds
  for (int32_t i = 0; i < 5 + (int32_t) (4.f * k); i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.explosion,
      .origin = Vec3_Add(middle, MakeVec3(RandomRangef(-.8f, .8f) * halfX, RandomRangef(-.8f, .8f) * halfY, RandomRangef(-2.f, 3.f))),
      .velocity = MakeVec3(0.f, 0.f, RandomRangef(2.f, 8.f)),
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, RandomRangef(16.f, 28.f)),
      .size = RandomRangef(8.f, 13.f) * k,
      .sizeVelocity = RandomRangef(4.f, 8.f),
      .rotation = RandomRadian(),
      .color = MakeVec3(.5f, .3f, .16f),
    });
  }

  // its shock races out along the ground, to a little beyond its walls
  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosionRing02,
    .origin = Vec3_Add(middle, MakeVec3(0.f, 0.f, -2.5f)),
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosionRing02, 20),
    .size = 10.f * k,
    .sizeVelocity = 220.f * k,
    .sizeAcceleration = -220.f * k,
    .rotation = RandomRadian(),
    .dir = Vec3_Up(),
    .color = MakeVec3(.6f, .55f, .5f),
  });

  // its timbers and the scraps of its roof, thrown up and out, to fall back across the field
  for (int32_t i = 0; i < 30 + (int32_t) (30.f * k); i++) {
    const bool canvas = Randomf() < .3f;
    const Vec3 out = MakeVec3(RandomRangef(-1.f, 1.f) * halfX, RandomRangef(-1.f, 1.f) * halfY, 0.f);

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = Vec3_Add(middle, Vec3_Scale(out, .6f)),
      .velocity = Vec3_Add(Vec3_Scale(out, RandomRangef(.5f, 1.4f)), MakeVec3(0.f, 0.f, RandomRangef(14.f, 34.f))),
      .acceleration.z = -PM_GRAVITY,
      .friction = canvas ? 1.5f : .15f,
      .size = canvas ? RandomRangef(.5f, 1.4f) : RandomRangef(.3f, 1.1f),
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-5.f, 5.f),
      .lifetime = RandomRangeu(2000, 4500),
      .color = canvas ? MakeVec3(.5f, .45f, .33f) : MakeVec3(.28f, .2f, .13f),
      .lighting = 1.f,
    });
  }

  // dust, and the first of its black smoke, which a burning ruin goes on making
  for (int32_t i = 0; i < 8 + (int32_t) (8.f * k); i++) {
    const bool smoke = i & 1;

    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(middle, MakeVec3(RandomRangef(-.7f, .7f) * halfX, RandomRangef(-.7f, .7f) * halfY, RandomRangef(-2.f, 2.f))),
      .velocity = MakeVec3(RandomRangef(-4.f, 4.f), RandomRangef(-4.f, 4.f), smoke ? RandomRangef(8.f, 18.f) : RandomRangef(3.f, 8.f)),
      .friction = 1.f,
      .size = RandomRangef(8.f, 14.f) * k,
      .sizeVelocity = smoke ? 3.f * k : 5.f * k,
      .sizeAcceleration = -.1f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.2f, .2f),
      .lifetime = RandomRangeu(smoke ? 9000 : 5000, smoke ? 14000 : 8000),
      .color = smoke ? MakeVec3(.05f, .045f, .04f) : MakeVec3(.3f, .27f, .22f),
      .endColor = smoke ? Vec3_One() : Vec3_Zero(),
      .lighting = smoke ? 0.f : 1.f,
      .flags = smoke ? SPRITE_DARKEN : 0,
    });
  }
}

/**
 * @brief The fireball of a crash: its fuel goes up at once, in a flash, and the burning spray of it is
 * flung on along the way the aircraft was going.
 */
static void Cg_CrashFireball(const Vec3 point, const Vec3 up, const Vec3 heading, float k) {

  const Vec3 center = Vec3_Fmaf(point, 1.f + k, up);

  Cg_AddLight(&(const CGameLight) {
    .origin = Vec3_Fmaf(center, 2.f, up),
    .radius = 20.f + 30.f * k,
    .color = MakeVec3(1.f, .55f, .25f),
    .intensity = 3.f,
    .decay = 1200,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.flash,
    .origin = center,
    .lifetime = 150,
    .size = 8.f + 8.f * k,
    .sizeVelocity = 40.f * k,
    .color = MakeVec3(1.f, .8f, .55f),
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosion,
    .origin = center,
    .velocity = Vec3_Scale(up, 2.f),
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 26),
    .size = 5.f + 5.f * k,
    .sizeVelocity = 4.f * k,
    .rotation = RandomRadian(),
    .color = MakeVec3(1.f, 1.f, 1.f),
  });

  // the burning spray of its fuel, flung on along its way, and rolling up
  const int32_t sprays = 2 + (int32_t) (4.f * k);
  for (int32_t i = 0; i < sprays; i++) {
    const Vec3 velocity = Vec3_Add(Vec3_Scale(heading, RandomRangef(4.f, 14.f) * k),
                                   Vec3_Add(Vec3_Scale(up, RandomRangef(2.f, 6.f)), Vec3_RandomRange(-3.f, 3.f)));
    Cg_AddWindSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.explosion,
      .origin = Vec3_Add(center, Vec3_RandomRange(-1.f, 1.f)),
      .velocity = velocity,
      .friction = 1.f,
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, RandomRangef(20.f, 30.f)),
      .size = RandomRangef(3.f, 5.5f) * Maxf(k, .5f),
      .sizeVelocity = 2.f * k,
      .rotation = RandomRadian(),
      .color = MakeVec3(1.f, 1.f, 1.f),
    });
  }

  for (int32_t i = 0; i < 4 + (int32_t) (6.f * k); i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.flame,
      .origin = Vec3_Add(center, Vec3_RandomRange(-1.5f, 1.5f)),
      .velocity = Vec3_Add(Vec3_Scale(heading, RandomRangef(2.f, 10.f) * k), Vec3_Scale(up, RandomRangef(1.f, 5.f))),
      .friction = 1.5f,
      .lifetime = RandomRangeu(500, 1100),
      .size = RandomRangef(1.5f, 3.f) * Maxf(k, .5f),
      .sizeVelocity = -1.f,
      .rotation = RandomRadian(),
      .color = ColorHSV(RandomRangef(15.f, 40.f), 1.f, 1.f).vec3,
    });
  }

  // its black smoke, rolling up from the burning fuel
  for (int32_t i = 0; i < 5 + (int32_t) (6.f * k); i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, Vec3_RandomRange(-2.f, 2.f)),
      .velocity = Vec3_Add(Vec3_Scale(heading, RandomRangef(0.f, 4.f) * k), MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), RandomRangef(3.f, 9.f))),
      .friction = .5f,
      .size = RandomRangef(2.5f, 4.f) * Maxf(k, .6f),
      .sizeVelocity = 1.5f * Maxf(k, .6f),
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangeu(3500, 6500),
      .color = MakeVec3(.06f, .055f, .05f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }
}

/**
 * @brief The water that an aircraft throws up, as violently as it struck: a plume of spray, rising some
 * 10 to 20 m and falling back; a sheet of it flung on along its way, and out to either side; droplets
 * that fall back to the surface; foam spreading out on the surface in rings; and a mist that hangs over
 * it, and drifts.
 */
static void Cg_CrashSplash(const Vec3 point, const Vec3 heading, float k) {

  // a gentle ditching still throws up a plume, a violent one twice as much
  const float w = .5f + .5f * k;

  const Vec3 spray = CG_SPRAY_COLOR;

  // the plume, which falls back
  for (int32_t i = 0; i < (int32_t) (36.f * w); i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.puffCloud,
      .origin = Vec3_Add(point, MakeVec3(RandomRangef(-2.f, 2.f) * w, RandomRangef(-2.f, 2.f) * w, RandomRangef(0.f, 1.f))),
      .velocity = Vec3_Fmaf(MakeVec3(RandomRangef(-2.5f, 2.5f), RandomRangef(-2.5f, 2.5f), RandomRangef(8.f, 20.f) * w),
                            RandomRangef(0.f, 6.f) * k, heading),
      .acceleration.z = -PM_GRAVITY,
      .size = RandomRangef(2.5f, 4.5f) * w,
      .sizeVelocity = 2.f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.5f, .5f),
      .lifetime = RandomRangeu(1800, 3000),
      .color = spray,
      .endColor = spray,
      .lighting = 1.f,
      .opacity = CG_SPRAY_OPACITY,
      .flags = SPRITE_BLEND,
    });
  }

  // the sheet, flung on along its way, and out to either side; all about it, if it struck straight down
  const bool along = Vec3_Length(heading) > 0.f;
  const float bearing = along ? atan2f(heading.y, heading.x) : RandomRadian();
  const float fan = along ? Radians(75.f) : (float) M_PI;

  for (int32_t i = 0; i < (int32_t) (30.f * w); i++) {
    const float yaw = bearing + RandomRangef(-fan, fan);
    const Vec3 out = MakeVec3(cosf(yaw), sinf(yaw), 0.f);

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.puffCloud,
      .origin = Vec3_Fmaf(Vec3_Add(point, MakeVec3(0.f, 0.f, .5f)), RandomRangef(0.f, 2.f), out),
      .velocity = Vec3_Fmaf(MakeVec3(0.f, 0.f, RandomRangef(4.f, 10.f) * w), RandomRangef(6.f, 16.f) * w, out),
      .acceleration.z = -PM_GRAVITY,
      .friction = 1.f,
      .size = RandomRangef(1.5f, 3.f) * w,
      .sizeVelocity = 2.5f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-1.f, 1.f),
      .lifetime = RandomRangeu(1400, 2200),
      .color = spray,
      .endColor = spray,
      .lighting = 1.f,
      .opacity = CG_SPRAY_OPACITY,
      .flags = SPRITE_BLEND,
    });
  }

  // the droplets, each until it falls back to the surface
  for (int32_t i = 0; i < (int32_t) (80.f * w); i++) {
    const float yaw = bearing + RandomRangef(-fan, fan) * RandomRangef(.3f, 1.f);
    const float rise = RandomRangef(6.f, 20.f) * w;

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = Vec3_Add(point, MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), .3f)),
      .velocity = Vec3_Fmaf(MakeVec3(0.f, 0.f, rise), RandomRangef(2.f, 14.f) * w, MakeVec3(cosf(yaw), sinf(yaw), 0.f)),
      .acceleration.z = -PM_GRAVITY,
      .size = RandomRangef(.15f, .35f),
      .lifetime = (uint32_t) (2000.f * rise / PM_GRAVITY),
      .color = spray,
      .endColor = spray,
      .lighting = 1.f,
      .opacity = 1.f,
      .endOpacity = .6f,
      .flags = SPRITE_BLEND,
    });
  }

  // the foam, spreading out on the surface in rings, and lying where it struck
  const Vec3 surface = Vec3_Add(point, MakeVec3(0.f, 0.f, .1f));

  for (int32_t i = 0; i < 2; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = i ? cgameMedia.sprites.waterRing2 : cgameMedia.sprites.waterRing,
      .origin = surface,
      .dir = Vec3_Up(),
      .size = 4.f * w,
      .sizeVelocity = (i ? 7.f : 12.f) * w,
      .sizeAcceleration = (i ? -2.f : -4.f) * w,
      .rotation = RandomRadian(),
      .lifetime = i ? 3200 : 2400,
      .color = Vec3_Scale(spray, .5f),
      .lighting = 1.f,
      .flags = SPRITE_SURFACE,
    });
  }

  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.waterCircle,
    .origin = surface,
    .dir = Vec3_Up(),
    .size = 9.f * w,
    .sizeVelocity = 2.f * w,
    .rotation = RandomRadian(),
    .lifetime = 5000,
    .color = Vec3_Scale(spray, .35f),
    .lighting = 1.f,
    .flags = SPRITE_SURFACE,
  });

  // the mist that hangs over it, and drifts
  for (int32_t i = 0; i < 8; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.puffCloud,
      .origin = Vec3_Add(point, MakeVec3(RandomRangef(-4.f, 4.f) * w, RandomRangef(-4.f, 4.f) * w, RandomRangef(2.f, 6.f) * w)),
      .velocity = MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), RandomRangef(.5f, 2.f)),
      .friction = .5f,
      .size = RandomRangef(7.f, 11.f) * w,
      .sizeVelocity = 1.5f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.2f, .2f),
      .lifetime = RandomRangeu(4000, 7000),
      .color = spray,
      .endColor = spray,
      .lighting = 1.f,
      .opacity = .3f,
      .flags = SPRITE_BLEND,
    });
  }
}

/**
 * @brief The splinters of its wood and the scraps of its fabric, and sparks from its engine, flung out
 * along its way as it breaks up.
 */
static void Cg_CrashSplinters(const Vec3 point, const Vec3 up, const Vec3 heading, const Vec3 velocity, float k) {

  const Vec3 center = Vec3_Fmaf(point, 1.f, up);

  for (int32_t i = 0; i < 12 + (int32_t) (30.f * k); i++) {
    const bool fabric = Randomf() < .35f;
    const Vec3 color = fabric ? MakeVec3(.78f, .72f, .58f) : MakeVec3(.35f, .25f, .16f);

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = Vec3_Add(center, Vec3_RandomRange(-1.f, 1.f)),
      .velocity = Vec3_Add(Vec3_Scale(velocity, RandomRangef(.1f, .5f)),
                           Vec3_Add(Vec3_Scale(Vec3_RandomDir(), RandomRangef(4.f, 14.f) * k), Vec3_Scale(up, RandomRangef(3.f, 10.f) * k))),
      .acceleration.z = -PM_GRAVITY,
      .friction = fabric ? 2.f : .3f,
      .size = RandomRangef(.08f, fabric ? .3f : .2f),
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-6.f, 6.f),
      .lifetime = RandomRangeu(1200, 2600),
      .color = color,
      .lighting = 1.f,
    });
  }

  for (int32_t i = 0; i < 4 + (int32_t) (8.f * k); i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.spark,
      .origin = center,
      .velocity = Vec3_Add(Vec3_Scale(heading, RandomRangef(4.f, 12.f) * k), Vec3_Scale(Vec3_RandomDir(), RandomRangef(3.f, 10.f))),
      .acceleration.z = -PM_GRAVITY,
      .lifetime = RandomRangeu(300, 700),
      .size = RandomRangef(.15f, .3f),
      .color = MakeVec3(1.f, .7f, .35f),
    });
  }
}

/**
 * @brief The earth that a crash throws up: a fountain and clods of it, flung on along the way the
 * aircraft was going, the shock of it racing out along the ground, and a cloud of dust that hangs and
 * drifts.
 */
static void Cg_CrashEarth(const Vec3 point, const Vec3 up, const Vec3 heading, float k) {

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosionRing02,
    .origin = Vec3_Fmaf(point, .4f, up),
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosionRing02, 20),
    .size = 4.f,
    .sizeVelocity = 70.f * k,
    .sizeAcceleration = -70.f * k,
    .rotation = RandomRadian(),
    .dir = up,
    .color = MakeVec3(.55f, .5f, .42f),
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.poof01,
    .origin = Vec3_Fmaf(point, 1.f + k, up),
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.poof01, 24),
    .size = 6.f + 6.f * k,
    .sizeVelocity = 3.f * k,
    .rotation = RandomRadian(),
    .color = MakeVec3(.5f, .43f, .33f),
    .lighting = 1.f,
  });

  // the fountain of earth, which falls back
  for (int32_t i = 0; i < 6 + (int32_t) (14.f * k); i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(Vec3_Fmaf(point, .5f, up), Vec3_RandomRange(-1.f, 1.f)),
      .velocity = Vec3_Add(Vec3_Scale(heading, RandomRangef(2.f, 12.f) * k),
                           Vec3_Add(Vec3_Scale(up, RandomRangef(5.f, 16.f) * k), Vec3_RandomRange(-3.f * k, 3.f * k))),
      .acceleration = MakeVec3(0.f, 0.f, -PM_GRAVITY),
      .size = RandomRangef(.8f, 1.6f) * Maxf(k, .5f),
      .sizeVelocity = .6f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-1.f, 1.f),
      .lifetime = RandomRangeu(1400, 2600),
      .color = MakeVec3(.3f, .25f, .2f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }

  // its clods
  for (int32_t i = 0; i < 10 + (int32_t) (24.f * k); i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = Vec3_Add(Vec3_Fmaf(point, .3f, up), Vec3_RandomRange(-1.5f, 1.5f)),
      .velocity = Vec3_Add(Vec3_Scale(heading, RandomRangef(3.f, 18.f) * k),
                           Vec3_Add(Vec3_Scale(up, RandomRangef(4.f, 14.f) * k), Vec3_RandomRange(-4.f * k, 4.f * k))),
      .acceleration.z = -PM_GRAVITY,
      .size = RandomRangef(.1f, .3f),
      .lifetime = RandomRangeu(900, 1800),
      .color = MakeVec3(.2f, .16f, .11f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }

  // the dust that hangs over it, and drifts on the wind
  for (int32_t i = 0; i < 4 + (int32_t) (6.f * k); i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.puffCloud,
      .origin = Vec3_Add(Vec3_Fmaf(point, 1.f, up), MakeVec3(RandomRangef(-3.f, 3.f) * k, RandomRangef(-3.f, 3.f) * k, 0.f)),
      .velocity = Vec3_Add(Vec3_Scale(heading, RandomRangef(1.f, 5.f) * k), MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), RandomRangef(.5f, 2.f))),
      .friction = .7f,
      .size = RandomRangef(3.f, 5.f) * Maxf(k, .5f),
      .sizeVelocity = 1.5f * k,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.2f, .2f),
      .lifetime = RandomRangeu(4000, 7000),
      .color = MakeVec3(.45f, .39f, .3f),
      .lighting = 1.f,
    });
  }

  Cg_Crater(point, RandomRangef(3.f, 4.f) + 3.f * k);
}

/**
 * @see cg_aces.h
 */
bool Cg_Crash(const Vec3 origin, const Vec3 velocity) {

  const float speed = Vec3_Length(velocity);
  const float k = Cg_CrashScale(speed);

  // the way it was going, along the ground, which its fire and earth are flung along
  Vec3 heading = MakeVec3(velocity.x, velocity.y, 0.f);
  heading = Vec3_Length(heading) > 1.f ? Vec3_Normalize(heading) : Vec3_Zero();

  Vec3 ground, normal;
  const bool landed = Cg_CrashGround(origin, &ground, &normal);

  // in water, it throws up the water where it struck its surface, and nothing burns, and no earth is
  // thrown
  Vec3 surface;
  const bool wet = Cg_CrashWater(origin, &surface);

  const Vec3 point = wet ? surface : landed ? ground : origin;
  const Vec3 up = landed && !wet ? normal : Vec3_Up();

  // slowly, it breaks up and throws dust and no more: the fuel burns only where the tank is crushed
  const bool burns = speed >= PM_CRASH_BURN_SPEED;

  if (wet) {
    Cg_CrashSplash(point, heading, k);
  } else if (burns) {
    Cg_CrashFireball(point, up, heading, k);
  }

  Cg_CrashSplinters(point, up, heading, velocity, k);

  if (landed && !wet) {
    Cg_CrashEarth(point, up, heading, k);
    if (burns) {
      Cg_AddFire(Vec3_Fmaf(point, .2f, up), k);
    }
  }

  // its fuel goes up, or the water, and its airframe breaks up, the heavier the deeper
  const int32_t pitch = (int32_t) lroundf(-TONES_PER_OCTAVE * .25f * (k - 1.f));

  if (wet) {
    if (splashSample) {
      Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
        .origin = point,
        .sample = splashSample,
        .pitch = pitch - TONES_PER_OCTAVE / 2,
      });
    }
  } else if (burns) {
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .origin = point,
      .sample = cgameMedia.sounds.explosion,
      .pitch = pitch,
    });
  }

  if (crashSample) {
    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .origin = point,
      .sample = crashSample,
      .pitch = pitch,
      .gain = Clampf(.4f + .6f * k, .5f, 1.f),
    });
  }

  return wet;
}

/**
 * @see cg_aces.h
 */
void Cg_AircraftCrash(const Vec3 origin, const Vec3 velocity, int32_t entity) {

  const ClientEntity *ent = NULL;
  if (entity >= 0 && entity < MAX_ENTITIES && cgi.client->entities[entity].frameNum == cgi.client->frame.frameNum) {
    ent = &cgi.client->entities[entity];
  }

  // our own crash, which we saw as we struck, ahead of the server: our wreck is drawn without what
  // our aircraft threw then, and nothing more is thrown
  if (ent && entity == cgi.client->frame.ps.entity && ownCrash.predicted &&
      cgi.client->unclampedTime - ownCrash.time < CG_CRASH_PREDICTED_MILLIS &&
      Vec3_Distance(origin, ownCrash.origin) < CG_CRASH_PREDICTED_DISTANCE) {
    Cg_ScatteredFrom(ent, ownCrash.scattered);
    return;
  }

  const bool wet = Cg_Crash(origin, velocity);

  // its wreck is new in this frame, which has not yet been drawn: its state is where it struck
  if (ent) {
    Cg_ScatterAircraft(ent, ent->current.origin, ent->current.angles, velocity, wet);
  }
}

/**
 * @see cg_aces.h
 */
void Cg_PredictCrash(const PMove *pm) {

  Vec3 velocity;
  if (!Cg_IsFlying() || !Pm_Struck(&velocity) || ownCrash.predicted) {
    return;
  }

  ownCrash.predicted = true;
  ownCrash.time = cgi.client->unclampedTime;
  ownCrash.origin = pm->s.origin;

  const bool wet = Cg_Crash(pm->s.origin, velocity);

  ownCrash.scattered = Cg_ScatterAircraft(cgi.client->entity, pm->s.origin, pm->s.viewAngles, velocity, wet);
}

/**
 * @see cg_aces.h
 */
void Cg_PredictedCrashDidComplete(const PMove *pm) {

  if (!(pm->s.flags & PMF_CRASHED)) {
    ownCrash.predicted = false;
  }
}

/**
 * @see cg_aces.h
 */
bool Cg_CrashPredicted(void) {
  return ownCrash.predicted;
}
