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
 * @brief The kite balloons: a balloon on its tether, charred as it burns,
 * its fire, and its crash, and the wreck that burns where it fell.
 */

/**
 * @brief The kite balloon's model, which the game gives its entities as it would any model.
 */
static const RenderModel *balloonModel;

/**
 * @brief The balloons' liveries, by the team the game tells by a balloon's animation: the Entente's
 * roundel at 1 and the Central Powers' cross at 2, both skins of the envelope. Team 0, which is neither's,
 * has none, and is the envelope as it is modelled.
 */
static CGameModelSkin balloonSkins[3];

/**
 * @brief The kite balloons that the maps hang over the lines. The envelope is 28 m by 9 m, its model's
 * origin is its middle, and its basket hangs 9 m beneath: the tether is made fast to a ring 11.4 m
 * below that point, which the cable is drawn from.
 */
#define CG_BALLOON_TETHER_DEPTH 11.4f

/**
 * @return The point, in the world, that the tether is made fast to under a balloon at the origin and
 * the angles.
 */
static Vec3 Cg_BalloonTether(const Vec3 origin, const Vec3 angles) {

  Vec3 up;
  Vec3_Vectors(angles, NULL, NULL, &up);

  return Vec3_Fmaf(origin, -CG_BALLOON_TETHER_DEPTH, up);
}

/**
 * @see cg_aces.h
 */
void Cg_LoadBalloons(void) {

  balloonModel = cgi.LoadModel("models/mapobjects/balloon/balloon.obj");

  memset(balloonSkins, 0, sizeof(balloonSkins));
  for (int32_t i = 1; i < (int32_t) lengthof(balloonSkins); i++) {
    if (!Cg_LoadModelSkin(va("models/mapobjects/balloon/team%d.skin", i), &balloonSkins[i])) {
      Cg_Warn("Failed to load the balloon's livery for team %d\n", i);
    }
  }
}

/**
 * @see cg_aces.h
 */
const RenderModel *Cg_BalloonModel(void) {
  return balloonModel;
}

/**
 * @brief The balloon's burning, from the top of its envelope, which the game tells it by its entity's
 * fire, and how much of it has burnt, by its animation: flames, black smoke that streams off, and the
 * light of it. A burning wreck on the ground burns the same, from a point, and less as it burns out.
 */
#define CG_BALLOON_FIRE_INTERVAL 40
#define CG_BALLOON_LENGTH 28.f

/**
 * @brief How often, in milliseconds, each section of an airship's hull that is alight throws up its flames and its
 * smoke, and how many flames it throws up each time.
 */
#define CG_AIRSHIP_FIRE_INTERVAL 60
#define CG_AIRSHIP_FLAMES 5

/**
 * @brief How many times as far as other objects a balloon is drawn: it is aloft, and a target that
 * pilots seek from kilometres off.
 */
#define CG_BALLOON_DISTANCE 4.f

static void Cg_BalloonFire(ClientEntity *ent, float burn, bool wreck) {

  if (!Cg_TrailDue(&ent->timestamp, CG_BALLOON_FIRE_INTERVAL)) {
    return;
  }

  Vec3 forward, right, up;
  Vec3_Vectors(ent->angles, &forward, &right, &up);

  // a wreck's fire, in its game's word, dies down to nothing, and what burns is less
  const float strength = wreck ? burn : .4f + .6f * burn;

  Cg_AddLight(&(const CGameLight) {
    .origin = Vec3_Fmaf(ent->origin, wreck ? 3.f : 5.f, Vec3_Up()),
    .radius = (wreck ? 40.f : 70.f) * (.4f + .6f * strength),
    .color = MakeVec3(1.f, .55f, .25f),
    .intensity = 2.f,
    .decay = 120,
  });

  const int32_t flames = 1 + (int32_t) (strength * 5.f);

  for (int32_t i = 0; i < flames; i++) {
    Vec3 point;

    if (wreck) {
      point = Vec3_Add(ent->origin, MakeVec3(RandomRangef(-7.f, 7.f), RandomRangef(-7.f, 7.f), RandomRangef(.5f, 2.f)));
    } else {
      // along the top of the envelope, where it burns first, and spreading with the fire
      const float reach = .3f + .7f * burn;
      point = Vec3_Fmaf(ent->origin, RandomRangef(-1.f, 1.f) * CG_BALLOON_LENGTH * .45f * reach, forward);
      point = Vec3_Fmaf(point, RandomRangef(-2.5f, 2.5f), right);
      point = Vec3_Fmaf(point, RandomRangef(2.5f, 4.8f), up);
    }

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.flame,
      .origin = point,
      .velocity = MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), RandomRangef(3.f, 8.f)),
      .lifetime = 500 + Randomf() * 500,
      .size = RandomRangef(3.f, 6.5f) * (wreck ? .7f : 1.f),
      .sizeVelocity = -2.f,
      .rotation = RandomRadian(),
      .color = ColorHSV(RandomRangef(15.f, 45.f), 1.f, 1.f).vec3,
    });
  }

  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(ent->origin, MakeVec3(RandomRangef(-3.f, 3.f), RandomRangef(-3.f, 3.f), wreck ? 2.f : 5.f)),
    .velocity = MakeVec3(RandomRangef(-1.5f, 1.5f), RandomRangef(-1.5f, 1.5f), RandomRangef(6.f, 12.f)),
    .size = RandomRangef(5.f, 8.f),
    .sizeVelocity = 3.f,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.3f, .3f),
    .lifetime = 4000 + Randomf() * 3000,
    .color = MakeVec3(.07f, .06f, .05f),
    .endColor = Vec3_One(),
    .flags = SPRITE_DARKEN,
  });
}

/**
 * @see cg_aces.h
 */
float Cg_AirshipChar(const ClientEntity *ent) {

  const int32_t lit = (int32_t) ent->current.AIRCRAFT_BURNING;

  int32_t count = 0;
  for (int32_t i = 0; i < G_AIRSHIP_SECTIONS; i++) {
    count += (lit >> i) & 1;
  }

  return 1.f - .8f * count / G_AIRSHIP_SECTIONS;
}

/**
 * @see cg_aces.h
 */
void Cg_AirshipFire(ClientEntity *ent, const PMoveAircraft *a, uint32_t *time, const Vec3 origin, const Vec3 forward, const Vec3 right, const Vec3 up) {

  const int32_t lit = (int32_t) ent->current.AIRCRAFT_BURNING;

  if (!lit || !(ent->current.effects & EF_ENGINE_FIRE) || !Cg_TrailDue(time, CG_AIRSHIP_FIRE_INTERVAL)) {
    return;
  }

  // the gas burns, and not the cars and the propellers that hang from it, which its bounds take in
  Box3 gas = a->bounds;
  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == PM_ZONE_GAS) {
      gas = a->hitBoxes[i];
    }
  }

  const Vec3 center = Box3_Center(gas), size = Box3_Size(gas);
  const float length = size.x / G_AIRSHIP_SECTIONS, girth = .5f * size.y;

  for (int32_t i = 0; i < G_AIRSHIP_SECTIONS; i++) {

    if (!(lit & (1 << i))) {
      continue;
    }

    // the hull tapers to its nose and its tail, and the fire with it
    const float along = (i + .5f) / G_AIRSHIP_SECTIONS * 2.f - 1.f;
    const float radius = girth * sqrtf(1.f - .8f * along * along);

    const Vec3 middle = Vec3_Fmaf(Vec3_Fmaf(origin, gas.maxs.x - (i + .5f) * length, forward), center.z, up);

    Cg_AddLight(&(const CGameLight) {
      .origin = Vec3_Fmaf(middle, radius + 6.f, Vec3_Up()),
      .radius = 12.f * girth * RandomRangef(.85f, 1.f),
      .color = MakeVec3(1.f, .55f, .25f),
      .intensity = 3.f,
      .decay = 2 * CG_AIRSHIP_FIRE_INTERVAL,
    });

    // flames wrap its sides and stand off its back, where the gas goes up
    for (int32_t j = 0; j < CG_AIRSHIP_FLAMES; j++) {

      const float round = Radians(RandomRangef(-110.f, 110.f));

      Vec3 point = Vec3_Fmaf(middle, RandomRangef(-.55f, .55f) * length, forward);
      point = Vec3_Fmaf(point, sinf(round) * radius, right);
      point = Vec3_Fmaf(point, cosf(round) * radius, up);

      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.flame,
        .origin = point,
        .velocity = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), RandomRangef(8.f, 20.f)),
        .lifetime = 600 + Randomf() * 700,
        .size = RandomRangef(.6f, 1.3f) * girth,
        .sizeVelocity = -.3f * girth,
        .rotation = RandomRadian(),
        .rotationVelocity = RandomRangef(-.6f, .6f),
        .color = ColorHSV(RandomRangef(15.f, 45.f), 1.f, 1.f).vec3,
      });
    }

    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(Vec3_Fmaf(middle, radius, up), Vec3_RandomRange(-.4f * girth, .4f * girth)),
      .velocity = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), RandomRangef(12.f, 20.f)),
      .size = RandomRangef(1.f, 1.6f) * girth,
      .sizeVelocity = .6f * girth,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = 4000 + Randomf() * 3000,
      .color = MakeVec3(.07f, .06f, .05f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }
}

/**
 * @see cg_aces.h
 */
bool Cg_AddBalloon(ClientEntity *ent) {

  const EntityState *s = &ent->current;
  const RenderModel *model = s->model1 ? cgi.client->models[s->model1] : NULL;

  const bool burning = s->effects & EF_ENGINE_FIRE;

  // a wreck is a fire on the ground, which has no model
  if (!model) {
    if (!burning) {
      return false;
    }
    Cg_BalloonFire(ent, s->BALLOON_CHAR / 255.f, true);
    return true;
  }

  if (model != balloonModel) {
    return false;
  }

  // the fabric chars from buff to black as the fire spreads
  const float burn = s->BALLOON_CHAR / 255.f;
  const float char_ = 1.f - .88f * Smoothf(burn, 0.f, 1.f);

  RenderEntity e = {
    .id = ent,
    .model = model,
    .origin = ent->origin,
    .angles = ent->angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = MakeVec4(char_, char_, char_, 1.f),
    .fadeDistance = Cg_ObjectDistance() * CG_BALLOON_DISTANCE,
  };

  Cg_ApplyModelSkin(s->BALLOON_LIVERY < lengthof(balloonSkins) ? &balloonSkins[s->BALLOON_LIVERY] : NULL, &e);

  // its cable goes with it, but its fire is seen from farther off than it is
  const bool drawn = cgi.AddEntity(cgi.view, &e) != NULL;

  if (drawn && !Vec3_Equal(ent->BALLOON_WINCH, Vec3_Zero())) {
    cgi.AddBeam(cgi.view, &(const RenderBeam) {
      .start = Cg_BalloonTether(ent->origin, ent->angles),
      .end = ent->BALLOON_WINCH,
      .color = MakeVec3(.3f, .28f, .26f),
      .image = cgameMedia.beams.hook,
      .size = .5f,
      .flags = SPRITE_BEAM_REPEAT | SPRITE_DARKEN,
    });
  }

  if (burning) {
    Cg_BalloonFire(ent, burn, false);
  }

  return true;
}

/**
 * @see cg_aces.h
 */
void Cg_BalloonCrash(const Vec3 origin) {

  Cg_Burst(origin, 1.f, true);

  const Vec3 center = Vec3_Add(origin, MakeVec3(0.f, 0.f, 4.f));

  Cg_AddLight(&(const CGameLight) {
    .origin = center,
    .radius = 90.f,
    .color = MakeVec3(1.f, .55f, .2f),
    .intensity = 4.f,
    .decay = 1500,
  });

  for (int32_t i = 0; i < 6; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.explosion,
      .origin = Vec3_Add(center, MakeVec3(RandomRangef(-9.f, 9.f), RandomRangef(-9.f, 9.f), RandomRangef(0.f, 6.f))),
      .velocity = MakeVec3(0.f, 0.f, RandomRangef(1.f, 5.f)),
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, RandomRangef(18.f, 26.f)),
      .size = RandomRangef(10.f, 16.f),
      .sizeVelocity = 5.f,
      .rotation = RandomRadian(),
      .color = MakeVec3(1.f, 1.f, 1.f),
    });
  }

  // the column of smoke that hangs over a burning balloon
  for (int32_t i = 0; i < 16; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, MakeVec3(RandomRangef(-6.f, 6.f), RandomRangef(-6.f, 6.f), RandomRangef(0.f, 5.f))),
      .velocity = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), RandomRangef(10.f, 22.f)),
      .size = RandomRangef(6.f, 10.f),
      .sizeVelocity = 3.5f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangef(6000.f, 9000.f),
      .color = MakeVec3(.07f, .06f, .05f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }

  for (int32_t i = 0; i < 14; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.flame,
      .origin = Vec3_Add(origin, MakeVec3(RandomRangef(-8.f, 8.f), RandomRangef(-8.f, 8.f), RandomRangef(.5f, 3.f))),
      .velocity = MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), RandomRangef(3.f, 9.f)),
      .lifetime = RandomRangef(900.f, 1800.f),
      .size = RandomRangef(4.f, 8.f),
      .sizeVelocity = -2.f,
      .color = ColorHSV(RandomRangef(20.f, 45.f), 1.f, 1.f).vec3,
    });
  }
}
