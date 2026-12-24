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
 * @brief The artillery: the pieces, whole or wrecked; their shells in flight, and the whistle of each,
 * and of a falling bomb; a piece's firing, its flash, its smoke and its report, heard as far as it
 * carries, once the sound of it has crossed the ground to the listener; a shell's burst; and a piece's
 * destruction. And the pieces that the server publishes, by name, for the chart and the markers.
 */

/**
 * @brief The shell's model, a unit across, which is drawn to its calibre, and the whistle of a shell, or
 * a bomb, in flight.
 */
static const RenderModel *shellModel;

/**
 * @brief A gun that fires at aircraft, in its parts: its base, which stands; its mount, which turns; and its gun, which
 * tilts, too, about its trunnions, so many metres above the piece's origin.
 */
typedef struct {
  const RenderModel *base, *mount, *gun;
  float trunnions;
} CGameMountedGun;

static CGameMountedGun mountedGuns[2];
static SoundSample *whistleSample;

/**
 * @brief How far off, in metres, a projectile's whistle is heard, and how much of its velocity its
 * whistle is shifted by: OpenAL reckons a Doppler shift from it without the time the sound takes to
 * travel, so that a shell near the speed of sound would be heard pitched up eightfold as it comes, as no
 * ear hears one; half of it sweeps the whistle down about an octave and a half as the shell passes.
 */
#define CG_WHISTLE_RANGE 450.f
#define CG_WHISTLE_DOPPLER .5f

/**
 * @brief The calibre, in millimetres, that the whistle is heard at as it was recorded: a smaller shell
 * whistles higher, and a larger lower, by half an octave to the doubling.
 */
#define CG_WHISTLE_CALIBRE 114.f

/**
 * @brief The speed of sound, in metres per second, at which a report crosses the ground; how long, in
 * milliseconds, one is carried, as far as 10 km; and the most on their way at once.
 */
#define CG_SOUND_SPEED 343.f
#define CG_REPORT_LIFE 30000
#define CG_MAX_REPORTS 32

/**
 * @brief The distance, in metres, at which a report is heard at half its loudness, which falls away as
 * a thunderclap's does, far more slowly than the stage's other sounds: a gun's, and a shell's burst.
 */
#define CG_REPORT_FIRE 600.f
#define CG_REPORT_BURST 450.f

/**
 * @brief The distance, in metres, at which an anti-aircraft gun's shell's burst is heard at half its
 * loudness, a crump that carries less than a field gun's shell's, which throws up the earth; and the
 * longest, in milliseconds, that its puff hangs, drifting with the wind.
 */
#define CG_REPORT_FLAK 300.f
#define CG_FLAK_PUFF_LIFE 40000

/**
 * @brief A report on its way to the listener: where and when it was made, how far it carries, and its
 * pitch.
 */
typedef struct {
  Vec3 origin;
  uint32_t time;
  float reach;
  int32_t pitch;
} CGameReport;

static CGameReport reports[CG_MAX_REPORTS];
static int32_t numReports;

/**
 * @brief An anti-aircraft gun's shell's trail is a thread of pale smoke, a beam a little over a tenth of a
 * second of its flight long, about where it flew: as wide, in metres, as it began, and as it spreads, each
 * second; as bright as it begins, which it is the fainter for, the wider it spreads; and how long, in
 * milliseconds, it lingers after the shell bursts. A real shell left no trail to speak of: this is to read
 * where the guns are, as a pilot over the lines learned to by their bursts' pattern, and is kept faint.
 */
#define CG_FLAK_TRAIL_WIDTH .6f
#define CG_FLAK_TRAIL_SPREAD .35f
#define CG_FLAK_TRAIL_COLOR .22f
#define CG_FLAK_TRAIL_LINGER 4000

/**
 * @brief The ticks of its flight between the points of a trail, the most points one holds, enough for the
 * longest fuse, and the most shells in flight, or lingering, at once.
 */
#define CG_FLAK_TRAIL_TICKS 4
#define CG_FLAK_TRAIL_POINTS (20 * QUETOO_TICK_RATE / CG_FLAK_TRAIL_TICKS + 2)
#define CG_MAX_FLAK_SHELLS 64

/**
 * @brief An anti-aircraft gun's shell, flown to its burst as it is fired, as the game flies it: the points
 * of its flight, each with the time it passed it and the wind there, and when it was fired, and when it
 * burst, as the game said, or 0 until it does.
 */
typedef struct {
  Vec3 points[CG_FLAK_TRAIL_POINTS];
  Vec3 winds[CG_FLAK_TRAIL_POINTS];
  uint32_t times[CG_FLAK_TRAIL_POINTS];
  int32_t numPoints;
  uint32_t fired;
  uint32_t burst;
} CGameFlakShell;

static CGameFlakShell flakShells[CG_MAX_FLAK_SHELLS];
static int32_t numFlakShells;

/**
 * @brief The pieces, as the server publishes them, and the level they were read for.
 */
static CGameArtillery artillery[MAX_ARTILLERY];
static int32_t numArtillery;
static bool artilleryRead;
static char artilleryLevel[MAX_QPATH];

/**
 * @see cg_aces.h
 */
void Cg_LoadArtillery(void) {

  shellModel = cgi.LoadModel("models/projectiles/shell/shell.obj");

  mountedGuns[0] = (CGameMountedGun) {
    .base = cgi.LoadModel(FLAK_MODEL),
    .mount = cgi.LoadModel("models/mapobjects/artillery/aa-gun/mount.obj"),
    .gun = cgi.LoadModel("models/mapobjects/artillery/aa-gun/gun.obj"),
    .trunnions = FLAK_TRUNNIONS,
  };

  mountedGuns[1] = (CGameMountedGun) {
    .base = cgi.LoadModel(NEST_MODEL),
    .mount = cgi.LoadModel("models/mapobjects/artillery/machine-gun/mount.obj"),
    .gun = cgi.LoadModel("models/mapobjects/artillery/machine-gun/gun.obj"),
    .trunnions = NEST_TRUNNIONS,
  };
  whistleSample = cgi.LoadSample("artillery/whistle", ASSET_CONTEXT_SOUNDS);

  numReports = 0;
  numFlakShells = 0;
  artilleryRead = false;
}

/**
 * @see cg_aces.h
 */
void Cg_ArtilleryChanged(void) {
  artilleryRead = false;
}

/**
 * @see cg_aces.h
 */
const CGameArtillery *Cg_Artillery(int32_t *count) {

  const char *level = cgi.ConfigString(CS_BSP);
  if (Str_Compare(level, artilleryLevel)) {
    Str_Copy(artilleryLevel, level, sizeof(artilleryLevel));
    artilleryRead = false;
  }

  if (!artilleryRead) {
    artilleryRead = true;
    numArtillery = 0;

    for (int32_t i = 0; i < MAX_ARTILLERY; i++) {
      const char *info = cgi.ConfigString(CS_ARTILLERY + i);
      if (!*info) {
        continue;
      }

      CGameArtillery *a = &artillery[numArtillery++];
      memset(a, 0, sizeof(*a));

      char value[MAX_INFO_STRING_VALUE];

      InfoString_Get(info, "name", a->name, sizeof(a->name));
      InfoString_Get(info, "title", a->title, sizeof(a->title));

      InfoString_Get(info, "team", value, sizeof(value));
      a->team = *value ? (int32_t) strtol(value, NULL, 10) : TEAM_NONE;

      InfoString_Get(info, "piece", value, sizeof(value));
      a->piece = (int32_t) strtol(value, NULL, 10);

      InfoString_Get(info, "role", value, sizeof(value));
      a->role = (GameArtilleryRole) strtol(value, NULL, 10);

      InfoString_Get(info, "entity", value, sizeof(value));
      a->entity = *value ? (int32_t) strtol(value, NULL, 10) : -1;

      InfoString_Get(info, "origin", value, sizeof(value));
      sscanf(value, "%f %f %f", &a->origin.x, &a->origin.y, &a->origin.z);

      InfoString_Get(info, "destroyed", value, sizeof(value));
      a->destroyed = strtol(value, NULL, 10) != 0;
    }
  }

  *count = numArtillery;
  return artillery;
}

/**
 * @return The piece that the entity is, or NULL.
 */
static const CGameArtillery *Cg_ArtilleryForEntity(const ClientEntity *ent) {

  int32_t count;
  const CGameArtillery *pieces = Cg_Artillery(&count);

  for (int32_t i = 0; i < count; i++) {
    if (pieces[i].entity == ent->current.number) {
      return &pieces[i];
    }
  }

  return NULL;
}

/**
 * @see cg_aces.h
 */
void Cg_AddWhistle(const ClientEntity *ent, float octaves) {

  if (!whistleSample) {
    return;
  }

  const float distance = Vec3_Distance(ent->origin, cgi.view->origin);
  if (distance > CG_WHISTLE_RANGE) {
    return;
  }

  const float fade = 1.f - distance / CG_WHISTLE_RANGE;

  // a looping sound of its own, which it is told by, through the frames it flies
  Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
    .sample = whistleSample,
    .origin = ent->origin,
    .velocity = Vec3_Scale(Cg_EntityVelocity(ent), CG_WHISTLE_DOPPLER),
    .data = (void *) ent,
    .flags = S_PLAY_LOOP | S_PLAY_FRAME,
    .pitch = (int32_t) lroundf(octaves * TONES_PER_OCTAVE),
    .gain = Maxf(fade * fade, .01f),
  });
}

/**
 * @brief Fire and smoke from a wrecked piece: burning, flames and black smoke and the light of them; then
 * smoking, thinner and greyer.
 */
static void Cg_ArtilleryWreck(ClientEntity *ent, const RenderEntity *e, bool burning) {

  if (!Cg_TrailDue(&ent->timestamp, burning ? 60 : 160)) {
    return;
  }

  const Vec3 center = Vec3_Add(e->origin, MakeVec3(0.f, 0.f, 1.f));

  if (burning) {
    Cg_AddLight(&(const CGameLight) {
      .origin = Vec3_Add(center, MakeVec3(0.f, 0.f, 1.f)),
      .radius = 18.f,
      .color = MakeVec3(1.f, .55f, .25f),
      .intensity = 1.5f,
      .decay = 160,
    });

    for (int32_t i = 0; i < 2; i++) {
      Cg_AddSprite(&(CGameSprite) {
        .atlasImage = cgameMedia.sprites.flame,
        .origin = Vec3_Add(center, MakeVec3(RandomRangef(-1.2f, 1.2f), RandomRangef(-1.2f, 1.2f), RandomRangef(-.5f, .5f))),
        .velocity = MakeVec3(RandomRangef(-.4f, .4f), RandomRangef(-.4f, .4f), RandomRangef(1.5f, 3.5f)),
        .lifetime = 400 + Randomf() * 400,
        .size = RandomRangef(1.f, 2.f),
        .sizeVelocity = -.8f,
        .rotation = RandomRadian(),
        .color = ColorHSV(RandomRangef(15.f, 45.f), 1.f, 1.f).vec3,
      });
    }
  }

  Cg_AddWindSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.smoke,
    .origin = Vec3_Add(center, MakeVec3(RandomRangef(-1.f, 1.f), RandomRangef(-1.f, 1.f), 1.f)),
    .velocity = MakeVec3(RandomRangef(-.6f, .6f), RandomRangef(-.6f, .6f), RandomRangef(2.f, 4.f)),
    .size = RandomRangef(1.5f, 2.5f),
    .sizeVelocity = burning ? 1.2f : .8f,
    .rotation = RandomRadian(),
    .rotationVelocity = RandomRangef(-.3f, .3f),
    .lifetime = (burning ? 5000 : 3500) + Randomf() * 2000,
    .color = burning ? MakeVec3(.07f, .06f, .05f) : MakeVec3(.3f, .29f, .27f),
    .endColor = burning ? Vec3_One() : Vec3_Zero(),
    .lighting = burning ? 0.f : 1.f,
    .flags = burning ? SPRITE_DARKEN : 0,
  });
}

/**
 * @see cg_aces.h
 */
bool Cg_AddArtillery(ClientEntity *ent) {

  const EntityState *s = &ent->current;
  const RenderModel *model = s->model1 ? cgi.client->models[s->model1] : NULL;

  if (!model) {
    return false;
  }

  if (model == shellModel) {
    const float calibre = Maxf(s->SHELL_CALIBRE, 1) / 1000.f;

    cgi.AddEntity(cgi.view, &(const RenderEntity) {
      .id = ent,
      .model = model,
      .origin = ent->origin,
      .angles = ent->angles,
      .scale = calibre,
      .lerp = 1.f,
      .color = Vec4_One(),
      .effects = EF_NO_SHADOW,
    });

    Cg_AddWhistle(ent, .5f * log2f(CG_WHISTLE_CALIBRE / Maxf(s->SHELL_CALIBRE, 1)));
    return true;
  }

  if (!Cg_ArtilleryForEntity(ent)) {
    return false;
  }

  // a wreck is blackened by its fire
  const bool wreck = s->effects & EF_CORPSE;
  const float shade = wreck ? .22f : 1.f;

  RenderEntity e = {
    .id = ent,
    .model = model,
    .origin = ent->origin,
    .angles = ent->angles,
    .scale = 1.f,
    .lerp = 1.f,
    .color = MakeVec4(shade, shade, shade, 1.f),
    .fadeDistance = Cg_ObjectDistance(),
  };

  for (size_t i = 0; i < lengthof(mountedGuns); i++) {
    const CGameMountedGun *gun = &mountedGuns[i];

    if (model == gun->base) {
      e.angles = MakeVec3(0.f, ent->angles.y, 0.f);
      e.model = gun->mount;
      cgi.AddEntity(cgi.view, &e);

      e.angles.x = ent->angles.x;
      e.origin.z += gun->trunnions;
      e.model = gun->gun;
      cgi.AddEntity(cgi.view, &e);

      e.angles = Vec3_Zero();
      e.origin = ent->origin;
      e.model = model;
      break;
    }
  }

  cgi.AddEntity(cgi.view, &e);

  // its fire and its smoke are seen from farther off than it is
  if (s->effects & (EF_ENGINE_FIRE | EF_ENGINE_SMOKE)) {
    Cg_ArtilleryWreck(ent, &e, s->effects & EF_ENGINE_FIRE);
  }

  return true;
}

/**
 * @brief Sends a report on its way to the listener, from where it was made.
 */
static void Cg_AddReport(const Vec3 origin, float reach, int32_t pitch) {

  if (numReports == CG_MAX_REPORTS) {
    return;
  }

  reports[numReports++] = (CGameReport) {
    .origin = origin,
    .time = cgi.client->unclampedTime,
    .reach = reach,
    .pitch = pitch,
  };
}

/**
 * @see cg_aces.h
 */
void Cg_AddReports(void) {

  const Vec3 listener = cgi.view->origin;

  for (int32_t i = 0; i < numReports; i++) {
    const CGameReport *r = &reports[i];

    const uint32_t age = cgi.client->unclampedTime - r->time;
    const float distance = Vec3_Distance(r->origin, listener);

    if (age > CG_REPORT_LIFE) {
      reports[i--] = reports[--numReports];
      continue;
    }

    if (age * CG_SOUND_SPEED / 1000.f < distance) {
      continue;
    }

    // its loudness falls away with distance as a thunderclap's, which the stage's attenuation would not
    // let carry: so it is placed as near as the stage's reference, toward where it was made
    const float reference = cgameSoundReference;
    const Vec3 origin = distance > reference
        ? Vec3_Fmaf(listener, reference / distance, Vec3_Subtract(r->origin, listener))
        : r->origin;

    Cg_AddSample(cgi.stage, &(const SoundPlaySample) {
      .sample = cgameMedia.sounds.explosion,
      .origin = origin,
      .pitch = r->pitch - (int32_t) Minf(distance / 1000.f, 4.f), // and lower, the farther, as its highs are lost
      .gain = Clampf(r->reach / (r->reach + distance), .02f, 1.f),
    });

    reports[i--] = reports[--numReports];
  }
}

/**
 * @return The scale of a piece's effects, by its calibre in millimetres: 1 for the 4.5-inch.
 */
static float Cg_CalibreScale(int32_t calibre) {
  return Clampf(calibre / 114.3f, .5f, 2.f);
}

/**
 * @see cg_aces.h
 */
void Cg_ArtilleryFire(const Vec3 muzzle, const Vec3 dir, int32_t calibre) {

  const float k = Cg_CalibreScale(calibre);
  const Vec3 flash = Vec3_Fmaf(muzzle, 1.2f * k, dir);

  // the flash lights the ground about the piece, which at dusk and at night shows it from kilometres off, as
  // the flash spotters found the batteries
  Cg_AddLight(&(const CGameLight) {
    .origin = flash,
    .radius = 60.f * k,
    .color = MakeVec3(1.f, .75f, .45f),
    .intensity = 4.f,
    .decay = 250,
  });

  // the flash, a tongue of flame along the bore some 3 m long for a field gun and 5 m for the 6-inch, which a
  // pilot sees by day from a kilometre or more
  for (int32_t i = 0; i < 4; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.flame,
      .origin = Vec3_Fmaf(muzzle, (.5f + .9f * i) * k, dir),
      .velocity = Vec3_Scale(dir, 10.f),
      .lifetime = 120 + i * 40,
      .size = (3.f - .5f * i) * k,
      .sizeVelocity = 10.f * k,
      .rotation = RandomRadian(),
      .color = MakeVec3(1.f, .82f, .55f),
    });
  }

  // the smoke of the charge, blown out along the bore, a puff some 10 m across that hangs, spreads and
  // drifts with the wind for ten seconds or so: a pilot who hears a report, or sees a flash, finds the
  // battery by it
  for (int32_t i = 0; i < 10; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(Vec3_Fmaf(muzzle, RandomRangef(1.f, 6.f) * k, dir), Vec3_RandomRange(-1.f, 1.f)),
      .velocity = Vec3_Add(Vec3_Scale(dir, RandomRangef(3.f, 12.f)), MakeVec3(0.f, 0.f, RandomRangef(.4f, 1.4f))),
      .size = RandomRangef(2.5f, 4.f) * k,
      .sizeVelocity = 1.4f * k,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangef(8000.f, 14000.f),
      .color = MakeVec3(.58f, .56f, .53f),
      .lighting = 1.f,
    });
  }

  // and the dust that its blast raises off the ground before it, a brown cloud as broad, which settles
  // sooner
  const Vec3 ground = MakeVec3(flash.x, flash.y, muzzle.z - 1.4f * k);
  for (int32_t i = 0; i < 6; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(ground, MakeVec3(RandomRangef(-3.f, 3.f) * k, RandomRangef(-3.f, 3.f) * k, 0.f)),
      .velocity = MakeVec3(RandomRangef(-2.f, 2.f) + 4.f * dir.x, RandomRangef(-2.f, 2.f) + 4.f * dir.y, RandomRangef(.5f, 1.5f)),
      .size = RandomRangef(2.f, 3.5f) * k,
      .sizeVelocity = 1.2f * k,
      .rotation = RandomRadian(),
      .lifetime = RandomRangef(4000.f, 7000.f),
      .color = MakeVec3(.48f, .42f, .33f),
      .lighting = 1.f,
    });
  }

  // its report, deeper than a shell's burst
  Cg_AddReport(muzzle, CG_REPORT_FIRE * k, -TONES_PER_OCTAVE / 3);
}

/**
 * @see cg_aces.h
 */
void Cg_FlakShell(const Vec3 muzzle, const Vec3 dir, int32_t fuse) {

  // when every one is taken, the oldest gives way
  if (numFlakShells == CG_MAX_FLAK_SHELLS) {
    memmove(flakShells, flakShells + 1, sizeof(flakShells) - sizeof(flakShells[0]));
    numFlakShells--;
  }

  CGameFlakShell *shell = &flakShells[numFlakShells++];
  shell->numPoints = 0;
  shell->fired = cgi.client->unclampedTime;
  shell->burst = 0;

  // flown all at once, as the game flies it a tick at a time, to its burst, or to where it strikes the world
  Vec3 origin = muzzle, velocity = Vec3_Scale(dir, PM_FLAK_VELOCITY);

  shell->points[shell->numPoints] = origin;
  shell->winds[shell->numPoints] = Cg_WindAt(origin);
  shell->times[shell->numPoints++] = 0;

  for (uint32_t millis = QUETOO_TICK_MILLIS; shell->numPoints < CG_FLAK_TRAIL_POINTS; millis += QUETOO_TICK_MILLIS) {

    Vec3 end;
    bool done = Pm_FlakTick(origin, &velocity, millis, fuse / 1000.f, &end);

    const CollisionTrace tr = cgi.BoxTrace(origin, end, Box3_Zero(), 0, CONTENTS_MASK_SOLID | CONTENTS_MASK_LIQUID);
    if (tr.startSolid || tr.fraction < 1.f) {
      end = tr.end;
      done = true;
    }

    origin = end;

    if (done || (millis / QUETOO_TICK_MILLIS) % CG_FLAK_TRAIL_TICKS == 0) {
      shell->points[shell->numPoints] = origin;
      shell->winds[shell->numPoints] = Cg_WindAt(origin);
      shell->times[shell->numPoints++] = done ? (uint32_t) Mini(fuse, (int32_t) millis) : millis;
    }

    if (done) {
      break;
    }
  }
}

/**
 * @brief The game says that a shell burst at the point: the trail of the shell that the client game flew
 * there is done, though its own clock may not have got so far.
 */
static void Cg_FlakShellBurst(const Vec3 point) {

  for (int32_t i = 0; i < numFlakShells; i++) {
    CGameFlakShell *shell = &flakShells[i];
    if (!shell->burst && Vec3_Distance(shell->points[shell->numPoints - 1], point) < 2.f) {
      shell->burst = cgi.client->unclampedTime;
      return;
    }
  }
}

/**
 * @return A hash of the integer, from 0 to 1, by which each piece of a trail is a little brighter or wider
 * than the next, as a wisp of smoke is.
 */
static float Cg_FlakTrailHash(uint32_t k) {

  k = (k ^ 61u) ^ (k >> 16);
  k *= 9u;
  k ^= k >> 4;
  k *= 0x27d4eb2du;
  k ^= k >> 15;

  return (k & 0xffff) / 65535.f;
}

/**
 * @see cg_aces.h
 */
void Cg_AddFlakTrails(void) {

  if (!cgameMedia.beams.tracer) {
    numFlakShells = 0;
    return;
  }

  const uint32_t now = cgi.client->unclampedTime;

  for (int32_t i = 0; i < numFlakShells; i++) {
    CGameFlakShell *shell = &flakShells[i];

    const uint32_t flown = now - shell->fired;
    const uint32_t last = shell->times[shell->numPoints - 1];

    // a shell whose burst the game never told of, as one that left the world, bursts on the client's clock
    if (!shell->burst && flown >= last + 500) {
      shell->burst = shell->fired + last;
    }

    const float lingered = shell->burst ? (now - shell->burst) / (float) CG_FLAK_TRAIL_LINGER : 0.f;
    if (lingered >= 1.f) {
      flakShells[i--] = flakShells[--numFlakShells];
      continue;
    }

    const uint32_t head = shell->burst || flown > last ? last : flown;
    const float fade = 1.f - lingered;

    for (int32_t j = 0; j + 1 < shell->numPoints && shell->times[j] < head; j++) {

      // where it passed, and the next point, or how far toward it it has flown
      const float f = Clampf01((head - shell->times[j]) / (float) (shell->times[j + 1] - shell->times[j]));
      const Vec3 a = shell->points[j];
      const Vec3 b = Vec3_Mix(a, shell->points[j + 1], f);

      // the smoke drifts with the wind, and spreads, from the moment the shell passed
      const float age = (now - shell->fired - shell->times[j]) / 1000.f;
      const Vec3 drift = Vec3_Scale(shell->winds[j], age);

      const float wisp = Cg_FlakTrailHash(shell->fired * 31u + (uint32_t) j);
      const float width = Minf(CG_FLAK_TRAIL_WIDTH + CG_FLAK_TRAIL_SPREAD * age, 4.f) * (.8f + .4f * wisp);
      const float shade = CG_FLAK_TRAIL_COLOR * fade * (CG_FLAK_TRAIL_WIDTH / width) * (.75f + .5f * wisp);

      // each piece reaches a quarter beyond its ends, so that their soft ends overlap into one thread
      const Vec3 span = Vec3_Scale(Vec3_Subtract(b, a), .25f);

      cgi.AddBeam(cgi.view, &(const RenderBeam) {
        .start = Vec3_Add(Vec3_Subtract(a, span), drift),
        .end = Vec3_Add(Vec3_Add(b, span), drift),
        .size = width,
        .image = cgameMedia.beams.tracer,
        .color = MakeVec3(shade, shade, shade * .96f),
        .lighting = 1.f,
      });
    }
  }
}

/**
 * @see cg_aces.h
 */
void Cg_WaterSpray(const Vec3 point, float scale) {

  // thrown so much faster, it rises `scale` times as high, and takes so much longer to
  const float speed = sqrtf(scale);

  for (int32_t i = 0; i < 24; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.puffCloud,
      .origin = Vec3_Add(point, MakeVec3(RandomRangef(-1.f, 1.f) * scale, RandomRangef(-1.f, 1.f) * scale, 0.f)),
      .velocity = MakeVec3(RandomRangef(-1.5f, 1.5f), RandomRangef(-1.5f, 1.5f), RandomRangef(4.f, 20.f) * speed),
      .acceleration = MakeVec3(0.f, 0.f, -PM_GRAVITY),
      .size = RandomRangef(2.f, 3.5f) * scale,
      .sizeVelocity = 1.5f,
      .rotation = RandomRadian(),
      .lifetime = RandomRangef(1500.f, 2600.f) * speed,
      .color = CG_SPRAY_COLOR,
      .endColor = CG_SPRAY_COLOR,
      .opacity = CG_SPRAY_OPACITY,
      .lighting = 1.f,
      .flags = SPRITE_BLEND,
    });
  }
}

/**
 * @see cg_aces.h
 */
void Cg_ShellBurst(const Vec3 point, int32_t calibre, bool earth) {

  Cg_FlakShellBurst(point);


  const float k = Cg_CalibreScale(calibre);
  const Vec3 center = Vec3_Add(point, MakeVec3(0.f, 0.f, 1.f * k));

  Cg_AddReport(point, CG_REPORT_BURST * k, 0);

  if (!earth) {
    Cg_WaterSpray(point, k);
    return;
  }

  Cg_AddLight(&(const CGameLight) {
    .origin = center,
    .radius = 30.f * k,
    .color = MakeVec3(1.f, .6f, .3f),
    .intensity = 3.f,
    .decay = 450,
  });

  Cg_AddWindSprite(&(CGameSprite) {
    .animation = cgameMedia.sprites.explosion,
    .origin = center,
    .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, 30),
    .size = 6.f * k,
    .sizeVelocity = 3.f * k,
    .rotation = RandomRadian(),
    .color = MakeVec3(1.f, 1.f, 1.f),
  });

  // the earth it throws up, in a fountain that falls back, and the smoke that hangs over its crater
  for (int32_t i = 0; i < 10; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, Vec3_RandomRange(-k, k)),
      .velocity = MakeVec3(RandomRangef(-4.f, 4.f) * k, RandomRangef(-4.f, 4.f) * k, RandomRangef(8.f, 22.f) * k),
      .acceleration = MakeVec3(0.f, 0.f, -PM_GRAVITY),
      .size = RandomRangef(.8f, 1.6f) * k,
      .sizeVelocity = .6f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-1.f, 1.f),
      .lifetime = RandomRangef(1600.f, 2800.f),
      .color = MakeVec3(.3f, .25f, .2f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }

  for (int32_t i = 0; i < 7; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(center, Vec3_RandomRange(-1.5f * k, 1.5f * k)),
      .velocity = MakeVec3(RandomRangef(-2.f, 2.f), RandomRangef(-2.f, 2.f), RandomRangef(3.f, 9.f) * k),
      .size = RandomRangef(2.5f, 4.f) * k,
      .sizeVelocity = 1.5f * k,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.3f, .3f),
      .lifetime = RandomRangef(3500.f, 6000.f),
      .color = MakeVec3(.5f, .47f, .43f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }

  // its crater, seen from the air long after the smoke has gone: the earth it throws reaches some
  // 5 m for a field gun's shell and 9 m for a 6-inch howitzer's
  Cg_AddDecal(&(RenderDecal) {
    .image = cgameMedia.decals.crater[Randomi() % lengthof(cgameMedia.decals.crater)],
    .origin = point,
    .radius = RandomRangef(5.f, 6.5f) * Clampf(calibre / 84.f, 1.f, 2.f) * .8f,
    .color = COLOR_RGB_WHITE,
    .lifetime = 120000 + Randomf() * 60000,
    .rotation = RandomRadian(),
  });
}

/**
 * @see cg_aces.h
 */
void Cg_FlakBurst(const Vec3 point) {

  Cg_FlakShellBurst(point);

  Cg_AddReport(point, CG_REPORT_FLAK, TONES_PER_OCTAVE / 4);

  // its flash, red in the black, which at night is all that is seen of it
  Cg_AddLight(&(const CGameLight) {
    .origin = point,
    .radius = 40.f,
    .color = MakeVec3(1.f, .55f, .25f),
    .intensity = 3.f,
    .decay = 300,
  });

  Cg_AddSprite(&(CGameSprite) {
    .atlasImage = cgameMedia.sprites.flame,
    .origin = point,
    .lifetime = 160,
    .size = 4.f,
    .sizeVelocity = 25.f,
    .rotation = RandomRadian(),
    .color = MakeVec3(1.f, .6f, .3f),
  });

  // its fragments, flung out, seen only near
  for (int32_t i = 0; i < 10; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.particle,
      .origin = point,
      .velocity = Vec3_Scale(Vec3_RandomDir(), RandomRangef(60.f, 120.f)),
      .acceleration.z = -PM_GRAVITY,
      .lifetime = RandomRangeu(300, 600),
      .size = .25f,
      .color = MakeVec3(.15f, .14f, .13f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }

  // a dense black core, which thins in seconds, and the puff about it, which spreads and pales as the
  // wind carries it off, and hangs for half a minute
  for (int32_t i = 0; i < 3; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(point, Vec3_RandomRange(-1.f, 1.f)),
      .velocity = Vec3_RandomRange(-3.f, 3.f),
      .friction = 1.f,
      .size = RandomRangef(4.f, 6.f),
      .sizeVelocity = RandomRangef(2.f, 3.f),
      .sizeAcceleration = -.2f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.1f, .1f),
      .lifetime = RandomRangeu(6000, 10000),
      .color = MakeVec3(.04f, .04f, .04f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }

  for (int32_t i = 0; i < 4; i++) {
    Cg_AddWindSprite(&(CGameSprite) {
      .atlasImage = cgameMedia.sprites.smoke,
      .origin = Vec3_Add(point, Vec3_RandomRange(-2.f, 2.f)),
      .velocity = Vec3_RandomRange(-4.f, 4.f),
      .friction = 1.f,
      .size = RandomRangef(6.f, 9.f),
      .sizeVelocity = RandomRangef(.8f, 1.2f),
      .sizeAcceleration = -.025f,
      .rotation = RandomRadian(),
      .rotationVelocity = RandomRangef(-.05f, .05f),
      .lifetime = RandomRangeu(CG_FLAK_PUFF_LIFE / 2, CG_FLAK_PUFF_LIFE),
      .color = MakeVec3(.22f, .21f, .2f),
      .endColor = Vec3_One(),
      .flags = SPRITE_DARKEN,
    });
  }
}

/**
 * @see cg_aces.h
 */
void Cg_ArtilleryDestroyed(const Vec3 origin) {

  Cg_Burst(origin, 1.f, true);

  // its ammunition goes up after it, in fireballs
  for (int32_t i = 0; i < 4; i++) {
    Cg_AddSprite(&(CGameSprite) {
      .animation = cgameMedia.sprites.explosion,
      .origin = Vec3_Add(origin, MakeVec3(RandomRangef(-4.f, 4.f), RandomRangef(-4.f, 4.f), RandomRangef(0.f, 4.f))),
      .velocity = MakeVec3(0.f, 0.f, RandomRangef(1.f, 4.f)),
      .lifetime = Cg_AnimationLifetime(cgameMedia.sprites.explosion, RandomRangef(18.f, 26.f)),
      .size = RandomRangef(5.f, 9.f),
      .sizeVelocity = 4.f,
      .rotation = RandomRadian(),
      .color = MakeVec3(1.f, 1.f, 1.f),
    });
  }
}
