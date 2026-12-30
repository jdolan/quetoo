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

#include <ctype.h>

#include "shared.h"

/**
 * @brief Handles wildcard suffixes for GlobMatch.
 */
static bool GlobMatchStar(const char *pattern, const char *text, const GlobFlags flags) {
  const char *p = pattern, *t = text;
  register char c, c1;

  while ((c = *p++) == '?' || c == '*')
    if (c == '?' && *t++ == '\0') {
      return false;
    }

  if (c == '\0') {
    return true;
  }

  if (c == '\\') {
    c1 = *p;
  } else {
    c1 = c;
  }

  while (true) {
    if ((c == '[' || *t == c1) && GlobMatch(p - 1, t, flags)) {
      return true;
    }
    if (*t++ == '\0') {
      return false;
    }
  }

  return false;
}

/**
 * @brief Matches the pattern against specified text, returning true if the pattern
 * matches, false otherwise.
 *
 * A match means the entire string TEXT is used up in matching.
 *
 * In the pattern string, `*` matches any sequence of characters,
 * `?` matches any character, [SET] matches any character in the specified set,
 * [!SET] matches any character not in the specified set.
 *
 * A set is composed of characters or ranges; a range looks like
 * character hyphen character(as in 0-9 or A-Z).
 * `[0-9a-zA-Z_]` is the set of characters allowed in C identifiers.
 * Any other character in the pattern must be matched exactly.
 *
 * To suppress the special syntactic significance of any of []`*?!-\`,
 * and match the character exactly, precede it with a `\`.
 */
bool GlobMatch(const char *pattern, const char *text, const GlobFlags flags) {
  const char *p = pattern, *t = text;
  register char c;

  if (!p || !t) {
    return false;
  }

  while ((c = *p++) != '\0')
    switch (c) {
      case '?':
        if (*t == '\0') {
          return 0;
        } else {
          ++t;
        }
        break;

      case '\\':
        if (*p++ != *t++) {
          return 0;
        }
        break;

      case '*':
        return GlobMatchStar(p, t, flags);

      case '[': {
          register char c1 = *t++;
          int32_t invert;

          if (!c1) {
            return 0;
          }

          invert = ((*p == '!') || (*p == '^'));
          if (invert) {
            p++;
          }

          c = *p++;
          while (true) {
            register char cstart = c, cend = c;

            if (c == '\\') {
              cstart = *p++;
              cend = cstart;
            }
            if (c == '\0') {
              return 0;
            }

            c = *p++;
            if (c == '-' && *p != ']') {
              cend = *p++;
              if (cend == '\\') {
                cend = *p++;
              }
              if (cend == '\0') {
                return 0;
              }
              c = *p++;
            }
            if (c1 >= cstart && c1 <= cend) {
              goto match;
            }
            if (c == ']') {
              break;
            }
          }
          if (!invert) {
            return 0;
          }
          break;

match:
          /* Skip the rest of the [...] construct that already matched. */
          while (c != ']') {
            if (c == '\0') {
              return 0;
            }
            c = *p++;
            if (c == '\0') {
              return 0;
            } else if (c == '\\') {
              ++p;
            }
          }
          if (invert) {
            return 0;
          }
          break;
        }

      default:
        if (flags & GLOB_CASE_INSENSITIVE) {
          if (tolower(c) != tolower(*t++)) {
            return 0;
          }
        } else {
          if (c != *t++) {
            return 0;
          }
        }
        break;
    }

  return *t == '\0';
}

/**
 * @brief Returns the base name for the given file or path.
 */
const char *Basename(const char *path) {
  const char *last = path;
  while (*path) {
    if (*path == '/') {
      last = path + 1;
    }
    path++;
  }
  return last;
}

/**
 * @brief Returns the directory name for the given file or path name.
 */
void Dirname(const char *in, char *out) {
  char *c;

  if (!(c = Str_FindLastChar(in, '/'))) {
    strcpy(out, "./");
    return;
  }

  while (in <= c) {
    *out++ = *in++;
  }

  *out = '\0';
}

/**
 * @brief Removes any file extension(s) from the specified input string.
 */
void StripExtension(const char *in, char *out, size_t size) {

  if (size == 0) {
    return;
  }

  if (in) {
    // the path may come from a map or a server, and need not fit: it is cut short rather than
    // written past the end of out, which is often the caller's stack
    const size_t len = Mini((int32_t) Str_Length(in), (int32_t) size - 1);
    memmove(out, in, len);
    out[len] = '\0';

    char *ext = Str_FindLastChar(out, '.');
    if (ext) {
      *ext = '\0';
    }
  } else {
    *out = '\0';
  }
}


/**
 * @return True if `c` is an emoji escape sequence, false otherwise.
 */
bool StrIsEmoji(const char *c) {
  if (c) {
    if (*c == ESC_EMOJI) {
      c++;
      if (isalpha((unsigned char) *c)) {
        // strchr finds the terminator too, so it must be ruled out, or this walks past the end
        while (isalnum((unsigned char) *c) || (*c && Str_FindChar("_-", *c))) {
          c++;
        }
        if (*c == ESC_EMOJI) {
          return true;
        }
      }
    }
  }
  return false;
}

/**
 * @return A `Color` for the color specified escape sequence.
 */
Color ColorEsc(int32_t esc) {
  switch (esc) {
    case ESC_COLOR_BLACK:
      return COLOR_RGB_WHITE;
    case ESC_COLOR_RED:
      return COLOR_RGB_RED;
    case ESC_COLOR_GREEN:
      return COLOR_RGB_GREEN;
    case ESC_COLOR_YELLOW:
      return COLOR_RGB_YELLOW;
    case ESC_COLOR_BLUE:
      return COLOR_RGB_BLUE;
    case ESC_COLOR_MAGENTA:
      return COLOR_RGB_MAGENTA;
    case ESC_COLOR_CYAN:
      return COLOR_RGB_CYAN;
    case ESC_COLOR_WHITE:
      return COLOR_RGB_WHITE;
    case ESC_COLOR_ORANGE:
      return COLOR_RGB_ORANGE;
    case ESC_COLOR_GREY:
      return COLOR_RGB_GREY;
  }

  return COLOR_RGB_WHITE;
}

/**
 * @brief Extracts the emoji sequence at `in` to `out`, returning a pointer to the next character
 * after the emoji sequence.
 */
const char *EmojiEsc(const char *in, char *out, size_t outSize) {

  assert(*in == ESC_EMOJI);

  in++;

  for (size_t i = 0; i < outSize - 1; i++) {
    if (isalnum(*in) || Str_FindChar("_", *in)) {
      if (out) {
        *out++ = *in++;
      }
    } else {
      break;
    }
  }
  
  if (out) {
    *out = 0;
  }

  assert(*in == ESC_EMOJI);
  return in + 1;
}

/**
 * @brief A shorthand `snprintf` into a thread local buffer. Several buffers are
 * maintained per thread so that nested va()'s are safe within reasonable limits.
 * A returned string belongs to the calling thread and MUST NOT outlive it.
 */
char *va(const char *format, ...) {
  static _Thread_local char strings[8][MAX_STRING_CHARS];
  static _Thread_local int32_t index;

  char *string = strings[index++ % 8];

  va_list args;

  va_start(args, format);
  vsnprintf(string, MAX_STRING_CHARS, format, args);
  va_end(args);

  return string;
}

/**
 * @brief A convenience function for printing vectors.
 */
char *vtos(const Vec3 v) {
  static uint32_t index;
  static char str[8][MAX_QPATH];

  char *s = str[index++ % 8];
  Str_Format(s, MAX_QPATH, "(%4.2f %4.2f %4.2f)", v.x, v.y, v.z);

  return s;
}

ssize_t InfoString_Get(const char *s, const char *key, char *out, size_t outSize) {

  assert(s);
  assert(key);
  assert(out);
  assert(outSize);

  out[0] = '\0';

  const size_t keyLen = Str_Length(key);

  if (*s == '\\') {
    s++;
  }

  while (*s) {

    const char *k = s;
    while (*s && *s != '\\') {
      s++;
    }

    if (*s != '\\') { // a key with no value ends the string
      break;
    }

    const size_t len = (size_t) (s - k);
    s++;

    const char *v = s;
    while (*s && *s != '\\') {
      s++;
    }

    if (len == keyLen && !Str_CompareN(k, key, len)) {
      const size_t copy = Minz((size_t) (s - v), outSize - 1);
      memcpy(out, v, copy);
      out[copy] = '\0';
      return (ssize_t) copy;
    }

    if (*s == '\\') {
      s++;
    }
  }

  return -1;
}

/**
 * @brief Iterates the key-value pairs in an info string.
 * @return What follows the pair, or `NULL` if it is the last, whose `key` and `value` are set all the same.
 */
const char *InfoString_Next(const char *s, char *key, char *value) {

  assert(s);

  while (*s == '\\') {
    s++;
  }

  if (!*s) {
    return NULL;
  }

  const char *src;

  src = s;
  while (*s && *s != '\\') {
    s++;
  }

  // every caller's buffers are MAX_INFO_STRING_KEY and MAX_INFO_STRING_VALUE: a longer token is cut
  size_t keySize = (size_t) (s - src) + 1;
  if (keySize > MAX_INFO_STRING_KEY) {
    keySize = MAX_INFO_STRING_KEY;
  }
  Str_Copy(key, src, keySize);

  if (*s == '\\') {
    s++;
  }

  src = s;
  while (*s && *s != '\\') {
    s++;
  }

  size_t valueSize = (size_t) (s - src) + 1;
  if (valueSize > MAX_INFO_STRING_VALUE) {
    valueSize = MAX_INFO_STRING_VALUE;
  }
  Str_Copy(value, src, valueSize);

  if (*s == '\\') {
    s++;
  }

  while (*s == '\\') {
    s++;
  }

  return *s ? s : NULL;
}

/**
 * @brief Removes the key-value pair identified by `key` from the info string.
 * @return True if the key was found and removed, false otherwise.
 */
bool InfoString_Delete(char *s, const char *key) {

  if (Str_Find(key, "\\")) {
    return false;
  }

  const size_t keyLen = Str_Length(key);
  bool deleted = false;

  char *p = s;
  while (*p) {
    char *start = p;

    if (*p == '\\') {
      p++;
    }

    const char *k = p;
    while (*p && *p != '\\') {
      p++;
    }

    const size_t len = p - k;

    if (*p == '\\') {
      p++;
    }

    while (*p && *p != '\\') {
      p++;
    }

    // every pair with this key goes, so that a duplicate can not outlive the first
    if (len == keyLen && !strncmp(k, key, len)) {
      memmove(start, p, Str_Length(p) + 1);
      p = start;
      deleted = true;
    }
  }

  return deleted;
}

/**
 * @brief Returns true if the specified info string appears valid, false otherwise.
 */
bool InfoString_Validate(const char *s) {
  if (!s || !*s) {
    return false;
  }
  if (Str_Find(s, "\"")) {
    return false;
  }
  return true;
}

/**
 * @brief Inserts or updates the key-value pair in the info string.
 * @return True on success, false if the key or value contains invalid characters or exceeds length limits.
 */
bool InfoString_Set(char *s, const char *key, const char *value) {
  char newi[MAX_INFO_STRING_STRING * 16], *v;

  if (!Str_Length(key)) {
    return false;
  }

  if (Str_Find(key, "\\") || Str_Find(value, "\\")) {
    return false;
  }

  if (Str_Find(key, ";")) {
    return false;
  }

  if (Str_Find(key, "\"") || Str_Find(value, "\"")) {
    return false;
  }

  if (Str_Length(key) > MAX_INFO_STRING_KEY - 1 || Str_Length(value) > MAX_INFO_STRING_VALUE - 1) {
    return false;
  }

  InfoString_Delete(s, key);

  if (Str_Length(s)) {
    Str_Format(newi, sizeof(newi), "\\%s\\%s", key, value ?: "");
  } else {
    Str_Format(newi, sizeof(newi), "%s\\%s", key, value ?: "");
  }

  if (Str_Length(newi) + Str_Length(s) >= MAX_INFO_STRING_STRING) { // room for the terminator
    return false;
  }

  // only copy ascii values
  s += Str_Length(s);
  v = newi;
  while (*v) {
    char c = *v++;
    c &= 127; // strip high bits
    if (c >= 32 && c < 127) {
      *s++ = c;
    }
  }
  *s = '\0';

  return true;
}
