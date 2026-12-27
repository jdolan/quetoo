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

#include <Objectively/List.h>

#include "g_local.h"

static Cvar *g_aiNamePrefix;
static Cvar *g_aiMaxSkill;

/**
 * @brief The roster file, in the map list format: one entity of keys for each AI player.
 */
#define AI_ROSTER_FILE "ai.lst"

/**
 * @brief The AI players of `ai.lst`, which live as long as the game module, because each AI
 * client points to its own.
 */
static GameAiRoster *aiRoster;

/**
 * @brief The number of AI players in `aiRoster`.
 */
static uint32_t aiRosterCount;

/**
 * @brief Shuffled order in which roster entries are handed out. Reshuffled
 * each time it is exhausted so that every entry is used exactly once per
 * cycle, in a random order, before any entry repeats.
 */
static uint32_t *aiRosterOrder;

/**
 * @brief Index of the next entry to hand out from aiRosterOrder.
 */
static uint32_t aiRosterIndex;

/**
 * @brief Reshuffles aiRosterOrder in place using a Fisher-Yates shuffle.
 */
static void G_Ai_ShuffleRoster(void) {

  for (uint32_t i = 0; i < aiRosterCount; i++) {
    aiRosterOrder[i] = i;
  }

  for (uint32_t i = aiRosterCount - 1; i > 0 && i < aiRosterCount; i--) {
    const uint32_t j = RandomRangeu(0, i + 1);
    const uint32_t tmp = aiRosterOrder[i];
    aiRosterOrder[i] = aiRosterOrder[j];
    aiRosterOrder[j] = tmp;
  }

  aiRosterIndex = 0;
}

/**
 * @return True if the string is a tint: six hex digits.
 */
static bool G_Ai_IsTint(const char *s) {
  return strlen(s) == 6 && strspn(s, "0123456789abcdefABCDEF") == 6;
}

/**
 * @brief Copies the entry's optional tint or hue key into `out`, if it is valid, and warns of one
 * that is not, which is then left empty, so that the AI player gets a random one.
 */
static void G_Ai_LoadRoster_color(const Entity *e, const char *name, const char *key, char *out,
                                  size_t size) {

  const char *value = gi.EntityValue(e, key)->string;
  if (!*value) {
    return;
  }

  if (!Str_Compare(key, "color")) {
    char *end;
    const long hue = strtol(value, &end, 10);
    if (end == value || *end || hue < 0 || hue > 360) {
      G_Warn("%s: %s has %s \"%s\", which is not a hue from 0 to 360; it is random\n",
             AI_ROSTER_FILE, name, key, value);
      return;
    }
    Str_Format(out, size, "%ld", hue);
    return;
  }

  if (!G_Ai_IsTint(value)) {
    G_Warn("%s: %s has %s \"%s\", which is not six hex digits; it is random\n", AI_ROSTER_FILE,
           name, key, value);
    return;
  }

  Str_Copy(out, value, size);
}

/**
 * @return True if the common game reads the roster's key itself.
 */
static bool G_Ai_LoadRoster_read(const char *key) {

  static const char *keys[] = {
    "name", "skin", "guid", "team", "group", "skill", "aggression", "awareness", "color", "helmet", "shirt",
    "pants"
  };

  for (size_t i = 0; i < lengthof(keys); i++) {
    if (!Str_Compare(key, keys[i])) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Loads the roster from `ai.lst`. An entry without a name or skin, or with a trait that is
 * not a number from 0 to 1, is skipped with a warning. The keys that the common game does not read
 * are kept in the entry's `info`, for the module.
 */
static void G_Ai_LoadRoster(void) {

  aiRoster = NULL;
  aiRosterOrder = NULL;
  aiRosterCount = 0;

  void *buffer;
  if (gi.LoadFile(AI_ROSTER_FILE, &buffer) == -1) {
    G_Warn("Couldn't load %s: no AI players can join\n", AI_ROSTER_FILE);
    return;
  }

  List *entities = gi.LoadEntities(buffer);
  gi.FreeFile(buffer);

  aiRoster = gi.Malloc(sizeof(GameAiRoster) * Maxi(1, (int32_t) entities->count), MEM_TAG_AI);
  aiRosterOrder = gi.Malloc(sizeof(uint32_t) * Maxi(1, (int32_t) entities->count), MEM_TAG_AI);

  int32_t index = 0;
  for (const ListNode *node = entities->head; node; node = node->next, index++) {
    const Entity *e = node->element;

    const char *name = gi.EntityValue(e, "name")->string;
    const char *skin = gi.EntityValue(e, "skin")->string;

    if (!*name || !*skin) {
      G_Warn("%s: entry %d has no name or no skin, and is skipped\n", AI_ROSTER_FILE, index);
      continue;
    }

    GameAiRoster *entry = &aiRoster[aiRosterCount];
    memset(entry, 0, sizeof(*entry));

    Str_Copy(entry->name, name, sizeof(entry->name));
    Str_Copy(entry->skin, skin, sizeof(entry->skin));

    // the keys that the common game does not read are the module's, for the user info
    for (const Entity *pair = e; pair; pair = pair->next) {
      if (*pair->string && !G_Ai_LoadRoster_read(pair->key)) {
        if (!InfoString_Set(entry->info, pair->key, pair->string)) {
          G_Warn("%s: %s has %s \"%s\", which a user info cannot carry, and is ignored\n",
                 AI_ROSTER_FILE, name, pair->key, pair->string);
        }
      }
    }
    Str_Copy(entry->guid, gi.EntityValue(e, "guid")->string, sizeof(entry->guid));
    Str_Copy(entry->team, gi.EntityValue(e, "team")->string, sizeof(entry->team));
    Str_Copy(entry->group, gi.EntityValue(e, "group")->string, sizeof(entry->group));

    const char *traits[] = { "skill", "aggression", "awareness" };
    float *values[] = { &entry->skill, &entry->aggression, &entry->awareness };

    bool valid = true;
    for (size_t i = 0; i < lengthof(traits); i++) {
      const char *string = gi.EntityValue(e, traits[i])->string;
      char *end;
      const float value = strtof(string, &end);
      if (end == string || *end || !(value >= 0.f && value <= 1.f)) {
        G_Warn("%s: %s has %s \"%s\", which is not a number from 0 to 1, and is skipped\n",
               AI_ROSTER_FILE, name, traits[i], string);
        valid = false;
        break;
      }
      *values[i] = value;
    }

    if (!valid) {
      continue;
    }

    G_Ai_LoadRoster_color(e, name, "color", entry->color, sizeof(entry->color));
    G_Ai_LoadRoster_color(e, name, "helmet", entry->helmet, sizeof(entry->helmet));
    G_Ai_LoadRoster_color(e, name, "shirt", entry->shirt, sizeof(entry->shirt));
    G_Ai_LoadRoster_color(e, name, "pants", entry->pants, sizeof(entry->pants));

    aiRosterCount++;
  }

  for (const ListNode *node = entities->head; node; node = node->next) {
    gi.FreeEntity(node->element);
  }

  release(entities);

  if (aiRosterCount == 0) {
    G_Warn("%s has no valid AI players: no AI players can join\n", AI_ROSTER_FILE);
  }
}

/**
 * @return The number of AI players in the roster.
 */
uint32_t G_Ai_RosterCount(void) {
  return aiRosterCount;
}

/**
 * @brief Returns true if the given name is already in use by a connected client other than @p cl.
 */
static _Bool G_Ai_NameInUse(const GameClient *cl, const char *name) {

  G_ForEachClient(other, {
    if (other == cl) {
      continue;
    }
    char otherName[MAX_INFO_STRING_VALUE];
    InfoString_Get(other->userInfo, "name", otherName, sizeof(otherName));
    if (Str_Compare(otherName, name) == 0) {
      return true;
    }
  });

  return false;
}

/**
 * @return The shirt, pants or helmet color of a bot whose roster entry names none: a random one, as
 * six hex digits.
 */
static const char *G_Ai_UnnamedTint(void) {
  return va("%02x%02x%02x", RandomRangeu(0, 256), RandomRangeu(0, 256), RandomRangeu(0, 256));
}

/**
 * @brief Create the user info for the specified bot from the given roster entry.
 *
 * @details The entry's hue and tints apply where it sets them; elsewhere the hue is random, and the
 * tints are `G_Ai_UnnamedTint`'s. If the base name is already taken by another connected client,
 * appends " 1", " 2", etc. until a unique name is found.
 */
void G_Ai_GetRosterInfo(const GameClient *cl, const GameAiRoster *entry, char *info) {

  Str_Copy(info, DEFAULT_AI_INFO, MAX_INFO_STRING_STRING);

  InfoString_Set(info, "skin", entry->skin);

  // the module's keys, every one: InfoString_Next returns NULL with the last
  for (const char *s = entry->info; s && *s;) {
    char key[MAX_INFO_STRING_KEY] = "", value[MAX_INFO_STRING_VALUE] = "";
    s = InfoString_Next(s, key, value);
    InfoString_Set(info, key, value);
  }
  InfoString_Set(info, "guid", entry->guid);
  if (*entry->team) {
    InfoString_Set(info, "team", entry->team);
  }
  InfoString_Set(info, "color", *entry->color ? entry->color : va("%u", RandomRangeu(0, 360)));
  InfoString_Set(info, "hand", va("%u", RandomRangeu(0, 3)));
  InfoString_Set(info, "helmet", *entry->helmet ? entry->helmet : G_Ai_UnnamedTint());
  InfoString_Set(info, "shirt", *entry->shirt ? entry->shirt : G_Ai_UnnamedTint());
  InfoString_Set(info, "pants", *entry->pants ? entry->pants : G_Ai_UnnamedTint());

  char name[MAX_INFO_STRING_VALUE];
  Str_Format(name, sizeof(name), "%s%s", g_aiNamePrefix->string, entry->name);
  for (uint32_t suffix = 1; G_Ai_NameInUse(cl, name); suffix++) {
    Str_Format(name, sizeof(name), "%s%s %u", g_aiNamePrefix->string, entry->name, suffix);
  }

  InfoString_Set(info, "name", name);
}

/**
 * @return The color escape whose color is nearest the hue.
 */
static int32_t G_Ai_HueEscape(int32_t hue) {

  static const struct {
    int32_t hue;
    int32_t escape;
  } palette[] = {
    { 0, ESC_COLOR_RED },
    { 30, ESC_COLOR_ORANGE },
    { 60, ESC_COLOR_YELLOW },
    { 120, ESC_COLOR_GREEN },
    { 180, ESC_COLOR_CYAN },
    { 240, ESC_COLOR_BLUE },
    { 300, ESC_COLOR_MAGENTA },
  };

  hue = ((hue % 360) + 360) % 360;

  int32_t escape = ESC_COLOR_RED, nearest = INT32_MAX;
  for (size_t i = 0; i < lengthof(palette); i++) {
    const int32_t delta = abs(hue - palette[i].hue);
    const int32_t distance = delta < 360 - delta ? delta : 360 - delta;
    if (distance < nearest) {
      nearest = distance;
      escape = palette[i].escape;
    }
  }

  return escape;
}

/**
 * @see g_ai_info.h
 */
void G_Ai_ColorNamePrefix(const GameClient *cl, char *name) {

  if (!cl->ai || !gameLevel.teams || !cl->persistent.team) {
    return;
  }

  const char *prefix = g_aiNamePrefix->string;
  const size_t length = Str_Length(prefix);

  if (length == 0 || Str_CompareN(name, prefix, length)) {
    return;
  }

  // the prefix's red is the one that follows the team, and any other color stays as it is
  const int32_t escape = G_Ai_HueEscape(cl->persistent.team->color);

  for (char *c = name; c < name + length; c++) {
    if (Str_IsColor(c)) {
      if (c[1] == '0' + ESC_COLOR_RED) {
        c[1] = (char) ('0' + escape);
        return;
      }
      c++;
    }
  }
}

/**
 * @see g_ai_info.h
 */
float G_Ai_MaxSkill(void) {
  return gameLevel.practice ? 1.f : Clampf(g_aiMaxSkill->value, 0.f, 1.f);
}

/**
 * @see g_ai_info.h
 */
bool G_Ai_IsAllowed(const GameAiRoster *entry) {
  return entry->skill <= G_Ai_MaxSkill();
}

/**
 * @see g_ai_info.h
 */
bool G_Ai_IsAnyAllowed(void) {

  for (uint32_t i = 0; i < aiRosterCount; i++) {
    if (!*aiRoster[i].group && G_Ai_IsAllowed(&aiRoster[i])) {
      return true;
    }
  }

  return false;
}

/**
 * @brief The tail of the `G_Ai_RosterFlies` chain: every entry flies.
 */
static bool G_Ai_RosterFlies_Common(const GameAiRoster *entry, const GameTeam *team) {
  return true;
}

GameAiRosterFliesHook G_Ai_RosterFlies = G_Ai_RosterFlies_Common;

/**
 * @return True if a connected AI player has the roster entry.
 */
bool G_Ai_RosterInGame(const GameAiRoster *entry) {

  G_ForEachClient(cl, {
    if (cl->ai && cl->ai->roster == entry) {
      return true;
    }
  });

  return false;
}

/**
 * @return True if the roster entry may play for the team: there is none, or the entry names none, or it
 * names it.
 */
static bool G_Ai_RosterSuits(const GameAiRoster *entry, const GameTeam *team) {
  return !team || !*entry->team || G_TeamByName(entry->team) == team;
}

/**
 * @return The level's first AI player, by the `ai` key, that `g_aiMaxSkill` allows, that may play for
 * the team, if one is given, and that is not in the game, or NULL.
 */
static const GameAiRoster *G_Ai_GetRoster_level(const GameTeam *team) {

  char names[MAX_STRING_CHARS];
  Str_Copy(names, gameLevel.ai, sizeof(names));

  char *save;
  for (char *name = Str_Tokenize(names, " \t", &save); name; name = Str_Tokenize(NULL, " \t", &save)) {
    const GameAiRoster *entry = G_Ai_FindRoster(name);
    if (entry && G_Ai_IsAllowed(entry) && G_Ai_RosterSuits(entry, team) && !G_Ai_RosterInGame(entry)) {
      return entry;
    }
  }

  return NULL;
}

/**
 * @brief The tail of the `G_Ai_DrawRoster` chain.
 *
 * @details Only the entries of no group that `g_aiMaxSkill` allows (`G_Ai_IsAllowed`) are drawn. Assigns
 * the next of them from a shuffled order that is not in the game, so that entries are handed out in a
 * random sequence without repeating until every entry has been used, at which point the order is
 * reshuffled. If every allowed entry is in the game, one repeats.
 *
 * In team play, an entry that names a team joins it, so the next is one for the team given, or for the
 * one with the fewest players if none is, or one that names none: one of another team's only if none is
 * left, and a repeat of the team's own before that.
 */
static const GameAiRoster *G_Ai_DrawRoster_Common(const GameClient *cl, const GameTeam *team, char *info) {

  const GameTeam *wanted = gameLevel.teams ? (team ?: G_SmallestTeam()) : NULL;

  const GameAiRoster *entry = NULL, *repeat = NULL, *other = NULL, *otherRepeat = NULL;

  bool reshuffled = false;

  // an entry whose own machine the level offers is the one the level needs, and comes before one
  // that would fly another's: the first of the shuffled order that the team may have and that is not
  // in the game, without spending the order for those that it passes over
  for (uint32_t i = 0; G_Ai_RosterFlies != G_Ai_RosterFlies_Common && !entry && i < aiRosterCount; i++) {
    const GameAiRoster *next = &aiRoster[aiRosterOrder[(aiRosterIndex + i) % aiRosterCount]];

    if (*next->group || !G_Ai_IsAllowed(next) || G_Ai_RosterInGame(next)) {
      continue;
    }

    const GameTeam *flown = *next->team ? G_TeamByName(next->team) : wanted;
    if (G_Ai_RosterSuits(next, wanted) && G_Ai_RosterFlies(next, flown)) {
      entry = next;
    }
  }

  for (uint32_t i = 0; !entry && i < aiRosterCount; i++) {
    if (aiRosterIndex == aiRosterCount) {
      G_Ai_ShuffleRoster();
      if (!reshuffled) {
        reshuffled = true;
        i = 0;
      }
    }

    const GameAiRoster *next = &aiRoster[aiRosterOrder[aiRosterIndex++]];

    if (*next->group || !G_Ai_IsAllowed(next)) {
      continue;
    }

    const bool suits = G_Ai_RosterSuits(next, wanted);

    if (G_Ai_RosterInGame(next)) {
      if (suits) {
        repeat = repeat ?: next;
      } else {
        otherRepeat = otherRepeat ?: next;
      }
    } else if (suits) {
      entry = next;
    } else {
      other = other ?: next;
    }
  }

  entry = entry ?: repeat ?: other ?: otherRepeat;

  if (!entry) {
    return NULL;
  }

  G_Ai_GetRosterInfo(cl, entry, info);

  return entry;
}

GameAiDrawRosterHook G_Ai_DrawRoster = G_Ai_DrawRoster_Common;

/**
 * @brief Create the user info for the specified bot and return its roster entry.
 *
 * @details The level's first AI player, by the `ai` key, that `g_aiMaxSkill` allows, that may play for
 * the team given and that is not in the game; once none is left, one that `G_Ai_DrawRoster` draws.
 * @return The roster entry, or NULL if the roster has none to give.
 */
const GameAiRoster *G_Ai_GetRoster(const GameClient *cl, const GameTeam *team, char *info) {

  if (aiRosterCount == 0) {
    return NULL;
  }

  const GameAiRoster *entry = G_Ai_GetRoster_level(gameLevel.teams ? team : NULL);
  if (entry) {
    G_Ai_GetRosterInfo(cl, entry, info);
    return entry;
  }

  return G_Ai_DrawRoster(cl, team, info);
}

/**
 * @see g_ai_info.h
 */
const GameAiRoster *G_Ai_RosterAt(uint32_t index) {
  return index < aiRosterCount ? &aiRoster[index] : NULL;
}

/**
 * @return The roster entry with the given name, ignoring case, or NULL.
 */
const GameAiRoster *G_Ai_FindRoster(const char *name) {

  for (uint32_t i = 0; i < aiRosterCount; i++) {
    if (Str_CaseCompare(aiRoster[i].name, name) == 0) {
      return &aiRoster[i];
    }
  }

  return NULL;
}

/**
 * @return One of the group's AI players that `g_aiMaxSkill` allows and that is not in the game, at
 * random, or NULL if the roster has no such group, or none of it is free.
 */
const GameAiRoster *G_Ai_FindGroupRoster(const char *group) {

  const GameAiRoster *member = NULL;
  uint32_t count = 0;

  for (uint32_t i = 0; *group && i < aiRosterCount; i++) {
    const GameAiRoster *entry = &aiRoster[i];
    if (Str_CaseCompare(entry->group, group) || !G_Ai_IsAllowed(entry) || G_Ai_RosterInGame(entry)) {
      continue;
    }

    // each of the free is as likely as another
    if (RandomRangeu(0, ++count) == 0) {
      member = entry;
    }
  }

  return member;
}

/**
 * @return The number of distinct roster entries that the level's `ai` key names, and that
 * `g_aiMaxSkill` allows.
 */
int32_t G_Ai_LevelRosterCount(void) {

  const GameAiRoster *named[MAX_CLIENTS];
  int32_t count = 0;

  char names[MAX_STRING_CHARS];
  Str_Copy(names, gameLevel.ai, sizeof(names));

  char *save;
  for (char *name = Str_Tokenize(names, " \t", &save); name && count < MAX_CLIENTS;
       name = Str_Tokenize(NULL, " \t", &save)) {
    const GameAiRoster *entry = G_Ai_FindRoster(name);
    if (!entry || !G_Ai_IsAllowed(entry)) {
      continue;
    }

    int32_t i = 0;
    while (i < count && named[i] != entry) {
      i++;
    }

    if (i == count) {
      named[count++] = entry;
    }
  }

  return count;
}

/**
 * @brief Chooses the AI player that the population control kicks when there are more clients than the level
 * wants. A bot that the server no longer allows goes first, of whichever team. Otherwise, with teams on, it
 * is one of the team with the most players, so that a human who joins takes a place on a team that is no
 * larger for it; where two teams are level, or the largest has no bot that may go, any may. Of those, a bot that
 * the level does not name goes before one that it does, and the last of its kind before the first. Players are
 * counted as `G_Ai_CountClients` counts them against the number the level wants: the humans playing, and the bots
 * that the population control adds, so that the scripted flights, which come on top, never make a team look larger.
 * @return The client to kick, or NULL if there is no bot that may go.
 */
const GameClient *G_Ai_KickChoice(void) {

  G_ForEachClient(cl, {
    if (cl->ai && !cl->ai->added && !G_Ai_IsAllowed(cl->ai->roster)) {
      return cl;
    }
  });

  const GameTeam *largest = NULL;
  if (gameLevel.teams) {
    int32_t sizes[MAX_TEAMS] = { 0 };

    G_ForEachClient(cl, {
      const bool counted = cl->ai ? !cl->ai->added : !cl->persistent.spectator;
      const ptrdiff_t index = cl->persistent.team - gameTeamList;
      if (counted && cl->persistent.team && index >= 0 && index < MAX_TEAMS) {
        sizes[index]++;
      }
    });

    int32_t most = 0, numMost = 0;
    for (int32_t i = 0; i < MAX_TEAMS; i++) {
      if (sizes[i] > most) {
        most = sizes[i];
        numMost = 1;
        largest = &gameTeamList[i];
      } else if (most && sizes[i] == most) {
        numMost++;
      }
    }

    if (numMost != 1) {
      largest = NULL;
    }
  }

  for (int32_t pass = 0; pass < 2; pass++) {
    const GameClient *kick = NULL;
    G_ForEachClient(cl, {
      if (cl->ai && !cl->ai->added && (pass || !largest || cl->persistent.team == largest) &&
          (!kick || !G_Ai_IsLevelRoster(cl->ai->roster))) {
        kick = cl;
      }
    });
    if (kick || !largest) {
      return kick;
    }
  }

  return NULL;
}

/**
 * @return True if the level's `ai` key names the roster entry.
 */
bool G_Ai_IsLevelRoster(const GameAiRoster *entry) {

  char names[MAX_STRING_CHARS];
  Str_Copy(names, gameLevel.ai, sizeof(names));

  char *save;
  for (char *name = Str_Tokenize(names, " \t", &save); name; name = Str_Tokenize(NULL, " \t", &save)) {
    if (G_Ai_FindRoster(name) == entry) {
      return true;
    }
  }

  return false;
}

/**
 * @brief Warns of each name in the level's `ai` key that the roster does not have.
 */
void G_Ai_CheckLevelRoster(void) {

  char names[MAX_STRING_CHARS];
  Str_Copy(names, gameLevel.ai, sizeof(names));

  char *save;
  for (char *name = Str_Tokenize(names, " \t", &save); name; name = Str_Tokenize(NULL, " \t", &save)) {
    if (!G_Ai_FindRoster(name)) {
      G_Warn("%s names AI player \"%s\", which %s does not have\n", gameLevel.name, name,
             AI_ROSTER_FILE);
    }
  }
}

/**
 * @brief Prints the name and traits of each roster entry.
 */
void G_Ai_PrintRoster(void) {

  if (aiRosterCount == 0) {
    gi.Print("No AI roster is loaded: see %s\n", AI_ROSTER_FILE);
    return;
  }

  gi.Print("  name         skill  aggression  awareness\n");

  uint32_t grouped = 0;

  for (uint32_t i = 0; i < aiRosterCount; i++) {
    const GameAiRoster *entry = &aiRoster[i];
    if (*entry->group) {
      grouped++;
      continue;
    }
    gi.Print("  %-12s %.2f   %.2f        %.2f\n", entry->name, entry->skill, entry->aggression, entry->awareness);
  }

  if (grouped) {
    gi.Print("and %u of groups, which join only when they are asked for\n", grouped);
  }
}

/**
 * @brief Initializes the AI name prefix and skill cap console variables, and loads the roster.
 */
void G_Ai_InitSkins(void) {
  g_aiNamePrefix = gi.AddCvar("g_aiNamePrefix", DEFAULT_AI_NAME_PREFIX, 0, "The prefix of the AI players' names. "
                              "In team play its red takes the color of the AI player's team.");
  g_aiMaxSkill = gi.AddCvar("g_aiMaxSkill", "1", 0, "The highest skill, from 0 to 1, of the AI "
                            "players that join, for a server that is friendly to new players. "
                            "Practice matches ignore it.");
  G_Ai_LoadRoster();
  G_Ai_ShuffleRoster();
}

/**
 * @brief Shuts down AI skin and name resources. `G_Ai_Shutdown` frees the roster with the rest of
 * `MEM_TAG_AI`.
 */
void G_Ai_ShutdownSkins(void) {
  aiRoster = NULL;
  aiRosterOrder = NULL;
  aiRosterCount = 0;
}
