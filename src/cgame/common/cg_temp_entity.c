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

#include "cg_local.h"
#include "game/common/bg_pmove.h"

/**
 * @brief Adds a decal to the view if decals are enabled.
 */
void Cg_AddDecal(const RenderDecal *decal) {

  if (!cg_addDecals->value) {
    return;
  }

  cgi.AddDecal(cgi.view, decal);
}

/**
 * @brief Spawns blaster impact sprites, a burn decal, a brief dynamic light, and plays the hit sound.
 */
static void Cg_BlasterEffect(const Vec3 org, const Vec3 dir, const Vec3 color, const SoundSample *sample) {

  for (int32_t i = 0; i < 2; i++) {
    const float saturation = RandomRangef(.8f, 1.f);

    // surface aligned blast ring sprite
    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.blasterRing,
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.blasterRing, 17.5f),
      .origin = Vec3_Fmaf(org, 3.f, dir),
      .size = 22.5f,
      .sizeVelocity = 75.f,
      .dir = (i == 1) ? dir : Vec3_Zero(),
      .color = Vec3_Scale(color, saturation),
    });
  }

  // radial particles
  for (int32_t i = 0; i < 32; i++) {

    const Vec3 velocity = Vec3_RandomizeDir(Vec3_Scale(dir, 125.f), .6666f);

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = Vec3_Fmaf(org, 3.f, dir),
      .velocity = velocity,
      .size = 4.f,
      .acceleration = Vec3_Scale(velocity, -2.f),
      .lifetime = 500,
      .color = color,
    });
  }

  // residual flames
  for (int32_t i = 0; i < 3; i++) {

    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.blasterFlame,
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.blasterFlame, 30),
      .origin = Vec3_Fmaf(org, 5.f, Vec3_RandomDir()),
      .rotation = RandomRadian(),
      .rotationVelocity = Randomf() * .1f,
      .size = 25.f,
      .color = color,
    });
  }

  // surface flame
  const float flameSat = RandomRangef(.8f, 1.f);

  Cg_AddSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.blasterFlame,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.blasterFlame, 30),
    .origin = Vec3_Fmaf(org, 5.f, Vec3_RandomDir()),
    .rotation = RandomRadian(),
    .rotationVelocity = Randomf() * .1f,
    .dir = dir,
    .size = 25.f,
    .sizeVelocity = 20.f,
    .color = Vec3_Scale(color, flameSat),
  });

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.burn[Randomi() % lengthof(cgameMedia.decals.burn)],
    .origin = org,
    .radius = RandomRangef(6.f, 12.f),
    .color = Color3fv(color),
    .lifetime = 3000 + Randomf() * 3000,
    .rotation = RandomRadian()
  });

  Cg_AddLight(&(const CGameLight) {
    .origin = Vec3_Fmaf(org, 32.f, dir),
    .radius = 260.f,
    .color = color,
    .intensity = 5.f,
    .decay = 500.f
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .origin = org,
  });
}

/**
 * @brief Spawns a fast-moving tracer beam sprite between two points.
 */
static void Cg_TracerEffect(const Vec3 start, const Vec3 end) {;
  const float tracerSpeed = 4000.f;
  const float tracerLength = 120.f;
  float len;
  Vec3 velocity = Vec3_NormalizeLength(Vec3_Subtract(end, start), &len);
  const uint32_t lifetime = SECONDS_TO_MILLIS((len - tracerLength) / tracerSpeed);

  Cg_AddSprite(&(CGameSprite) {
    .type = SPRITE_BEAM,
    .image = cgameMedia.beams.tracer,
    .origin = start,
    .termination = Vec3_Fmaf(start, tracerLength, velocity),
    .size = 2.5f,
    .velocity = Vec3_Scale(velocity, tracerSpeed),
    .lifetime = lifetime,
    .color = MakeVec3(1.f, .9f, .6f),
  });
}

/**
 * @brief Spawns bullet impact sparks, smoke, a decal, and plays a ricochet sound.
 */
static void Cg_BulletEffect(const Vec3 org, const Vec3 dir) {
  static uint32_t lastRicTime;

  if (cgi.PointContents(org) & CONTENTS_MASK_LIQUID) {
    Cg_BubbleTrail(NULL, org, Vec3_Fmaf(org, 8.f, dir), 2.f);
  } else {

    float sparkLife = 240.f;
    float sparkSize = RandomRangef(35.f, 45.f);

    // spark spikes billboard
    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.impactSpark01,
      .origin = Vec3_Fmaf(org, 2.f, dir),
      .rotation = RandomRadian(),
      .size = sparkSize,
      .lifetime = sparkLife,
      .color = MakeVec3(1.f, 1.f, 1.f),
    });

    // spark spikes decal
    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.impactSpark01,
      .origin = Vec3_Fmaf(org, 2.f, dir),
      .rotation = RandomRadian(),
      .size = sparkSize,
      .lifetime = sparkLife,
      .color = MakeVec3(1.f, 1.f, 1.f),
      .dir = dir
    });

    // spark dots - fall, bounce, and rest before fading
    Vec3 sparkOrigin = Vec3_Fmaf(org, 2.f, dir);
    for (int32_t i = 0; i < 8; i++) {
      float size = RandomRangef(2.f, 6.f);
      float lifetime = RandomRangef(800.f, 1200.f);
      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.impactSpark01Dot,
        .origin = sparkOrigin,
        .velocity = Vec3_Scale(Vec3_Mix(Vec3_RandomDir(), dir, 0.5f), 120.f),
        .acceleration.z = -SPRITE_GRAVITY * 2.f,
        .bounce = 0.3f,
        .friction = 60.f,
        .size = size,
        .sizeVelocity = -size * 0.6f,
        .lifetime = lifetime,
        .color = MakeVec3(1.f, .8f, .3f),
        .endColor = MakeVec3(0.f, 0.f, 0.f),
      });
    }

    // impact smoke
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.puffCloud,
      .origin = Vec3_Fmaf(org, 5.f, dir),
      .velocity.z = 10.0f,
      .size = RandomRangef(30.f, 50.f),
      .rotation = RandomRadian(),
      .sizeVelocity = 60.0f,
      .lifetime = 800.f,
      .color = MakeVec3(.125f, .125f, .125f),
      .lighting = 1.f
    });

    // impact hotness
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.spark,
      .origin = Vec3_Fmaf(org, 0.5f, dir),
      .rotation = RandomRadian(),
      .dir = dir,
      .size = 4.f,
      .lifetime = 650,
      .color = ColorHSV(COLOR_HUE_ORANGE, 0.8f, 1.f).vec3,
    });

    // impact light flash
    Cg_AddLight(&(const CGameLight) {
      .origin = Vec3_Fmaf(org, 2.f, dir),
      .radius = 80.f,
      .color = MakeVec3(1.f, .7f, .3f),
      .intensity = 3.f,
      .decay = 150,
      .flags = R_LIGHT_NO_SHADOW,
    });
  }

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.bullet[Randomi() % lengthof(cgameMedia.decals.bullet)],
    .origin = org,
    .radius = RandomRangef(1.f, 3.f),
    .color = COLOR_RGB_BLACK,
    .lifetime = 12000 + Randomf() * 10000,
    .rotation = RandomRadian()
  });

  if (cgi.client->unclampedTime < lastRicTime) {
    lastRicTime = 0;
  }

  if (cgi.client->unclampedTime - lastRicTime > 300) {
    lastRicTime = cgi.client->unclampedTime;

    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = cgameMedia.sounds.machinegunHit[RandomRangeu(0, 3)],
      .origin = org,
      .pitch = RandomRangei(-8, 9)
    });
  }
}

/**
 * @brief Spawns nail impact effects and plays the nail hit sound.
 */
static void Cg_NailEffect(const Vec3 org, const Vec3 dir) {
  if (cgi.PointContents(org) & CONTENTS_MASK_LIQUID) {
    Cg_BubbleTrail(NULL, org, Vec3_Fmaf(org, 8.f, dir), 2.f);
  } else {

    float sparkLife = 240.f;
    float sparkSize = RandomRangef(35.f, 45.f);

    // spark spikes billboard
    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.impactSpark01,
      .origin = Vec3_Fmaf(org, 2.f, dir),
      .rotation = RandomRadian(),
      .size = sparkSize,
      .lifetime = sparkLife,
      .color = MakeVec3(1.f, 1.f, 1.f),
    });

    // spark spikes decal
    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.impactSpark01,
      .origin = Vec3_Fmaf(org, 2.f, dir),
      .rotation = RandomRadian(),
      .size = sparkSize,
      .lifetime = sparkLife,
      .color = MakeVec3(1.f, 1.f, 1.f),
      .dir = dir
    });

    // spark dots - fall, bounce, and rest before fading
    Vec3 sparkOrigin = Vec3_Fmaf(org, 2.f, dir);
    for (int32_t i = 0; i < 6; i++) {
      float size = RandomRangef(2.f, 6.f);
      float lifetime = RandomRangef(800.f, 1200.f);
      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.impactSpark01Dot,
        .origin = sparkOrigin,
        .velocity = Vec3_Scale(Vec3_Mix(Vec3_RandomDir(), dir, 0.5f), 120.f),
        .acceleration.z = -SPRITE_GRAVITY * 2.f,
        .bounce = 0.3f,
        .friction = 60.f,
        .size = size,
        .sizeVelocity = -size * 0.6f,
        .lifetime = lifetime,
        .color = MakeVec3(1.f, .8f, .3f),
        .endColor = MakeVec3(0.f, 0.f, 0.f),
      });
    }

    // impact smoke
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.puffCloud,
      .origin = Vec3_Fmaf(org, 5.f, dir),
      .velocity.z = 10.0f,
      .size = RandomRangef(30.f, 50.f),
      .rotation = RandomRadian(),
      .sizeVelocity = 60.0f,
      .lifetime = 800.f,
      .color = MakeVec3(.125f, .125f, .125f),
      .lighting = 1.f
    });

    // impact hotness
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.spark,
      .origin = Vec3_Fmaf(org, 0.5f, dir),
      .rotation = RandomRadian(),
      .dir = dir,
      .size = 4.f,
      .lifetime = 650,
      .color = ColorHSV(COLOR_HUE_ORANGE, 0.8f, 1.f).vec3,
    });

    // impact light flash
    Cg_AddLight(&(const CGameLight) {
      .origin = Vec3_Fmaf(org, 2.f, dir),
      .radius = 80.f,
      .color = MakeVec3(1.f, .7f, .3f),
      .intensity = 3.f,
      .decay = 150,
      .flags = R_LIGHT_NO_SHADOW,
    });
  }

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.bullet[Randomi() % lengthof(cgameMedia.decals.bullet)],
    .origin = org,
    .radius = RandomRangef(1.f, 3.f),
    .color = COLOR_RGB_BLACK,
    .lifetime = 12000 + Randomf() * 10000,
    .rotation = RandomRadian()
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = cgameMedia.sounds.quakeNailHit,
    .origin = org,
    .pitch = RandomRangei(0, 5)
  });
}

/**
 * @brief Spawns blood splatter sprites and decals at the impact point.
 */
static void Cg_BloodEffect(const Vec3 org, const Vec3 dir, int32_t count) {

  // its sizes and speeds are Quetoo's, in its units, which a module of other units scales
  const float scale = cgameUnitsPerMetre / CG_UNITS_PER_METRE;

  for (int32_t i = 0; i < count; i++) {

    if (!Cg_AddSprite(&(CGameSprite) {
        .animation = cgameMedia.sprites.blood01,
        .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.blood01, 30) + Randomf() * 500,
        .size = RandomRangef(48.f, 64.f) * scale,
        .rotation = RandomRadian(),
        .origin = Vec3_Fmaf(Vec3_Fmaf(org, scale, Vec3_RandomRange(-10.f, 10.f)), RandomRangef(0.f, 32.f) * scale, dir),
        .velocity = Vec3_Scale(Vec3_RandomRange(-30.f, 30.f), scale),
        .acceleration.z = -SPRITE_GRAVITY / 2.0 * scale,
        .color = MakeVec3(.9f, .9f, .9f),
        .lighting = .55f,
      })) {
      break;
    }
  }

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.blood[Randomi() % lengthof(cgameMedia.decals.blood)],
    .origin = org,
    .radius = (16.f + count * 6.f) * RandomRangef(.85f, 1.15f) * scale,
    .color = Color3f(.6f, 0.f, 0.f),
    .lifetime = 6000 + Randomf() * 6000,
    .rotation = RandomRadian()
  });
}

#define GIB_STREAM_DIST 220.0
#define GIB_STREAM_COUNT 12

/**
 * @brief Spawns gib stream sprites, a large blood decal, and plays the gib sound.
 */
void Cg_GibEffect(const Vec3 org, int32_t count) {

  // its sizes and speeds are Quetoo's, in its units, which a module of other units scales
  const float scale = cgameUnitsPerMetre / CG_UNITS_PER_METRE;

  // if a player has died underwater, emit some bubbles
  if (cgi.PointContents(org) & CONTENTS_MASK_LIQUID) {
    Cg_BubbleTrail(NULL, org, Vec3_Add(org, MakeVec3(0.f, 0.f, 64.f * scale)), 1.f);
  }

  for (int32_t i = 0; i < count; i++) {

    // set the origin and velocity for each gib stream
    const Vec3 o = Vec3_Fmaf(org, scale, MakeVec3(RandomRangef(-8.f, 8.f), RandomRangef(-8.f, 8.f), RandomRangef(-4.f, 20.f)));
    const Vec3 v = MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), RandomRangef(.2f, 1.2f));

    float dist = GIB_STREAM_DIST * scale;
    Vec3 tmp = Vec3_Fmaf(o, dist, v);

    const CollisionTrace tr = cgi.Trace(o, tmp, Box3_Zero(), NULL, CONTENTS_MASK_CLIP_PROJECTILE);
    dist *= tr.fraction;

    for (int32_t j = 1; j < GIB_STREAM_COUNT; j++) {

      if (!Cg_AddSprite(&(CGameSprite) {
          .animation = cgameMedia.sprites.blood01,
          .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.blood01, 30) + Randomf() * 500,
          .origin = o,
          .velocity = Vec3_Add(Vec3_Scale(v, dist * ((float)j / GIB_STREAM_COUNT)), Vec3_Scale(Vec3_Add(Vec3_RandomRange(-2.f, 2.f), MakeVec3(0.f, 0.f, 100.f)), scale)),
          .acceleration.z = -SPRITE_GRAVITY * 2.0 * scale,
          .size = RandomRangef(24.f, 56.f) * scale,
          .color = MakeVec3(.85f, .85f, .85f),
          .lighting = .65f
        })) {
        break;
      }
    }
  }

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.blood[Randomi() % lengthof(cgameMedia.decals.blood)],
    .origin = org,
    .radius = RandomRangef(64.f, 128.f) * scale,
    .color = COLOR_RGB_RED,
    .lifetime = 6000 + Randomf() * 6000,
    .rotation = RandomRadian()
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = cgameMedia.sounds.gib,
    .origin = org,
  });
}

/**
 * @brief Spawns spark flash billboards, bouncing sparks, a light, and plays the sparks sound.
 */
void Cg_SparksEffect(const Vec3 org, const Vec3 dir, int32_t count) {

  const Vec3 offsetOrg = Vec3_Fmaf(org, 2.f, dir);

  // spark flash billboard
  Cg_AddSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = offsetOrg,
    .rotation = RandomRadian(),
    .size = RandomRangef(30.f, 40.f),
    .lifetime = 240.f,
    .color = MakeVec3(1.f, .9f, .7f),
  });

  // spark flash decal
  Cg_AddSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.impactSpark01,
    .origin = offsetOrg,
    .rotation = RandomRadian(),
    .size = RandomRangef(30.f, 40.f),
    .lifetime = 240.f,
    .color = MakeVec3(1.f, .9f, .7f),
    .dir = dir,
  });

  // spark dots
  for (int32_t i = 0; i < 8; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.impactSpark01Dot,
      .origin = offsetOrg,
      .velocity = Vec3_Scale(Vec3_Mix(Vec3_RandomDir(), dir, .33f), RandomRangef(40.f, 80.f)),
      .size = RandomRangef(3.f, 6.f),
      .sizeVelocity = -8.f,
      .lifetime = RandomRangef(300.f, 500.f),
      .color = MakeVec3(1.f, .9f, .7f),
    });
  }

  // hot spot glow on surface
  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.spark,
    .origin = Vec3_Fmaf(org, .5f, dir),
    .rotation = RandomRadian(),
    .dir = dir,
    .size = 4.f,
    .lifetime = 650,
    .color = ColorHSV(COLOR_HUE_ORANGE, .8f, 1.f).vec3,
  });

  // bouncing sparks
  for (int32_t i = 0; i < count; i++) {
    const float hue = COLOR_HUE_YELLOW - RandomRangef(4.f, 40.f);

    if (!Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.spark,
        .origin = Vec3_Add(org, Vec3_RandomRange(-4.f, 4.f)),
        .velocity = Vec3_Scale(Vec3_RandomizeDir(dir, .33f), RandomRangef(64.f, 128.f)),
        .acceleration.z = -SPRITE_GRAVITY,
        .lifetime = 1000 + Randomf() * 1000,
        .size = RandomRangef(.5f, 3.f),
        .sizeVelocity = -1.f,
        .rotation = RandomRadian(),
        .rotationVelocity = 1.f,
        .bounce = .3f,
        .color = ColorHSV(hue, .4f, 1.f).vec3,
        .lighting = 1.f,
      })) {
      break;
    }
  }

  Cg_AddLight(&(const CGameLight) {
    .origin = org,
    .radius = 100.0,
    .color = MakeVec3(.7f, .5f, .5f),
    .intensity = 2.f,
    .decay = RandomRangeu(120, 180),
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = cgameMedia.sounds.sparks,
    .origin = org,
  });
}

/**
 * @brief Spawns explosion sprites, ember particles, a burn decal, a bright decaying light, and plays the explosion sound.
 */
static void Cg_ExplosionEffect(const Vec3 org, const Vec3 dir, const SoundSample *sample) {

  if (cgi.PointContents(org) & CONTENTS_MASK_LIQUID) {
    for (int32_t i = 0; i < 16; i++) {

      const Vec3 start = Vec3_Add(org, Vec3_RandomRange(-16.f, 16.f));
      const Vec3 end = Vec3_Fmaf(start, RandomRangef(64.f, 192.f), Vec3_RandomDir());

      Cg_BubbleTrail(NULL, start, end, 1.f);
    }
  } else {
    // ember sparks
    for (int32_t i = 0; i < 150; i++) {
      const uint32_t lifetime = 3000 + Randomf() * 500;
      const float size = 2.f + Randomf() * 2.f;
      const float hue = RandomRangef(10.f, 50.f);

      if (!Cg_AddSprite(&(CGameSprite) {
          .atlasImage = cgameMedia.sprites.particle2,
          .origin = Vec3_Add(org, Vec3_RandomRange(-16.f, 16.f)),
          .velocity = Vec3_RandomRange(-400.f, 400.f),
          .acceleration.z = -SPRITE_GRAVITY * 2.f,
          .lifetime = lifetime,
          .size = size,
          .sizeVelocity = -size / MILLIS_TO_SECONDS(lifetime),
          .bounce = .4f,
          .color = ColorHSV(hue, .9f, .8f).vec3,
          .lighting = .35f,
        })) {
        break;
      }
    }
  }

  // billboard explosion 1
  Cg_AddSprite(&(CGameSprite) {
    .origin = org,
    .animation = cgameMedia.sprites.explosion,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 40),
    .size = 150.f,
    .sizeVelocity = 40.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(.5f, .5f, .5f),
  });

  // billboard explosion 2
  Cg_AddSprite(&(CGameSprite) {
    .origin = org,
    .animation = cgameMedia.sprites.explosion,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 30),
    .size = 250.f,
    .sizeVelocity = 40.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(.5f, .5f, .5f),
  });

  // decal explosion
  Cg_AddSprite(&(CGameSprite) {
    .origin = org,
    .animation = cgameMedia.sprites.explosion,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 30),
    .size = 250.f,
    .sizeVelocity = 40.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(.5f, .5f, .5f),
    .dir = dir
  });

  // decal blast ring
  Cg_AddSprite(&(CGameSprite) {
    .origin = org,
    .animation = cgameMedia.sprites.explosionRing02,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosionRing02, 20),
    .size = 100.f,
    .sizeVelocity = 700.f,
    .sizeAcceleration = -700.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(.5f, .5f, .5f),
    .dir = dir
  });

  // blast glow
  Cg_AddSprite(&(CGameSprite) {
    .origin = org,
    .lifetime = 600,
    .size = 300.f,
    .rotation = RandomRadian(),
    .atlasImage = cgameMedia.sprites.explosionGlow,
    .color = MakeVec3(.4f, .4f, .4f),
    .lighting = .55f
  });

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.burn[Randomi() % lengthof(cgameMedia.decals.burn)],
    .origin = org,
    .radius = RandomRangef(32.f, 64.f),
    .color = Color4f(0.f, 0.f, 0.f, .5f + Randomf() * .4f),
    .lifetime = 16000 + Randomf() * 8000,
    .rotation = RandomRadian()
  });

  // secondary blast glow (smaller + long last)
  Cg_AddSprite(&(CGameSprite) {
      .origin = org,
           .lifetime = 1500,
           .size = 72.f,
           .rotation = RandomRadian(),
           .atlasImage = cgameMedia.sprites.explosionGlow,
           .color = MakeVec3(.7f, .45f, .2f),
           .lighting = .45f
  });

  Cg_AddLight(&(const CGameLight) {
    .origin = org,
    .radius = 360.0,
    .color = MakeVec3(.9f, .6f, .3f),
    .intensity = 6.f,
    .decay = 1600
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .origin = org,
  });
}

/**
 * @brief Spawns hyperblaster impact sprites, a flash, a burn decal, a light, and plays the hit sound.
 */
static void Cg_HyperblasterEffect(const Vec3 org, const Vec3 dir) {
  
  Vec3 color = ColorHSV(204.f, .6f, 1.f).vec3;

  // impact "splash"
  for (uint32_t i = 0; i < 6; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .origin = org,
      .animation = cgameMedia.sprites.electro01,
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.electro01, 20),
      .size = 50.f,
      .sizeVelocity = 400.f,
      .rotation = RandomRadian(),
      .dir = Vec3_RandomRange(-1.f, 1.f),
      .color = color,
      .lighting = .3f
    });
  }

  Cg_AddSprite(&(CGameSprite) {
    .origin = org,
    .animation = cgameMedia.sprites.electro01,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.electro01, 8),
    .size = 100.f,
    .sizeVelocity = 25.f,
    .rotation = RandomRadian(),
    .dir = dir,
    .color = color,
    .lighting = 1.f
  });

  // impact flash
  for (uint32_t i = 0; i < 2; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .origin = org,
      .atlasImage = cgameMedia.sprites.flash,
      .lifetime = 150,
      .size = RandomRangef(75.f, 100.f),
      .rotation = RandomRadian(),
      .rotationVelocity = i == 0 ? .66f : -.66f,
      .color = color,
    });
  }

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.burn[Randomi() % lengthof(cgameMedia.decals.burn)],
    .origin = org,
    .radius = RandomRangef(12.f, 18.f),
    .color = Color3fv(ColorHSV(225.f, .7f, .8f).vec3),
    .lifetime = 3000 + Randomf() * 3000,
    .rotation = RandomRadian()
  });

  Cg_AddLight(&(CGameLight) {
    .origin = Vec3_Add(org, dir),
    .radius = 200.f,
    .color = MakeVec3(.4f, .7f, 1.f),
    .intensity = 3.f,
    .decay = 250,
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = cgameMedia.sounds.hyperblasterHit,
    .origin = Vec3_Add(org, dir),
  });
}

/**
 * @brief Spawns bubble trails for a lightning discharge in liquid and plays the discharge sound.
 */
static void Cg_LightningDischargeEffect(const Vec3 org) {
  for (int32_t i = 0; i < 40; i++) {
    Cg_BubbleTrail(NULL, org, Vec3_Add(org, Vec3_RandomRange(-48.f, 48.f)), 1.f);
  }

  Cg_AddLight(&(const CGameLight) {
    .origin = org,
    .radius = 160.f,
    .color = MakeVec3(.6f, .6f, 1.f),
    .intensity = 1.f,
    .decay = 750
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = cgameMedia.sounds.lightningDischarge,
    .origin = org,
  });

  
}

/**
 * @brief Sizes a Quake II particle as Quake II's GL renderer does: a fixed size up close, growing
 * with depth so that it does not vanish in the distance.
 */
static void Cg_Quake2ParticleThink(CGameSprite *sprite, float life, float delta) {

  const float depth = Vec3_Dot(Vec3_Subtract(sprite->origin, cgi.view->origin), cgi.view->forward);
  const float scale = depth < 20.f ? 1.f : 1.f + depth * .004f;

  sprite->size = 1.5f * scale;
}

/**
 * @brief Adds a particle of Quake II's palette, which fades out over `lifetime` as its alpha
 * would in Quake II.
 */
static void Cg_Quake2Particle(const Vec3 org, const Vec3 vel, const Color32 color, uint32_t lifetime) {

  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.particle,
    .origin = org,
    .velocity = vel,
    .lifetime = lifetime,
    .size = 1.5f,
    .color = Color32_Color(color).vec3,
    .endColor = Vec3_Zero(),
    .Think = Cg_Quake2ParticleThink,
  });
}

/**
 * @brief Quake II's `crand`, a random float in [-1, 1].
 */
static inline float Cg_Quake2Crand(void) {
  return RandomRangef(-1.f, 1.f);
}

/**
 * @brief Renders the Quake II railgun trail, as Quake II's `CL_RailTrail` does: a blue spiral of
 * radius 3 that drifts outward, around a core of grey particles, with no light, impact effect or
 * impact sound.
 * The colors are those of Quake II's palette, indices 0x74 to 0x7b and 0x00 to 0x0f.
 */
static void Cg_Quake2RailEffect(const Vec3 start, const Vec3 end) {

  static const Color32 spiral[] = {
    { .r = 23, .g = 83, .b = 111, .a = 255 }, { .r = 19, .g = 75, .b = 103, .a = 255 },
    { .r = 15, .g = 67, .b = 91, .a = 255 }, { .r = 11, .g = 63, .b = 83, .a = 255 },
    { .r = 7, .g = 55, .b = 75, .a = 255 }, { .r = 7, .g = 47, .b = 63, .a = 255 },
    { .r = 7, .g = 39, .b = 51, .a = 255 }, { .r = 0, .g = 31, .b = 43, .a = 255 },
  };

  static const uint8_t core[] = {
    0, 15, 31, 47, 63, 75, 91, 107, 123, 139, 155, 171, 187, 203, 219, 235,
  };

  Vec3 forward;
  float len = Vec3_DistanceDir(end, start, &forward);

  // MakeNormalVectors
  Vec3 right = MakeVec3(forward.z, -forward.x, forward.y);
  right = Vec3_Normalize(Vec3_Fmaf(right, -Vec3_Dot(right, forward), forward));
  const Vec3 up = Vec3_Cross(right, forward);

  for (int32_t i = 0; i < len; i++) {
    const float d = i * .1f;
    const Vec3 dir = Vec3_Fmaf(Vec3_Scale(right, cosf(d)), sinf(d), up);
    const Vec3 move = Vec3_Fmaf(start, i, forward);

    Cg_Quake2Particle(Vec3_Fmaf(move, 3.f, dir), Vec3_Scale(dir, 6.f),
                      spiral[RandomRangeu(0, lengthof(spiral))],
                      SECONDS_TO_MILLIS(1.f + Randomf() * .2f));
  }

  for (float f = 0.f; f < len; f += .75f) {
    const Vec3 move = Vec3_Fmaf(start, f, forward);
    const uint8_t gray = core[RandomRangeu(0, lengthof(core))];

    Cg_Quake2Particle(Vec3_Add(move, MakeVec3(Cg_Quake2Crand() * 3.f, Cg_Quake2Crand() * 3.f, Cg_Quake2Crand() * 3.f)),
                      MakeVec3(Cg_Quake2Crand() * 3.f, Cg_Quake2Crand() * 3.f, Cg_Quake2Crand() * 3.f),
                      MakeColor32(gray, gray, gray, 255),
                      SECONDS_TO_MILLIS(.6f + Randomf() * .2f));
  }
}

/**
 * @brief Renders a railgun trail with a core beam, helix particles, lights, and impact effects.
 */
static void Cg_RailEffect(const Vec3 start, const Vec3 end, const Vec3 dir, int32_t flags, float hue) {

  const Vec3 color = ColorHSV(hue, 1.f, 1.f).vec3;

  Cg_AddLight(&(CGameLight) {
    .origin = start,
    .radius = 140.f,
    .color = color,
    .intensity = 5.f,
    .decay = 240,
  });

  if (cgi.BoxContents(Box3_FromPoints((const Vec3[]) { start, end }, 2)) & CONTENTS_MASK_LIQUID) {
    Cg_BubbleTrail(NULL, start, end, 1.f);
  }

  Vec3 forward;
  const float dist = Vec3_DistanceDir(end, start, &forward);
  
  // Add lights along the trail at regular intervals
  for (float f = 128.f; f < dist; f += 128.f) {
    Cg_AddLight(&(const CGameLight) {
      .origin = Vec3_Fmaf(start, f, forward),
      .radius = 120.f,
      .color = color,
      .intensity = 2.5f,
      .decay = 150.f,
    });
  }

  const Vec3 right = MakeVec3(forward.z, -forward.x, forward.y);
  const Vec3 up = Vec3_Cross(forward, right);

  const uint32_t coreLifetime = 500;
  const uint32_t vaporLifetime = 900;

  for (int32_t i = 0; i < dist; i++) {
    const float cosi = cosf(i * 0.1f);
    const float sini = sinf(i * 0.1f);

    const Vec3 org = Vec3_Add(Vec3_Add(Vec3_Fmaf(start, i, forward), Vec3_Scale(right, cosi)), Vec3_Scale(up, sini));
    const Vec3 accel = Vec3_Add(Vec3_Add(Vec3_Scale(right, cosi * 32.f), Vec3_Scale(up, sini * 32.f)), Vec3_Up());

    if (cgi.PointContents(org) & CONTENTS_MASK_LIQUID) {
      if (Randomb()) {
        continue;
      }
    }

    Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.particle3,
            .origin = org,
            .velocity = Vec3_Scale(forward, 256.f),
            .acceleration = Vec3_Add(accel, Vec3_Scale(Vec3_RandomDir(), 192.f)),
            .friction = 2048.f,
            .lifetime = coreLifetime + Randomf() * 120,
            .size = 1.f,
            .sizeVelocity = 1.0 / MILLIS_TO_SECONDS(coreLifetime),
            .color = Color3f(color.x / 2, color.y / 2, color.z / 2).vec3,
            .lighting = 1.f,
    });

    if (i % 3 == 0) {
      const int32_t h = (int32_t) hue + RandomRangei(10, 20) % 360;
      const Vec3 altColor = ColorHSV(h, 0.f, 1.f).vec3;
      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.particle3,
        .origin = org,
        .velocity = Vec3_Scale(Vec3_RandomDir(), 64.f),
        .acceleration = MakeVec3(RandomRangef(-64.f, 64.f), RandomRangef(-64.f, 64.f), -SPRITE_GRAVITY),
        .lifetime = vaporLifetime + Randomf() * 160,
        .size = 2.5f,
        .sizeVelocity = -.5f / MILLIS_TO_SECONDS(vaporLifetime),
        .color = altColor,
        .lighting = 1.f,
      });
    }
  }

  // Core beam
  Cg_AddSprite(&(CGameSprite) {
    .type = SPRITE_BEAM,
    .origin = start,
    .termination = end,
    .image = cgameMedia.beams.rail,
    .flags = SPRITE_BEAM_REPEAT,
    .size = 3.f,
    .lifetime = 400,
    .color = color,
  });

  // Check for explosion effect on solids

  if (flags & SURF_SKY) {
    return;
  }

  // Impact light
  Cg_AddLight(&(CGameLight) {
    .origin = Vec3_Fmaf(end, 1.f, dir),
    .radius = 12.f,
    .color = color,
    .intensity = 10.f,
    .decay = 800.f,
  });

  // hit billboards
  for (int32_t i = 0; i < 2; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .origin = Vec3_Add(end, dir),
      .atlasImage = cgameMedia.sprites.flash,
      .lifetime = 250,
      .size = 120.f,
      .sizeVelocity = RandomRangef(100.f, 200.f),
      .rotation = RandomRadian(),
      .rotationVelocity = i == 0 ? .66f : -.66f,
      .color = color,
    });
  }

  // slug debris
  if ((cgi.PointContents(end) & CONTENTS_MASK_LIQUID) == 0) {

    for (int32_t i = 0; i < 32; i++) {
      const uint32_t lifetime = 2000 + Randomf() * 300;
      const float size = 2.f + Randomf();

      if (!Cg_AddSprite(&(CGameSprite) {
          .atlasImage = cgameMedia.sprites.particle2,
          .origin = Vec3_Add(end, Vec3_RandomRange(-4.f, 4.f)),
          .velocity = Vec3_RandomRange(-200.f, 200.f),
          .acceleration.z = -SPRITE_GRAVITY * 2.f,
          .lifetime = lifetime,
          .size = size,
          .sizeVelocity = -size / MILLIS_TO_SECONDS(lifetime),
          .bounce = .4f,
          .color = color,
          .lighting = 1.f,
        })) {
        break;
      }
    }
  }

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.slug[Randomi() % lengthof(cgameMedia.decals.burn)],
    .origin = end,
    .radius = RandomRangef(8.f, 12.f),
    .color = Color3fv(color),
    .lifetime = 12000 + Randomf() * 4000,
    .rotation = RandomRadian()
  });
}

/**
 * @brief Packs two entity indices into a void pointer for use as BFG laser sprite data.
 */
typedef union {
  struct {
    uint16_t org, dest;
  };

  void *data;
} CGameBfgLaserData;

/**
 * @brief Think callback that updates a BFG laser beam's endpoints from the linked entity origins each frame.
 */
static void Cg_BfgLaserThink(CGameSprite *sprite, float life, float delta) {

  const CGameBfgLaserData data = { .data = sprite->data };

  const Vec3 org = cgi.client->entities[data.org].origin;
  const Vec3 end = cgi.client->entities[data.dest].origin;

  sprite->origin = org;
  sprite->termination = end;

  if (cgi.BoxContents(Box3_FromPoints((const Vec3[]) { org, end }, 2)) & CONTENTS_MASK_LIQUID) {
    Cg_BubbleTrail(NULL, org, end, 4.f);
  }
}

/**
 * @brief Spawns a faint BFG laser beam sprite targeting a dead entity (corpse or giblet).
 */
static void Cg_BfgLaserDeadEffect(const int16_t orgEntity, const int16_t destEntity) {

  const Vec3 org = cgi.client->entities[orgEntity].origin;
  const Vec3 end = cgi.client->entities[destEntity].origin;

  Cg_AddSprite(&(CGameSprite) {
    .type = SPRITE_BEAM,
    .image = cgameMedia.beams.rail,
    .origin = org,
    .termination = end,
    .size = 1.5f,
    .flags = SPRITE_SERVER_TIME | SPRITE_DATA_NO_FREE,
    .color = ColorHSV(COLOR_HUE_GREEN, .5f, .5f).vec3,
    .data = ((CGameBfgLaserData) { .org = orgEntity, .dest = destEntity }).data,
    .Think = Cg_BfgLaserThink,
    .lighting = .25f,
  });
}

/**
 * @brief Spawns a persistent BFG laser beam sprite between two entities with a light and burn decal.
 */
static void Cg_BfgLaserEffect(const int16_t orgEntity, const int16_t destEntity) {

  const Vec3 org = cgi.client->entities[orgEntity].origin;
  const Vec3 end = cgi.client->entities[destEntity].origin;

  Cg_AddSprite(&(CGameSprite) {
    .type = SPRITE_BEAM,
    .image = cgameMedia.beams.rail,
    .origin = org,
    .termination = end,
    .size = 5.f,
    .flags = SPRITE_SERVER_TIME | SPRITE_DATA_NO_FREE,
    .color = ColorHSV(COLOR_HUE_GREEN, 1.f, 1.f).vec3,
    .data = ((CGameBfgLaserData) { .org = orgEntity, .dest = destEntity }).data,
    .Think = Cg_BfgLaserThink,
    .lighting = .5f,
  });

  Cg_AddLight(&(CGameLight) {
    .origin = end,
    .radius = 150.0,
    .color = MakeVec3(.8f, 1.f, .5f),
    .intensity = 3.f,
    .decay = 50,
  });

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.burn[Randomi() % lengthof(cgameMedia.decals.burn)],
    .origin = end,
    .radius = RandomRangef(12.f, 24.f),
    .color = ColorHSV(COLOR_HUE_GREEN, 1.f, 1.f),
    .lifetime = 10000 + Randomf() * 4000,
    .rotation = RandomRadian()
  });
}

/**
 * @brief Think callback that keeps a Quake II BFG laser anchored to its ball as it flies.
 */
static void Cg_Quake2BfgLaserThink(CGameSprite *sprite, float life, float delta) {

  const CGameBfgLaserData data = { .data = sprite->data };

  sprite->origin = cgi.client->entities[data.org].origin;
}

/**
 * @brief Spawns a Quake II BFG laser from the ball to where it ended. The game sends a new laser
 * each Quake II frame, so each lasts that long.
 */
static void Cg_Quake2BfgLaserEffect(const int16_t orgEntity, const Vec3 end) {

  const Vec3 org = cgi.client->entities[orgEntity].origin;

  Cg_AddSprite(&(CGameSprite) {
    .type = SPRITE_BEAM,
    .image = cgameMedia.beams.rail,
    .origin = org,
    .termination = end,
    .size = 4.f,
    .lifetime = 100,
    .flags = SPRITE_SERVER_TIME | SPRITE_DATA_NO_FREE,
    .color = ColorHSV(COLOR_HUE_GREEN, 1.f, 1.f).vec3,
    .data = ((CGameBfgLaserData) { .org = orgEntity }).data,
    .Think = Cg_Quake2BfgLaserThink,
    .lighting = .5f,
  });

  Cg_AddLight(&(CGameLight) {
    .origin = end,
    .radius = 80.f,
    .color = MakeVec3(.4f, 1.f, .4f),
    .intensity = 2.f,
    .decay = 100,
  });

  if (cgi.BoxContents(Box3_FromPoints((const Vec3[]) { org, end }, 2)) & CONTENTS_MASK_LIQUID) {
    Cg_BubbleTrail(NULL, org, end, 4.f);
  }
}

/**
 * @brief Spawns the green burst the Quake II BFG's delayed blast leaves on each entity it damages.
 */
static void Cg_Quake2BfgExplosionEffect(const Vec3 org) {

  Cg_AddSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.bfgExplosion2,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.bfgExplosion2, 30),
    .size = RandomRangef(60.f, 80.f),
    .rotation = RandomRadian(),
    .origin = org,
    .color = MakeVec3(1.f, 1.f, 1.f),
  });

  Cg_AddLight(&(const CGameLight) {
    .origin = org,
    .radius = 150.f,
    .color = MakeVec3(.4f, 1.f, .4f),
    .intensity = 2.f,
    .decay = 500
  });
}

/**
 * @brief Spawns BFG explosion sprites, flash billboards, a large burn decal, and a decaying light.
 */
static void Cg_BfgEffect(const Vec3 org, const SoundSample *sample) {
  // explosion 1
  for (int32_t i = 0; i < 4; i++) {

    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.bfgExplosion2,
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.bfgExplosion2, 15),
      .size = RandomRangef(200.f, 300.f),
      .sizeVelocity = 100.f,
      .sizeAcceleration = -10.f,
      .rotation = RandomRangef(0.f, 2.f * M_PI),
      .origin = Vec3_Fmaf(org, 50.f, Vec3_RandomDir()),
      .color = MakeVec3(1.f, 1.f, 1.f),
    });
  }

  // explosion 2
  for (int32_t i = 0; i < 4; i++) {

    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.bfgExplosion3,
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.bfgExplosion3, 15),
      .size = RandomRangef(200.f, 300.f),
      .sizeVelocity = 100.f,
      .sizeAcceleration = -10.f,
      .rotation = RandomRangef(0.f, 2.f * M_PI),
      .origin = Vec3_Fmaf(org, 50.f, Vec3_RandomDir()),
      .color = MakeVec3(1.f, 1.f, 1.f),
      .lighting = .5f,
    });
  }

  // impact flash 1
  for (uint32_t i = 0; i < 4; i++) {

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.flash,
      .origin = org,
      .lifetime = 600,
      .size = RandomRangef(300, 400),
      .rotation = RandomRadian(),
      .dir = Vec3_Random(),
      .color = MakeVec3(.6f, 1.f, .6f),
      .lighting = .3f,
    });
  }

  // impact flash 2
  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.flash,
    .origin = org,
    .lifetime = 600,
    .size = 400.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(.6f, 1.f, .6f),
    .lighting = .3f,
  });

  // glow
  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.particle,
    .origin = org,
    .lifetime = 1000,
    .size = 600.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(.6f, 1.f, .6f),
    .lighting = .2f,
  });

  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.burn[Randomi() % lengthof(cgameMedia.decals.burn)],
    .origin = org,
    .radius = RandomRangef(96.f, 128.f),
    .color = Color3f(.6f, 1.f, .6f),
    .lifetime = 18000 + Randomf() * 10000,
    .rotation = RandomRadian()
  });

  Cg_AddLight(&(const CGameLight) {
    .origin = org,
    .radius = 300.f,
    .color = MakeVec3(.4f, 1.f, .4f),
    .intensity = 3.f,
    .decay = 1500
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = sample,
    .origin = org,
  });
}

/**
 * @brief Think callback that translates the splash sprite upward proportional to its growth rate.
 */
static void Cg_SplashEffect_Think(CGameSprite *s, float life, float delta) {
  s->origin.z += .5f * delta * s->sizeVelocity;
}

/**
 * @brief Think callback that frees splash droplets when they descend back down to the water surface.
 */
static void Cg_SplashEffect_DropletThink(CGameSprite *s, float life, float delta) {

  const float z = (float) (intptr_t) s->data;
  if (s->origin.z < z && cgi.PointContents(s->origin) & CONTENTS_MASK_LIQUID) {

    s->lifetime = 0; // free the droplet

    if (Randomb()) {
      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.waterRing,
        .lifetime = 300,
        .origin = s->origin,
        .size = 4.f,
        .sizeVelocity = 4.f * 6.f,
        .rotation = RandomRadian(),
        .dir = Vec3_Up(),
        .color = MakeVec3(1.f, 1.f, 1.f),
        .lighting = 1.f
      });
    }
  }
}

/**
 * @brief Spawns a vertical splash column sprite and droplet particles at a liquid surface impact.
 */
static void Cg_SplashEffect(const RenderBspBrushSide *side, const Vec3 org, const Vec3 dir, float size) {

  // vertical spray

  const Vec3 color = Vec3_Scale(side->material->color.vec3, 0.5f);

  const float scale = Clampf01(size / 128.f);

  const uint32_t lifetime = 400 + 1600 * scale;

  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.splash0203,
    .lifetime = lifetime,
    .origin = Vec3_Fmaf(org, .5f, MakeVec3(0.f, 0.f, size)),
    .size = size,
    .sizeVelocity = size * 2.f / MILLIS_TO_SECONDS(lifetime),
    .color = color,
    .lighting = 1.f,
    .Think = Cg_SplashEffect_Think,
  });

  // splash droplets

  for (int32_t i = 0; i < 256 * scale; i++) {
    CGameSprite *p = Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .lifetime = INT32_MAX,
      .origin = org,
      .size = RandomRangef(1.f, 3.f),
      .velocity = Vec3_Scale(Vec3_RandomizeDir(dir, 0.125f), 100.f + RandomRangef(200.f, 400.f) * scale),
      .acceleration.z = -SPRITE_GRAVITY * 3.f,
      .color = color,
      .lighting = 1.f,
      .Think = Cg_SplashEffect_DropletThink,
      .data = (void *) (intptr_t) (org.z - 1.f),
      .flags = SPRITE_DATA_NO_FREE
    });

    if (!p) {
      break;
    }
  }
}

/**
 * @brief Spawns a ripple poof animation and an expanding ring decal on a liquid surface.
 */
static void Cg_RippleEffect(const RenderBspBrushSide *side, const Vec3 org, float size) {

  size *= RandomRangef(0.9f, 1.1f);

  const Vec3 color = side->material->color.vec3;

  float viscosity;
  if (side->contents & CONTENTS_LAVA) {
    viscosity = 10.f;
  } else if (side->contents & CONTENTS_SLIME) {
    viscosity = 20.f;
  } else {
    viscosity = 30.f;
  }

  // center decal
  if (Randomb()) {
    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.poof01,
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.poof01, 30.0f) * (viscosity * .1f),
      .origin = org,
      .size = size * 8.f,
      .sizeVelocity = size,
      .dir = Vec3_Up(),
      .rotation = RandomRadian(),
      .color = color,
      .lighting = 1.f
    });
  }

  // ring decal
  if (Randomb()) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.waterRing,
      .lifetime = 1000.f,
      .origin = org,
      .size = size * 4.f,
      .sizeVelocity = size * 6.f,
      .rotation = RandomRadian(),
      .dir = Vec3_Up(),
      .color = color,
      .lighting = 1.f
    });
  }
}

/**
 * @brief Spawns a ripple and optional splash effect at a liquid BSP brush side impact.
 */
static void Cg_RippleSplashEffect(const Vec3 org, const Vec3 dir, int32_t brushSide, float size, bool splash) {

  if (brushSide < 0 || brushSide >= cgi.WorldModel()->bsp->numBrushSides) {
    Cg_Warn("Invalid brush side %d\n", brushSide);
    return;
  }

  const RenderBspBrushSide *side = cgi.WorldModel()->bsp->brushSides + brushSide;

  Cg_RippleEffect(side, org, size);

  if (splash) {
    Cg_SplashEffect(side, org, dir, size);
  }
}

#if defined(G_HOOK)
/**
 * @brief Spawns hook impact spark particles, a brief light, and plays the hook impact sound.
 */
static void Cg_HookImpactEffect(const Vec3 org, const Vec3 dir) {

  for (int32_t i = 0; i < 32; i++) {

    if (!Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.particle,
        .origin = Vec3_Add(org, Vec3_RandomRange(-4.f, 4.f)),
        .velocity = Vec3_Add(Vec3_Scale(dir, 9.f), Vec3_RandomRange(-90.f, 90.f)),
        .acceleration = Vec3_Add(Vec3_RandomRange(-2.f, 2.f), MakeVec3(0.f, 0.f, -0.5f * SPRITE_GRAVITY)),
        .lifetime = 100 + (Randomf() * 150),
        .color = MakeVec3(1.f, 1.f, .4f),
        .size = 6.4f + Randomf() * 3.2f,
        .lighting = 1.f
      })) {
      break;
    }
  }

  Cg_AddLight(&(const CGameLight) {
    .origin = Vec3_Add(org, dir),
    .radius = 80.0,
    .color = MakeVec3(.7f, .5f, .5f),
    .intensity = 1.f,
    .decay = 850
  });

  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = cgameMedia.sounds.hookHit,
    .origin = org,
    .pitch = RandomRangei(-4, 5)
  });
}
#endif

/**
 * @brief Parses a temporary entity message from the server and dispatches the appropriate visual effect.
 */
void Cg_ParseTempEntity(void) {
  Vec3 pos, pos2, dir;
  int32_t i, j, k;

  const uint8_t type = cgi.ReadByte();

  switch (type) {

    case TE_TELEPORT:
      pos = cgi.ReadPosition();
      Cg_TeleporterEffect(pos);
      break;

    case TE_BLASTER:
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      i = cgi.ReadByte();
      Cg_BlasterEffect(pos, dir, Cg_ClientEffectColor(i, NULL, COLOR_HUE_ORANGE), cgameMedia.sounds.blasterHit);
      break;

    case TE_QUAKE2_BLASTER:
    case TE_QUAKE2_HYPERBLASTER:
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      i = cgi.ReadByte();
      Cg_BlasterEffect(pos, dir, Cg_EffectColor(NULL, COLOR_HUE_ORANGE),
                       type == TE_QUAKE2_BLASTER ? cgameMedia.sounds.blasterHit : cgameMedia.sounds.hyperblasterHit);
      break;

    case TE_TRACER:
      pos = cgi.ReadPosition();
      pos2 = cgi.ReadPosition();
      Cg_TracerEffect(pos, pos2);
      break;

    case TE_BULLET: // bullet hitting wall
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      Cg_BulletEffect(pos, dir);
      break;

    case TE_NAIL: // nail hitting wall
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      Cg_NailEffect(pos, dir);
      break;

    case TE_BLOOD: // projectile hitting flesh
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      i = cgi.ReadByte();
      Cg_BloodEffect(pos, dir, i);
      break;

    case TE_GIB: // player over-death
      pos = cgi.ReadPosition();
      Cg_GibEffect(pos, 12);
      break;

    case TE_SPARKS: // player damage sparks
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      i = cgi.ReadByte();
      Cg_SparksEffect(pos, dir, i);
      break;

    case TE_HYPERBLASTER: // hyperblaster hitting wall
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      Cg_HyperblasterEffect(pos, dir);
      break;

    case TE_LIGHTNING_DISCHARGE: // lightning discharge in water
      pos = cgi.ReadPosition();
      Cg_LightningDischargeEffect(pos);
      break;

    case TE_RAIL: { // railgun effect
      pos = cgi.ReadPosition();
      pos2 = cgi.ReadPosition();
      dir = cgi.ReadDir();
      const int32_t flags = cgi.ReadLong();
      const int32_t client = cgi.ReadByte();
      float hue;
      Cg_ClientEffectColor(client, &hue, COLOR_HUE_CYAN);
      if (client == cgi.client->frame.ps.client && Cg_ViewIsSelf()) {
        pos = cgameState.clients[client].weaponMuzzle;
      }
      Cg_RailEffect(pos, pos2, dir, flags, hue);
      break;
    }

    case TE_QUAKE2_RAIL: {
      pos = cgi.ReadPosition();
      pos2 = cgi.ReadPosition();
      const int32_t client = cgi.ReadByte();
      if (client == cgi.client->frame.ps.client && Cg_ViewIsSelf()) {
        pos = cgameState.clients[client].weaponMuzzle;
      }
      Cg_Quake2RailEffect(pos, pos2);
      break;
    }

    case TE_EXPLOSION: // rocket and grenade explosions
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      Cg_ExplosionEffect(pos, dir, cgameMedia.sounds.explosion);
      Cg_DemoSummaryExplosion(pos);
      break;

    case TE_QUAKE2_ROCKET_EXPLOSION:
    case TE_QUAKE2_GRENADE_EXPLOSION:
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      Cg_ExplosionEffect(pos, dir, cgameMedia.sounds.explosion);
      break;

    case TE_BFG_LASER:
      i = cgi.ReadShort();
      j = cgi.ReadShort();
      if (i < 0 || i >= MAX_ENTITIES || j < 0 || j >= MAX_ENTITIES) {
        Cg_Warn("TE_BFG_LASER: invalid entity index %d, %d\n", i, j);
        break;
      }
      Cg_BfgLaserEffect(j, i);
      break;

    case TE_BFG_LASER_DEAD:
      i = cgi.ReadShort();
      j = cgi.ReadShort();
      if (i < 0 || i >= MAX_ENTITIES || j < 0 || j >= MAX_ENTITIES) {
        Cg_Warn("TE_BFG_LASER_DEAD: invalid entity index %d, %d\n", i, j);
        break;
      }
      Cg_BfgLaserDeadEffect(j, i);
      break;

    case TE_BFG: // bfg explosion
      pos = cgi.ReadPosition();
      Cg_BfgEffect(pos, cgameMedia.sounds.bfgHit);
      break;

    case TE_QUAKE2_BFG_LASER:
      i = cgi.ReadShort();
      pos = cgi.ReadPosition();
      if (i < 0 || i >= MAX_ENTITIES) {
        Cg_Warn("TE_QUAKE2_BFG_LASER: invalid entity index %d\n", i);
        break;
      }
      Cg_Quake2BfgLaserEffect(i, pos);
      break;

    case TE_QUAKE2_BFG_EXPLOSION:
      pos = cgi.ReadPosition();
      Cg_Quake2BfgExplosionEffect(pos);
      break;

    case TE_QUAKE2_BFG_BIGEXPLOSION:
      pos = cgi.ReadPosition();
      Cg_BfgEffect(pos, cgameMedia.sounds.bfgHit);
      break;

    case TE_BUBBLES: // bubbles chasing projectiles in water
      pos = cgi.ReadPosition();
      pos2 = cgi.ReadPosition();
      i = cgi.ReadByte();
      Cg_BubbleTrail(NULL, pos, pos2, (float) i);
      break;

    case TE_RIPPLE: // liquid surface ripples
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      i = cgi.ReadLong();
      j = cgi.ReadByte();
      k = cgi.ReadByte();
      Cg_RippleSplashEffect(pos, dir, i, j, k);
      break;

#if defined(G_HOOK)
    case TE_HOOK_IMPACT: // grapple hook impact
      pos = cgi.ReadPosition();
      dir = cgi.ReadDir();
      Cg_HookImpactEffect(pos, dir);
      break;
#endif


    default:
      Cg_Warn("Unknown type: %d\n", type);
      return;
  }
}
