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
 * @brief Bullets: a gun's flash and its report, the bullet it fires, which the client game moves as the
 * game does, and its strike where the game says it struck: on the ground, in the water, or on an
 * aircraft.
 */

/**
 * @brief The bullets in flight that the client game draws, the spacing, in metres, of the smoke a
 * bullet leaves, and the length, in metres, of its tracer's streak.
 */
#define CG_MAX_BULLETS 512
#define CG_BULLET_SMOKE 10.f
#define CG_TRACER_LENGTH 15.f

/**
 * @brief A bullet's strike, on the ground or on an aircraft, is drawn larger with its distance beyond
 * CG_STRIKE_NEAR metres, up to CG_STRIKE_MAX_SCALE times, so that a pilot sees where his fire lands
 * and what it tears, as he would by its movement and its flash, which a screen's few pixels lose.
 */
#define CG_STRIKE_NEAR 40.f
#define CG_STRIKE_MAX_SCALE 6.f

/**
 * @brief A bullet in flight, as the game moves it, from the time it was fired: its number, the
 * game's entity, by which the game tells where it struck, and, once told, that point.
 */
typedef struct {
  int32_t number;
  Vec3 muzzle, origin, velocity;
  uint32_t time, stepped;
  float smoke;
  bool struck;
  Vec3 end;
} CGameBullet;

static CGameBullet bullets[CG_MAX_BULLETS];
static int32_t numBullets;

/**
 * @see cg_aces.h
 */
void Cg_ClearBullets(void) {
  numBullets = 0;
}

/**
 * @brief Puts the bullet in flight, from the muzzle, at its velocity, which the game numbers it by.
 */
static void Cg_AddBullet(int32_t number, const Vec3 muzzle, const Vec3 velocity) {

  if (numBullets == CG_MAX_BULLETS) {
    return;
  }

  bullets[numBullets++] = (CGameBullet) {
    .number = number,
    .muzzle = muzzle,
    .origin = muzzle,
    .velocity = velocity,
    .time = cgi.client->unclampedTime,
    .stepped = cgi.client->unclampedTime,
  };
}

/**
 * @see cg_aces.h
 */
void Cg_GroundGunfire(const Vec3 muzzle, int32_t number, const Vec3 velocity) {

  const Vec3 dir = Vec3_Normalize(velocity);

  // a flash that a pilot sees from above, and at night, the gun and the sandbags about it
  Cg_AddLight(&(const CGameLight) {
    .origin = muzzle,
    .radius = Mixf(2.f, 8.f, Cg_Darkness()),
    .color = MakeVec3(.9f, .8f, .5f),
    .intensity = 1.f,
    .decay = 40,
  });

  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.flame,
    .origin = Vec3_Fmaf(muzzle, .3f, dir),
    .lifetime = 50,
    .size = .7f,
    .rotation = RandomRadian(),
    .color = MakeVec3(1.f, .85f, .6f),
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = muzzle,
    .sample = cgameMedia.sounds.machinegunFire[RandomRangeu(0, lengthof(cgameMedia.sounds.machinegunFire))],
    .pitch = RandomRangei(-8, 3),
  });

  Cg_AddBullet(number, muzzle, velocity);
}

/**
 * @see cg_aces.h
 */
void Cg_Gunfire(const ClientEntity *ent, const Vec3 gun, int32_t number, const Vec3 velocity) {

  const Vec3 muzzle = Cg_AircraftPoint(ent, gun);
  const Vec3 dir = Vec3_Normalize(velocity);
  const Vec3 aircraftVelocity = Vec3_Fmaf(velocity, -PM_BULLET_SPEED, dir);

  // in daylight, a gun's flash lights little beyond its own barrel and cowling, and at night, its
  // aircraft's nose and wings
  Cg_AddLight(&(const CGameLight) {
    .origin = muzzle,
    .radius = Mixf(1.5f, 6.f, Cg_Darkness()),
    .color = MakeVec3(.9f, .8f, .5f),
    .intensity = 1.f,
    .decay = 40,
  });

  Cg_AddSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = Vec3_Fmaf(muzzle, .2f, dir),
    .velocity = aircraftVelocity,
    .rotation = RandomRadian(),
    .size = .5f,
    .lifetime = 60,
    .color = MakeVec3(1.f, .9f, .7f),
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .origin = ent->origin,
    .entity = ent,
    .sample = cgameMedia.sounds.machinegunFire[RandomRangeu(0, lengthof(cgameMedia.sounds.machinegunFire))],
    .pitch = RandomRangei(-5, 6),
  });

  Cg_AddBullet(number, muzzle, velocity);
}

/**
 * @return How much larger to draw a bullet's strike at the point, for its distance from the view.
 */
static float Cg_StrikeScale(const Vec3 point) {
  return Clampf(Vec3_Distance(point, cgi.view->origin) / CG_STRIKE_NEAR, 1.f, CG_STRIKE_MAX_SCALE);
}

/**
 * @see cg_aces.h
 */
void Cg_BulletImpact(const Vec3 point, const Vec3 normal) {

  const float scale = Cg_StrikeScale(point);
  const Vec3 origin = Vec3_Fmaf(point, .05f, normal);
  const Vec3 earth = MakeVec3(.42f, .35f, .27f);
  const float splash = RandomRangef(1.3f, 1.7f) * scale;

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = origin,
    .rotation = RandomRadian(),
    .size = splash,
    .lifetime = 320,
    .color = earth,
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = origin,
    .rotation = RandomRadian(),
    .size = splash,
    .lifetime = 320,
    .color = earth,
    .endColor = Vec3_One(),
    .dir = normal,
    .flags = SPRITE_DARKEN,
  });

  for (int32_t i = 0; i < 8; i++) {
    const uint32_t lifetime = RandomRangeu(800, 1200);
    const float size = RandomRangef(.06f, .16f) * Minf(scale, 3.f);

    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = origin,
      .velocity = Vec3_Scale(Vec3_Mix(Vec3_RandomDir(), normal, .5f), RandomRangef(3.f, 4.5f)),
      .acceleration.z = -PM_GRAVITY,
      .size = size,
      .sizeVelocity = -size * .6f,
      .lifetime = lifetime,
      .color = MakeVec3(.3f, .25f, .2f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }

  // the dust, lit, lightens the ground it rises from, as the dust of a rolling aircraft does
  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.puffCloud,
    .origin = Vec3_Fmaf(point, .15f, normal),
    .velocity = Vec3_Scale(normal, .3f),
    .size = RandomRangef(1.f, 1.7f) * scale,
    .sizeVelocity = 2.f * scale,
    .rotation = RandomRadian(),
    .lifetime = 800,
    .color = MakeVec3(.4f, .34f, .24f),
  });

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.bullet[Randomi() % lengthof(cgameMedia.decals.bullet)],
    .origin = point,
    .radius = RandomRangef(.4f, .6f),
    .color = Color3bv(0x2a2018),
    .lifetime = 12000 + Randomf() * 10000,
    .rotation = RandomRadian(),
  });
}

/**
 * @see cg_aces.h
 */
void Cg_BulletSplash(const Vec3 point) {

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.waterRing,
    .origin = Vec3_Add(point, MakeVec3(0.f, 0.f, .05f)),
    .size = .2f,
    .sizeVelocity = 1.5f,
    .lifetime = 500,
    .color = MakeVec3(.8f, .9f, 1.f),
  });

  for (int32_t i = 0; i < 4; i++) {
    const uint32_t lifetime = RandomRangeu(400, 700);
    const float size = RandomRangef(.08f, .14f);

    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = point,
      .velocity = MakeVec3(RandomRangef(-1.5f, 1.5f), RandomRangef(-1.5f, 1.5f), RandomRangef(2.f, 5.f)),
      .acceleration.z = -PM_GRAVITY,
      .size = size,
      .sizeVelocity = -size / MILLIS_TO_SECONDS(lifetime),
      .lifetime = lifetime,
      .color = MakeVec3(.8f, .9f, 1.f),
      .lighting = 1.f,
    });
  }
}

/**
 * @see cg_aces.h
 */
void Cg_BulletStruck(int32_t number, const Vec3 point) {

  for (int32_t i = numBullets - 1; i >= 0; i--) {
    if (bullets[i].number == number && !bullets[i].struck) {
      bullets[i].struck = true;
      bullets[i].end = point;
      return;
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_AddBullets(void) {

  const uint32_t time = cgi.client->unclampedTime;

  for (int32_t i = 0; i < numBullets; i++) {
    CGameBullet *b = &bullets[i];

    Vec3 origin = b->origin, velocity = b->velocity;
    Pm_ProjectileMove(&origin, &velocity, PM_BULLET_DRAG, (time - b->stepped) / 1000.f);

    Vec3 end = origin;
    bool done = time - b->time > PM_BULLET_LIFE;

    // struck, it is drawn to the point it struck, unless it has flown past it while the word came
    if (b->struck) {
      done = true;
      end = Vec3_Dot(Vec3_Subtract(b->end, b->origin), b->velocity) > 0.f ? b->end : b->origin;
    } else {
      // and it ends where it strikes the world, whether or not the word comes: the game tells of a
      // strike only those who can hear where it lands, which its own pilot, far off, may not
      const CollisionTrace tr = cgi.BoxTrace(b->origin, origin, Box3_Zero(), 0, CONTENTS_MASK_SOLID);
      if (tr.fraction < 1.f) {
        done = true;
        end = tr.end;
      }
    }

    float length;
    const Vec3 dir = Vec3_NormalizeLength(Vec3_Subtract(end, b->origin), &length);

    for (b->smoke += length; b->smoke > CG_BULLET_SMOKE; b->smoke -= CG_BULLET_SMOKE) {
      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.smoke,
        .origin = Vec3_Fmaf(end, -b->smoke, dir),
        .size = .15f,
        .sizeVelocity = .4f,
        .rotation = RandomRadian(),
        .lifetime = 1500,
        .color = MakeVec3(.2f, .2f, .2f),
        .lighting = 1.f,
      });
    }

    const float distance = Vec3_Distance(end, cgi.view->origin);
    const Vec3 color = MakeVec3(1.f, .45f, .15f);

    if (length > 0.f) {
      cgi.AddBeam(cgi.view, &(RenderBeam) {
        .start = end,
        .end = Vec3_Fmaf(end, -Minf(CG_TRACER_LENGTH, Vec3_Distance(end, b->muzzle)), dir),
        .size = Maxf(.08f, distance * .0015f),
        .image = cgameMedia.beams.tracer,
        .color = color,
      });
    }

    cgi.AddSprite(cgi.view, &(RenderSprite) {
      .media = (RenderMedia *) cgameMedia.sprites.explosionGlow,
      .origin = end,
      .size = Maxf(.6f, distance * .008f),
      .color = color,
    });

    if (done) {
      bullets[i--] = bullets[--numBullets];
      continue;
    }

    b->origin = origin;
    b->velocity = velocity;
    b->stepped = time;
  }
}

/**
 * @see cg_aces.h
 */
void Cg_Hit(const Vec3 point, const Vec3 normal) {

  const float scale = Cg_StrikeScale(point);

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = Vec3_Fmaf(point, .05f, normal),
    .rotation = RandomRadian(),
    .size = .3f * scale,
    .lifetime = 100,
    .color = MakeVec3(1.f, .9f, .7f),
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Fmaf(point, .1f, normal),
    .velocity = Vec3_Scale(normal, .8f),
    .size = .25f * scale,
    .sizeVelocity = .5f * scale,
    .rotation = RandomRadian(),
    .lifetime = 700,
    .color = MakeVec3(.5f, .48f, .45f),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });

  static const struct {
    Vec3 color;
    RenderSpriteFlags flags;
  } shreds[] = {
    { .color = { .x = .32f, .y = .29f, .z = .24f }, .flags = SPRITE_DARKEN }, // doped fabric
    { .color = { .x = .22f, .y = .18f, .z = .14f }, .flags = SPRITE_DARKEN }, // dirty fabric
    { .color = { .x = .14f, .y = .12f, .z = .1f }, .flags = SPRITE_DARKEN }, // dark bits
    { .color = { .x = .45f, .y = .32f, .z = .18f } }, // splinters
  };

  for (int32_t i = 0; i < 10; i++) {
    const uint32_t lifetime = RandomRangeu(1000, 1600);
    const float size = RandomRangef(.06f, .14f) * Minf(scale, 2.5f);

    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = Vec3_Fmaf(point, .05f, normal),
      .velocity = Vec3_Add(Vec3_Scale(normal, RandomRangef(1.f, 4.f)), Vec3_RandomRange(-3.f, 3.f)),
      .acceleration.z = -PM_GRAVITY,
      .friction = 1.f,
      .size = size,
      .sizeVelocity = -size / MILLIS_TO_SECONDS(lifetime) * .5f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-10.f, 10.f),
      .lifetime = lifetime,
      .color = shreds[i % lengthof(shreds)].color,
      .endColor = (shreds[i % lengthof(shreds)].flags & SPRITE_DARKEN) ? Vec3_One() : Vec3_Zero(),
      .flags = shreds[i % lengthof(shreds)].flags,
    });
  }
}
