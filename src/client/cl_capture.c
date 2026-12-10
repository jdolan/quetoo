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
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#include "cl_local.h"
#include "cl_capture.h"

#include <Objectively/Process.h>
#include <Objectively/Thread.h>

#include <string.h>
#include <time.h>

/**
 * @brief The most frames queued for the writer before new frames are dropped.
 */
#define CAPTURE_MAX_VIDEO_FRAMES 8

/**
 * @brief The most bytes of audio queued for the writer before new audio is dropped.
 */
#define CAPTURE_MAX_AUDIO_BYTES (8 * 1024 * 1024)

/**
 * @brief The furthest a frame is placed past the most recent block of audio, in nanoseconds, so
 * that video waits for audio that has stopped, as it does through a sound restart.
 */
#define CAPTURE_MAX_AUDIO_LEAD 100000000ll

typedef struct CaptureVideoFrame CaptureVideoFrame;
typedef struct CaptureAudioFrame CaptureAudioFrame;

/**
 * @brief A rendered frame, written `count` times so that a late frame fills its interval.
 */
struct CaptureVideoFrame {
  SDL_Surface *surface;
  uint64_t count;
  uint64_t timestamp;
  CaptureVideoFrame *next;
};

/**
 * @brief A block of mixed audio, as interleaved stereo S16.
 */
struct CaptureAudioFrame {
  uint32_t bytes;
  uint64_t timestamp;
  CaptureAudioFrame *next;
  byte data[];
};

/**
 * @brief A capture encoder process (ffmpeg), including any error output it has written.
 */
typedef struct {
  Process *process;
  const char *label;
  char errorText[2048];
  size_t errorLength;
} CaptureEncoder;

/**
 * @brief The encoders for one capture, and the files they write.
 */
typedef struct {
  CaptureEncoder video;
  CaptureEncoder audio;
  char outputPath[MAX_OS_PATH];
  char videoPath[MAX_OS_PATH];
  char audioPath[MAX_OS_PATH];
  uint32_t width;
  uint32_t height;
  uint32_t fps;
  uint32_t sampleRate;
  uint64_t numVideoFrames;
  uint64_t numAudioBytes;
  bool failed;
} CaptureWriter;

static struct {
  Cvar *width;
  Cvar *height;
  Cvar *fps;

  SDL_Mutex *mutex;
  SDL_Condition *condition;
  Thread *thread;

  bool stopping;
  bool capturing;

  uint32_t captureFps;
  uint64_t nextRead;
  uint64_t nextVideo;
  uint64_t nextAudio;
  uint64_t audioTicks;

  CaptureVideoFrame *video;
  size_t numVideoFrames;

  CaptureAudioFrame *audio;
  size_t numAudioBytes;

  CaptureWriter writer;
} module;

/**
 * @brief Reads whatever the process has written to its error stream.
 */
static void Cl_DrainCaptureEncoder(CaptureEncoder *enc) {

  if (!enc->process || !enc->process->error) {
    return;
  }

  byte buffer[256];
  for (;;) {
    const size_t bytes = $(enc->process->error, read, buffer, sizeof(buffer));
    if (!bytes) {
      break;
    }

    const size_t available = sizeof(enc->errorText) - 1 - enc->errorLength;
    const size_t copy = bytes < available ? bytes : available;
    if (copy) {
      memcpy(enc->errorText + enc->errorLength, buffer, copy);
      enc->errorLength += copy;
      enc->errorText[enc->errorLength] = '\0';
    }
  }
}

/**
 * @brief Starts FFmpeg with the given arguments. Its output is discarded, and its input is kept
 * only if `withInput` is true.
 */
static bool Cl_StartCaptureEncoder(CaptureEncoder *enc, const char * const *args, const char *label, bool withInput) {

  memset(enc, 0, sizeof(*enc));
  enc->label = label;

  enc->process = $(alloc(Process), initWithArguments, args);
  if (!enc->process) {
    Com_Warn("Couldn't start FFmpeg %s\n", label);
    return false;
  }

  enc->process->output = release(enc->process->output);
  if (!withInput && enc->process->input) {
    $(enc->process->input, close);
    enc->process->input = release(enc->process->input);
  }

  if ((withInput && !enc->process->input) || !enc->process->error) {
    Com_Warn("Couldn't open FFmpeg %s I/O\n", label);
    enc->process = release(enc->process);
    memset(enc, 0, sizeof(*enc));
    return false;
  }

  return true;
}

/**
 * @brief Writes all of `data` to the process's input, or fails if the process exits.
 */
static bool Cl_WriteCaptureEncoderData(CaptureEncoder *enc, const void *data, size_t size) {

  if (!enc->process || !enc->process->input) {
    return false;
  }

  const byte *bytes = data;
  size_t written = 0;

  while (written < size) {
    const size_t count = $(enc->process->input, write, bytes + written, size - written);
    if (count) {
      written += count;
      continue;
    }

    const StreamStatus status = enc->process->input->status;
    if (status == StreamStatusError || status == StreamStatusEOF) {
      return false;
    }

    if ($(enc->process, wait, false)) {
      return false;
    }

    SDL_Delay(1);
  }

  return true;
}

/**
 * @brief Closes the process's input and waits for it to exit, killing it first if `force` is true.
 * @return True if the process exited successfully.
 */
static bool Cl_FinishCaptureEncoder(CaptureEncoder *enc, bool force) {

  if (!enc->process) {
    return !force;
  }

  enc->process->input = release(enc->process->input);

  if (force) {
    $(enc->process, kill);
  }

  const bool waited = $(enc->process, wait, true);
  const int exitCode = enc->process->exitCode;
  Cl_DrainCaptureEncoder(enc);

  enc->process = release(enc->process);

  if (!waited || force || exitCode) {
    if (enc->errorLength) {
      Com_Warn("FFmpeg %s failed: %s", enc->label, enc->errorText);
    } else {
      Com_Warn("FFmpeg %s failed with exit code %d\n", enc->label, exitCode);
    }
    return false;
  }

  return true;
}

/**
 * @brief Writes the frame to the video encoder, scaled to the capture size.
 */
static bool Cl_WriteCaptureVideoFrame(CaptureWriter *writer, CaptureVideoFrame *frame) {

  SDL_Surface *surface = frame->surface;
  SDL_Surface *scaled = NULL;
  if (surface->w != (int32_t) writer->width || surface->h != (int32_t) writer->height) {
    scaled = SDL_ScaleSurface(surface, writer->width, writer->height, SDL_SCALEMODE_LINEAR);
    if (!scaled) {
      return false;
    }
    surface = scaled;
  }

  // SDL pads each row to 4 bytes, but FFmpeg reads packed rows, so a padded surface is written
  // one row at a time
  const size_t rowBytes = (size_t) surface->w * 3;
  const int32_t rows = (size_t) surface->pitch == rowBytes ? surface->h : 1;

  for (uint64_t i = 0; i < frame->count; i++) {
    for (int32_t y = 0; y < surface->h; y += rows) {
      const byte *data = (const byte *) surface->pixels + (size_t) y * surface->pitch;
      if (!Cl_WriteCaptureEncoderData(&writer->video, data, rows * rowBytes)) {
        SDL_DestroySurface(scaled);
        return false;
      }
    }
    writer->numVideoFrames++;
  }

  SDL_DestroySurface(scaled);
  return true;
}

/**
 * @brief Writes the block of audio to the audio encoder.
 */
static bool Cl_WriteCaptureAudioFrame(CaptureWriter *writer, CaptureAudioFrame *audio) {
  return !audio->bytes || Cl_WriteCaptureEncoderData(&writer->audio, audio->data, audio->bytes);
}

/**
 * @brief Muxes the encoded video and audio into the output file.
 */
static bool Cl_MuxCaptureWriter(CaptureWriter *writer) {

  const char *args[] = {
    "ffmpeg",
    "-hide_banner",
    "-loglevel", "error",
    "-y",
    "-i", writer->videoPath,
    "-i", writer->audioPath,
    "-c:v", "copy",
    "-c:a", "copy",
    "-shortest",
    "-movflags", "+faststart",
    writer->outputPath,
    NULL
  };

  CaptureEncoder en;
  if (!Cl_StartCaptureEncoder(&en, args, "muxer", false)) {
    return false;
  }

  return Cl_FinishCaptureEncoder(&en, false);
}

/**
 * @brief Finishes both encoders, muxes their output, and removes the intermediate files.
 */
static void Cl_CloseCaptureWriter(CaptureWriter *writer) {

  const bool videoOk = Cl_FinishCaptureEncoder(&writer->video, writer->failed);
  const bool audioOk = Cl_FinishCaptureEncoder(&writer->audio, writer->failed);
  const bool failed = writer->failed || !videoOk || !audioOk || !Cl_MuxCaptureWriter(writer);

  SDL_RemovePath(writer->videoPath);
  SDL_RemovePath(writer->audioPath);

  if (failed) {
    Com_Warn("Video capture failed\n");
  } else {
    Com_Print("Video capture written to %s (%llu frames, %llu audio bytes)\n",
              writer->outputPath,
              (unsigned long long) writer->numVideoFrames,
              (unsigned long long) writer->numAudioBytes);
  }

  memset(writer, 0, sizeof(*writer));
}

/**
 * @brief Starts the video and audio encoders for a capture to `path`.
 */
static bool Cl_OpenCaptureWriter(CaptureWriter *writer, const char *path,
                                 uint32_t width, uint32_t height,
                                 uint32_t fps, uint32_t sampleRate) {

  memset(writer, 0, sizeof(*writer));
  writer->width = width;
  writer->height = height;
  writer->fps = fps;
  writer->sampleRate = sampleRate;

  Str_Copy(writer->outputPath, Fs_RealPath(path), sizeof(writer->outputPath));
  Str_Format(writer->videoPath, sizeof(writer->videoPath), "%s.video.mp4", writer->outputPath);
  Str_Format(writer->audioPath, sizeof(writer->audioPath), "%s.audio.aac", writer->outputPath);

  SDL_RemovePath(writer->videoPath);
  SDL_RemovePath(writer->audioPath);

  char size[32];
  Str_Format(size, sizeof(size), "%ux%u", width, height);

  const char *videoArgs[] = {
    "ffmpeg",
    "-hide_banner",
    "-loglevel", "error",
    "-f", "rawvideo",
    "-pix_fmt", "bgr24",
    "-s:v", size,
    "-r", va("%u", fps),
    "-i", "pipe:0",
    "-an",
    "-c:v", "libx264",
    "-preset", "veryfast",
    "-crf", "18",
    "-pix_fmt", "yuv420p",
    writer->videoPath,
    NULL
  };

  if (Cl_StartCaptureEncoder(&writer->video, videoArgs, "video encoder", true)) {

    const char *audioArgs[] = {
      "ffmpeg",
      "-hide_banner",
      "-loglevel", "error",
      "-f", "s16le",
      "-ar", va("%u", sampleRate),
      "-ac", "2",
      "-i", "pipe:0",
      "-c:a", "aac",
      "-b:a", "192k",
      "-f", "adts",
      writer->audioPath,
      NULL
    };

    if (Cl_StartCaptureEncoder(&writer->audio, audioArgs, "audio encoder", true)) {
      return true;
    }

    Cl_FinishCaptureEncoder(&writer->video, true);

    SDL_RemovePath(writer->videoPath);
  }

  return false;
}

/**
 * @brief Writes queued frames and audio, in timestamp order, until the capture stops.
 */
static ident Cl_CaptureWriterThread(Thread *thread) {

  for (;;) {
    CaptureVideoFrame *video = NULL;
    CaptureAudioFrame *audio = NULL;

    SDL_LockMutex(module.mutex);
    while (!module.stopping && !module.video && !module.audio) {
      SDL_WaitCondition(module.condition, module.mutex);
    }

    if (!module.video && !module.audio && module.stopping) {
      SDL_UnlockMutex(module.mutex);
      break;
    }

    if (module.video && (!module.audio || module.video->timestamp <= module.audio->timestamp)) {
      video = module.video;
      module.video = video->next;
      module.numVideoFrames--;
    } else {
      audio = module.audio;
      module.audio = audio->next;
      module.numAudioBytes -= audio->bytes;
    }
    SDL_UnlockMutex(module.mutex);

    if (video) {
      if (!module.writer.failed && !Cl_WriteCaptureVideoFrame(&module.writer, video)) {
        module.writer.failed = true;
      }
      SDL_DestroySurface(video->surface);
      free(video);
    } else {
      if (!module.writer.failed && !Cl_WriteCaptureAudioFrame(&module.writer, audio)) {
        module.writer.failed = true;
      }
      module.writer.numAudioBytes += audio->bytes;
      free(audio);
    }
  }

  Cl_CloseCaptureWriter(&module.writer);
  return NULL;
}

/**
 * @brief Enqueues a frame for the writer, or returns false if the queue is full.
 */
static bool Cl_EnqueueVideoFrame(SDL_Surface *surface, uint64_t count, uint64_t timestamp) {

  CaptureVideoFrame *frame = malloc(sizeof(*frame));
  if (!frame) {
    return false;
  }

  *frame = (CaptureVideoFrame) {
    .surface = surface,
    .count = count,
    .timestamp = timestamp,
  };

  SDL_LockMutex(module.mutex);
  if (module.stopping || module.numVideoFrames >= CAPTURE_MAX_VIDEO_FRAMES) {
    SDL_UnlockMutex(module.mutex);
    free(frame);
    return false;
  }

  CaptureVideoFrame **tail = &module.video;
  while (*tail) {
    tail = &(*tail)->next;
  }
  *tail = frame;
  module.numVideoFrames++;
  SDL_SignalCondition(module.condition);
  SDL_UnlockMutex(module.mutex);
  return true;
}

/**
 * @brief `RenderVideoFrameFilter` that reads back the first frame rendered in each interval of the
 * capture frame rate, and retimes it in nanoseconds on the audio clock.
 * @details Video is paced by the audio clock, not by wall time, because the audio device's clock
 * can run fast or slow; SDL's dummy driver runs about 4% slow. A frame is placed on the audio
 * timeline by its time since the most recent block of audio. One whose interval is already filled
 * is skipped before it is read back. The frame keeps the time it is given here, so that
 * `Cl_CaptureVideoFrame` places it in the same interval, however much audio has been mixed since.
 */
static bool Cl_FilterVideoFrame(uint64_t *timestamp, void *data) {

  if (!module.capturing) {
    return false;
  }

  SDL_LockMutex(module.mutex);
  const uint64_t samples = module.nextAudio;
  const int64_t elapsed = SDL_min((int64_t) (*timestamp - module.audioTicks), CAPTURE_MAX_AUDIO_LEAD);
  SDL_UnlockMutex(module.mutex);

  const int64_t time = (int64_t) (samples * 1000000000ull / module.writer.sampleRate) + elapsed;
  if (time < 0) {
    return false;
  }

  const uint64_t frame = (uint64_t) time * module.captureFps / 1000000000ull;
  if (frame < module.nextRead) {
    return false;
  }

  module.nextRead = frame + 1;
  *timestamp = (uint64_t) time;
  return true;
}

/**
 * @brief `RenderVideoFrameFunc` that queues each frame read back. A frame that follows an interval
 * with none, as through a stall, is repeated to fill it.
 */
static void Cl_CaptureVideoFrame(SDL_Surface *surface, uint64_t timestamp, void *data) {

  const uint64_t frame = timestamp * module.captureFps / 1000000000ull;

  if (!module.capturing || frame < module.nextVideo) {
    SDL_DestroySurface(surface);
    return;
  }

  const uint64_t count = frame - module.nextVideo + 1;

  if (!Cl_EnqueueVideoFrame(surface, count, module.nextVideo * 1000000ull / module.captureFps)) {
    SDL_DestroySurface(surface);
    return;
  }

  module.nextVideo += count;
}

/**
 * @brief `SoundAudioFrameFunc` that queues each block of mixed audio. Called on the audio thread.
 */
static void Cl_CaptureAudioFrame(const void *samples, size_t bytes, void *data) {

  if (!bytes) {
    return;
  }

  CaptureAudioFrame *audio = malloc(sizeof(*audio) + bytes);
  if (!audio) {
    return;
  }

  audio->bytes = (uint32_t) bytes;
  audio->next = NULL;
  memcpy(audio->data, samples, bytes);

  SDL_LockMutex(module.mutex);
  if (module.stopping || module.numAudioBytes > CAPTURE_MAX_AUDIO_BYTES) {
    SDL_UnlockMutex(module.mutex);
    free(audio);
    return;
  }

  audio->timestamp = module.nextAudio * 1000000ull / module.writer.sampleRate;
  module.nextAudio += bytes / (sizeof(int16_t) * 2);
  module.audioTicks = SDL_GetTicksNS();

  CaptureAudioFrame **tail = &module.audio;
  while (*tail) {
    tail = &(*tail)->next;
  }
  *tail = audio;
  module.numAudioBytes += bytes;
  SDL_SignalCondition(module.condition);
  SDL_UnlockMutex(module.mutex);
}

/**
 * @brief Starts capturing video and audio to `videos/`, encoding with FFmpeg.
 */
static void Cl_StartCapture_f(void) {

  if (module.capturing) {
    Com_Warn("Video capture is already running\n");
    return;
  }

  if (!renderContext.device || !renderContext.device->framebuffer) {
    Com_Warn("Video capture requires an initialized renderer\n");
    return;
  }

  // video is paced by the audio clock, so without sound it would never advance
  if (!soundContext.context) {
    Com_Warn("Video capture requires sound\n");
    return;
  }

  // the encoder's 4:2:0 chroma covers 2x2 pixel blocks, so it needs an even width and height
  const uint32_t sourceWidth = (uint32_t) renderContext.device->framebuffer->size.w;
  const uint32_t sourceHeight = (uint32_t) renderContext.device->framebuffer->size.h;
  const uint32_t width = (module.width->integer > 0 ? module.width->integer : sourceWidth) & ~1u;
  const uint32_t height = (module.height->integer > 0 ? module.height->integer : sourceHeight) & ~1u;
  const uint32_t fps = module.fps->integer > 0 ? module.fps->integer : 60;
  const uint32_t rate = soundContext.rate;

  if (cl_maxFps->integer > 0 && fps > (uint32_t) cl_maxFps->integer) {
    Com_Warn("Capture framerate %u exceeds cl_maxFps %d\n", fps, cl_maxFps->integer);
    return;
  }

  Fs_Mkdir("videos");

  char path[MAX_QPATH];
  if (Cmd_Argc() > 1) {
    Str_Format(path, sizeof(path), "videos/%s", Cmd_Argv(1));
    if (!Str_FindChar(Cmd_Argv(1), '.')) {
      Str_Append(path, ".mp4", sizeof(path));
    }
  } else {
    char date[MAX_QPATH];
    const time_t t = time(NULL);
    strftime(date, sizeof(date), "%Y-%m-%d-%H-%M-%S", localtime(&t));
    Str_Format(path, sizeof(path), "videos/%s.mp4", date);
  }

  if (!Cl_OpenCaptureWriter(&module.writer, path, width, height, fps, rate)) {
    return;
  }

  module.stopping = false;
  module.capturing = true;
  module.captureFps = fps;
  module.nextRead = 0;
  module.nextVideo = 0;
  module.nextAudio = 0;
  module.audioTicks = SDL_GetTicksNS();
  module.thread = $(alloc(Thread), initWithFunction, Cl_CaptureWriterThread, NULL);
  $(module.thread, start);

  R_SetVideoFrameCallback(Cl_CaptureVideoFrame, Cl_FilterVideoFrame, NULL);
  S_SetAudioFrameCallback(Cl_CaptureAudioFrame, NULL);

  Com_Print("Video capture started: %s (%ux%u @ %u fps)\n", path, width, height, fps);
}

/**
 * @brief Stops capturing, and writes the video once the encoders finish.
 */
static void Cl_StopCapture_f(void) {

  if (!module.capturing) {
    Com_Warn("Video capture is not running\n");
    return;
  }

  R_SetVideoFrameCallback(NULL, NULL, NULL);
  S_SetAudioFrameCallback(NULL, NULL);

  SDL_LockMutex(module.mutex);
  module.stopping = true;
  SDL_SignalCondition(module.condition);
  SDL_UnlockMutex(module.mutex);

  $(module.thread, join, NULL);
  module.thread = release(module.thread);
  module.capturing = false;

  Com_Print("Video capture stopped\n");
}

/**
 * @brief Stops capture ahead of a sound restart at another sample rate, which the audio encoder,
 * opened at the rate that capture started with, can't follow.
 */
void Cl_CheckCaptureRate(void) {

  if (module.capturing && (uint32_t) s_rate->integer != module.writer.sampleRate) {
    Com_Warn("Sample rate changing to %d Hz, stopping video capture\n", s_rate->integer);
    Cl_StopCapture_f();
  }
}

/**
 * @brief Registers the capture cvars and commands.
 */
void Cl_InitCapture(void) {

  module.width = Cvar_Add("cl_videoCaptureWidth", "0", CVAR_ARCHIVE, "Video capture width, or 0 to use the render width. An odd width is rounded down.");
  module.height = Cvar_Add("cl_videoCaptureHeight", "0", CVAR_ARCHIVE, "Video capture height, or 0 to use the render height. An odd height is rounded down.");
  module.fps = Cvar_Add("cl_videoCaptureFps", "60", CVAR_ARCHIVE, "Video capture framerate.");

  module.mutex = SDL_CreateMutex();
  module.condition = SDL_CreateCondition();

  Cmd_Add("startCapture", Cl_StartCapture_f, CMD_CLIENT, "Start video capture (requires ffmpeg).");
  Cmd_Add("stopCapture", Cl_StopCapture_f, CMD_CLIENT, "Stop video capture.");
}

/**
 * @brief Stops any capture in progress.
 */
void Cl_ShutdownCapture(void) {

  if (module.capturing) {
    Cl_StopCapture_f();
  }

  SDL_DestroyCondition(module.condition);
  SDL_DestroyMutex(module.mutex);
  memset(&module, 0, sizeof(module));
}
