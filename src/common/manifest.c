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

#include "manifest.h"
#include "shared/md5.h"

/**
 * @brief Computes the `MD5` hex digest of the given data.
 */
void Manifest_HashData(const void *data, size_t len, char *hex, size_t hexSize) {

	Md5Context ctx;
	uint8_t digest[16];

	Md5_Init(&ctx);
	Md5_Update(&ctx, data, len);
	Md5_Finalize(&ctx, digest);

	for (int i = 0; i < 16 && (size_t)(i * 2 + 3) <= hexSize; i++) {
		Str_Format(hex + i * 2, 3, "%02x", digest[i]);
	}
}

/**
 * @brief Computes the `MD5` hex digest of the file at `path`.
 * @return True on success, false if the file could not be read.
 * @details Both sides of the wire hash the same way, so that the server can
 * advertise what it loaded and the client can prove it loaded the same thing.
 */
bool Manifest_HashFile(const char *path, char *hex, size_t hexSize) {

	void *data = NULL;
	const int64_t len = Fs_Load(path, &data);
	if (len <= 0 || !data) {
		if (data) {
			Fs_Free(data);
		}
		return false;
	}

	Manifest_HashData(data, len, hex, hexSize);
	Fs_Free(data);

	return true;
}

/**
 * @brief Allocates an empty manifest table.
 */
HashTable *Manifest_Alloc(void) {
	HashTable *manifest = $(alloc(HashTable), init, HashTableHashStr, HashTableEqualStr);
	manifest->destroyValue = Mem_Free;
	return manifest;
}

/**
 * @brief Inserts an entry into a manifest table, computing the `MD5` checksum of the given data.
 */
void Manifest_AddEntry(HashTable *manifest, const char *path, const void *data, size_t len) {

	assert(manifest);
	assert(path);
	assert(data);
	assert(len > 0);

	ManifestEntry *entry = Mem_Malloc(sizeof(*entry));
	Str_Copy(entry->path, path, sizeof(entry->path));
	entry->size = (int64_t) len;
	Manifest_HashData(data, len, entry->hash, sizeof(entry->hash));

	$(manifest, set, entry->path, entry);
}

/**
 * @brief Verifies a manifest entry against the local file on disk.
 */
bool Manifest_CheckEntry(const ManifestEntry *entry) {

	assert(entry);

	void *data = NULL;
	const int64_t len = Fs_Load(entry->path, &data);
	if (len <= 0 || !data) {
		if (data) {
			Fs_Free(data);
		}
		return false;
	}

	char hash[sizeof(entry->hash)];
	Manifest_HashData(data, len, hash, sizeof(hash));
	Fs_Free(data);

	return !Str_Compare(entry->hash, hash);
}

/**
 * @brief Comparator for sorting manifest keys alphabetically.
 */
static int Manifest_KeyCmp(const void *a, const void *b) {
	return Str_Compare(*(const char **) a, *(const char **) b);
}

typedef struct {
	const char **keys;
	size_t count;
} ManifestKeys;

/**
 * @brief HashTableEnumerator callback that collects keys.
 */
static void Manifest_CollectKey(const HashTable *table, ident key, ident value, ident data) {
	ManifestKeys *collector = data;
	collector->keys[collector->count++] = key;
}

/**
 * @return The keys of `manifest`, sorted by path, which the caller must `Mem_Free`.
 */
static const char **Manifest_SortedKeys(HashTable *manifest) {

	const char **keys = Mem_Malloc(manifest->count * sizeof(char *));
	ManifestKeys collector = { .keys = keys };

	$(manifest, enumerate, Manifest_CollectKey, &collector);
	qsort(keys, manifest->count, sizeof(char *), Manifest_KeyCmp);

	return keys;
}

/**
 * @brief Writes a manifest table to a file, sorted by path.
 */
int32_t Manifest_Write(const char *path, HashTable *manifest) {

	File *file = Fs_OpenWrite(path);
	if (!file) {
		Com_Warn("Failed to open %s for writing\n", path);
		return -1;
	}

	const char **keys = Manifest_SortedKeys(manifest);

	for (size_t k = 0; k < manifest->count; k++) {
		const ManifestEntry *entry = $(manifest, get, (void *) keys[k]);
		Fs_Print(file, "%s %" PRId64 " %s\n", entry->hash, entry->size, entry->path);
	}

	Mem_Free(keys);
	Fs_Close(file);

	return (int32_t) manifest->count;
}

/**
 * @brief Writes a manifest table to a file on the real filesystem, sorted by path.
 */
int32_t Manifest_WriteFile(const char *path, HashTable *manifest) {

	FILE *file = fopen(path, "wb");
	if (!file) {
		Com_Warn("Failed to open %s for writing\n", path);
		return -1;
	}

	const char **keys = Manifest_SortedKeys(manifest);

	for (size_t k = 0; k < manifest->count; k++) {
		const ManifestEntry *entry = $(manifest, get, (void *) keys[k]);
		fprintf(file, "%s %" PRId64 " %s\n", entry->hash, entry->size, entry->path);
	}

	Mem_Free(keys);
	fclose(file);

	return (int32_t) manifest->count;
}

/**
 * @brief Parses a manifest from an in-memory buffer.
 */
HashTable *Manifest_Parse(const char *data, size_t len) {

	HashTable *manifest = Manifest_Alloc();

	if (!data || len == 0) {
		return manifest;
	}

	// Work on a mutable copy so we can tokenize in-place (`data` is not
	// guaranteed to be null-terminated; buffers from Net_HttpGet are exactly
	// `len` bytes).
	char *buf = Mem_Malloc(len + 1);
	memcpy(buf, data, len);
	buf[len] = '\0';

	char *saveptr = NULL;
	char *line = Str_Tokenize(buf, "\n", &saveptr);
	while (line) {

		// Trim trailing whitespace
		char *end = line + Str_Length(line);
		while (end > line && (*end == '\0' || *end == '\r' || *end == ' ' || *end == '\t')) {
			*end-- = '\0';
		}

		if (*line == '\0') {
			line = Str_Tokenize(NULL, "\n", &saveptr);
			continue;
		}

		char *space1 = Str_FindChar(line, ' ');
		if (!space1) {
			Com_Warn("Malformed manifest line: %s\n", line);
			line = Str_Tokenize(NULL, "\n", &saveptr);
			continue;
		}
		*space1 = '\0';

		char *space2 = Str_FindChar(space1 + 1, ' ');
		if (!space2) {
			Com_Warn("Malformed manifest line: %s\n", line);
			line = Str_Tokenize(NULL, "\n", &saveptr);
			continue;
		}
		*space2 = '\0';

		ManifestEntry *entry = Mem_Malloc(sizeof(*entry));
		Str_Copy(entry->hash, line, sizeof(entry->hash));
		entry->size = (int64_t) strtoll(space1 + 1, NULL, 10);
		Str_Copy(entry->path, space2 + 1, sizeof(entry->path));

		$(manifest, set, entry->path, entry);

		line = Str_Tokenize(NULL, "\n", &saveptr);
	}

	Mem_Free(buf);
	return manifest;
}

/**
 * @brief Reads a manifest file into a table.
 */
HashTable *Manifest_Read(const char *path) {

	void *data = NULL;
	const int64_t len = Fs_Load(path, &data);
	if (len <= 0 || !data) {
		return NULL;
	}

	HashTable *manifest = Manifest_Parse((const char *) data, (size_t) len);
	Fs_Free(data);

	return manifest;
}

/**
 * @brief Frees a manifest table and all its entries.
 */
void Manifest_Free(HashTable *manifest) {
	if (manifest) {
		release(manifest);
	}
}
