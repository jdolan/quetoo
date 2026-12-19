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

#include "client/cl_local.h"
#include "server/sv_local.h"

/**
 * @file
 * @brief Records a demo with the client's writer, `cl_demo.c`, and plays it back with the
 * server's reader, `sv_demo.c`, both compiled in here as they are, with the globals and the few
 * functions they reach for outside of their own files stood in for below.
 */

Quetoo quetoo;

Client cl;
ClientStatic cls;

Server sv;
ServerStatic svs;

Cvar *dedicated;
Cvar *sv_maxClients;
Cvar *timeDemo;
Cvar *timeScale;

/**
 * @brief The level's frame at which recording begins: some way into the level, as `record` is.
 */
#define START_FRAME 7700

/**
 * @brief The number of frames recorded.
 */
#define NUM_FRAMES 10

/**
 * @brief The demo's name, as `record` and `demo` take it.
 */
#define DEMO_NAME "check_demo"

/**
 * @brief Counts calls to the stand-in for `Sv_ShutdownServer`.
 */
static int32_t shutdowns;

void Cl_ForwardCmdToServer(void) {
}

void Sv_ShutdownServer(const char *msg) {
  shutdowns++;
}

static TestCvarStub dedicatedStub, maxClientsStub, timeDemoStub, timeScaleStub;

static struct CGameExport cgame = {
  .protocol = 1,
  .name = "default",
};

/**
 * @brief Setup fixture.
 */
void setup(void) {

  Mem_Init();

  Fs_Init(FS_NONE);

  ck_assert(Fs_SetGame(TEST_GAME, NULL));

  Cmd_Init();

  Test_StubCvar(&dedicatedStub, &dedicated, 0.f);
  Test_StubCvar(&maxClientsStub, &sv_maxClients, 0.f);
  Test_StubCvar(&timeDemoStub, &timeDemo, 0.f);
  Test_StubCvar(&timeScaleStub, &timeScale, 1.f);

  memset(&cl, 0, sizeof(cl));
  memset(&cls, 0, sizeof(cls));
  memset(&sv, 0, sizeof(sv));
  memset(&svs, 0, sizeof(svs));

  cls.cgame = &cgame;

  shutdowns = 0;
}

/**
 * @brief Teardown fixture.
 */
void teardown(void) {

  Sv_FreeDemo();

  Test_RestoreCvar(&timeScaleStub);
  Test_RestoreCvar(&timeDemoStub);
  Test_RestoreCvar(&maxClientsStub);
  Test_RestoreCvar(&dedicatedStub);

  Cmd_Shutdown();

  Fs_Shutdown();

  Mem_Shutdown();
}

/**
 * @brief Records `NUM_FRAMES` frames from the level's `START_FRAME`, each marked by its origin.
 */
static void Test_RecordDemo(void) {

  Str_Copy(cl.configStrings[CS_BSP], "maps/check_demo.bsp", sizeof(cl.configStrings[CS_BSP]));
  Str_Copy(cl.configStrings[CS_MESSAGE], "Check Demo", sizeof(cl.configStrings[CS_MESSAGE]));

  cls.state = CL_ACTIVE;

  Cmd_TokenizeString("record " DEMO_NAME);
  Cl_DemoStartRecording_f();

  ck_assert(cls.demo.file != NULL);

  for (int32_t i = 0; i < NUM_FRAMES; i++) {

    cl.frame.valid = true;
    cl.frame.frameNum = START_FRAME + i;
    cl.frame.ps.pmState.origin = MakeVec3((float) i, 0.f, 0.f);

    Cl_WriteDemoMessage();

    // a packet that carries no new frame records nothing
    Cl_WriteDemoMessage();
  }

  Cmd_TokenizeString("stop");
  Cl_DemoStopRecording_f();

  ck_assert(cls.demo.file == NULL);
}

/**
 * @brief Reads the demo frame the server sends next, returning the frame number that its
 * `SV_CMD_FRAME` carries, or -1 if none is due.
 */
static int32_t Test_NextDemoFrame(PlayerState *ps) {
  static byte buffer[MAX_MSG_SIZE];
  static PlayerState nullPlayerState;

  const size_t size = Sv_GetDemoFrame(buffer);
  if (!size) {
    return -1;
  }

  MemBuf msg;
  Mem_InitBuffer(&msg, buffer, sizeof(buffer));
  msg.size = size;

  ck_assert_int_eq(Net_ReadByte(&msg), SV_CMD_FRAME);

  const int32_t frameNum = Net_ReadLong(&msg);
  ck_assert_int_eq(Net_ReadLong(&msg), -1);

  memset(ps, 0, sizeof(*ps));
  Net_ReadDeltaPlayerState(&msg, &nullPlayerState, ps);

  return frameNum;
}

/**
 * @brief The header carries the level's time at the first recorded frame, and the duration and
 * keyframe index count from it.
 */
START_TEST(check_Demo_Header) {

  Test_RecordDemo();

  Str_Copy(sv.name, DEMO_NAME, sizeof(sv.name));
  Sv_LoadDemo();

  ck_assert_msg(sv.demoFile != NULL, "Failed to load the recorded demo");

  ck_assert_int_eq(sv.demoHeader.version, DEMO_VERSION);
  ck_assert_int_eq(sv.demoHeader.startTime, START_FRAME * QUETOO_TICK_MILLIS);
  ck_assert_int_eq(sv.demoHeader.duration, (NUM_FRAMES - 1) * QUETOO_TICK_MILLIS);
  ck_assert_str_eq(sv.demoHeader.map, "maps/check_demo.bsp");

  ck_assert_int_eq(sv.numDemoKeyframes, NUM_FRAMES);

  for (int32_t i = 0; i < sv.numDemoKeyframes; i++) {
    ck_assert_int_eq(sv.demoKeyframes[i].frameNum, i);
  }

} END_TEST

/**
 * @brief Each recorded frame message carries the level's frame number, so that playback runs on
 * the level's clock, while the server's position in the demo counts from its start.
 */
START_TEST(check_Demo_FrameNumbers) {

  Test_RecordDemo();

  Str_Copy(sv.name, DEMO_NAME, sizeof(sv.name));
  Sv_LoadDemo();

  ck_assert(sv.demoFile != NULL);

  svs.state = SV_ACTIVE_DEMO;

  for (int32_t i = 0; i < NUM_FRAMES; i++) {
    PlayerState ps;

    ck_assert_int_eq(Test_NextDemoFrame(&ps), START_FRAME + i);
    ck_assert_int_eq(sv.demoFrameNum, i);
    ck_assert_float_eq(ps.pmState.origin.x, (float) i);
  }

  PlayerState ps;
  ck_assert_int_eq(Test_NextDemoFrame(&ps), -1);
  ck_assert(sv.demoEnded);
  ck_assert_int_eq(shutdowns, 0);

} END_TEST

/**
 * @brief A seek is in the demo's own time, from its first frame, as the scrubber gives it.
 */
START_TEST(check_Demo_Seek) {

  Test_RecordDemo();

  Str_Copy(sv.name, DEMO_NAME, sizeof(sv.name));
  Sv_LoadDemo();

  ck_assert(sv.demoFile != NULL);

  svs.state = SV_ACTIVE_DEMO;

  PlayerState ps;

  Sv_SeekDemo(6 * QUETOO_TICK_MILLIS);
  ck_assert_int_eq(Test_NextDemoFrame(&ps), START_FRAME + 6);
  ck_assert_float_eq(ps.pmState.origin.x, 6.f);

  Sv_SeekDemo(2 * QUETOO_TICK_MILLIS);
  ck_assert_int_eq(Test_NextDemoFrame(&ps), START_FRAME + 2);

  // demoSeekRelative steps from where playback is, in the same time
  Cmd_TokenizeString(va("demoSeekRelative %d", 4 * QUETOO_TICK_MILLIS));
  Sv_DemoSeekRelative_f();
  ck_assert_int_eq(Test_NextDemoFrame(&ps), START_FRAME + 6);

  // and a seek beyond the end lands on the last frame
  Sv_SeekDemo(1000 * QUETOO_TICK_MILLIS);
  ck_assert_int_eq(Test_NextDemoFrame(&ps), START_FRAME + NUM_FRAMES - 1);

} END_TEST

/**
 * @brief A demo of an older format is refused, rather than played on the wrong clock.
 */
START_TEST(check_Demo_OlderVersion) {

  Test_RecordDemo();

  const char *path = "demos/" DEMO_NAME ".demo";

  void *buffer;
  const int64_t len = Fs_Load(path, &buffer);
  ck_assert(len > (int64_t) sizeof(DemoHeader));

  DemoHeader *header = buffer;
  header->version = LittleLong(DEMO_VERSION - 1);

  File *file = Fs_OpenWrite(path);
  ck_assert(file != NULL);
  ck_assert_int_eq(Fs_Write(file, buffer, len, 1), 1);
  ck_assert(Fs_Close(file));

  Fs_Free(buffer);

  Str_Copy(sv.name, DEMO_NAME, sizeof(sv.name));
  Sv_LoadDemo();

  ck_assert(sv.demoFile == NULL);

} END_TEST

/**
 * @brief Demo info goes to a viewer, and not to a bot, whose slot has no network buffer.
 */
START_TEST(check_Demo_SendDemoInfo) {

  Test_RecordDemo();

  Str_Copy(sv.name, DEMO_NAME, sizeof(sv.name));
  Sv_LoadDemo();

  ck_assert(sv.demoFile != NULL);

  svs.state = SV_ACTIVE_DEMO;

  ServerClient clients[2];
  memset(clients, 0, sizeof(clients));

  svs.clients = clients;
  maxClientsStub.stub.integer = lengthof(clients);
  maxClientsStub.stub.value = lengthof(clients);

  // a bot, which a level change left connected, and which has no netchan
  clients[0].state = SV_CLIENT_CONNECTED;

  // and a viewer
  clients[1].state = SV_CLIENT_CONNECTED;
  Mem_InitBuffer(&clients[1].netChan.message, clients[1].netChan.messageBuffer,
                 sizeof(clients[1].netChan.messageBuffer));

  Sv_SendDemoInfo();

  ck_assert_int_eq(clients[0].netChan.message.size, 0);

  MemBuf *msg = &clients[1].netChan.message;

  ck_assert_int_eq(Net_ReadByte(msg), SV_CMD_DEMO_INFO);
  ck_assert_int_eq(Net_ReadLong(msg), START_FRAME * QUETOO_TICK_MILLIS);
  ck_assert_int_eq(Net_ReadLong(msg), (NUM_FRAMES - 1) * QUETOO_TICK_MILLIS);
  ck_assert_int_eq(Net_ReadByte(msg), 0);

  svs.clients = NULL;

} END_TEST

/**
 * @brief Test entry point.
 */
int32_t main(int32_t argc, char **argv) {

  Test_Init(argc, argv);

  TCase *tcase = tcase_create("check_demo");
  tcase_add_checked_fixture(tcase, setup, teardown);

  tcase_add_test(tcase, check_Demo_Header);
  tcase_add_test(tcase, check_Demo_FrameNumbers);
  tcase_add_test(tcase, check_Demo_Seek);
  tcase_add_test(tcase, check_Demo_OlderVersion);
  tcase_add_test(tcase, check_Demo_SendDemoInfo);

  Suite *suite = suite_create("check_demo");
  suite_add_tcase(suite, tcase);

  int32_t failed = Test_Run(suite);

  Test_Shutdown();
  return failed;
}
