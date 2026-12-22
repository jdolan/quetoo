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

/**
 * @brief Updates the sound stage from the interpolated frame.
 */
void Cg_PrepareStage(const ClientFrame *frame) {

  cgi.stage->origin = cgi.view->origin;
  cgi.stage->angles = cgi.view->angles;
  cgi.stage->forward = cgi.view->forward;
  cgi.stage->right = cgi.view->right;
  cgi.stage->up = cgi.view->up;
  cgi.stage->velocity = cgameView.velocity;
  cgi.stage->contents = cgi.view->contents;
}

/**
 * @brief Parses a positioned sound message from the server and plays it.
 * @remarks Every field the flags promise is read before the sample is judged. Giving up early
 * leaves the rest of the message to be read as the next command, so a sound this client does not
 * have would not merely go unheard: it would desync the stream and drop the connection with an
 * illegible server message.
 */
void Cg_ParseSound(void) {

  const byte flags = cgi.ReadByte();

  const int32_t sampleIndex = cgi.ReadShort();
  const bool validIndex = sampleIndex >= 0 && sampleIndex < MAX_SOUNDS;
  SoundPlaySample play = {
    .sample = validIndex ? cgi.client->sounds[sampleIndex] : NULL
  };

  // index zero is no sound at all, which a module that registers none of a sound's media plays
  if (validIndex && sampleIndex && !play.sample) {
    Cg_Warn("NULL sample for sound index %u\n", sampleIndex);
  }

  if (flags & SOUND_ENTITY) {
    const int16_t number = cgi.ReadShort();
    assert(number < MAX_ENTITIES);
    const ClientEntity *ent = &cgi.client->entities[number];
    play.entity = ent;
    if (ent->current.solid == SOLID_BSP) {
      play.origin = Box3_Center(ent->absBounds);
    } else {
      play.origin = ent->current.origin;
      if (play.sample && play.sample->media.name[0] == '*') {
        const CGameClientInfo *info = Cg_ClientInfo(ent);
        if (IS_MESH_MODEL(info->torso)) {
          play.sample = cgi.LoadClientModelSample(info->model, info->torso->mesh->sounds, play.sample->media.name);
        } else {
          Cg_Warn("No client info for sound %s for entity %d\n", play.sample->media.name, number);
          play.sample = NULL;
        }
      }
    }
  } else {
    play.entity = NULL;
  }

  if (flags & SOUND_ORIGIN) {
    play.origin = cgi.ReadPosition();
  }

  if (flags & SOUND_PITCH) {
    play.pitch = cgi.ReadChar() * 2;
  }

  if (flags & SOUND_GAIN) {
    play.gain = cgi.ReadByte() / 255.f;
  }

  if (flags & SOUND_RELATIVE) {
    play.flags |= S_PLAY_RELATIVE;
  }

  if (!validIndex) {
    Cg_Error("Invalid sound index %d\n", sampleIndex);
  }

  if (play.sample) {
    Cg_AddSample(cgi.stage, &play);
  }
}


/**
 * @brief `S_PlaySampleThink` implementation.
 */
static void Cg_PlaySampleThink(const SoundStage *stage, SoundPlaySample *play) {
  
  if (play->entity) {
    const ClientEntity *ent = play->entity;

    // we hear ourselves, and whom we watch, about our head only while the view is theirs: a
    // chase camera hears them where they are, and as they pass
    if (ent == Cg_Self() && Cg_ViewIsSelf()) {
      play->flags |= S_PLAY_RELATIVE;
    } else if (ent->current.solid == SOLID_BSP) {
      play->origin = Box3_ClampPoint(ent->absBounds, stage->origin);
      play->velocity = Cg_EntityVelocity(ent);
    } else {
      play->origin = ent->origin;
      play->velocity = Cg_EntityVelocity(ent);
    }
  }

  if (play->flags & S_PLAY_RELATIVE) {
    play->origin = play->velocity = Vec3_Zero();
  } else {
    if ((cgi.PointContents(play->origin) & CONTENTS_MASK_LIQUID) != (cgi.PointContents(stage->origin) & CONTENTS_MASK_LIQUID)) {
      play->flags |= S_PLAY_UNDERWATER;
    } else {
      play->flags &= ~S_PLAY_UNDERWATER;
    }

    const CollisionTrace tr = cgi.Trace(stage->origin, play->origin, Box3_Zero(), play->entity, CONTENTS_MASK_CLIP_PROJECTILE);
    if (tr.fraction < 1.f) {
      play->flags |= S_PLAY_OCCLUDED;
    } else {
      play->flags &= ~S_PLAY_OCCLUDED;
    }
  }
}

/**
 * @brief Wraps `cgi.AddSample`, installing the default PlaySampleThink function.
 */
void Cg_AddSample(SoundStage *stage, const SoundPlaySample *play) {

  // a held practice game is a stopped world, and a sound that plays by the frame (an engine, the wind) is of
  // that world: left out, its channel ends and the sound is silent until the game resumes
  if ((play->flags & S_PLAY_FRAME) && cgi.client->paused) {
    return;
  }

  SoundPlaySample s = *play;

  if (s.Think == NULL) {
    s.Think = Cg_PlaySampleThink;
  }

  cgi.AddSample(stage, &s);
}

#define MAX_DELAYED_SAMPLES 64

/**
 * @brief A sample that is played after a delay.
 */
typedef struct {
  SoundPlaySample play;
  uint32_t time;
} CGameDelayedSample;

static struct {
  CGameDelayedSample samples[MAX_DELAYED_SAMPLES];
  int32_t numSamples;
} module;

/**
 * @brief Plays the sample after `delay` milliseconds of client time.
 * @remarks Quake II staggers the shots that one server frame fires, so that its sounds keep
 * their cadence. Without this, a weapon that fires several shots per frame sounds as slow as
 * its frame rate.
 */
void Cg_AddDelayedSample(const SoundPlaySample *play, uint32_t delay) {

  if (delay == 0) {
    Cg_AddSample(cgi.stage, play);
    return;
  }

  if (module.numSamples == MAX_DELAYED_SAMPLES) {
    Cg_Debug("MAX_DELAYED_SAMPLES\n");
    return;
  }

  module.samples[module.numSamples++] = (CGameDelayedSample) {
    .play = *play,
    .time = cgi.client->unclampedTime + delay,
  };
}

/**
 * @brief Plays the delayed samples that are due.
 */
void Cg_AddDelayedSamples(void) {

  for (int32_t i = 0; i < module.numSamples; i++) {
    const CGameDelayedSample *s = &module.samples[i];
    if (s->time <= cgi.client->unclampedTime) {
      Cg_AddSample(cgi.stage, &s->play);
      module.samples[i--] = module.samples[--module.numSamples];
    }
  }
}

/**
 * @brief Discards the delayed samples.
 */
void Cg_ClearDelayedSamples(void) {
  module.numSamples = 0;
}
