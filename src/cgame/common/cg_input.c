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
#include "game/common/bg_pmove.h"

CGameButtons cgameButtons;

/**
 * @brief How fast `+forward` and `+back` move the follow camera in and out: by this share of its
 * distance in a second, so that it moves as quickly near a small subject as far from a large one.
 */
#define CG_FOLLOW_ZOOM_RATE 2.f
#define CG_FOLLOW_NEAR 40.f
#define CG_FOLLOW_FAR 800.f

#if G_WALKING
static Cvar *cg_run;
#endif

typedef struct {
  Vec3 prev, next, kick;
  uint32_t timestamp;
  uint32_t interval;
} CGameKick;

static CGameKick viewKick;

/**
 * @brief Held talk bindings, preserving team voice when another bound key is released.
 */
static struct {
  struct {
    int32_t key;
    uint8_t channel;
    bool held;
  } keys[4];
  bool active;
} voiceInput;

/**
 * @brief The coloured name of the key bound to the given command, or red `UNBOUND`.
 * @remarks Asking rather than naming the shipped default, which a player may well have moved -
 * on macOS a right click arrives as mouse 3, so `+hook` does not sit where the defaults put it.
 */
const char *Cg_KeyBind(const char *bind) {

  const SDL_Scancode key = cgi.KeyForBind(SDL_SCANCODE_UNKNOWN, bind);

  if (key == SDL_SCANCODE_UNKNOWN) {
    return "^1UNBOUND^7";
  }

  return va("^2%s^7", cgi.KeyName(key));
}

/**
 * @brief Accumulates raw mouse motion into the follow camera's yaw and pitch.
 * @remarks The client applies mouse motion to `cgi.client->angles`, but `Cg_UpdateAngles`
 * overwrites that with the view angles whenever `pm_state.type` is `PM_FREEZE` - which is
 * exactly the state the game module puts a chasing spectator in. The raw event is therefore
 * the only place the viewer's own mouse input survives, so follow reads it here rather than
 * diffing angles that are reset out from under it every frame.
 */
static void Cg_UpdateFollowLook(const SDL_Event *event) {

  if (cgi.GetKeyDest() != KEY_GAME) {
    return;
  }

  if (!Cg_FollowEligible(&cgi.client->frame.ps)) {
    return;
  }

  // the zoom scales the turn, as the client's does its own
  const float sensitivity = cgi.GetCvarValue("m_sensitivity") * cgi.client->lookScale;
  const float invert = cgi.GetCvarValue("m_invert") ? -1.f : 1.f;

  cgameState.follow.yaw -= cgi.GetCvarValue("m_yaw") * event->motion.xrel * sensitivity;

  cgameState.follow.pitch = Clampf(
    cgameState.follow.pitch + invert * cgi.GetCvarValue("m_pitch") * event->motion.yrel * sensitivity,
    -89.f, 89.f
  );
}

/**
 * @brief Handles SDL events, recreating the framebuffer on window resize or expose, driving the
 *   follow camera from mouse motion, and forwarding the mouse wheel to the editor's entity
 *   selection.
 */
void Cg_HandleEvent(const SDL_Event *event) {

  if (Cg_Intermission_HandleEvent(event)) {
    return;
  }

  switch (event->type) {
    case SDL_EVENT_WINDOW_EXPOSED:
    case SDL_EVENT_WINDOW_RESIZED:
    case SDL_EVENT_WINDOW_PIXEL_SIZE_CHANGED:
      Cg_CreateFramebuffer();
      break;

    case SDL_EVENT_MOUSE_MOTION:
      Cg_UpdateFollowLook(event);
      break;

    case SDL_EVENT_MOUSE_WHEEL:
      if (event->wheel.y != 0.f) {
        Cg_CycleEditorSelection(event->wheel.y > 0.f ? 1 : -1);
      }
      break;

    default:
      break;
  }
}

/**
 * @brief Parse a view kick message from the server, updating the interpolation target.
 */
void Cg_ParseViewKick(void) {

  const Vec3 kick = MakeVec3(cgi.ReadAngle(), 0.0, cgi.ReadAngle());

  viewKick.prev = viewKick.kick;
  viewKick.next = Vec3_Add(viewKick.prev, kick);

  viewKick.timestamp = cgi.client->unclampedTime;
  viewKick.interval = 64;
}

/**
 * @brief Applies damage kick for the current command, ensuring that kick affects the player's aim.
 */
static void Cg_ViewKick(const PMoveCmd *cmd) {

  if (viewKick.timestamp > cgi.client->unclampedTime) {
    memset(&viewKick, 0, sizeof(viewKick));
  }

  const PlayerState *ps1 = &cgi.client->frame.ps;

  if (cgameState.snapAngles) {
    // Snap is handled authoritatively in Cg_UpdateAngles; just clear kick state here.
    memset(&viewKick, 0, sizeof(viewKick));
  } else if (cgi.client->previousFrame) {
      const PlayerState *ps0 = &cgi.client->previousFrame->ps;
      Vec3 delta0 = ps0->pmState.deltaAngles;
      Vec3 delta1 = ps1->pmState.deltaAngles;

      if (!Vec3_Equal(delta0, delta1)) {
        static int32_t frame;

        if (cgi.client->frame.frameNum != frame) {
          Cg_Debug("Delta kick %s\n", vtos(viewKick.kick));
          memset(&viewKick, 0, sizeof(viewKick));

          frame = cgi.client->frame.frameNum;
        }
      }
  }

  const uint32_t delta = cgi.client->unclampedTime - viewKick.timestamp;
  if (delta < viewKick.interval) {
    const float frac = Minf(delta, cmd->msec) / (float) viewKick.interval;

    Vec3 kick;
    kick = Vec3_Subtract(viewKick.next, viewKick.prev);
    kick = Vec3_Scale(kick, frac);

    viewKick.kick = Vec3_Add(viewKick.kick, kick);
    cgi.client->angles = Vec3_Add(cgi.client->angles, kick);

  } else if (!Vec3_Equal(viewKick.kick, Vec3_Zero())) {

    if (cgi.client->frame.ps.pmState.type == PM_DEAD) {
      return;
    }

    const float len = Vec3_Length(viewKick.kick);
    if (len < 0.1) {
      cgi.client->angles = Vec3_Subtract(cgi.client->angles, viewKick.kick);
      memset(&viewKick, 0, sizeof(viewKick));
    } else {

      viewKick.prev = viewKick.kick;
      viewKick.next = Vec3_Zero();

      viewKick.timestamp = cgi.client->unclampedTime;
      viewKick.interval = 240;
    }
  }
}

/**
 * @brief Applies weapon fire recoil animation to the view model.
 */
static void Cg_WeaponKick(const PMoveCmd *cmd) {
  static float kick;

  if (cgi.client->thirdPerson) {
    return;
  }

  const ClientEntity *ent = Cg_Self();

  if (!ent) {
    return;
  }

  float delta = 0.0;

  if (ent->animation1.animation == ANIM_TORSO_ATTACK1 && ent->animation1.fraction <= 0.33) {

    const PlayerState *ps = &cgi.client->frame.ps;

    float degrees, interval = 64.0;

    switch (ps->stats[STAT_WEAPON] & 0xFF) {
      case WEAPON_BLASTER:
        degrees = 1.0;
        break;
      case WEAPON_SHOTGUN:
        degrees = 1.5;
        break;
      case WEAPON_SUPER_SHOTGUN:
        degrees = 2.0;
        break;
      case WEAPON_MACHINEGUN:
        degrees = 6.0;
        interval = 1372.0;
        break;
      case WEAPON_HAND_GRENADE:
        degrees = 2.0;
        break;
      case WEAPON_GRENADE_LAUNCHER:
        degrees = 2.6;
        break;
      case WEAPON_ROCKET_LAUNCHER:
        degrees = 2.4;
        break;
      case WEAPON_HYPERBLASTER:
        degrees = 5.0;
        interval = 1176.0;
        break;
      case WEAPON_LIGHTNING:
        degrees = 2.0;
        interval = 784.0;
        break;
      case WEAPON_RAILGUN:
        degrees = 5.0;
        break;
      case WEAPON_BFG10K:
      case WEAPON_QUAKE2_BFG:
        degrees = 20.0;
        break;
      case WEAPON_QUAKE2_BLASTER:
        degrees = 1.0;
        break;
      case WEAPON_QUAKE2_SHOTGUN:
        degrees = 1.5;
        break;
      case WEAPON_QUAKE2_SUPER_SHOTGUN:
        degrees = 2.5;
        break;
      case WEAPON_QUAKE2_MACHINEGUN:
        degrees = 6.0;
        interval = 1372.0;
        break;
      case WEAPON_QUAKE2_CHAINGUN:
        degrees = 4.0;
        interval = 1176.0;
        break;
      case WEAPON_QUAKE2_HAND_GRENADE:
        degrees = 2.0;
        break;
      case WEAPON_QUAKE2_GRENADE_LAUNCHER:
        degrees = 2.6;
        break;
      case WEAPON_QUAKE2_ROCKET_LAUNCHER:
        degrees = 2.4;
        break;
      case WEAPON_QUAKE2_HYPERBLASTER:
        degrees = 5.0;
        interval = 1176.0;
        break;
      case WEAPON_QUAKE2_RAILGUN:
        degrees = 5.0;
        break;
      default:
        return;
    }

    delta = Minf(degrees - kick, degrees * (cmd->msec / interval));

  } else {
    delta = -Minf(kick, kick * (cmd->msec / 196.0));
  }

  kick += delta;
  cgi.client->angles.x -= delta;
}

/**
 * @brief Augments the view offset and angles for the specified command.
 * @see Cl_Look(PMoveCmd)
 */
static void Cg_Look_Common(PMoveCmd *cmd) {

  if (cgi.client->demoServer && cgameState.spectate.detached) {
    return; // a camera that has left the recorded player behind does not take their recoil
  }

  Cg_ViewKick(cmd);

  Cg_WeaponKick(cmd);
}

CGameLookHook Cg_Look = Cg_Look_Common;

/**
 * @brief The `Look` export. The client holds this rather than the chain head, so
 * that the chain a module installs from `Cg_Module_Init` is the one that gets
 * called.
 */
void Cg_ExportLook(PMoveCmd *cmd) {
  Cg_Look(cmd);
}

/**
 * @brief Sets walk and the grapple's hook, which Quetoo's movement reads.
 */
static void Cg_EncodeButtons_Common(PMoveCmd *cmd) {

  if (cgameButtons.hook.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    cmd->buttons |= BUTTON_HOOK;
  }

#if G_WALKING
  if (cg_run->value) {
    if (cgameButtons.speed.state & BUTTON_STATE_HELD) {
      cmd->buttons |= BUTTON_WALK;
    }
  } else {
    if (!(cgameButtons.speed.state & BUTTON_STATE_HELD)) {
      cmd->buttons |= BUTTON_WALK;
    }
  }
#endif
}

CGameEncodeButtonsHook Cg_EncodeButtons = Cg_EncodeButtons_Common;

/**
 * @brief Accumulate movement and button interactions for the specified command.
 */
static void Cg_Move_Common(PMoveCmd *cmd) {

  if (cgi.client->demoServer) {

    // attack leaves the recorded player behind, and picks them back up. Live, the game module
    // already does exactly this with the attack button, so only playback needs it here.
    // While paused the mouse is a cursor for the transport controls rather than a weapon, so
    // attack is dropped: clicking Play would otherwise detach the camera at the same time
    if ((cgameButtons.attack.state & BUTTON_STATE_DOWN) && !cgi.demo->paused) {
      cgameState.spectate.detached = !cgameState.spectate.detached;
      cgameState.spectate.initialized = false;
    }

    cgameButtons.attack.state &= ~BUTTON_STATE_DOWN;
  } else if (cgameButtons.attack.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
#if G_WEAPONS
    // a press that selects a weapon does not fire it
    const bool selected = (cgameButtons.attack.state & BUTTON_STATE_DOWN) && Cg_AttemptSelectWeapon(&cgi.client->frame.ps);
#else
    const bool selected = false;
#endif
    if (!selected) {
      cmd->buttons |= BUTTON_ATTACK;

      // Encode the pixel-accurate muzzle position as a player-relative offset
      // so the server can use it instead of its hardcoded approximation.
      const CGameClientInfo *ci = &cgameState.clients[cgi.client->frame.ps.client];
      if (!Vec3_Equal(ci->weaponMuzzle, Vec3_Zero())) {
        cmd->muzzle = Vec3_Subtract(ci->weaponMuzzle, cgi.client->entity->current.origin);
      }
    }
  }

  // The hook is dead weight while watching someone else - there is no body to swing on - so it
  // cycles how they are framed instead. Attack keeps doing what it always has, leaving a player
  // behind and picking one back up, which is the press you least want happening by reflex
  if ((cgameButtons.hook.state & BUTTON_STATE_DOWN) && Cg_CameraSubject(&cgi.client->frame.ps)) {
    cgi.Cbuf("camera\n");
    cgameButtons.hook.state &= ~BUTTON_STATE_DOWN;
  }

  Cg_EncodeButtons(cmd);

  if (cgameButtons.score.state & (BUTTON_STATE_HELD | BUTTON_STATE_DOWN)) {
    cmd->buttons |= BUTTON_SCORE;
  }

  cgameButtons.attack.state &= ~BUTTON_STATE_DOWN;

  if (Cg_FollowEligible(&cgi.client->frame.ps)) {
    // +forward/+back are otherwise idle whenever the follow camera is active - a chasing
    // spectator's movement
    // is never applied, and demo playback sends no commands at all - so they pan the camera in
    // and out instead. cmd->forward arrives as cl_forwardSpeed * msec * key fraction, so it is
    // divided back down to the milliseconds held before being scaled to a per-second rate
    const float forwardSpeed = cgi.GetCvarValue("cl_forwardSpeed");

    if (forwardSpeed > 0.f) {
      const float millis = cmd->forward / forwardSpeed;

      cgameState.follow.distance = Clampf(
        cgameState.follow.distance * expf(-millis * (CG_FOLLOW_ZOOM_RATE / 1000.f)),
        cgameFollowNear ?: CG_FOLLOW_NEAR, cgameFollowFar ?: CG_FOLLOW_FAR
      );
    }
  }

  // the free camera flies by the viewer's input, unless demoCamera is aiming it
  if (cgi.client->demoServer && cgameState.spectate.detached && !Cg_DemoCameraActive()) {
    Cg_UpdateSpectate(cmd);
  }
}

CGameMoveHook Cg_Move = Cg_Move_Common;

/**
 * @brief The `Move` export. The client holds this rather than the chain head, so
 * that the chain a module installs from `Cg_Module_Init` is the one that gets
 * called.
 */
void Cg_ExportMove(PMoveCmd *cmd) {
  Cg_Move(cmd);
}

/**
 * @brief Clear button states.
 */
void Cg_ClearInput(void) {
  if (voiceInput.active) {
    cgi.StopVoice();
  }
  memset(&voiceInput, 0, sizeof(voiceInput));
  memset(&viewKick, 0, sizeof(viewKick));
  memset(&cgameButtons, 0, sizeof(cgameButtons));
}

#if G_WALKING
static void Cg_Speed_down_f(void) {
  cgi.KeyDown(&cgameButtons.speed);
}

static void Cg_Speed_up_f(void) {
  cgi.KeyUp(&cgameButtons.speed);
}
#endif

static void Cg_Attack_down_f(void) {
  cgi.KeyDown(&cgameButtons.attack);
}

static void Cg_Attack_up_f(void) {
  cgi.KeyUp(&cgameButtons.attack);
}

static void Cg_Hook_down_f(void) {
  cgi.KeyDown(&cgameButtons.hook);
}

static void Cg_Hook_up_f(void) {
  cgi.KeyUp(&cgameButtons.hook);
}

static void Cg_Score_down_f(void) {
  cgi.KeyDown(&cgameButtons.score);
}

static void Cg_Score_up_f(void) {
  cgi.KeyUp(&cgameButtons.score);
}

/**
 * @brief Keeps team voice private until its last held talk binding is released.
 */
static void Cg_UpdateVoiceInput(void) {

  bool active = false;
  uint8_t channel = VOICE_CHANNEL_ALL;

  for (size_t i = 0; i < lengthof(voiceInput.keys); i++) {
    if (voiceInput.keys[i].held) {
      active = true;

      if (voiceInput.keys[i].channel == VOICE_CHANNEL_TEAM) {
        channel = VOICE_CHANNEL_TEAM;
      }
    }
  }

  if (active) {
    cgi.StartVoice(channel);
  } else if (voiceInput.active) {
    cgi.StopVoice();
  }

  voiceInput.active = active;
}

/**
 * @brief Records a held talk binding and updates the effective voice channel.
 */
static void Cg_VoiceKeyDown(int32_t key, uint8_t channel) {

  ssize_t slot = -1;

  for (size_t i = 0; i < lengthof(voiceInput.keys); i++) {
    if (voiceInput.keys[i].held && voiceInput.keys[i].key == key) {
      slot = i;
      break;
    }

    if (!voiceInput.keys[i].held && slot == -1) {
      slot = i;
    }
  }

  if (slot == -1) {
    cgi.Print("Too many voice keys held\n");
    return;
  }

  voiceInput.keys[slot].key = key;
  voiceInput.keys[slot].channel = channel;
  voiceInput.keys[slot].held = true;

  Cg_UpdateVoiceInput();
}

/**
 * @brief Begins a push to talk voice transmission, overriding automatic voice.
 * @details Takes an optional channel name, so that a module's own channels can be bound. Without
 * one, holding Shift alongside the talk key promotes it to the team channel. A Shift key bound
 * to push to talk is not its own modifier; the other Shift key can still select team voice.
 */
static void Cg_Voice_down_f(void) {

  const char *name = cgi.Argv(1);

  // button commands are passed the scancode and time, so a bare bind presents a number here
  if (name[0] && !isdigit(name[0])) {

    if (!Str_Compare(name, "team")) {
      Cg_VoiceKeyDown(atoi(cgi.Argv(2)), VOICE_CHANNEL_TEAM);
    } else if (!Str_Compare(name, "all")) {
      Cg_VoiceKeyDown(atoi(cgi.Argv(2)), VOICE_CHANNEL_ALL);
    } else {
      cgi.Print("Unknown voice channel \"%s\"\n", name);
    }

    return;
  }

  const SDL_Scancode key = atoi(name);
  SDL_Keymod modifiers = SDL_GetModState();
  if (key == SDL_SCANCODE_LSHIFT) {
    modifiers &= ~SDL_KMOD_LSHIFT;
  } else if (key == SDL_SCANCODE_RSHIFT) {
    modifiers &= ~SDL_KMOD_RSHIFT;
  }

  const bool team = modifiers & SDL_KMOD_SHIFT;

  Cg_VoiceKeyDown(key, team ? VOICE_CHANNEL_TEAM : VOICE_CHANNEL_ALL);
}

static void Cg_Voice_up_f(void) {

  const char *name = cgi.Argv(1);
  if (name[0] && !isdigit(name[0])) {
    name = cgi.Argv(2);
  }

  for (size_t i = 0; i < lengthof(voiceInput.keys); i++) {
    if (!name[0] || voiceInput.keys[i].key == atoi(name)) {
      voiceInput.keys[i].held = false;
    }
  }

  Cg_UpdateVoiceInput();
}

static void Cg_VoiceTeam_down_f(void) {
  Cg_VoiceKeyDown(atoi(cgi.Argv(1)), VOICE_CHANNEL_TEAM);
}

/**
 * @brief The tail of the `Cg_BindKeys` chain: the keys for the weapons, the
 * movement, the chat, the scores and the vote that the common sources provide.
 */
static void Cg_BindKeys_Common(void) {

  static const struct {
    const char *key, *bind;
  } binds[] = {
#if G_WEAPONS // a game without hand-held weapons has none to choose among, nor items to use
    { "1", "use blaster" },
    { "2", "use shotgun" },
    { "3", "use super shotgun" },
    { "4", "use machinegun" },
    { "5", "use grenade launcher" },
    { "6", "use rocket launcher" },
    { "7", "use hyperblaster" },
    { "8", "use lightning gun" },
    { "9", "use railgun" },
    { "0", "use bfg10k" },
    { "g", "use hand grenades" },
#endif

    { "w", "+forward" },
    { "a", "+moveLeft" },
    { "s", "+back" },
    { "d", "+moveRight" },
    { "space", "+moveUp" },
    { "c", "+moveDown" },
    { "left", "+left" },
    { "right", "+right" },
    { "home", "centerView" },
#if G_WALKING
    { "left shift", "+speed" },
#endif
#if G_WEAPONS
    { "e", "use" },
#endif

    { "v", "+voice" },

    { "t", "cg_messageMode" },
    { "return", "cg_messageMode" },
    { "y", "cg_messageMode2" },

    { "mouse 1", "+attack" },
    { "mouse 2", "+hook" },
    { "mouse 3", "+moveUp" },
#if G_WEAPONS
    { "mouse wheel up", "cg_weaponPrevious" },
    { "mouse wheel down", "cg_weaponNext" },
#endif

    { "tab", "+score" },

    { "f1", "vote yes" },
    { "f2", "vote no" },
#if G_GAMEPLAY
    { "f3", "ready" },
#endif

    { "left alt", "+zoom" },
    { "keypad +", "+zoomIn" },
    { "keypad -", "+zoomOut" },
    { "keypad *", "zoomReset" },

    { "p", "toggle sv_paused" },

    // a gamepad's sticks move and look by the client's default axis bindings
    { "pad righttrigger", "+attack" },
    { "pad lefttrigger", "+hook" },
    { "pad a", "+moveUp" },
    { "pad b", "+moveDown" },
#if G_WEAPONS
    { "pad x", "use" },
    { "pad rightshoulder", "cg_weaponNext" },
    { "pad leftshoulder", "cg_weaponPrevious" },
#endif
    { "pad back", "+score" },
  };

  for (size_t i = 0; i < lengthof(binds); i++) {
    cgi.BindDefault(binds[i].key, binds[i].bind);
  }
}

CGameBindKeysHook Cg_BindKeys = Cg_BindKeys_Common;

/**
 * @brief The client's own analog functions, which every client game names alike.
 */
static const CGameAnalogAxis analogAxes[ANALOG_GAME] = {
  [ANALOG_MOVE_FORWARD] = { "moveForward", "Move forward", false },
  [ANALOG_MOVE_RIGHT] = { "moveRight", "Move right", false },
  [ANALOG_MOVE_UP] = { "moveUp", "Move up", false },
  [ANALOG_LOOK_PITCH] = { "lookPitch", "Look up and down", false },
  [ANALOG_LOOK_YAW] = { "lookYaw", "Look left and right", false },
  [ANALOG_ZOOM] = { "zoom", "Zoom", true },
};

/**
 * @brief The tail of the `Cg_AnalogAxis` chain: the client's own analog functions.
 */
static const CGameAnalogAxis *Cg_AnalogAxis_Common(int32_t analog) {
  return analog >= 0 && analog < ANALOG_GAME ? &analogAxes[analog] : NULL;
}

CGameAnalogAxisHook Cg_AnalogAxis = Cg_AnalogAxis_Common;

/**
 * @brief The `BindKeys` export. The client holds this rather than the chain
 * head, so that the chain a module installs from `Cg_Module_Init` is the one that
 * gets called.
 */
void Cg_ExportBindKeys(void) {
  Cg_BindKeys();
}

/**
 * @brief The `AnalogAxisName` export, which calls the chain's head, as `Cg_ExportBindKeys` does.
 */
const char *Cg_ExportAnalogAxisName(int32_t analog) {

  const CGameAnalogAxis *axis = Cg_AnalogAxis(analog);
  return axis ? axis->name : NULL;
}

/**
 * @brief The `AnalogAxisIsLever` export.
 */
bool Cg_ExportAnalogAxisIsLever(int32_t analog) {

  const CGameAnalogAxis *axis = Cg_AnalogAxis(analog);
  return axis && axis->lever;
}

/**
 * @brief Init cgame input system.
 */
void Cg_InitInput(void) {

#if G_WALKING
  cg_run = cgi.AddCvar("cg_run", "1", CVAR_ARCHIVE, NULL);

  cgi.AddCmd("+speed", Cg_Speed_down_f, CMD_CGAME, NULL);
  cgi.AddCmd("-speed", Cg_Speed_up_f, CMD_CGAME, NULL);
#endif
  cgi.AddCmd("+attack", Cg_Attack_down_f, CMD_CGAME, NULL);
  cgi.AddCmd("-attack", Cg_Attack_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+hook", Cg_Hook_down_f, CMD_CGAME, NULL);
  cgi.AddCmd("-hook", Cg_Hook_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+score", Cg_Score_down_f, CMD_CGAME, NULL);
  cgi.AddCmd("-score", Cg_Score_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+voice", Cg_Voice_down_f, CMD_CGAME, "Transmit voice chat while held; use a separate Shift modifier for your team.");
  cgi.AddCmd("-voice", Cg_Voice_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+voiceTeam", Cg_VoiceTeam_down_f, CMD_CGAME, "Transmit voice chat to your team while held.");
  cgi.AddCmd("-voiceTeam", Cg_Voice_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+zoom", Cg_Zoom_down_f, CMD_CGAME, "Zoom in as far as cg_fovZoomMin while held.");
  cgi.AddCmd("-zoom", Cg_Zoom_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+zoomIn", Cg_ZoomIn_down_f, CMD_CGAME, "Zoom in a step as pressed, and on while held, as far as cg_fovZoomMin.");
  cgi.AddCmd("-zoomIn", Cg_ZoomIn_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("+zoomOut", Cg_ZoomOut_down_f, CMD_CGAME, "Zoom out a step as pressed, and on while held, as far as cg_fovZoomMax.");
  cgi.AddCmd("-zoomOut", Cg_ZoomOut_up_f, CMD_CGAME, NULL);
  cgi.AddCmd("zoomReset", Cg_ZoomReset_f, CMD_CGAME, "Zoom back to cg_fov.");

  Cg_ClearInput();
}
