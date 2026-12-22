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

#include "s_local.h"
#include "collision/voxel.h"

/**
 * @brief Returns effective gain for non-ambient samples.
 */
static float S_EffectsGain(void) {
  return Clampf01(s_volume->value) * Clampf01(s_effectsVolume->value);
}

/**
 * @brief Returns effective gain for ambient samples.
 */
static float S_AmbientGain(void) {
  return Clampf01(s_volume->value) * Clampf01(s_ambientVolume->value);
}

/**
 * @brief Returns the index of a free channel, or -1 if all channels are in use.
 */
int32_t S_AllocChannel(void) {

  for (int32_t i = 0; i < MAX_CHANNELS; i++) {
    if (!soundContext.channels[i].play.sample) {
      return i;
    }
  }

  Com_Debug(DEBUG_SOUND, "Failed\n");
  return -1;
}

/**
 * @brief Stops playback and clears state for the given channel index.
 */
void S_FreeChannel(int32_t c) {

  alSourceStop(soundContext.sources[c]);
  alSourcei(soundContext.sources[c], AL_BUFFER, 0);

  const ALuint filter = soundContext.channels[c].filter;
  memset(&soundContext.channels[c], 0, sizeof(soundContext.channels[c]));
  soundContext.channels[c].filter = filter;
}

/**
 * @brief Resolve the frame-fade gain, pitch, and effects for the specified channel.
 * @details Distance attenuation and 3D panning are handled by OpenAL.
 * @param stage The sound stage.
 * @param ch The channel.
 * @return True if the channel is audible, false if it should be freed.
 */
static bool S_SpatializeChannel(const SoundStage *stage, SoundChannel *ch) {

  ch->gain = 1.f;
  ch->pitch = 1.f;

  if (ch->play.flags & S_PLAY_UI) {
    return true;
  }

  // fade out frame sounds that are no longer being submitted
  if (ch->startTime && (ch->play.flags & S_PLAY_FRAME)) {
    if (ch->timestamp != stage->ticks) {
      const uint32_t delta = stage->ticks - ch->timestamp;

      if (delta > 250) {
        return false;
      }

      ch->gain = 1.f - (delta / 250.f);
    }
  }

  if (ch->play.gain) {
    ch->gain *= ch->play.gain;
  }

  if (stage->contents & CONTENTS_MASK_LIQUID) {
    ch->pitch = .5f;
  }

  if (ch->play.pitch) {
    const float octaves = powf(2.f, (float) ch->play.pitch / TONES_PER_OCTAVE);
    ch->pitch *= octaves;
  }

  if (soundContext.effects.loaded) {
    const uint32_t delta = soundContext.prevTicks ? stage->ticks - soundContext.prevTicks : 0;

    // A new channel starts at its target, or a short sound plays its attack unfiltered during the ramp
    const float transition = ch->startTime ? 300.f : 0.f;

    // Underwater: 300 ms transition, heavy lowpass (muffled and dark)
    {
      const float target = (ch->play.flags & S_PLAY_UNDERWATER) ? 1.f : 0.f;
      const float step = transition ? delta / transition : 1.f;
      ch->underwater = Clampf(ch->underwater + (target > ch->underwater ? step : -step), 0.f, 1.f);
    }

    // Occlusion: 300 ms transition, extreme HF cut (through-wall muffle)
    {
      const float target = (ch->play.flags & S_PLAY_OCCLUDED) ? 1.f : 0.f;
      const float step = transition ? delta / transition : 1.f;
      ch->occlusion = Clampf(ch->occlusion + (target > ch->occlusion ? step : -step), 0.f, 1.f);
    }

    // Combine both into a single filter by multiplying gains; only one AL_DIRECT_FILTER slot exists per source.
    {
      const float gain   = Mixf(1.f, 0.66f, ch->underwater) * Mixf(1.f, 0.33f, ch->occlusion);
      const float gainhf = Mixf(1.f, 0.33f, ch->underwater) * Mixf(1.f, 0.88f, ch->occlusion);
      alFilterf(ch->filter, AL_LOWPASS_GAIN,   gain);
      alFilterf(ch->filter, AL_LOWPASS_GAINHF, gainhf);
    }
  }

  return true;
}

/**
 * @brief Updates all active channels for the current frame.
 */
void S_MixChannels(SoundStage *stage) {

  if (s_doppler->modified) {
    alDopplerFactor(s_doppler->value);
    s_doppler->modified = false;
  }

  // the distances are in the client game's units, which a module may scale to its own world
  const float scale = Sound_DistanceScale(stage->unitsPerMetre);

  if (scale != soundContext.distanceScale) {
    soundContext.distanceScale = scale;
    alSpeedOfSound(343.3f * 40.f * scale);
  }

  alListenerfv(AL_POSITION, stage->origin.xyz);

  alListenerfv(AL_ORIENTATION, (float []) {
    stage->forward.x, stage->forward.y, stage->forward.z,
    stage->up.x, stage->up.y, stage->up.z
  });

  if (s_doppler->value) {
    alListenerfv(AL_VELOCITY, stage->velocity.xyz);
  } else {
    alListenerfv(AL_VELOCITY, Vec3_Zero().xyz);
  }

  if (soundContext.effects.loaded) {
    const Voxel *voxel = Voxel_ForPoint(stage->origin);
    const float r = voxel ? voxel->occlusion : 0.f;
    if (r != soundContext.reverb) {
      soundContext.reverb = r;
      ALenum type;
      alGetEffecti(soundContext.effects.reverb, AL_EFFECT_TYPE, &type);
      if (type == AL_EFFECT_EAXREVERB) {
        alEffectf(soundContext.effects.reverb, AL_EAXREVERB_GAIN, 0.32f * r);
        alEffectf(soundContext.effects.reverb, AL_EAXREVERB_DECAY_TIME, 0.1f + 2.4f * r);
        alEffectf(soundContext.effects.reverb, AL_EAXREVERB_ROOM_ROLLOFF_FACTOR, r);
      } else {
        alEffectf(soundContext.effects.reverb, AL_REVERB_GAIN, 0.32f * r);
        alEffectf(soundContext.effects.reverb, AL_REVERB_DECAY_TIME, 0.1f + 2.4f * r);
        alEffectf(soundContext.effects.reverb, AL_REVERB_ROOM_ROLLOFF_FACTOR, r);
      }
      alAuxiliaryEffectSloti(soundContext.effects.reverbSlot, AL_EFFECTSLOT_EFFECT, (ALint) soundContext.effects.reverb);
    }
  }

  soundContext.numActiveChannels = 0;

  stage->diagnostics.reverb = soundContext.reverb;

  SoundChannel *ch = soundContext.channels;
  for (int32_t i = 0; i < MAX_CHANNELS; i++, ch++) {

    if (ch->play.sample == NULL) {
      continue;
    }

    assert(ch->play.sample->buffer);

    const ALuint src = soundContext.sources[i];
    assert(src);

    if (ch->play.Think) {
      ch->play.Think(stage, &ch->play);
    }

    if (!S_SpatializeChannel(stage, ch)) {
      S_FreeChannel(i);
      continue;
    }

    // a sample may turn relative or not as it plays, as our own engine does when the view leaves the
    // cockpit for a chase camera, so its position is read as the flag says each frame
    alSourcei(src, AL_SOURCE_RELATIVE, (ch->play.flags & (S_PLAY_UI | S_PLAY_RELATIVE)) ? 1 : 0);
    alSourcefv(src, AL_POSITION, ch->play.origin.xyz);

    if (s_doppler->value) {
      alSourcefv(src, AL_VELOCITY, ch->play.velocity.xyz);
    } else {
      alSourcefv(src, AL_VELOCITY, Vec3_Zero().xyz);
    }

    float volume;
    if (ch->play.flags & S_PLAY_AMBIENT) {
      volume = S_AmbientGain();
    } else {
      volume = S_EffectsGain();
    }

    alSourcef(src, AL_GAIN, ch->gain * volume);
    alSourcef(src, AL_PITCH, ch->pitch);

    if (soundContext.effects.loaded) {
      alSourcei(src, AL_DIRECT_FILTER, (ALint) ch->filter);
      alSourcef(src, AL_AIR_ABSORPTION_FACTOR, 0.025f / scale); // 0.05 dB/m × (1 m / 40 units)
      const ALuint send = (ch->play.flags & S_PLAY_UI) ? AL_EFFECTSLOT_NULL : (ALuint) soundContext.effects.reverbSlot;
      alSource3i(src, AL_AUXILIARY_SEND_FILTER, (ALint) send, 0, (ALint) ch->filter);
    }

    if (ch->startTime == 0) {
      ch->startTime = stage->ticks;

      alSourcei(src, AL_BUFFER, ch->play.sample->buffer);

      alSourcef(src, AL_ROLLOFF_FACTOR, 1.f);
      alSourcef(src, AL_REFERENCE_DISTANCE, stage->referenceDistance > 0.f ? stage->referenceDistance : SOUND_REFERENCE_DISTANCE * scale);
      alSourcef(src, AL_MAX_DISTANCE, stage->maxDistance > 0.f ? stage->maxDistance : SOUND_MAX_DISTANCE * scale);

      if (ch->play.flags & S_PLAY_LOOP) {
        alSourcei(src, AL_LOOPING, 1);
      } else {
        alSourcei(src, AL_LOOPING, 0);
      }

      if (ch->play.flags & S_PLAY_AMBIENT) {
        alSourcei(src, AL_SAMPLE_OFFSET, Randomf() * (int32_t) ch->play.sample->numSamples);
      }

      alSourcePlay(src);

    } else {
      ALenum state;
      alGetSourcei(src, AL_SOURCE_STATE, &state);

      if (state != AL_PLAYING) {
        S_FreeChannel(i);
        continue;
      }
    }

    S_GetError(ch->play.sample->media.name);

    soundContext.numActiveChannels++;
  }

  stage->diagnostics.numChannels = soundContext.numActiveChannels;

  soundContext.prevTicks = stage->ticks;
}

/**
 * @brief Plays a sample immediately without spatialization or stage processing.
 * Use for UI sounds that must work regardless of client connection state.
 */
void S_PlaySample(SoundSample *sample) {

  if (!soundContext.context) {
    return;
  }

  if (!S_EffectsGain()) {
    return;
  }

  if (!sample || !sample->buffer) {
    return;
  }

  const int32_t c = S_AllocChannel();
  if (c == -1) {
    return;
  }

  soundContext.channels[c].play = (SoundPlaySample) {
    .sample = sample,
    .flags = S_PLAY_UI,
  };
  soundContext.channels[c].gain = 1.f;
  soundContext.channels[c].pitch = 1.f;
  soundContext.channels[c].startTime = (uint32_t) SDL_GetTicks();

  const ALuint src = soundContext.sources[c];
  alSourcef(src, AL_GAIN, S_EffectsGain());
  alSourcef(src, AL_PITCH, 1.f);
  alSourcei(src, AL_SOURCE_RELATIVE, 1);
  alSourcei(src, AL_LOOPING, 0);
  alSourcei(src, AL_BUFFER, sample->buffer);
  if (soundContext.effects.loaded) {
    alSourcei(src, AL_DIRECT_FILTER, AL_FILTER_NULL);
  }
  alSourcePlay(src);
}

/**
 * @brief Adds a sample to the sound stage for mixing in the current frame.
 */
void S_AddSample(SoundStage *stage, const SoundPlaySample *play) {

  assert(stage);

  if (!soundContext.context) {
    return;
  }

  if (!play) {
    return;
  }

  if (!play->sample) {
    return;
  }

  if (!play->sample->buffer) {
    return;
  }

  if (play->flags & S_PLAY_AMBIENT) {
    if (!S_AmbientGain()) {
      return;
    }
  } else {
    if (!S_EffectsGain()) {
      return;
    }
  }

  if (stage->numSamples == MAX_SOUND_SUBMISSIONS) {
    Com_Debug(DEBUG_SOUND, "MAX_SOUND_SUBMISSIONS");
    return;
  }

  stage->samples[stage->numSamples] = *play;
  stage->numSamples++;
}
