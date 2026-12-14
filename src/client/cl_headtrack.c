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
 * centimetres, and its yaw, pitch and roll, in degrees.
 */
#define HEAD_TRACKING_POSE_SIZE (6 * sizeof(double))

/**
 * @brief The time, in milliseconds, after its last pose that a tracker is taken to have stopped,
 * and the head rests.
 */
#define HEAD_TRACKING_TIMEOUT 500

static Cvar *cl_headTracking;
static Cvar *cl_headTrackingX;
static Cvar *cl_headTrackingY;
static Cvar *cl_headTrackingZ;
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

  byte packet[MAX_MSG_SIZE];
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

  // its yaw is to the right, its pitch up and its roll to the right, in degrees
  cl.headPose.angles = MakeVec3((float) -pose[4], (float) -pose[3], (float) pose[5]);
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
