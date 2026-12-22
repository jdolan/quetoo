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
 * @file Demo playback driven by commands, so that a script can film a demo: `demoCamera` aims
 * the camera at whatever the demo holds, and `demoSummary` writes down where everything was and
 * what happened, so that the script can find the moments worth filming.
 * @details Every entity reaches every client (`Sv_BuildClientFrame` culls nothing by sight), so a
 * demo recorded by any client, even an idle spectator, holds the whole match.
 */

/**
 * @brief How `demoCamera` frames its subject.
 */
typedef enum {
  /**
   * @brief The viewer's own camera: the recorded player, or the free camera.
   */
  DEMO_CAMERA_NONE,

  /**
   * @brief About the subject, turning with its heading but not its pitch or roll, so that the
   * horizon holds level. Its offset is a yaw from behind, a pitch from above and a distance.
   */
  DEMO_CAMERA_FOLLOW,

  /**
   * @brief Fixed to the subject, turning with it about every axis, as a camera bolted to an
   * aircraft does. Its offset is forward, right and up, and it looks along the subject's forward,
   * turned by its angles.
   */
  DEMO_CAMERA_MOUNT,

  /**
   * @brief At a point in the world, looking at the subject.
   */
  DEMO_CAMERA_AT,

  /**
   * @brief The cinema camera: still, ahead of the subject and to its side, watching it go by, and
   * then on ahead of it again.
   */
  DEMO_CAMERA_CINEMA,
} CGameDemoCameraMode;

/**
 * @brief The changes in an entity that a summary bothers to write: moving half a unit, turning a
 * degree, or changing its model.
 */
#define DEMO_SUMMARY_MOVE .5f
#define DEMO_SUMMARY_TURN 1.f

/**
 * @brief The interval of a summary's samples, in milliseconds, unless the command names one.
 */
#define DEMO_SUMMARY_INTERVAL 100

/**
 * @brief The interval at which a summary writes the clients' names and teams, in milliseconds.
 */
#define DEMO_SUMMARY_CLIENTS_INTERVAL 1000

static struct {
  struct {
    CGameDemoCameraMode mode;

    /**
     * @brief The entity the camera frames.
     */
    int32_t subject;

    /**
     * @brief Follow: yaw, pitch and distance. Mount: forward, right and up. In metres, and in
     * degrees.
     */
    Vec3 offset;

    /**
     * @brief Mount: pitch, yaw and roll, from the subject's forward.
     */
    Vec3 angles;

    /**
     * @brief At: where the camera stands, in world units.
     */
    Vec3 point;

    /**
     * @brief Follow: the degrees per second at which the camera circles its subject.
     */
    float yawRate;

    /**
     * @brief The world's time when the camera was set, from which it circles.
     */
    uint32_t time;
  } camera;

  struct {
    File *file;

    /**
     * @brief The interval of the samples, in milliseconds.
     */
    int32_t interval;

    /**
     * @brief The frame last read, so that each is read once, and its events with it.
     */
    int32_t frameNum;

    /**
     * @brief The times, from the demo's start, of the last sample and the last clients written.
     */
    int32_t sampleTime, clientsTime;

    /**
     * @brief The number of samples written.
     */
    int32_t samples;

    /**
     * @brief Each entity as it was last written, and whether it was in the last sample.
     */
    EntityState written[MAX_ENTITIES];
    bool present[MAX_ENTITIES];

    /**
     * @brief Which models have had their names written.
     */
    bool models[MAX_MODELS];
  } summary;
} module;

/**
 * @return True if `demoCamera` is aiming the camera, so that the viewer's own input does not.
 */
bool Cg_DemoCameraActive(void) {
  return cgi.client->demoServer && module.camera.mode != DEMO_CAMERA_NONE;
}

/**
 * @brief Aims the view by `demoCamera`, if it is set, by placing the free camera that demo
 * playback already has. The subject is read where it is drawn, interpolated.
 * @details A subject that is not in the frame, such as an aircraft that has not yet respawned,
 * leaves the camera where it was.
 */
void Cg_UpdateDemoCamera(void) {

  if (!Cg_DemoCameraActive()) {
    return;
  }

  const ClientEntity *ent = &cgi.client->entities[module.camera.subject];
  if (ent->frameNum != cgi.client->frame.frameNum) {
    return;
  }

  const float scale = cgameUnitsPerMetre;
  const Vec3 subject = ent->origin;

  Vec3 origin, angles;

  switch (module.camera.mode) {
    case DEMO_CAMERA_FOLLOW: {
      const float seconds = ((int32_t) (cgi.client->time - module.camera.time)) / 1000.f;
      const float yaw = ent->angles.y + module.camera.offset.x + module.camera.yawRate * seconds;

      Vec3 forward;
      Vec3_Vectors(MakeVec3(module.camera.offset.y, yaw, 0.f), &forward, NULL, NULL);

      const Vec3 point = Vec3_Fmaf(subject, -module.camera.offset.z * scale, forward);

      // the ground and the world's walls hold the camera off, as they do the chase camera, but
      // not another aircraft, such as a wingman flying in formation behind its leader
      const Box3 bounds = Box3f(.5f * scale, .5f * scale, .5f * scale);
      const CollisionTrace tr = cgi.Trace(subject, point, bounds, ent, CONTENTS_MASK_SOLID);

      origin = tr.end;
      angles = Vec3_Euler(Vec3_Normalize(Vec3_Subtract(subject, origin)));
    }
      break;

    case DEMO_CAMERA_MOUNT: {
      Vec3 forward, right, up;
      Vec3_Vectors(ent->angles, &forward, &right, &up);

      origin = Vec3_Fmaf(subject, module.camera.offset.x * scale, forward);
      origin = Vec3_Fmaf(origin, module.camera.offset.y * scale, right);
      origin = Vec3_Fmaf(origin, module.camera.offset.z * scale, up);

      // turned in the subject's own frame, as Cg_ApplyHeadPose turns a head in a rolled seat
      const float yaw = Radians(module.camera.angles.y);
      forward = Vec3_RotateAxis(forward, up, yaw);
      right = Vec3_RotateAxis(right, up, yaw);

      const float pitch = -Radians(module.camera.angles.x);
      forward = Vec3_RotateAxis(forward, right, pitch);
      up = Vec3_RotateAxis(up, right, pitch);

      const float roll = Radians(module.camera.angles.z);
      right = Vec3_RotateAxis(right, forward, roll);
      up = Vec3_RotateAxis(up, forward, roll);

      angles = Vec3_EulerVectors(forward, right, up);

      // a camera a hand's breadth from a wing must not cut it away
      cgi.view->nearDistance = Minf(NEAR_DIST, .05f * scale);
    }
      break;

    case DEMO_CAMERA_AT:
      origin = module.camera.point;
      angles = Vec3_Euler(Vec3_Normalize(Vec3_Subtract(subject, origin)));
      break;

    case DEMO_CAMERA_CINEMA: {
      const Vec3 size = Box3_Size(ent->absBounds);
      Cg_CinemaCamera(subject, Cg_EntityVelocity(ent), .5f * Maxf(size.x, size.y), ent);
      origin = cgi.view->origin;
      angles = cgi.view->angles;
    }
      break;

    default:
      return;
  }

  cgameState.spectate.detached = true;
  cgameState.spectate.initialized = true;
  cgameState.spectate.state.origin = origin;
  cgameState.spectate.state.viewAngles = angles;
}

/**
 * @brief Parses an entity number for `demoCamera`, printing why if it is not one.
 */
static bool Cg_DemoCamera_entity(const char *arg, int32_t *number) {

  char *end;
  const long value = strtol(arg, &end, 10);

  if (end == arg || *end || value < 1 || value >= MAX_ENTITIES) {
    cgi.Print("Not an entity number: %s\n", arg);
    return false;
  }

  *number = (int32_t) value;
  return true;
}

/**
 * @brief Parses the floats of `demoCamera`'s arguments from `first`, leaving those not given
 * at their defaults.
 */
static void Cg_DemoCamera_floats(int32_t first, float *values, int32_t count) {

  for (int32_t i = 0; i < count; i++) {
    const char *arg = cgi.Argv(first + i);
    if (*arg) {
      values[i] = strtof(arg, NULL);
    }
  }
}

/**
 * @brief Console command: aims the camera during demo playback.
 */
static void Cg_DemoCamera_f(void) {

  const char *mode = cgi.Argv(1);

  if (!*mode) {
    cgi.Print("Usage: demoCamera <mode> ...\n"
              "  follow <entity> [yaw 0] [pitch 10] [distance 20] [yaw rate 0]\n"
              "    about the entity, turning with its heading; yaw 0 is behind, 90 its right\n"
              "  mount <entity> <forward> <right> <up> [pitch 0] [yaw 0] [roll 0]\n"
              "    fixed to the entity, turning with it; looking along its forward, turned\n"
              "  at <x> <y> <z> <entity>\n"
              "    at a point, looking at the entity\n"
              "  cinema <entity>\n"
              "    ahead of the entity and to its side, watching it go by\n"
              "  free\n"
              "    the free camera, from where the camera is\n"
              "  player\n"
              "    the recorded player\n"
              "Offsets are in metres, angles in degrees. Only during demo playback.\n");
    return;
  }

  if (!cgi.client->demoServer) {
    cgi.Print("demoCamera works only during demo playback\n");
    return;
  }

  if (!Str_Compare(mode, "free") || !Str_Compare(mode, "player")) {

    if (module.camera.mode != DEMO_CAMERA_NONE) {
      // the free camera takes over where the scripted one stands
      cgameState.spectate.state.origin = cgi.view->origin;
      cgi.client->angles = cgi.view->angles;
    }

    module.camera.mode = DEMO_CAMERA_NONE;
    cgameState.spectate.detached = !Str_Compare(mode, "free");
    cgameState.spectate.initialized = cgameState.spectate.detached;
    return;
  }

  int32_t subject;

  if (!Str_Compare(mode, "follow")) {
    if (!Cg_DemoCamera_entity(cgi.Argv(2), &subject)) {
      return;
    }

    float values[] = { 0.f, 10.f, 20.f, 0.f };
    Cg_DemoCamera_floats(3, values, lengthof(values));

    module.camera.mode = DEMO_CAMERA_FOLLOW;
    module.camera.offset = MakeVec3(values[0], values[1], values[2]);
    module.camera.yawRate = values[3];
  } else if (!Str_Compare(mode, "mount")) {
    if (!Cg_DemoCamera_entity(cgi.Argv(2), &subject)) {
      return;
    }

    float values[] = { 0.f, 0.f, 0.f, 0.f, 0.f, 0.f };
    Cg_DemoCamera_floats(3, values, lengthof(values));

    module.camera.mode = DEMO_CAMERA_MOUNT;
    module.camera.offset = MakeVec3(values[0], values[1], values[2]);
    module.camera.angles = MakeVec3(values[3], values[4], values[5]);
  } else if (!Str_Compare(mode, "at")) {
    if (!Cg_DemoCamera_entity(cgi.Argv(5), &subject)) {
      return;
    }

    float values[] = { 0.f, 0.f, 0.f };
    Cg_DemoCamera_floats(2, values, lengthof(values));

    module.camera.mode = DEMO_CAMERA_AT;
    module.camera.point = MakeVec3(values[0], values[1], values[2]);
  } else if (!Str_Compare(mode, "cinema")) {
    if (!Cg_DemoCamera_entity(cgi.Argv(2), &subject)) {
      return;
    }

    module.camera.mode = DEMO_CAMERA_CINEMA;
    cgameState.cinema.time = 0;
  } else {
    cgi.Print("Unknown demoCamera mode: %s\n", mode);
    return;
  }

  module.camera.subject = subject;
  module.camera.time = cgi.client->time;
}

/**
 * @brief Writes one line of a summary.
 */
static void Cg_DemoSummary_write(const char *line) {
  cgi.WriteFile(module.summary.file, line, strlen(line), 1);
}

/**
 * @brief Appends `string` to `buffer` as a quoted JSON string.
 */
static void Cg_DemoSummary_quote(String *buffer, const char *string) {

  $(buffer, appendCharacters, "\"");

  for (const char *c = string; *c; c++) {
    switch (*c) {
      case '"':
        $(buffer, appendCharacters, "\\\"");
        break;
      case '\\':
        $(buffer, appendCharacters, "\\\\");
        break;
      case '\n':
        $(buffer, appendCharacters, "\\n");
        break;
      default:
        if ((unsigned char) *c < 0x20) {
          $(buffer, appendFormat, "\\u%04x", (unsigned char) *c);
        } else {
          $(buffer, appendFormat, "%c", *c);
        }
        break;
    }
  }

  $(buffer, appendCharacters, "\"");
}

/**
 * @return The time of the frame being played back, from the demo's start, in milliseconds, as
 * `demoSeek` counts it.
 */
static int32_t Cg_DemoSummary_time(void) {
  return (int32_t) cgi.client->frame.time - cgi.demo->startTime;
}

/**
 * @brief Closes the summary, if one is being written.
 */
static void Cg_DemoSummary_close(void) {

  if (!module.summary.file) {
    return;
  }

  cgi.CloseFile(module.summary.file);
  cgi.Print("demoSummary: wrote %d samples\n", module.summary.samples);

  memset(&module.summary, 0, sizeof(module.summary));
}

/**
 * @brief Writes the names of the models that the frame's entities use and that have not yet been
 * written.
 */
static void Cg_DemoSummary_models(const ClientFrame *frame) {

  String *line = NULL;

  for (int32_t i = 0; i < frame->numEntities; i++) {
    const EntityState *s = &cgi.client->entityStates[(frame->entityState + i) & ENTITY_STATE_MASK];

    const uint16_t model = s->model1;
    if (model == 0 || model >= MAX_MODELS || module.summary.models[model]) {
      continue;
    }

    module.summary.models[model] = true;

    if (!line) {
      line = str("{\"models\":{");
    } else {
      $(line, appendCharacters, ",");
    }

    $(line, appendFormat, "\"%u\":", model);
    Cg_DemoSummary_quote(line, cgi.ConfigString(CS_MODELS + model));
  }

  if (line) {
    $(line, appendCharacters, "}}\n");
    Cg_DemoSummary_write(line->chars);
    release(line);
  }
}

/**
 * @brief Writes each client's name and team.
 */
static void Cg_DemoSummary_clients(int32_t time) {

  String *line = str("{\"t\":%d,\"clients\":[", time);

  bool first = true;

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    const CGameClientInfo *ci = &cgameState.clients[i];
    if (!*ci->info) {
      continue;
    }

    $(line, appendFormat, "%s[%d,", first ? "" : ",", i);
    Cg_DemoSummary_quote(line, ci->name);
    $(line, appendCharacters, ",");
    Cg_DemoSummary_quote(line, ci->team ? ci->team->name : "");
    $(line, appendCharacters, ",");
    Cg_DemoSummary_quote(line, ci->info);
    $(line, appendCharacters, "]");

    first = false;
  }

  $(line, appendCharacters, "]}\n");
  Cg_DemoSummary_write(line->chars);
  release(line);
}

/**
 * @brief Writes the frame's entity events, which happen in a frame and are gone by the next.
 */
static void Cg_DemoSummary_events(const ClientFrame *frame, int32_t time) {

  String *line = NULL;

  for (int32_t i = 0; i < frame->numEntities; i++) {
    const EntityState *s = &cgi.client->entityStates[(frame->entityState + i) & ENTITY_STATE_MASK];
    if (!s->event) {
      continue;
    }

    if (!line) {
      line = str("{\"t\":%d,\"events\":[", time);
    } else {
      $(line, appendCharacters, ",");
    }

    $(line, appendFormat, "[%d,%u,%u]", s->number, s->event, s->eventData);
  }

  if (line) {
    $(line, appendCharacters, "]}\n");
    Cg_DemoSummary_write(line->chars);
    release(line);
  }
}

/**
 * @brief Writes the entities that have appeared, moved, turned or changed their model since the
 * last sample, and those that have gone.
 * @details Each entity is `[number, model, client, x, y, z, pitch, yaw, roll]`. A player's entity
 * carries the client's model, not one of the map's, and `client` says whose it is: the client's
 * info, in the summary's `clients` lines, says what it looks like.
 */
static void Cg_DemoSummary_sample(const ClientFrame *frame, int32_t time) {

  bool present[MAX_ENTITIES] = {};

  // whom the recorded player chases, whose view, and whose HUD, the recorded view is
  String *line = str("{\"t\":%d,\"chase\":%d,\"entities\":[", time, frame->ps.stats[STAT_CHASE]);

  bool first = true;

  for (int32_t i = 0; i < frame->numEntities; i++) {
    const EntityState *s = &cgi.client->entityStates[(frame->entityState + i) & ENTITY_STATE_MASK];
    EntityState *written = &module.summary.written[s->number];

    present[s->number] = true;

    if (module.summary.present[s->number] &&
        written->model1 == s->model1 &&
        written->client == s->client &&
        Vec3_Distance(written->origin, s->origin) < DEMO_SUMMARY_MOVE &&
        Vec3_Equal(Vec3_Roundf(Vec3_Scale(written->angles, 1.f / DEMO_SUMMARY_TURN)),
                   Vec3_Roundf(Vec3_Scale(s->angles, 1.f / DEMO_SUMMARY_TURN)))) {
      continue;
    }

    *written = *s;

    $(line, appendFormat, "%s[%d,%u,%u,%.1f,%.1f,%.1f,%.0f,%.0f,%.0f]",
      first ? "" : ",",
      s->number, s->model1, s->client,
      s->origin.x, s->origin.y, s->origin.z,
      s->angles.x, s->angles.y, s->angles.z);
    first = false;
  }

  $(line, appendCharacters, "],\"gone\":[");

  first = true;

  for (int32_t i = 0; i < MAX_ENTITIES; i++) {
    if (module.summary.present[i] && !present[i]) {
      $(line, appendFormat, "%s%d", first ? "" : ",", i);
      first = false;
    }
  }

  $(line, appendCharacters, "]}\n");
  Cg_DemoSummary_write(line->chars);
  release(line);

  memcpy(module.summary.present, present, sizeof(present));
  module.summary.samples++;
}

/**
 * @brief Reads each new frame into the summary, if one is being written. This MUST be called
 * before `Cg_Interpolate` consumes the frame's entity events.
 */
void Cg_UpdateDemoSummary(void) {

  if (!module.summary.file) {
    return;
  }

  if (!cgi.client->demoServer) {
    Cg_DemoSummary_close();
    return;
  }

  const ClientFrame *frame = &cgi.client->frame;
  if (!frame->valid || frame->frameNum == module.summary.frameNum) {
    return;
  }

  module.summary.frameNum = frame->frameNum;

  const int32_t time = Cg_DemoSummary_time();

  Cg_DemoSummary_models(frame);

  Cg_DemoSummary_events(frame, time);

  if (time - module.summary.clientsTime >= DEMO_SUMMARY_CLIENTS_INTERVAL ||
      time < module.summary.clientsTime || module.summary.samples == 0) {
    Cg_DemoSummary_clients(time);
    module.summary.clientsTime = time;
  }

  if (time - module.summary.sampleTime >= module.summary.interval ||
      time < module.summary.sampleTime || module.summary.samples == 0) {
    Cg_DemoSummary_sample(frame, time);
    module.summary.sampleTime = time;
  }

  // playback holds at the last frame rather than ending, so the summary ends itself there
  if (cgi.demo->duration > 0 && time + QUETOO_TICK_MILLIS >= cgi.demo->duration) {
    Cg_DemoSummary_close();
  }
}

/**
 * @brief Writes a message the server printed, such as an obituary, to the summary.
 */
void Cg_DemoSummaryPrint(const char *string) {

  if (!module.summary.file || !string) {
    return;
  }

  String *line = str("{\"t\":%d,\"print\":", Cg_DemoSummary_time());

  // the trailing newline is the printer's, not the message's
  char message[MAX_STRING_CHARS];
  Str_Trim(string, message);
  Cg_DemoSummary_quote(line, message);

  $(line, appendCharacters, "}\n");
  Cg_DemoSummary_write(line->chars);
  release(line);
}

/**
 * @brief Writes an explosion to the summary.
 */
void Cg_DemoSummaryExplosion(const Vec3 origin) {

  if (!module.summary.file) {
    return;
  }

  char line[MAX_STRING_CHARS];
  snprintf(line, sizeof(line), "{\"t\":%d,\"explosion\":[%.1f,%.1f,%.1f]}\n",
             Cg_DemoSummary_time(), origin.x, origin.y, origin.z);

  Cg_DemoSummary_write(line);
}

/**
 * @brief Console command: writes a summary of the demo being played back, as lines of JSON.
 */
static void Cg_DemoSummary_f(void) {

  const char *path = cgi.Argv(1);

  if (!*path) {
    cgi.Print("Usage: demoSummary <file> [interval 100] | stop\n"
              "  Writes, as lines of JSON, the demo's entities as they move, every interval\n"
              "  milliseconds, and its events, prints and explosions as they happen. Play the\n"
              "  demo through, as fast as you like; the summary closes when it ends.\n");
    return;
  }

  Cg_DemoSummary_close();

  if (!Str_Compare(path, "stop")) {
    return;
  }

  if (!cgi.client->demoServer) {
    cgi.Print("demoSummary works only during demo playback\n");
    return;
  }

  module.summary.file = cgi.OpenFileWrite(path);
  if (!module.summary.file) {
    Cg_Warn("Failed to open %s\n", path);
    return;
  }

  const int32_t interval = atoi(cgi.Argv(2));
  module.summary.interval = interval > 0 ? interval : DEMO_SUMMARY_INTERVAL;
  module.summary.frameNum = -1;

  String *line = str("{\"summary\":1,\"bsp\":");
  Cg_DemoSummary_quote(line, cgi.ConfigString(CS_BSP));
  $(line, appendCharacters, ",\"scenario\":");
  Cg_DemoSummary_quote(line, cgi.ConfigString(CS_SCENARIO));
  $(line, appendFormat, ",\"duration\":%d,\"interval\":%d,\"unitsPerMetre\":%g}\n",
    cgi.demo->duration, module.summary.interval, cgameUnitsPerMetre);
  Cg_DemoSummary_write(line->chars);
  release(line);

  cgi.Print("demoSummary: writing %s\n", path);
}

/**
 * @brief Clears the demo camera, and closes any summary, as the client disconnects.
 */
void Cg_ClearDemo(void) {

  Cg_DemoSummary_close();

  memset(&module.camera, 0, sizeof(module.camera));
}

/**
 * @brief Registers the demo commands.
 */
void Cg_InitDemo(void) {

  cgi.AddCmd("demoCamera", Cg_DemoCamera_f, CMD_CGAME,
             "Aim the camera during demo playback: follow, mount, at, free or player.");
  cgi.AddCmd("demoSummary", Cg_DemoSummary_f, CMD_CGAME,
             "Write a summary of the demo being played back, as lines of JSON.");
}
