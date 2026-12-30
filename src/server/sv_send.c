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

#include "sv_local.h"

/**
 * @brief Sends text across to be displayed if the level filter passes.
 */
void Sv_ClientPrint(const GameClient *cl, const int32_t level, const char *fmt, ...) {

  if (cl->ai) {
    return;
  }

  ServerClient *client = svs.clients + cl->ps.client;

  if (client->state != SV_CLIENT_ACTIVE) {
    Com_Debug(DEBUG_SERVER, "Issued to unspawned client\n");
    return;
  }

  if (client->netChan.message.maxSize == 0) {
    return;
  }

  if (level < client->messageLevel) {
    Com_Debug(DEBUG_SERVER, "Filtered by message level\n");
    return;
  }

  va_list args;
  va_start(args, fmt);

  char string[MAX_STRING_CHARS];
  vsnprintf(string, sizeof(string), fmt, args);

  va_end(args);

  Net_WriteByte(&client->netChan.message, SV_CMD_PRINT);
  Net_WriteByte(&client->netChan.message, level);
  Net_WriteString(&client->netChan.message, string);
}

/**
 * @brief Sends the server's paused state to the given client, over its reliable channel.
 */
void Sv_SendPause(ServerClient *cl) {

  Net_WriteByte(&cl->netChan.message, SV_CMD_PAUSE);
  Net_WriteByte(&cl->netChan.message, sv.paused);
}

/**
 * @brief Sends text to all active clients over their unreliable channels.
 */
void Sv_BroadcastPrint(const int32_t level, const char *fmt, ...) {

  va_list args;
  va_start(args, fmt);

  char string[MAX_STRING_CHARS];
  vsnprintf(string, sizeof(string), fmt, args);

  va_end(args);

  // echo to console
  if (dedicated->value) {
    char copy[MAX_STRING_CHARS];
    int32_t j;

    // mask off high bits
    for (j = 0; j < MAX_STRING_CHARS - 1 && string[j]; j++) {
      copy[j] = string[j] & 127;
    }
    copy[j] = 0;
    Com_Print("%s", copy);
  }

  ServerClient *cl = svs.clients;
  for (int32_t i = 0; i < sv_maxClients->integer; i++, cl++) {

    if (level < cl->messageLevel) {
      continue;
    }

    if (cl->state != SV_CLIENT_ACTIVE) {
      continue;
    }

    if (cl->gclient->ai) {
      continue;
    }

    if (cl->netChan.message.maxSize == 0) {
      continue;
    }

    Net_WriteByte(&cl->netChan.message, SV_CMD_PRINT);
    Net_WriteByte(&cl->netChan.message, level);
    Net_WriteString(&cl->netChan.message, string);
  }
}

/**
 * @brief Sends text to all active clients
 */
void Sv_BroadcastCommand(const char *fmt, ...) {
  char string[MAX_STRING_CHARS];
  va_list args;

  if (svs.state == SV_UNINITIALIZED) {
    return;
  }

  va_start(args, fmt);
  vsnprintf(string, sizeof(string), fmt, args);
  va_end(args);

  Net_WriteByte(&sv.multicast, SV_CMD_CBUF_TEXT);
  Net_WriteString(&sv.multicast, string);
  Sv_Multicast(Vec3_Zero(), MULTICAST_ALL_R);
}

/**
 * @brief Writes to the specified datagram, noting the offset of the message.
 * @remarks Messages that do not fit in the client's remaining datagram capacity are dropped, not
 * truncated. Mem_WriteBuffer raises ERROR_FATAL on overflow, so an unchecked write here would take
 * the entire server down rather than sacrifice one client's frame.
 */
void Sv_ClientDatagramMessage(ServerClient *cl, byte *data, size_t len) {

  // Ensure the datagram buffer is initialized
  if (!cl->datagram.buffer.data) {
    Mem_InitBuffer(&cl->datagram.buffer, cl->datagram.data, sizeof(cl->datagram.data));
  }

  if (len > MAX_MSG_PAYLOAD) {
    Com_Error(ERROR_DROP, "Single datagram message exceeded MAX_MSG_PAYLOAD\n");
  }

  if (len > cl->datagram.buffer.maxSize - cl->datagram.buffer.size) {
    Com_Warn("Datagram full for %s, dropping %zu byte message\n", Sv_NetaddrToString(cl), len);
    return;
  }

  ServerClientMessage *msg = Mem_TagMalloc(sizeof(*msg), MEM_TAG_SERVER);

  msg->offset = cl->datagram.buffer.size;
  msg->len = len;

  if (!cl->datagram.messages) {
    cl->datagram.messages = $(alloc(List), init);
    cl->datagram.messages->destroy = Mem_Free;
  }

  $(cl->datagram.messages, append, msg);

  Mem_WriteBuffer(&cl->datagram.buffer, data, len);
}

/**
 * @brief Sends the contents of the mutlicast buffer to a single client.
 */
void Sv_Unicast(const GameClient *cl, const bool reliable) {

  if (cl->ai) {
    Mem_ClearBuffer(&sv.multicast);
    return;
  }

  ServerClient *client = svs.clients + cl->ps.client;

  if (reliable) {
    Mem_WriteBuffer(&client->netChan.message, sv.multicast.data, sv.multicast.size);
  } else {
    Sv_ClientDatagramMessage(client, sv.multicast.data, sv.multicast.size);
  }

  Mem_ClearBuffer(&sv.multicast);
}

/**
 * @brief Sends the contents of `sv.multicast` to a subset of the clients,
 * then clears `sv.multicast`.
 */
void Sv_Multicast(const Vec3 origin, Multicast to) {

  bool reliable = false;

  switch (to) {
    case MULTICAST_ALL_R:
      reliable = true;
      __attribute__((fallthrough));
    case MULTICAST_ALL:
      break;

    case MULTICAST_PHS_R:
      reliable = true;
      __attribute__((fallthrough));
    case MULTICAST_PHS:
      break;

    case MULTICAST_PVS_R:
      reliable = true;
      __attribute__((fallthrough));
    case MULTICAST_PVS:
      break;

    default:
      Com_Warn("Bad multicast: %i\n", to);
      Mem_ClearBuffer(&sv.multicast);
      return;
  }

  // send the data to all relevant clients
  ServerClient *cl = svs.clients;
  for (int32_t j = 0; j < sv_maxClients->integer; j++, cl++) {

    if (cl->state == SV_CLIENT_FREE) {
      continue;
    }

    if (cl->netChan.message.maxSize == 0) {
      continue;
    }

    if (cl->state != SV_CLIENT_ACTIVE && !reliable) {
      continue;
    }

    if (svs.clients[j].gclient->ai) {
      continue;
    }

    if (to != MULTICAST_ALL && to != MULTICAST_ALL_R) {
      // TODO: Some basic tracing or just distance attenuation?
    }

    if (reliable) {
      Mem_WriteBuffer(&cl->netChan.message, sv.multicast.data, sv.multicast.size);
    } else {
      Sv_ClientDatagramMessage(cl, sv.multicast.data, sv.multicast.size);
    }
  }

  Mem_ClearBuffer(&sv.multicast);
}

/**
 * @brief Builds and transmits the current frame packet to the specified client.
 */
static void Sv_SendClientDatagram(ServerClient *cl) {
  byte buffer[MAX_MSG_SIZE];
  MemBuf buf;

  Sv_BuildClientFrame(cl);

  Mem_InitBuffer(&buf, buffer, sizeof(buffer));

  // send over all the relevant EntityState and the PlayerState
  Sv_WriteClientFrame(cl, &buf);

  if (cl->datagram.messages) {
    for (const ListNode *node = cl->datagram.messages->head; node; node = node->next) {
      const ServerClientMessage *msg = (const ServerClientMessage *) node->element;

      // if we would overflow the packet, flush it first
      if (buf.size + msg->len > NetChan_Available(&cl->netChan)) {
        Com_Debug(DEBUG_SERVER, "Splitting datagram @ %u bytes\n", (uint32_t) buf.size);

        NetChan_Transmit(&cl->netChan, buf.data, buf.size);

        Mem_ClearBuffer(&buf);
      }

      Mem_WriteBuffer(&buf, cl->datagram.buffer.data + msg->offset, msg->len);
    }
  }

  // send the pending packet, which may include reliable messages
  NetChan_Transmit(&cl->netChan, buf.data, buf.size);
}

/**
 * @brief Send the frame and all pending datagram messages since the last frame.
 */
void Sv_SendClientPackets(void) {

  if (svs.state == SV_UNINITIALIZED) {
    return;
  }

  // for demo playback, this tick's frame is read once and shared by every client, rather than
  // each client consuming its own chunk from the demo file
  byte demoBuffer[MAX_MSG_SIZE];
  size_t demoSize = 0;

  // a client that has not begun hasn't loaded the media that a frame refers to. But a demo with
  // no keyframe index carries its setup in its frames, and a demo that failed to load has none,
  // so their clients can't begin: they take frames from the moment they connect
  const ServerClientState demoState = sv.numDemoKeyframes ? SV_CLIENT_ACTIVE : SV_CLIENT_CONNECTED;

  if (svs.state == SV_ACTIVE_DEMO) {

    // an unwatched demo server shouldn't burn through its recording, or advance a playlist,
    // with nobody connected to see it, or only a client that is still loading
    bool demoWatched = false;
    const ServerClient *c = svs.clients;
    for (int32_t i = 0; i < sv_maxClients->integer; i++, c++) {
      if (c->state >= demoState && !svs.clients[i].gclient->ai) {
        demoWatched = true;
        break;
      }
    }

    if (demoWatched) {
      demoSize = Sv_GetDemoFrame(demoBuffer);

      // reaching EOF with no next demo, or an invalid one, shuts the server down and frees
      // svs.clients from underneath us
      if (svs.state == SV_UNINITIALIZED) {
        return;
      }
    }
  }

  // send a message to each connected client
  ServerClient *cl = svs.clients;
  for (int32_t i = 0; i < sv_maxClients->integer; i++, cl++) {

    if (cl->state == SV_CLIENT_FREE) {
      continue;
    }

    if (svs.clients[i].gclient->ai) {
      continue;
    }

    if (svs.state == SV_ACTIVE_DEMO && cl->state >= demoState) { // send the demo packet
      if (!Sv_SendDemoPacket(cl, demoBuffer, demoSize)) {
        break; // recording is done, so we're done
      }
    } else if (cl->state == SV_CLIENT_ACTIVE && !sv.paused) { // send the game packet

      Sv_SendClientDatagram(cl);

      // clean up for the next frame
      Mem_ClearBuffer(&cl->datagram.buffer);

      cl->datagram.messages = release(cl->datagram.messages);

    } else if (cl->netChan.message.size) { // update reliable
      NetChan_Transmit(&cl->netChan, NULL, 0);
    } else if (quetoo.ticks - cl->netChan.lastSent > 1000) { // or just don't timeout
      NetChan_Transmit(&cl->netChan, NULL, 0);
    }
  }
}
