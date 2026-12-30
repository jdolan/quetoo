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
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.
 */

#include "tests.h"

#include "server/sv_local.h"

/**
 * @file
 * @brief Verifies `Sv_Connect_f` AI-client eviction and `Sv_BroadcastPrint` handling of
 * uninitialized `netChan` buffers by compiling `sv_main.c` and `sv_send.c` directly and driving
 * them over `libnet`'s loopback transport.
 */

Quetoo quetoo;

Cvar *buildNumber;
Cvar *dedicated;
Cvar *rconPassword;
Cvar *timeDemo;
Cvar *timeScale;
Cvar *version;

static TestCvarStub dedicatedStub, rconPasswordStub, timeDemoStub, timeScaleStub;
static TestCvarStub maxClientsStub, practiceStub, pausedStub, enforceTimeStub, timeoutStub;

static int32_t disconnectCalls;
static int32_t connectCalls;
static int32_t voiceMuteClears;
static bool rejectConnect;
static const char *rejectReason;

static ServerClient clients[2];
static GameClient gclients[2];
static int32_t aiSentinels[2];

/**
 * @brief Stand-ins for server subsystems outside `sv_main.c` and `sv_send.c`.
 */
CollisionModel *Cm_LoadModel(const char *name, const char *scenario) {
  return NULL;
}

void Sv_ClearVoiceMutes(const ServerClient *client) {
  voiceMuteClears++;
}

void Sv_InitVoice(void) {
}

void Sv_HttpClientDisconnect(ServerHttpClient *http) {
  memset(http, 0, sizeof(*http));
}

void Sv_HttpThink(void) {
}

void Sv_InitHttp(void) {
}

void Sv_ShutdownHttp(void) {
}

void Sv_Challenge(const NetAddr *from, uint32_t challenge) {
}

void Sv_HeartbeatMaster(void) {
}

void Sv_InitMaster(void) {
}

void Sv_ParseClientMessage(ServerClient *cl) {
}

void Sv_DrawConsole(void) {
}

void Sv_InitConsole(void) {
}

void Sv_ShutdownConsole(void) {
}

void Sv_InitAdmin(void) {
}

void Sv_InitMapList(void) {
}

void Sv_ShutdownMapList(void) {
}

void Sv_InitGame(void) {
}

void Sv_ShutdownServer(const char *msg) {
}

void Sv_BuildClientFrame(ServerClient *client) {
}

void Sv_WriteClientFrame(ServerClient *client, NetMessage *msg) {
}

size_t Sv_GetDemoFrame(byte *buffer) {
  return 0;
}

bool Sv_SendDemoPacket(ServerClient *cl, byte *buffer, size_t size) {
  return false;
}

/**
 * @brief Mirrors `G_ClientDisconnect`: broadcasts while `ai` is still set, then zeroes the
 * `GameClient` slot while keeping `ps.client`.
 */
static void Test_ClientDisconnect(GameClient *cl) {
  disconnectCalls++;

  cl->inUse = false;
  Sv_BroadcastPrint(PRINT_HIGH, "%s disconnected\n", cl->userInfo);

  const uint8_t num = cl->ps.client;
  memset(cl, 0, sizeof(*cl));
  cl->ps.client = num;
}

/**
 * @brief Mirrors `G_ClientConnect`: optionally rejects with `rejmsg`, otherwise marks the slot
 * in use and broadcasts the connect announcement.
 */
static bool Test_ClientConnect(GameClient *cl, char *userInfo) {
  connectCalls++;

  if (rejectConnect) {
    if (rejectReason) {
      InfoString_Set(userInfo, "rejmsg", rejectReason);
    }
    return false;
  }

  Str_Copy(cl->userInfo, userInfo, sizeof(cl->userInfo));
  cl->inUse = true;
  Sv_BroadcastPrint(PRINT_HIGH, "%s connected\n", cl->userInfo);

  return true;
}

static void Test_ClientUserInfoChanged(GameClient *cl, const char *userInfo) {
  Str_Copy(cl->userInfo, userInfo, sizeof(cl->userInfo));
}

static GameExport testGame = {
  .ClientConnect = Test_ClientConnect,
  .ClientUserInfoChanged = Test_ClientUserInfoChanged,
  .ClientDisconnect = Test_ClientDisconnect,
};

/**
 * @brief Populates a client slot as an active AI bot via `Sv_SyncGameClients`, leaving its
 * `netChan` zero-initialized just as live dedicated servers do.
 */
static void Test_SpawnBot(int32_t slot, const char *name) {
  GameClient *gcl = &gclients[slot];
  memset(gcl, 0, sizeof(*gcl));
  gcl->ps.client = (uint8_t) slot;
  gcl->inUse = true;
  gcl->ai = (struct GameAi *) &aiSentinels[slot];
  Str_Format(gcl->userInfo, sizeof(gcl->userInfo), "\\name\\%s\\skin\\qforcer/default", name);
}

/**
 * @brief Reads one out-of-band reply sent by the server to `NS_UDP_CLIENT` over loopback.
 */
static bool Test_ReadClientOob(char *out, size_t outSize) {
  NetAddr from;
  byte buf[MAX_MSG_SIZE];
  NetMessage msg;
  Mem_InitBuffer(&msg, buf, sizeof(buf));

  if (!Net_ReceiveDatagram(NS_UDP_CLIENT, &from, &msg)) {
    return false;
  }

  Net_BeginReading(&msg);
  ck_assert_int_eq(Net_ReadLong(&msg), -1);

  const size_t len = msg.size - msg.read;
  ck_assert_uint_lt(len, outSize);
  memcpy(out, msg.data + msg.read, len);
  out[len] = '\0';

  return true;
}

/**
 * @brief Performs a `getChallenge` handshake over loopback and returns the server's challenge.
 */
static uint32_t Test_RequestChallenge(void) {
  NetAddr loop = { .type = NA_LOOP };

  NetChan_OutOfBandPrint(NS_UDP_CLIENT, &loop, "getChallenge");
  Sv_Frame(0);

  char reply[256];
  ck_assert(Test_ReadClientOob(reply, sizeof(reply)));
  ck_assert(Str_HasPrefix(reply, "challenge "));

  return (uint32_t) strtoul(reply + Str_Length("challenge "), NULL, 10);
}

/**
 * @brief Setup fixture.
 */
static void setup(void) {

  Mem_Init();
  Cmd_Init();
  Cvar_Init();
  NetChan_Init();
  Net_Config(NS_UDP_CLIENT, true);

  Test_StubCvar(&dedicatedStub, &dedicated, 0.f);
  Test_StubCvar(&rconPasswordStub, &rconPassword, 0.f);
  Test_StubCvar(&timeDemoStub, &timeDemo, 0.f);
  Test_StubCvar(&timeScaleStub, &timeScale, 1.f);
  Test_StubCvar(&maxClientsStub, &sv_maxClients, (float) lengthof(clients));
  Test_StubCvar(&practiceStub, &sv_practice, 0.f);
  Test_StubCvar(&pausedStub, &sv_paused, 0.f);
  Test_StubCvar(&enforceTimeStub, &sv_enforceTime, 0.f);
  Test_StubCvar(&timeoutStub, &sv_timeout, (float) SV_TIMEOUT);

  memset(&sv, 0, sizeof(sv));
  memset(&svs, 0, sizeof(svs));
  memset(clients, 0, sizeof(clients));
  memset(gclients, 0, sizeof(gclients));

  for (size_t i = 0; i < lengthof(clients); i++) {
    gclients[i].ps.client = (uint8_t) i;
    clients[i].gclient = &gclients[i];
    clients[i].lastFrame = -1;
  }

  svs.state = SV_ACTIVE_GAME;
  svs.clients = clients;
  svs.game = &testGame;

  disconnectCalls = 0;
  connectCalls = 0;
  voiceMuteClears = 0;
  rejectConnect = false;
  rejectReason = NULL;

  quetoo.ticks = 1000;
}

/**
 * @brief Teardown fixture.
 */
static void teardown(void) {

  svs.clients = NULL;
  svs.game = NULL;

  Test_RestoreCvar(&timeoutStub);
  Test_RestoreCvar(&enforceTimeStub);
  Test_RestoreCvar(&pausedStub);
  Test_RestoreCvar(&practiceStub);
  Test_RestoreCvar(&maxClientsStub);
  Test_RestoreCvar(&timeScaleStub);
  Test_RestoreCvar(&timeDemoStub);
  Test_RestoreCvar(&rconPasswordStub);
  Test_RestoreCvar(&dedicatedStub);

  NetChan_Shutdown();
  Cvar_Shutdown();
  Cmd_Shutdown();
  Mem_Shutdown();
}

/**
 * @brief Connecting to a server filled with bots drops an AI slot cleanly before `ClientConnect`,
 * so `Sv_BroadcastPrint` does not write to the evicted bot's zeroed `netChan`.
 */
START_TEST(check_SvConnect_EvictsAiClient) {

  Test_SpawnBot(0, "bot0");
  Test_SpawnBot(1, "bot1");
  Sv_SyncGameClients();

  ck_assert_int_eq(clients[0].state, SV_CLIENT_ACTIVE);
  ck_assert_int_eq(clients[1].state, SV_CLIENT_ACTIVE);
  ck_assert_uint_eq(clients[0].netChan.message.maxSize, 0);

  const uint32_t challenge = Test_RequestChallenge();
  ck_assert_uint_ne(challenge, 0);

  NetAddr loop = { .type = NA_LOOP };
  NetChan_OutOfBandPrint(NS_UDP_CLIENT, &loop,
                         "connect %i %u %u \"\\name\\player\\skin\\qforcer/default\"",
                         PROTOCOL_MAJOR, 42, challenge);
  Sv_Frame(0);

  char reply[256];
  ck_assert(Test_ReadClientOob(reply, sizeof(reply)));
  ck_assert_str_eq(reply, "clientConnect");

  ck_assert_int_eq(disconnectCalls, 1);
  ck_assert_int_eq(voiceMuteClears, 1);
  ck_assert_int_eq(connectCalls, 1);

  ck_assert_int_eq(clients[0].state, SV_CLIENT_CONNECTED);
  ck_assert_int_eq(clients[0].lastFrame, -1);
  ck_assert(clients[0].gclient->inUse);
  ck_assert_ptr_null(clients[0].gclient->ai);
  ck_assert_uint_gt(clients[0].netChan.message.maxSize, 0);
  ck_assert_uint_gt(clients[0].datagram.buffer.maxSize, 0);
  ck_assert_str_eq(clients[0].name, "player");

  // the second bot remains active and untouched
  ck_assert_int_eq(clients[1].state, SV_CLIENT_ACTIVE);
  ck_assert_ptr_nonnull(clients[1].gclient->ai);
  ck_assert_uint_eq(clients[1].netChan.message.maxSize, 0);

} END_TEST

/**
 * @brief If `ClientConnect` rejects the player after evicting a bot, the slot stays cleanly
 * `SV_CLIENT_FREE` instead of lingering in `SV_CLIENT_ACTIVE` with a zeroed `netChan`.
 */
START_TEST(check_SvConnect_RejectedAfterAiEviction) {

  Test_SpawnBot(0, "bot0");
  Test_SpawnBot(1, "bot1");
  Sv_SyncGameClients();

  rejectConnect = true;
  rejectReason = "Password required or incorrect.";

  const uint32_t challenge = Test_RequestChallenge();

  NetAddr loop = { .type = NA_LOOP };
  NetChan_OutOfBandPrint(NS_UDP_CLIENT, &loop,
                         "connect %i %u %u \"\\name\\player\\skin\\qforcer/default\"",
                         PROTOCOL_MAJOR, 42, challenge);
  Sv_Frame(0);

  char reply[256];
  ck_assert(Test_ReadClientOob(reply, sizeof(reply)));
  ck_assert_str_eq(reply, "print\nPassword required or incorrect.\nConnection refused\n");

  ck_assert_int_eq(disconnectCalls, 1);
  ck_assert_int_eq(connectCalls, 1);

  ck_assert_int_eq(clients[0].state, SV_CLIENT_FREE);
  ck_assert_int_eq(clients[0].lastFrame, -1);
  ck_assert(!clients[0].gclient->inUse);
  ck_assert_ptr_null(clients[0].gclient->ai);
  ck_assert_uint_eq(clients[0].netChan.message.maxSize, 0);
  ck_assert_str_eq(clients[0].name, "");

  // subsequent broadcasts must not crash on the freed slot
  Sv_BroadcastPrint(PRINT_HIGH, "after reject\n");

} END_TEST

/**
 * @brief `Sv_BroadcastPrint` skips any active slot without an initialized `netChan` buffer
 * (e.g. a bot disconnected mid-frame before `Sv_SyncGameClients` runs) while still delivering to
 * real clients.
 */
START_TEST(check_SvBroadcastPrint_SkipsUninitializedNetChan) {

  // slot 0: active server slot whose game-side bot already cleared `ai` mid-frame
  clients[0].state = SV_CLIENT_ACTIVE;
  clients[0].gclient->ai = NULL;
  clients[0].gclient->inUse = false;
  ck_assert_uint_eq(clients[0].netChan.message.maxSize, 0);

  // slot 1: active human client with a real netChan
  NetAddr human = { .type = NA_DATAGRAM, .addr = 0x0100000a, .port = 27910 };
  NetChan_Setup(NS_UDP_SERVER, &clients[1].netChan, &human, 7);
  clients[1].state = SV_CLIENT_ACTIVE;
  clients[1].gclient->inUse = true;

  Sv_BroadcastPrint(PRINT_HIGH, "bot disconnected\n");

  ck_assert_uint_eq(clients[0].netChan.message.size, 0);

  MemBuf *msg = &clients[1].netChan.message;
  ck_assert_int_eq(Net_ReadByte(msg), SV_CMD_PRINT);
  ck_assert_int_eq(Net_ReadByte(msg), PRINT_HIGH);
  ck_assert_str_eq(Net_ReadString(msg), "bot disconnected\n");

} END_TEST

/**
 * @brief A full server occupied solely by human clients refuses new connections without dropping
 * anyone.
 */
START_TEST(check_SvConnect_FullOfHumans) {

  NetAddr p0 = { .type = NA_DATAGRAM, .addr = 0x0100000a, .port = 27910 };
  NetAddr p1 = { .type = NA_DATAGRAM, .addr = 0x0200000a, .port = 27911 };

  NetChan_Setup(NS_UDP_SERVER, &clients[0].netChan, &p0, 1);
  clients[0].state = SV_CLIENT_ACTIVE;
  clients[0].gclient->inUse = true;

  NetChan_Setup(NS_UDP_SERVER, &clients[1].netChan, &p1, 2);
  clients[1].state = SV_CLIENT_ACTIVE;
  clients[1].gclient->inUse = true;

  const uint32_t challenge = Test_RequestChallenge();

  NetAddr loop = { .type = NA_LOOP };
  NetChan_OutOfBandPrint(NS_UDP_CLIENT, &loop,
                         "connect %i %u %u \"\\name\\player\\skin\\qforcer/default\"",
                         PROTOCOL_MAJOR, 42, challenge);
  Sv_Frame(0);

  char reply[256];
  ck_assert(Test_ReadClientOob(reply, sizeof(reply)));
  ck_assert_str_eq(reply, "print\nServer is full\n");

  ck_assert_int_eq(disconnectCalls, 0);
  ck_assert_int_eq(connectCalls, 0);
  ck_assert_int_eq(clients[0].state, SV_CLIENT_ACTIVE);
  ck_assert_int_eq(clients[1].state, SV_CLIENT_ACTIVE);

} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_sv_connect");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_SvConnect_EvictsAiClient);
  tcase_add_test(tcase, check_SvConnect_RejectedAfterAiEviction);
  tcase_add_test(tcase, check_SvBroadcastPrint_SkipsUninitializedNetChan);
  tcase_add_test(tcase, check_SvConnect_FullOfHumans);

  Suite *suite = suite_create("check_sv_connect");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
