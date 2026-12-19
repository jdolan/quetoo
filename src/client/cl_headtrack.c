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

#include "cl_local.h"

/**
 * @brief The size of OpenTrack's pose: six little-endian doubles, its position x, y and z, in
 * centimetres, and its yaw, pitch and roll, in degrees. Its x is to the right, its y up and its z
 * back from the screen; its yaw is positive to the right, its pitch up and its roll to the right.
 * `ClientHeadPose` turns these into a view's axes and angles.
 */
#define HEAD_TRACKING_POSE_SIZE (6 * sizeof(double))

/**
 * @brief The furthest, in centimetres, that a pose's position is taken to lie from where the head
 * rests. A head leans a few tens of centimetres in a seat, and a tracker that glitches reports
 * kilometres; a metre bounds the first and discards the second.
 */
#define HEAD_TRACKING_MAX_POSITION 100.0

/**
 * @brief The furthest, in degrees, that a pose's angles are taken to turn. A head turns no more than
 * a half circle either way, and a tracker's angles are within it by definition; anything beyond is
 * a glitch.
 */
#define HEAD_TRACKING_MAX_ANGLE 180.0

/**
 * @brief The time, in milliseconds, after its last pose that a tracker is taken to have stopped,
 * and the head rests.
 */
#define HEAD_TRACKING_TIMEOUT 500

static Cvar *cl_headTracking;
static Cvar *cl_headTrackingX;
static Cvar *cl_headTrackingY;
static Cvar *cl_headTrackingZ;
static Cvar *cl_headTrackingPitch;
static Cvar *cl_headTrackingYaw;
static Cvar *cl_headTrackingRoll;
static Cvar *cl_headTrackingPort;

/**
 * @brief The socket the poses arrive on, or -1; when the last arrived; the last; and whether a pose
 * that was not all numbers was warned of.
 */
static struct {
  int32_t sock;
  uint32_t time;
  double pose[6];
  bool warned;
} module = {
  .sock = -1,
};

/**
 * @brief Stops listening for poses.
 */
static void Cl_CloseHeadTracking(void) {

  if (module.sock != -1) {
    Net_CloseSocket(module.sock);
    module.sock = -1;
  }

  module.time = 0;
}

/**
 * @brief Listens for poses on the loopback interface, at `cl_headTrackingPort`. A port that another
 * program holds is reported, and head tracking waits until it is set again.
 */
static void Cl_OpenHeadTracking(void) {

  Cl_CloseHeadTracking();

  // a port above 65535 would wrap into another, and port 0 is not one to listen on
  if (cl_headTrackingPort->integer < 1 || cl_headTrackingPort->integer > UINT16_MAX) {
    Com_Warn("Head tracking: %d is not a port, which is 1 to %d\n", cl_headTrackingPort->integer, UINT16_MAX);
    return;
  }

  const int32_t sock = (int32_t) socket(PF_INET, SOCK_DGRAM, IPPROTO_UDP);
  if (sock == -1) {
    Com_Warn("Head tracking: socket: %s\n", Net_GetErrorString());
    return;
  }

  net_sockaddr addr;
  memset(&addr, 0, sizeof(addr));

  addr.sin_family = AF_INET;
  addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
  addr.sin_port = htons((in_port_t) cl_headTrackingPort->integer);

  if (bind(sock, (void *) &addr, sizeof(addr)) == -1) {
    Com_Warn("Head tracking: can't listen on port %d: %s\n", cl_headTrackingPort->integer, Net_GetErrorString());
    Net_CloseSocket(sock);
    return;
  }

  Net_SetNonBlocking(sock, true);

  module.sock = sock;

  Com_Print("Head tracking: listening for OpenTrack on port %d\n", cl_headTrackingPort->integer);
}

/**
 * @brief Reads the poses that have arrived since the last frame, and sets `cl.headPose` from the
 * last of them, while the tracker sends them. Opens and closes the socket as head tracking is
 * enabled and disabled.
 */
void Cl_UpdateHeadTracking(void) {

  if (cl_headTracking->modified || cl_headTrackingPort->modified) {
    cl_headTracking->modified = cl_headTrackingPort->modified = false;

    if (cl_headTracking->integer) {
      Cl_OpenHeadTracking();
    } else {
      Cl_CloseHeadTracking();
    }
  }

  memset(&cl.headPose, 0, sizeof(cl.headPose));

  if (module.sock == -1) {
    return;
  }

  // a pose is 48 bytes; a longer datagram is not one, and is read as far as this and dropped
  byte packet[2 * HEAD_TRACKING_POSE_SIZE];
  ssize_t len;

  while ((len = Net_Recv(module.sock, packet, sizeof(packet))) > 0) {
    if (len == HEAD_TRACKING_POSE_SIZE) {
      double pose[lengthof(module.pose)];
      memcpy(pose, packet, sizeof(pose));

      // a pose that is not all numbers would carry the view to nowhere, culling and all
      bool finite = true;
      for (size_t i = 0; i < lengthof(pose); i++) {
        finite &= isfinite(pose[i]);
      }

      if (finite) {
        for (size_t i = 0; i < lengthof(pose); i++) {
          const double max = i < 3 ? HEAD_TRACKING_MAX_POSITION : HEAD_TRACKING_MAX_ANGLE;
          pose[i] = fmax(-max, fmin(max, pose[i]));
        }

        memcpy(module.pose, pose, sizeof(module.pose));
        module.time = quetoo.ticks;
      } else if (!module.warned) {
        Com_Warn("Head tracking: ignoring a pose that is not all numbers\n");
        module.warned = true;
      }
    }
  }

  if (!module.time || quetoo.ticks - module.time > HEAD_TRACKING_TIMEOUT) {
    return;
  }

  const double *pose = module.pose;

  cl.headPose.active = true;

  // OpenTrack's x is to the right, its y up and its z back from the screen, in centimetres, as
  // TrackIR's are, which its FreeTrack output passes through unchanged; each is scaled by its
  // variable, which turns it off at 0, and turns it around for a tracker that has it backward
  cl.headPose.position = MakeVec3(
    cl_headTrackingZ->value ? cl_headTrackingZ->value * (float) -pose[2] / 100.f : 0.f,
    cl_headTrackingX->value ? cl_headTrackingX->value * (float) -pose[0] / 100.f : 0.f,
    cl_headTrackingY->value ? cl_headTrackingY->value * (float) pose[1] / 100.f : 0.f
  );

  // its yaw is to the right, its pitch up and its roll to the right, in degrees; the view's angles
  // are pitch down and yaw to the left, so those two turn around, and each is scaled by its
  // variable, as the position is
  cl.headPose.angles = MakeVec3(
    cl_headTrackingPitch->value ? cl_headTrackingPitch->value * (float) -pose[4] : 0.f,
    cl_headTrackingYaw->value ? cl_headTrackingYaw->value * (float) -pose[3] : 0.f,
    cl_headTrackingRoll->value ? cl_headTrackingRoll->value * (float) pose[5] : 0.f
  );
}

/**
 * @brief Registers head tracking's variables. The socket opens with the first frame, if head
 * tracking is enabled.
 */
void Cl_InitHeadTracking(void) {

  cl_headTracking = Cvar_Add("cl_headTracking", "0", CVAR_ARCHIVE,
                             "Turns the view with the head, as OpenTrack's \"UDP over network\" output sends its pose to cl_headTrackingPort");
  cl_headTrackingX = Cvar_Add("cl_headTrackingX", "1", CVAR_ARCHIVE,
                              "Scales how the view moves as the head leans left and right: 1 as it leans, 0 not at all, -1 the other way, 2 twice as far");
  cl_headTrackingY = Cvar_Add("cl_headTrackingY", "1", CVAR_ARCHIVE,
                              "Scales how the view moves as the head rises and lowers: 1 as it moves, 0 not at all, -1 the other way, 2 twice as far");
  cl_headTrackingZ = Cvar_Add("cl_headTrackingZ", "1", CVAR_ARCHIVE,
                              "Scales how the view moves as the head leans forward and back: 1 as it leans, 0 not at all, -1 the other way, 2 twice as far");
  cl_headTrackingPitch = Cvar_Add("cl_headTrackingPitch", "1", CVAR_ARCHIVE,
                                  "Scales how the view pitches as the head nods: 1 as it nods, 0 not at all, -1 the other way, 2 twice as far");
  cl_headTrackingYaw = Cvar_Add("cl_headTrackingYaw", "1", CVAR_ARCHIVE,
                                "Scales how the view yaws as the head turns: 1 as it turns, 0 not at all, -1 the other way, 2 twice as far");
  cl_headTrackingRoll = Cvar_Add("cl_headTrackingRoll", "1", CVAR_ARCHIVE,
                                 "Scales how the view rolls as the head tilts: 1 as it tilts, 0 not at all, -1 the other way, 2 twice as far");
  cl_headTrackingPort = Cvar_Add("cl_headTrackingPort", "4242", CVAR_ARCHIVE,
                                 "The local UDP port that OpenTrack sends the head's pose to");

  cl_headTracking->modified = true;
}

/**
 * @brief Stops listening for poses.
 */
void Cl_ShutdownHeadTracking(void) {
  Cl_CloseHeadTracking();
}
