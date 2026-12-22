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

#include "qstring.h"

/**
 * @see qstring.h
 */
size_t Str_Copy(char *dst, const char *src, size_t size) {

	if (!src) {
		if (size) {
			dst[0] = '\0';
		}
		return 0;
	}

	const size_t srcLen = strlen(src);

	if (size) {
		const size_t copy = srcLen < size - 1 ? srcLen : size - 1;
		memcpy(dst, src, copy);
		dst[copy] = '\0';
	}

	return srcLen;
}

/**
 * @see qstring.h
 */
size_t Str_Append(char *dst, const char *src, size_t size) {

	if (!src) {
		return strlen(dst);
	}

	const size_t dstLen = strlen(dst);
	const size_t srcLen = strlen(src);

	if (dstLen < size) {
		const size_t copy = srcLen < size - dstLen - 1 ? srcLen : size - dstLen - 1;
		memcpy(dst + dstLen, src, copy);
		dst[dstLen + copy] = '\0';
	}

	return dstLen + srcLen;
}

/**
 * @see qstring.h
 */
int32_t Str_CaseCompare(const char *a, const char *b) {

	if (a == b) {
		return 0;
	}
	if (!a) {
		return -1;
	}
	if (!b) {
		return 1;
	}

	while (*a && *b) {
		const int32_t d = tolower((unsigned char) *a) - tolower((unsigned char) *b);
		if (d) {
			return d;
		}
		a++;
		b++;
	}

	return tolower((unsigned char) *a) - tolower((unsigned char) *b);
}

/**
 * @see qstring.h
 */
const char *Str_ParseKeyModifiers(const char *name, int32_t *mods) {

	static const struct {
		const char *name;
		int32_t mod;
	} names[] = {
		{ "shift", KEY_MOD_SHIFT },
		{ "ctrl", KEY_MOD_CTRL },
		{ "alt", KEY_MOD_ALT }
	};

	*mods = 0;

	while (true) {
		const char *plus = strchr(name, '+');
		if (!plus || plus == name) {
			break;
		}

		int32_t mod = 0;
		for (size_t i = 0; i < sizeof(names) / sizeof(names[0]); i++) {
			const size_t len = strlen(names[i].name);
			if (plus - name == (ptrdiff_t) len && !Str_CaseCompareN(name, names[i].name, len)) {
				mod = names[i].mod;
			}
		}

		if (!mod) {
			break;
		}

		*mods |= mod;
		name = plus + 1;
	}

	return name;
}

/**
 * @see qstring.h
 */
void Str_FormatKeyModifiers(int32_t mods, char *out, size_t size) {

	out[0] = '\0';

	if (mods & KEY_MOD_CTRL) {
		Str_Append(out, "ctrl+", size);
	}
	if (mods & KEY_MOD_ALT) {
		Str_Append(out, "alt+", size);
	}
	if (mods & KEY_MOD_SHIFT) {
		Str_Append(out, "shift+", size);
	}
}

/**
 * @see qstring.h
 */
int32_t Str_CaseCompareN(const char *a, const char *b, size_t n) {

	if (a == b || n == 0) {
		return 0;
	}
	if (!a) {
		return -1;
	}
	if (!b) {
		return 1;
	}

	while (n-- && *a && *b) {
		const int32_t d = tolower((unsigned char) *a) - tolower((unsigned char) *b);
		if (d) {
			return d;
		}
		a++;
		b++;
		if (!n) {
			return 0;
		}
	}

	return n ? tolower((unsigned char) *a) - tolower((unsigned char) *b) : 0;
}

/**
 * @see qstring.h
 */
char *Str_Duplicate(const char *s) {

	if (!s) {
		return NULL;
	}

	const size_t len = strlen(s) + 1;
	char *dup = malloc(len);
	if (dup) {
		memcpy(dup, s, len);
	}
	return dup;
}

/**
 * @see qstring.h
 */
char *Str_DuplicateN(const char *s, size_t n) {

	if (!s) {
		return NULL;
	}

	size_t len = 0;
	while (len < n && s[len]) {
		len++;
	}

	char *dup = malloc(len + 1);
	if (dup) {
		memcpy(dup, s, len);
		dup[len] = '\0';
	}
	return dup;
}

/**
 * @see qstring.h
 */
char *Str_Tokenize(char *s, const char *delim, char **savePtr) {
#if defined(_MSC_VER)
	return strtok_s(s, delim, savePtr);
#else
	return strtok_r(s, delim, savePtr);
#endif
}

/**
 * @see qstring.h
 */
void Str_Lower(const char *in, char *out) {

	if (in) {
		while (*in) {
			*out++ = (char) tolower((unsigned char) *in++);
		}
	}
	*out = '\0';
}

/**
 * @see qstring.h
 */
void Str_Trim(const char *in, char *out) {

	if (!in) {
		*out = '\0';
		return;
	}

	while (*in == ' ' || *in == '\t' || *in == '\r' || *in == '\n') {
		in++;
	}

	const char *end = in + strlen(in);
	while (end > in && (*(end - 1) == ' ' || *(end - 1) == '\t' || *(end - 1) == '\r' || *(end - 1) == '\n')) {
		end--;
	}

	const size_t len = (size_t)(end - in);
	memmove(out, in, len);
	out[len] = '\0';
}

/**
 * @see qstring.h
 */
void Str_StripColors(const char *in, char *out) {

	while (*in) {
		if (Str_IsColor(in)) {
			in += 2;
			continue;
		}
		*out++ = *in++;
	}
	*out = '\0';
}

/**
 * @see qstring.h
 */
size_t Str_ColorLength(const char *s) {

	size_t len = 0;

	while (s && *s) {
		if (Str_IsColor(s)) {
			s += 2;
			continue;
		}
		s++;
		len++;
	}

	return len;
}

/**
 * @see qstring.h
 */
int32_t Str_ColorCompare(const char *s1, const char *s2) {

	char a[Str_Length(s1) + 1], b[Str_Length(s2) + 1];

	Str_StripColors(s1 ? s1 : "", a);
	Str_StripColors(s2 ? s2 : "", b);

	return Str_CaseCompare(a, b);
}

/**
 * @see qstring.h
 */
int32_t Str_FirstColor(const char *s) {

	const char *c = s;
	while (c && *c) {
		if (Str_IsColor(c)) {
			return *(c + 1) - '0';
		}
		c++;
	}

	return ESC_COLOR_DEFAULT;
}

/**
 * @see qstring.h
 */
int32_t Str_LastColor(const char *s) {

	if (s) {
		const char *c = s + strlen(s) - 1;
		while (c > s) {
			if (Str_IsColor(c)) {
				return *(c + 1) - '0';
			}
			c--;
		}
	}

	return ESC_COLOR_DEFAULT;
}
