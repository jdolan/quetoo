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

// team\name\model/skin\shirt\pants\helmet\hue, and the standing box's floor/ceiling
// since 1.0.85; fields beyond these are ignored, so that a newer server's string
// still dresses a player here, and so that a module may follow them with its own,
// as aces does with the aircraft. A tint is rrggbb[aa], or "default" for the
// skin's tintmap defaults
#define MIN_CLIENT_INFO_ENTRIES 7
#define MAX_CLIENT_INFO_ENTRIES 8

// where a standing box may plausibly sit and how much it may span, against a garbled field. These
// are in the module's units but are not scaled by cgameUnitsPerMetre: they bound the box the
// module's own movement reports (the default's, or aces's PM_BOUNDS, which is not in metres), and
// scaling them to a unit to a metre would reject aces's own box
#define MAX_CLIENT_INFO_EXTENT 128.f
#define MIN_CLIENT_INFO_HEIGHT 1.f

// the team, the name, the skin, the shirt, the pants, the helmet and the hue
#define DEFAULT_CLIENT_INFO "-1\\newbie\\" DEFAULT_PLAYER_MODEL "/" DEFAULT_PLAYER_SKIN "\\default\\default\\default\\default"

/**
 * @brief The tail of `Cg_ClientBounds`: the player box the stock player models are built to.
 */
static Box3 Cg_ClientBounds_Common(const RenderModel *model) {
  return PM_BOUNDS;
}

CGameClientBoundsHook Cg_ClientBounds = Cg_ClientBounds_Common;

/**
 * @brief The tail of `Cg_OffersPlayerModel`: every model there is.
 */
static bool Cg_OffersPlayerModel_Common(const char *model) {
  return true;
}

CGameOffersPlayerModelHook Cg_OffersPlayerModel = Cg_OffersPlayerModel_Common;

/**
 * @brief Trims leading and trailing whitespace in place.
 */
static char *Cg_StripWhitespace(char *str) {

  while (isspace((unsigned char) *str)) {
    str++;
  }

  if (*str) {
    char *end = str + Str_Length(str) - 1;
    while (end > str && isspace((unsigned char) *end)) {
      *end-- = '\0';
    }
  }

  return str;
}

/**
 * @brief Splits a client info string on backslashes, in place, up to `len` fields.
 */
static size_t Cg_SplitClientInfo(char *str, char **info, size_t len) {

  size_t count = 0;
  char *cursor = str;

  while (true) {
    if (count == len) {
      return count + 1;
    }

    info[count++] = cursor;

    char *separator = Str_FindChar(cursor, '\\');
    if (separator == NULL) {
      return count;
    }

    *separator = '\0';
    cursor = separator + 1;
  }
}

/**
 * @brief Resolves a single skin line, matching the surface name against
 * all three mesh models and storing the material in the appropriate skins array.
 */
static void Cg_LoadClientSkin(CGameClientInfo *ci, char *line) {

  char *skinName, *faceName = line;

  if ((skinName = Str_FindChar(faceName, ','))) {
    *skinName++ = '\0';

    while (isspace(*skinName)) {
      skinName++;
    }
  } else {
    return;
  }

  if (!*skinName) {
    return;
  }

  const struct {
    const RenderModel *model;
    RenderMaterial **skins;
  } meshes[] = {
    { ci->head, ci->headSkins },
    { ci->torso, ci->torsoSkins },
    { ci->legs, ci->legsSkins },
  };

  for (size_t m = 0; m < 3; m++) {
    if (!IS_MESH_MODEL(meshes[m].model)) {
      continue;
    }

    const RenderMeshFace *face = meshes[m].model->mesh->faces;
    for (int32_t i = 0; i < meshes[m].model->mesh->numFaces; i++, face++) {
      if (!Str_CaseCompare(faceName, face->name)) {
        meshes[m].skins[i] = cgi.LoadMaterial(skinName, ASSET_CONTEXT_PLAYERS);
        return;
      }
    }
  }
}

/**
 * @brief Parses a .skin file, resolving skins for each face across all three
 * mesh models (head, torso, legs). A face left unresolved is intentionally
 * omitted from that skin variant and is not drawn at all (see `hasSkins`
 * and `skins` in RenderEntity, and the checks in r_mesh_draw.c / r_shadow.c);
 * some third-party skins genuinely don't texture certain optional accessory
 * faces (e.g. straps, wrist rockets), and the modeler never intended them to
 * render for that variant. Returns false only if the .skin file itself could
 * not be found/read.
 */
static bool Cg_LoadClientSkins(CGameClientInfo *ci, const char *skin) {
  char path[MAX_QPATH], line[MAX_STRING_CHARS];
  char *buffer;
  int64_t len;

  Str_Format(path, sizeof(path), "players/%s/%s.skin", ci->model, skin);

  if ((len = cgi.LoadFile(path, (void *) &buffer)) == -1) {
    Cg_Debug("%s not found\n", path);
    return false;
  }

  int32_t i = 0, j = 0;
  memset(line, 0, sizeof(line));

  while (i < len) {
    const char c = buffer[i++];
    line[j++] = c;

    if (c == '\n' || c == '\r' || i == len) {
      Cg_LoadClientSkin(ci, Cg_StripWhitespace(line));

      j = 0;
      memset(line, 0, sizeof(line));
    }
  }

  cgi.FreeFile(buffer);

  const struct {
    const RenderModel *model;
    RenderMaterial **skins;
    const char *name;
  } meshes[] = {
    { ci->head, ci->headSkins, "head" },
    { ci->torso, ci->torsoSkins, "torso" },
    { ci->legs, ci->legsSkins, "legs" },
  };

  for (size_t m = 0; m < 3; m++) {
    if (!IS_MESH_MODEL(meshes[m].model)) {
      continue;
    }

    const RenderMeshFace *face = meshes[m].model->mesh->faces;
    for (int32_t f = 0; f < meshes[m].model->mesh->numFaces; f++, face++) {
      if (!meshes[m].skins[f]) {
        Cg_Debug("%s: %s %s has no skin, face will not be drawn\n", path, meshes[m].name, face->name);
      }
    }
  }

  return true;
}

/**
 * @brief Resolves a single line of a model's skin, `material,replacement`, into the skin's next
 * replacement. A line that names no replacement, or one too many, is ignored.
 */
static void Cg_LoadModelSkin_line(CGameModelSkin *skin, char *line) {

  char *to = Str_FindChar(line, ',');
  if (!to) {
    return;
  }

  *to++ = '\0';

  const char *from = Cg_StripWhitespace(line);
  to = Cg_StripWhitespace(to);

  if (!*from || !*to) {
    return;
  }

  if (skin->numMaps == CG_MAX_MODEL_SKIN_MAPS) {
    Cg_Warn("A skin replaces no more than %d materials: %s is ignored\n", CG_MAX_MODEL_SKIN_MAPS, from);
    return;
  }

  skin->maps[skin->numMaps].from = cgi.LoadMaterial(from, ASSET_CONTEXT_MODELS);
  skin->maps[skin->numMaps].to = cgi.LoadMaterial(to, ASSET_CONTEXT_MODELS);
  skin->numMaps++;
}

/**
 * @brief Loads a skin for a model that is not a player's: a `.skin` file, as `material,replacement`
 * on each line, the materials by the names the model's faces use, as its OBJ's `usemtl` gives them.
 * A skin is loaded for the whole of a model that has parts, as an aircraft does, and applies to
 * each of them. The materials are the level's media: a skin is loaded again as a level is.
 * @return False if the file could not be read, in which case the skin replaces nothing.
 */
bool Cg_LoadModelSkin(const char *path, CGameModelSkin *skin) {

  skin->numMaps = 0;

  char *buffer;
  const int64_t length = cgi.LoadFile(path, (void *) &buffer);
  if (length == -1) {
    return false;
  }

  char line[MAX_STRING_CHARS];
  size_t j = 0;

  for (int64_t i = 0; i < length; i++) {
    const char c = buffer[i];

    if (c != '\n' && c != '\r' && j < sizeof(line) - 1) {
      line[j++] = c;
    }

    if (c == '\n' || c == '\r' || i == length - 1) {
      line[j] = '\0';
      j = 0;

      // a line that begins with a hash is a comment
      if (*Cg_StripWhitespace(line) != '#') {
        Cg_LoadModelSkin_line(skin, line);
      }
    }
  }

  cgi.FreeFile(buffer);

  return true;
}

/**
 * @brief Dresses the entity's model in the skin: each face's material, or its replacement. A `NULL`
 * skin, or one that replaces none of the model's materials, leaves the entity as its model is.
 */
void Cg_ApplyModelSkin(const CGameModelSkin *skin, RenderEntity *e) {

  e->hasSkins = false;

  if (!skin || !skin->numMaps || !IS_MESH_MODEL(e->model)) {
    return;
  }

  // the entity has a skin for each of the model's faces, and for no more than a model may have
  const int32_t numFaces = Mini(e->model->mesh->numFaces, MAX_MESH_FACES);

  const RenderMeshFace *face = e->model->mesh->faces;
  for (int32_t i = 0; i < numFaces; i++, face++) {

    e->skins[i] = face->material;

    for (int32_t j = 0; j < skin->numMaps; j++) {
      if (face->material == skin->maps[j].from) {
        e->skins[i] = skin->maps[j].to;
        e->hasSkins = true;
        break;
      }
    }
  }
}

/**
 * @brief Ensures that models and skins were resolved for the specified client info.
 */
static bool Cg_ValidateSkin(CGameClientInfo *ci) {

  if (!IS_MESH_MODEL(ci->head) || !IS_MESH_MODEL(ci->torso) || !IS_MESH_MODEL(ci->legs)) {
    return false;
  }

  const struct {
    const RenderModel *model;
    RenderMaterial *const *skins;
  } meshes[] = {
    { ci->head, ci->headSkins },
    { ci->torso, ci->torsoSkins },
    { ci->legs, ci->legsSkins },
  };

  // a part with no faces at all (e.g. a head merged into the torso mesh,
  // leaving head.md3 as an empty placeholder) has nothing to validate here.
  // Any one face is enough: which faces a skin maps is its own business, and
  // a model is free to lead with an accessory the skin deliberately omits
  for (size_t m = 0; m < lengthof(meshes); m++) {
    if (!meshes[m].model->mesh->numFaces) {
      continue;
    }

    bool resolved = false;
    for (int32_t f = 0; f < meshes[m].model->mesh->numFaces; f++) {
      if (meshes[m].skins[f]) {
        resolved = true;
        break;
      }
    }

    if (!resolved) {
      return false;
    }
  }

  return true;
}

/**
 * @brief Resolve and load the specified model/skin for the player.
 */
static bool Cg_LoadClientModel(CGameClientInfo *ci, const char *model, const char *skin) {

  Str_Copy(ci->model, model, sizeof(ci->model));
  Str_Copy(ci->skin, skin, sizeof(ci->skin));

  char path[MAX_QPATH];

  Str_Format(path, sizeof(path), "players/%s/head", ci->model);
  ci->head = cgi.LoadModel(path);

  Str_Format(path, sizeof(path), "players/%s/upper", ci->model);
  ci->torso = cgi.LoadModel(path);

  Str_Format(path, sizeof(path), "players/%s/lower", ci->model);
  ci->legs = cgi.LoadModel(path);

  if (!ci->head || !ci->torso || !ci->legs) {
    Cg_Debug("Could not load client model %s/%s\n", model, skin);
    return false;
  }

  // a face this skin does not map must be left unresolved, so that it is not
  // drawn; without this, an optional face keeps the previous skin's material
  memset(ci->headSkins, 0, sizeof(ci->headSkins));
  memset(ci->torsoSkins, 0, sizeof(ci->torsoSkins));
  memset(ci->legsSkins, 0, sizeof(ci->legsSkins));

  if (!Cg_LoadClientSkins(ci, ci->skin)) {
    Cg_Debug("Could not load client skins %s/%s\n", model, skin);
    return false;
  }

  Str_Format(path, sizeof(path), "players/%s/%s_i", ci->model, ci->skin);
  ci->icon = cgi.LoadImage(path, IMG_PIC);

  if (!ci->icon) {
    Cg_Debug("Could not load client icon %s/%s\n", model, skin);
    return false;
  }

  return true;
}

/**
 * @brief Resolves the player name, model and skins for the specified user info string.
 * If validation fails, we fall back on the `DEFAULT_CLIENT_INFO` constant.
 */
void Cg_LoadClient(CGameClientInfo *ci, const char *s) {
  const char *t;
  char *v = NULL;
  int32_t i;

  Cg_Debug("%s\n", s);

  // copy the entire string
  Str_Copy(ci->info, s, sizeof(ci->info));

  i = 0;
  t = s;
  while (*t) { // check for non-printable chars
    if (*t < 32 || *t >= 127) {
      i = -1;
      break;
    }
    t++;
  }

  if (*ci->info == '\0' || i == -1) { // use default
    Cg_LoadClient(ci, DEFAULT_CLIENT_INFO);
    return;
  }

  // split info into tokens
  char infoString[sizeof(ci->info)];
  char *info[MAX_CLIENT_INFO_ENTRIES];
  Str_Copy(infoString, s, sizeof(infoString));

  const size_t entries = Cg_SplitClientInfo(infoString, info, lengthof(info));

  if (entries < MIN_CLIENT_INFO_ENTRIES) { // invalid info
    Cg_LoadClient(ci, DEFAULT_CLIENT_INFO);
  } else {

    // resolve the team
    const GameTeamId teamId = atoi(info[0]);
    if (teamId != TEAM_NONE) {
      ci->team = cgameState.teams + teamId;
    } else {
      ci->team = NULL;
    }

    // copy in the name
    Str_Copy(ci->name, info[1], sizeof(ci->name));

    // check for valid skin
    if ((v = Str_FindChar(info[2], '/'))) { // it's well-formed
      *v = '\0';

      // load the models
      if (!Cg_LoadClientModel(ci, info[2], v + 1)) {
        if (!Cg_LoadClientModel(ci, info[2], DEFAULT_PLAYER_SKIN)) {
          if (!Cg_LoadClientModel(ci, DEFAULT_PLAYER_MODEL, DEFAULT_PLAYER_SKIN)) {
            Cg_Error("Failed to load default client skin %s/%s\n", DEFAULT_PLAYER_MODEL, DEFAULT_PLAYER_SKIN);
          }
        }
      }
    }

    if (!Color_Parse(info[3], &ci->shirt)) {
      ci->shirt.a = 0;
    }

    if (!Color_Parse(info[4], &ci->pants)) {
      ci->pants.a = 0;
    }

    if (!Color_Parse(info[5], &ci->helmet)) {
      ci->helmet.a = 0;
    }

    const int32_t hue = atoi(info[6]);
    if (hue >= 0) {
      ci->hue = hue;
    } else {
      ci->hue = -1;
    }

    ci->standingFloor = PM_BOUNDS.mins.z;
    ci->standingCeiling = PM_BOUNDS.maxs.z;

    if (entries > MIN_CLIENT_INFO_ENTRIES) {
      float floor, ceiling;
      int32_t n = 0;
      if (sscanf(info[7], "%f/%f%n", &floor, &ceiling, &n) == 2 && !info[7][n] &&
          floor >= -MAX_CLIENT_INFO_EXTENT && ceiling <= MAX_CLIENT_INFO_EXTENT &&
          ceiling - floor >= MIN_CLIENT_INFO_HEIGHT) {
        ci->standingFloor = floor;
        ci->standingCeiling = ceiling;
      } else {
        Cg_Warn("Invalid standing box \"%s\" for %s\n", info[7], ci->name);
      }
    }

    // ensure we were able to load everything; a skin with no '/' never reached
    // Cg_LoadClientModel at all
    const bool models = v && IS_MESH_MODEL(ci->head) && IS_MESH_MODEL(ci->torso) && IS_MESH_MODEL(ci->legs);

    if (!models || !Cg_ValidateSkin(ci)) {
      if (!Str_Compare(s, DEFAULT_CLIENT_INFO)) {
        Cg_Error("Failed to load default client info\n");
      }
    }

    // only the models decide whether the client info can be worn at all. What Cg_ValidateSkin
    // reports about the skin's coverage is advisory: faces are routinely left unmapped on
    // purpose (see Cg_LoadClientSkins)
    if (!models) {
      Cg_Warn("No client model for \"%s\", using default\n", s);
      Cg_LoadClient(ci, DEFAULT_CLIENT_INFO);
      return;
    }

    ci->legs->bounds = Cg_ClientBounds(ci->legs);

    ci->legs->radius = Box3_Size(ci->legs->bounds).z / 2.0;

    // load sound files if we're in-game
    if (*cgi.state > CL_DISCONNECTED) {
      cgi.LoadClientModelSamples(ci->model, ci->torso->mesh->sounds);
    }
  }
}

/**
 * @brief Load all client info strings from the server.
 */
void Cg_LoadClients(void) {

  memset(cgameState.clients, 0, sizeof(cgameState.clients));

  for (int32_t i = 0; i < MAX_CLIENTS; i++) {
    CGameClientInfo *ci = &cgameState.clients[i];
    const char *s = cgi.ConfigString(CS_CLIENTS + i);

    if (!*s) {
      continue;
    }

    Cg_LoadClient(ci, s);

    if (i) {
      cgi.LoadingProgress(-1, ci->model);
    }
  }

  // corpses resolve through their own slots, which the configstring burst may have filled
  // before the media reload; without reloading them here their models are freed out from
  // under them by R_EndLoading, and the bodies still standing are drawn through dangling
  // pointers
  memset(cgameState.corpses, 0, sizeof(cgameState.corpses));

  for (int32_t i = 0; i < MAX_CORPSES; i++) {
    const char *s = cgi.ConfigString(CS_CORPSES + i);

    if (!*s) {
      continue;
    }

    Cg_LoadClient(&cgameState.corpses[i], s);
  }

  memset(&cgameState.forceSkin, 0, sizeof(cgameState.forceSkin));

  if (*cg_forceSkin->string) {
    Cg_LoadClient(&cgameState.forceSkin, va("-1\\newbie\\%s\\default\\default\\default\\default", cg_forceSkin->string));
  }
}

/**
 * @brief FsEnumerator data for `Cg_SkinAutocomplete_f`.
 */
typedef struct {
  const char *partial;
  List *matches;
} CGameSkinAutocomplete;

/**
 * @brief FsEnumerator for `Cg_SkinAutocomplete_ModelEnumerate`, appending a `model/skin`
 * match for each resolved `players/<model>/<skin>.skin` file that begins with the partial.
 */
static void Cg_SkinAutocomplete_SkinEnumerate(const char *path, void *data) {

  const CGameSkinAutocomplete *autocomplete = (CGameSkinAutocomplete *) data;

  char name[MAX_QPATH];
  StripExtension(path + strlen("players/"), name, sizeof(name));

  if (!Str_CaseCompareN(name, autocomplete->partial, strlen(autocomplete->partial))) {
    cgi.AutocompleteMatch(autocomplete->matches, name, NULL);
  }
}

/**
 * @brief FsEnumerator for `Cg_SkinAutocomplete_f`, descending into each `players/<model>`
 * directory to resolve its `.skin` files.
 */
static void Cg_SkinAutocomplete_ModelEnumerate(const char *path, void *data) {
  cgi.EnumerateFiles(va("%s/*.skin", path), Cg_SkinAutocomplete_SkinEnumerate, data);
}

/**
 * @brief ConsoleAutocomplete for the `skin` cvar, matching against all resolvable
 * `model/skin` combinations beneath `players/`.
 */
void Cg_SkinAutocomplete_f(const uint32_t argi, List *matches) {

  const CGameSkinAutocomplete autocomplete = {
    .partial = cgi.Argv(argi),
    .matches = matches
  };

  cgi.EnumerateFiles("players/*", Cg_SkinAutocomplete_ModelEnumerate, (void *) &autocomplete);
}

/**
 * @brief Returns the next animation to advance to, defaulting to a no-op.
 */
static EntityAnimation Cg_NextAnimation(const ClientEntityAnimation *a) {

  switch (a->animation) {
    case ANIM_BOTH_DEATH1:
    case ANIM_BOTH_DEATH2:
    case ANIM_BOTH_DEATH3:
      return a->animation + 1;

    case ANIM_TORSO_DROP:
      return ANIM_TORSO_RAISE;

    case ANIM_TORSO_GESTURE:
    case ANIM_TORSO_ATTACK1:
    case ANIM_TORSO_RAISE:
      return ANIM_TORSO_STAND1;

    case ANIM_LEGS_LAND1:
    case ANIM_LEGS_LAND2:
    case ANIM_LEGS_TURN:
      return ANIM_LEGS_IDLE;

    default:
      return a->animation;
  }
}

/**
 * @brief Initiates a ragdoll animation on a client corpse. Jump a few frames back into the
 * death animation that preceeded the dead animation.
 */
void Cg_ClientRagdoll(ClientEntity *ent) {

  switch (ent->animation1.animation) {
    case ANIM_BOTH_DEAD1:
      ent->animation1.animation = ANIM_BOTH_DEATH1;
      ent->animation2.animation = ANIM_BOTH_DEATH1;
      break;
    case ANIM_BOTH_DEAD2:
      ent->animation1.animation = ANIM_BOTH_DEATH2;
      ent->animation2.animation = ANIM_BOTH_DEATH2;
      break;
    case ANIM_BOTH_DEAD3:
      ent->animation1.animation = ANIM_BOTH_DEATH3;
      ent->animation2.animation = ANIM_BOTH_DEATH3;
      break;
    default:
      return;
  }

  const CGameClientInfo *ci = Cg_ClientInfo(ent);
  if (!ci->torso) {
    return;
  }

  const RenderMeshAnimation *death = &ci->torso->mesh->animations[ent->animation1.animation];

  const uint32_t frameDuration = 1000 / death->hz;
  const uint32_t animDuration = death->numFrames * frameDuration;
  const uint32_t ragdollFrames = 300 / frameDuration;
  const uint32_t ragdollDuration = ragdollFrames * frameDuration;

  ent->animation1.time = cgi.client->unclampedTime - animDuration + ragdollDuration;
  ent->animation2.time = cgi.client->unclampedTime - animDuration + ragdollDuration;
}

/**
 * @brief Resolve the frames and interpolation fractions for the specified animation
 * and entity. If a non-looping animation has completed, proceed to the next
 * animation in the sequence.
 */
static void Cg_AnimateClientEntity_(const RenderModel *model, ClientEntityAnimation *a) {
  const RenderMeshModel *mesh = model->mesh;

  if ((int32_t) a->animation > mesh->numAnimations) {
    Cg_Warn("Invalid animation: %s: %d\n", model->media.name, a->animation);
    return;
  }

  const RenderMeshAnimation *anim = &mesh->animations[a->animation];

  if (!anim->numFrames || !anim->hz) {
    Cg_Warn("Bad animation sequence: %s: %d\n", model->media.name, a->animation);
    return;
  }

  const uint32_t elapsedTime = cgi.client->unclampedTime - a->time;
  const uint32_t frameDuration = 1000 / anim->hz;
  const uint32_t animDuration = anim->numFrames * frameDuration;

  int32_t frame = elapsedTime / frameDuration;

  if (elapsedTime >= animDuration) { // to loop, or not to loop

    if (!anim->loopedFrames) {
      const EntityAnimation next = Cg_NextAnimation(a);
      if (next == a->animation) { // no change, just stay put
        a->frame = a->oldFrame = anim->firstFrame + (a->reverse ? 0 : anim->numFrames - 1);
        a->lerp = a->fraction = 1.0;
        return;
      }

      a->animation = next; // or move into the next animation
      a->time = cgi.client->unclampedTime;

      Cg_AnimateClientEntity_(model, a);
      return;
    }

    frame = (frame - anim->numFrames) % anim->loopedFrames;
  }

  if (a->reverse) {
    frame = (anim->numFrames - 1) - frame;
  }

  frame = anim->firstFrame + frame;

  if (frame != a->frame) {
    if (a->frame == -1) {
      a->oldFrame = frame;
      a->frame = frame;
    } else {
      a->oldFrame = a->frame;
      a->frame = frame;
    }
  }

  a->lerp = (elapsedTime % frameDuration) / (float) frameDuration;
  a->fraction = Clampf01(elapsedTime / (float) animDuration);
}

/**
 * @brief Runs an animation sequence of the model's `animation.cfg`, which a player model's torso
 * carries for its legs too, and sets the frames and interpolation fractions of the renderer entity.
 */
void Cg_Animate(const RenderModel *model, ClientEntityAnimation *a, RenderEntity *e) {

  Cg_AnimateClientEntity_(model, a);

  e->frame = a->frame;
  e->oldFrame = a->oldFrame;
  e->lerp = a->lerp;
  e->backLerp = 1.0 - a->lerp;
}

/**
 * @brief Runs the animation sequences for the specified entity, setting the frame
 * indexes and interpolation fractions for the specified renderer entities.
 */
static void Cg_AnimateClientEntity(ClientEntity *ent, RenderEntity *torso, RenderEntity *legs) {

  Cg_Animate(torso->model, &ent->animation1, torso);
  Cg_Animate(torso->model, &ent->animation2, legs);
}

/**
 * @brief The min velocity we should apply leg rotation on.
 */
#define CLIENT_LEGS_SPEED_EPSILON .5f

/**
 * @brief The max yaw that we'll rotate the legs by when moving left/right.
 */
#define CLIENT_LEGS_YAW_MAX 65.f

/**
 * @brief Clamp angle
 */
#define CLIENT_LEGS_CLAMP (CLIENT_LEGS_YAW_MAX * 1.5f)

/**
 * @brief The speed that the legs will catch up to the current leg yaw.
 */
#define CLIENT_LEGS_YAW_LERP_SPEED 240.f

/**
 * @brief Rotates a current angle toward an ideal value at the given angular speed in degrees per second.
 */
static inline float Cg_CalculateAngle(const float speed, float current, float ideal) {
  current = AngleMod(current);
  ideal = AngleMod(ideal);

  if (current == ideal) {
    return current;
  }

  float move = ideal - current;

  if (ideal > current) {
    if (move >= 180.0) {
      move = move - 360.0;
    }
  } else {
    if (move <= -180.0) {
      move = move + 360.0;
    }
  }

  if (move > 0) {
    if (move > speed) {
      move = speed;
    }
  } else {
    if (move < -speed) {
      move = -speed;
    }
  }

  return AngleMod(current + move);
}

/**
 * @brief Resolves legs angles using the client entity's velocity. This allows the player torso
 * to face the direction of the player's view, and their legs to face the direction of the player's
 * movement. The leg-to-torso delta angle is clamped so that we don't get Totally Krossed Out like
 * Kris Kross. Those who were sentient in 1992 will understand.
 *
 * Models flagged `fixedlegs` in their `animation.cfg` opt out of this entirely: their legs
 * always face the same direction as the torso, with no independent yaw or turn animation.
 */
static void Cg_RotateClientLegs(const CGameClientInfo *ci, ClientEntity *ent, RenderEntity *legs) {

  if (ci->legs->mesh->flags & MESH_MODEL_FIXED_LEGS) {
    ent->legsYaw = ent->legsCurrentYaw = ent->angles.y;
    return;
  }

  Vec3 right;
  Vec3_Vectors(legs->angles, NULL, &right, NULL);

  Vec3 moveDir;
  moveDir = Vec3_Subtract(ent->prev.origin, ent->current.origin);
  moveDir.z = 0.f; // don't care about z, just x/y

  if (ent->animation2.animation < ANIM_LEGS_SWIM) {
    if (Vec3_Length(moveDir) > CLIENT_LEGS_SPEED_EPSILON) {
      moveDir = Vec3_Normalize(moveDir);
      float legsYaw = Vec3_Dot(moveDir, right) * CLIENT_LEGS_YAW_MAX;

      if (ent->animation2.animation == ANIM_LEGS_BACK || ent->animation2.reverse) {
        legsYaw = -legsYaw;
      }

      ent->legsYaw = ent->angles.y + legsYaw;
    } else {
      ent->legsYaw = ent->angles.y;
    }
  } else {

    const float angleDiff = SmallestAngleBetween(ent->legsYaw, ent->angles.y);

    if (ent->animation2.animation == ANIM_LEGS_TURN || fabsf(angleDiff) > CLIENT_LEGS_YAW_MAX) {
      ent->legsYaw = ent->angles.y;

      // change animation as well
      if (ent->animation2.animation == ANIM_LEGS_IDLE) {
        ent->animation2.time = cgi.client->unclampedTime;
        ent->animation2.frame = ent->animation2.oldFrame = -1;
        ent->animation2.lerp = ent->animation2.fraction = 0;
      }
    }
  }

  ent->legsCurrentYaw = Cg_CalculateAngle(CLIENT_LEGS_YAW_LERP_SPEED * MILLIS_TO_SECONDS(cgi.client->worldMsec), ent->legsCurrentYaw, ent->legsYaw);

  const float angleDelta = AngleMod(ent->legsCurrentYaw - ent->legsYaw + 180.0f) - 180.0f;

  ent->legsCurrentYaw = AngleMod(ent->legsYaw + clamp(angleDelta, -CLIENT_LEGS_CLAMP, CLIENT_LEGS_CLAMP));

  if (fabsf(SmallestAngleBetween(ent->legsYaw, ent->legsCurrentYaw)) > 1) {
    if (ent->animation2.animation == ANIM_LEGS_IDLE) {
      ent->animation2.time = cgi.client->unclampedTime;
      ent->animation2.animation = ANIM_LEGS_TURN;
    }
  } else {
    if (ent->animation2.animation == ANIM_LEGS_TURN) {
      ent->animation2.time = cgi.client->unclampedTime;
      ent->animation2.animation = ANIM_LEGS_IDLE;
    }
  }
}

/**
 * @brief The tail of the `Cg_ClientInfo` chain: the slot the entity names.
 * @details Corpses have their own copies of client info, so that when a player changes skins
 * mid-game, their corpses do not suddenly swap models too.
 */
static CGameClientInfo *Cg_ClientInfo_Common(const ClientEntity *ent) {
  static CGameClientInfo nullInfo;

  if (ent->current.effects & EF_CORPSE) {
    if (ent->current.client >= MAX_CORPSES) {
      Cg_Warn("Bad client %u for corpse entity %d\n", ent->current.client, ent->current.number);
      return &nullInfo;
    }
    return &cgameState.corpses[ent->current.client];
  }

  if (ent->current.effects & (EF_CLIENT | EF_HEAD)) {
    if (ent->current.client >= MAX_CLIENTS) {
      Cg_Warn("Bad client %u for client entity %d\n", ent->current.client, ent->current.number);
      return &nullInfo;
    }
    return &cgameState.clients[ent->current.client];
  }

  Cg_Warn("Entity %d is neither client nor corpse\n", ent->current.number);
  return &nullInfo;
}

CGameClientInfoHook Cg_ClientInfo = Cg_ClientInfo_Common;

/**
 * @brief Adds the numerous render entities which comprise a given client (player)
 * entity: head, torso, legs, weapon, flags, etc.
 */
void Cg_AddClientEntity(ClientEntity *ent, RenderEntity *e) {

  const EntityState *s = &ent->current;
  CGameClientInfo *ci = Cg_ClientInfo(ent);

  if (!IS_MESH_MODEL(ci->head) || !IS_MESH_MODEL(ci->torso) || !IS_MESH_MODEL(ci->legs)) {
    const int32_t cs = (s->effects & EF_CORPSE) ? CS_CORPSES : CS_CLIENTS;
    if (*cgi.ConfigString(cs + s->client)) {
      Cg_Warn("Invalid client info: %d\n", s->client);
    }
    return;
  }

  // deal with our own player model
  if (ent == cgi.client->entity) {
    if (Cg_ViewIsSelf()) {
      e->effects |= EF_SELF | EF_NO_DRAW;

      // keep our shadow underneath us using the predicted origin
      e->origin.x = cgi.view->origin.x;
      e->origin.y = cgi.view->origin.y;
    } else {
      // in third-person, treat ourselves exactly like any other client
      e->origin.z -= ent->stepOffset;
      Cg_BreathTrail(ent);
    }
  } else {
    e->origin.z -= ent->stepOffset;
    Cg_BreathTrail(ent);
  }

  // set tints
  if (ci->shirt.a) {
    e->tints[0] = ci->shirt.vec4;
  }

  if (ci->pants.a) {
    e->tints[1] = ci->pants.vec4;
  }

  if (ci->helmet.a) {
    e->tints[2] = ci->helmet.vec4;
  }

  RenderEntity head, torso, legs;

  // copy the specified entity to all body segments
  head = torso = legs = *e;

  if ((ent->current.effects & EF_CORPSE) == 0) {
    Cg_RotateClientLegs(ci, ent, &legs);
  }

  CGameClientInfo *skin = ci;

  // force the preferred skin on all _other_ players, not on ourselves
  if (IS_MESH_MODEL(cgameState.forceSkin.head) && IS_MESH_MODEL(cgameState.forceSkin.torso) &&
      IS_MESH_MODEL(cgameState.forceSkin.legs) && ent != cgi.client->entity) {
    skin = &cgameState.forceSkin;
  }

  legs.model = skin->legs;
  legs.angles.y = ent->legsCurrentYaw;
  legs.angles.x = legs.angles.z = 0.0; // legs only use yaw
  legs.bounds = legs.model->bounds;
  memcpy(legs.skins, skin->legsSkins, sizeof(legs.skins));
  legs.hasSkins = true;

  // the model is built for PM_BOUNDS; a client whose standing box is another
  // size has the whole rig scaled to its height and seated on its floor
  legs.scale = e->scale * (ci->standingCeiling - ci->standingFloor) / Box3_Size(PM_BOUNDS).z;
  legs.origin.z += ci->standingFloor - legs.scale * PM_BOUNDS.mins.z;

  torso.model = skin->torso;
  torso.origin = Vec3_Zero();
  torso.angles.y = ent->angles.y - legs.angles.y; // legs twisted already, we just need to pitch/roll
  if (torso.model->mesh->flags & MESH_MODEL_FIXED_TORSO) {
    torso.angles.x = 0.0; // fixedtorso: never pitch independently of the legs
  }
  torso.bounds = torso.model->bounds;
  memcpy(torso.skins, skin->torsoSkins, sizeof(torso.skins));
  torso.hasSkins = true;

  head.model = skin->head;
  head.origin = Vec3_Zero();
  head.angles.y = 0.0;
  head.bounds = head.model->bounds;
  memcpy(head.skins, skin->headSkins, sizeof(head.skins));
  head.hasSkins = true;

  Cg_AnimateClientEntity(ent, &torso, &legs);

  RenderEntity *legsEntity = cgi.AddEntity(cgi.view, &legs);

  if (!legsEntity) {
    return; // if the legs were culled, we're done
  }

  torso.parent = legsEntity;
  torso.tag = "tag_torso";

  RenderEntity *torsoEntity = cgi.AddEntity(cgi.view, &torso);
  assert(torsoEntity);

  head.parent = torsoEntity;
  head.tag = "tag_head";

  RenderEntity *headEntity = cgi.AddEntity(cgi.view, &head);
  assert(headEntity);

  RenderEntity *weaponEntity = NULL;
  if (s->model2) {
    weaponEntity = cgi.AddEntity(cgi.view, &(const RenderEntity) {
      .parent = torsoEntity,
      .tag = "tag_weapon",
      .scale = e->scale,
      .model = cgi.client->models[s->model2],
      .effects = e->effects,
      .color = e->color,
      .shell = e->shell,
      .tints[0] = e->tints[0],
      .tints[1] = e->tints[1],
      .tints[2] = e->tints[2],
    });

    assert(weaponEntity);

    // cache the muzzle position post-animation for muzzle flash and beam alignment

    const Vec3 cfgMuzzle = weaponEntity->model->mesh->config.link.muzzle;
    if (!Vec3_Equal(cfgMuzzle, Vec3_Zero())) {
      ci->weaponMuzzle = Mat4_Transform(weaponEntity->matrix, cfgMuzzle);
    } else {
      ci->weaponMuzzle = weaponEntity->origin;
    }
  }

#if defined (G_CTF)
  RenderEntity *flagEntity = NULL;
  if (s->model3) {

    CGameTeamInfo *team = NULL;
    for (GameTeamId t = TEAM_RED; t < MAX_TEAMS; t++) {
      if (e->effects & (EF_CTF_RED << t)) {
        team = &cgameState.teams[t];
        break;
      }
    }
    assert(team);

    flagEntity = cgi.AddEntity(cgi.view, &(const RenderEntity) {
      .parent = torsoEntity,
      .tag = "tag_head",
      .scale = e->scale,
      .model = cgi.client->models[s->model3],
      .effects = e->effects,
      .color = e->color,
      .shell = e->shell,
      .tints[0] = team->color.vec4,
      .tints[1] = team->color.vec4,
      .tints[2] = team->color.vec4,
    });
    assert(flagEntity);
  }
#endif

  if (s->model4) {
    Cg_Warn("Unsupported model_index4\n");
  }
}
