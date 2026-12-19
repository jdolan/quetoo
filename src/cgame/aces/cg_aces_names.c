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

#include "cg_aces_names.h"

/**
 * @return The first character at or after `c` that reads, past any color escapes.
 */
static const char *Cg_TintNames_reads(const char *c) {

  while (Str_IsColor(c)) {
    c += 2;
  }

  return c;
}

/**
 * @return True if the character is of a word: a letter or a digit.
 */
static bool Cg_TintNames_word(char c) {
  return isalnum((unsigned char) c);
}

/**
 * @return The length of the icon, such as `:explosive:`, at `c`, or 0 if there is none.
 */
static size_t Cg_TintNames_icon(const char *c) {

  if (c[0] != ESC_EMOJI || !isalpha((unsigned char) c[1])) {
    return 0;
  }

  const char *e = c + 2;
  while (isalnum((unsigned char) *e) || *e == '_' || *e == '-') {
    e++;
  }

  return *e == ESC_EMOJI ? (size_t) (e + 1 - c) : 0;
}

/**
 * @return The last character of the name that reads, or `'\0'` for a name that does not.
 */
static char Cg_TintNames_last(const char *name) {

  char last = '\0';

  for (const char *c = Cg_TintNames_reads(name); *c; c = Cg_TintNames_reads(c + 1)) {
    last = *c;
  }

  return last;
}

/**
 * @return Past the name's last character in the text, if the text reads as the name from `c`, a
 * character that reads, whatever colors either spells it in; else `NULL`.
 */
static const char *Cg_TintNames_match(const char *c, const char *name) {

  for (const char *n = Cg_TintNames_reads(name); *n; n = Cg_TintNames_reads(n + 1)) {
    c = Cg_TintNames_reads(c);
    if (*c != *n) {
      return NULL;
    }
    c++;
  }

  return c;
}

/**
 * @brief Writes the characters at the end of the output, if they fit, with the output's terminator.
 * @return False if they do not fit, and nothing was written.
 */
static bool Cg_TintNames_write(char *out, size_t size, size_t *length, const char *chars, size_t count) {

  if (*length + count >= size) {
    return false;
  }

  memcpy(out + *length, chars, count);
  *length += count;
  out[*length] = '\0';

  return true;
}

/**
 * @brief Writes the color escape at the end of the output, if it fits.
 * @return False if it does not fit.
 */
static bool Cg_TintNames_writeColor(char *out, size_t size, size_t *length, int32_t color) {

  const char escape[] = { ESC_COLOR, (char) ('0' + color) };
  return Cg_TintNames_write(out, size, length, escape, sizeof(escape));
}

/**
 * @return The color that the output is drawn in at its end, by the last of its color escapes, or `-1` if
 * it has none.
 */
static int32_t Cg_TintNames_color(const char *out, size_t length) {

  int32_t color = -1;

  for (size_t i = 0; i + 1 < length; i++) {
    if (Str_IsColor(out + i)) {
      color = out[i + 1] - '0';
      i++;
    }
  }

  return color;
}

/**
 * @see cg_aces_names.h
 */
void Cg_TintNames(const char *text, const CGameNameTint *names, size_t count, char *out, size_t size) {

  assert(text != out);

  if (size == 0) {
    return;
  }

  *out = '\0';

  size_t length = 0;

  // the last character that read, by which a name is told from a word that it is within
  char before = '\0';

  const char *c = text;
  while (*c) {

    if (Str_IsColor(c)) {
      if (!Cg_TintNames_write(out, size, &length, c, 2)) {
        return;
      }
      c += 2;
      continue;
    }

    const size_t icon = Cg_TintNames_icon(c);
    if (icon) {
      if (!Cg_TintNames_write(out, size, &length, c, icon)) {
        return;
      }
      before = ESC_EMOJI;
      c += icon;
      continue;
    }

    // the longest name that reads from here, apart from the words about it
    const CGameNameTint *found = NULL;
    const char *end = NULL;
    size_t longest = 0;

    for (size_t i = 0; i < count; i++) {
      const char *name = names[i].name;
      if (!name) {
        continue;
      }

      // most names are told from the text by their first character, which an empty name lacks
      const char first = *Cg_TintNames_reads(name);
      if (first != *c || (Cg_TintNames_word(first) && Cg_TintNames_word(before))) {
        continue;
      }

      const char *e = Cg_TintNames_match(c, name);
      if (!e) {
        continue;
      }

      if (Cg_TintNames_word(Cg_TintNames_last(name)) && Cg_TintNames_word(*Cg_TintNames_reads(e))) {
        continue;
      }

      const size_t n = Str_ColorLength(name);
      if (n > longest) {
        found = &names[i];
        end = e;
        longest = n;
      }
    }

    if (!found) {
      if (!Cg_TintNames_write(out, size, &length, c, 1)) {
        return;
      }
      before = *c;
      c++;
      continue;
    }

    // the escapes that open the name are its own, and are taken back, and those before them the text's
    const char *name = found->name;
    const size_t opening = (size_t) (Cg_TintNames_reads(name) - name);

    if (opening && length >= opening && !memcmp(out + length - opening, name, opening)) {
      length -= opening;
      out[length] = '\0';
    }

    // the name is written whole, in its color, or not at all
    const bool tinted = found->color >= 0;
    if (length + longest + (tinted ? 4 : 0) >= size) {
      return;
    }

    const int32_t color = Cg_TintNames_color(out, length);

    if (tinted) {
      Cg_TintNames_writeColor(out, size, &length, found->color);
    }

    for (const char *n = Cg_TintNames_reads(name); *n; n = Cg_TintNames_reads(n + 1)) {
      Cg_TintNames_write(out, size, &length, n, 1);
      before = *n;
    }

    // the text takes its color again; or, where it had none of its own yet, the default
    if (tinted) {
      Cg_TintNames_writeColor(out, size, &length, color >= 0 ? color : ESC_COLOR_DEFAULT);
    }

    c = end;
  }
}
