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

#include "common.h"
#include "material.h"

/**
 * @brief Free the specified material.
 */
void Material_Free(Material *material) {
  Mem_Free(material);
}

/**
 * @brief Just a tuple for string-int
 */
typedef struct {
  const char *keyword;
  union {
    const int32_t flag;
    const int32_t enumVal;
  };
} MaterialHint;

/**
 * @brief Content flags
 */
static MaterialHint contentsHints[] = {
  { .keyword = "solid", .flag = CONTENTS_SOLID },
  { .keyword = "window", .flag = CONTENTS_WINDOW },
  { .keyword = "decoration", .flag = CONTENTS_DECORATION },
  { .keyword = "lava", .flag = CONTENTS_LAVA },
  { .keyword = "slime", .flag = CONTENTS_SLIME },
  { .keyword = "water", .flag = CONTENTS_WATER },
  { .keyword = "mist", .flag = CONTENTS_MIST },
  { .keyword = "detail", .flag = CONTENTS_DETAIL },
  { .keyword = "ladder", .flag = CONTENTS_LADDER }
};

/**
 * @brief Parses a contents flag string into a contents bitmask.
 */
static int32_t Material_ParseContents(const char *c) {

  int32_t contents = 0;

  for (MaterialHint *hint = contentsHints; hint < contentsHints + lengthof(contentsHints); hint++) {
    if (Str_Find(c, hint->keyword)) {
      contents |= hint->flag;
    }
  }

  return contents;
}

/**
 * @brief Serializes a contents bitmask to a space-separated keyword string.
 */
static char *Material_UnparseContents(int32_t contents) {
  static char s[MAX_STRING_CHARS];
  *s = '\0';

  for (MaterialHint *hint = contentsHints; hint < contentsHints + lengthof(contentsHints); hint++) {
    if (contents & hint->flag) {
      Str_Append(s, va("%s ", hint->keyword), sizeof(s));
    }
  }

  {size_t _l = Str_Length(s); while (_l > 0 && isspace((unsigned char) s[_l-1])) s[--_l] = 0; return s;}
}

/**
 * @brief Surface flags
 */
static MaterialHint surfaceHints[] = {
  { .keyword = "slick", .flag = SURF_SLICK },
  { .keyword = "sky", .flag = SURF_SKY },
  { .keyword = "liquid", .flag = SURF_LIQUID },
  { .keyword = "blend_33", .flag = SURF_BLEND_33 },
  { .keyword = "blend_66", .flag = SURF_BLEND_66 },
  { .keyword = "blend_100", .flag = SURF_BLEND_100 },
  { .keyword = "no_draw", .flag = SURF_NO_DRAW },
  { .keyword = "hint", .flag = SURF_HINT },
  { .keyword = "skip", .flag = SURF_SKIP },
  { .keyword = "alpha_test", .flag = SURF_ALPHA_TEST },
  { .keyword = "phong", .flag = SURF_PHONG },
  { .keyword = "material", .flag = SURF_MATERIAL },
  { .keyword = "portal", .flag = SURF_PORTAL },
  { .keyword = "reflect", .flag = SURF_REFLECT },
  { .keyword = "lod", .flag = SURF_LOD },
};

/**
 * @brief Parses a surface flag string into a surface bitmask.
 */
static int32_t Material_ParseSurface(const char *c) {

  int32_t surface = 0;

  for (MaterialHint *hint = surfaceHints; hint < surfaceHints + lengthof(surfaceHints); hint++) {
    if (Str_Find(c, hint->keyword)) {
      surface |= hint->flag;
    }
  }

  return surface;
}

/**
 * @brief Serializes a surface bitmask to a space-separated keyword string.
 */
static char *Material_UnparseSurface(int32_t surface) {
  static char s[MAX_STRING_CHARS];
  *s = '\0';

  for (MaterialHint *list = surfaceHints; list < surfaceHints + lengthof(surfaceHints); list++) {
    if (surface & list->flag) {
      Str_Append(s, va("%s ", list->keyword), sizeof(s));
    }
  }

  {size_t _l = Str_Length(s); while (_l > 0 && isspace((unsigned char) s[_l-1])) s[--_l] = 0; return s;}
}

/**
 * @brief Blend consts
 */
static MaterialHint blendConstList[] = {
  { .keyword = "one", .enumVal = BLEND_ONE },
  { .keyword = "zero", .enumVal = BLEND_ZERO },
  { .keyword = "src_alpha", .enumVal = BLEND_SRC_ALPHA },
  { .keyword = "one_minus_src_alpha", .enumVal = BLEND_ONE_MINUS_SRC_ALPHA },
  { .keyword = "src_color", .enumVal = BLEND_SRC_COLOR },
  { .keyword = "dst_color", .enumVal = BLEND_DST_COLOR },
  { .keyword = "one_minus_src_color", .enumVal = BLEND_ONE_MINUS_SRC_COLOR }
};

/**
 * @brief Returns the blend factor for the given keyword string.
 */
static inline MaterialBlend Material_BlendConstByName(const char *c) {

  for (MaterialHint *list = blendConstList; list < blendConstList + lengthof(blendConstList); list++) {
    if (!Str_Compare(c, list->keyword)) {
      return (MaterialBlend) list->enumVal;
    }
  }

  Com_Warn("Failed to resolve: %s\n", c);
  return BLEND_INVALID;
}

/**
 * @brief Returns the keyword string for the given blend factor.
 */
static inline const char *Material_BlendNameByConst(const MaterialBlend c) {

  for (MaterialHint *list = blendConstList; list < blendConstList + lengthof(blendConstList); list++) {
    if (c == (MaterialBlend) list->enumVal) {
      return list->keyword;
    }
  }

  Com_Warn("Failed to resolve: %d\n", c);
  return "invalid";
}

/**
 * @brief Emits a parse warning with file position for the given material.
 */
static void Material_Warn(const Material *m, const Parser *parser, const char *message) {
  Com_Warn("%s: Syntax error (Ln %u Col %u)\n", m->path, parser->position.row + 1, parser->position.col);

  if (message) {
    Com_Warn("  %s\n", message);
  }
}

/**
 * @brief Applies the implied flags and defaults of a stage after its keywords are set.
 */
void Material_FinalizeStage(MaterialStage *s) {

  if (s->flags & (STAGE_TEXTURE | STAGE_SHELL | STAGE_MASK_SUBVIEW | STAGE_ENVMAP_SKY)) {
    s->flags |= STAGE_DRAW;

    if (s->flags & (STAGE_TERRAIN | STAGE_DIRTMAP)) {
      s->flags |= STAGE_LIGHTING;
    }

    // a detail stage is the ground's own surface, and takes the light, shadow and fog that the ground
    // under it does, or its pale gravel would glow over the lit land
    if ((s->flags & STAGE_DETAIL) && !(s->flags & STAGE_LIGHTING)) {
      s->flags |= STAGE_LIGHTING;
      s->lighting.intensity = 1.f;
    }

    if (s->flags & STAGE_ENVMAP) {
      s->flags |= STAGE_LIGHTING_FLAT;
      s->lighting.mode = STAGE_LIGHTING_MODE_FLAT;
    }
  }

  if (s->blend.src == BLEND_INVALID) {
    s->blend.src = BLEND_SRC_ALPHA;
  }

  if (s->blend.dest == BLEND_INVALID) {
    s->blend.dest = BLEND_ONE_MINUS_SRC_ALPHA;
  }

  if (s->flags & STAGE_ENVMAP) {
    s->envmap.amount = s->envmap.amount ?: STAGE_ENVMAP_AMOUNT;
  }

  if (s->flags & STAGE_LIGHT) {
    s->light.radius = s->light.radius ?: STAGE_LIGHT_RADIUS;
    s->light.intensity = s->light.intensity ?: STAGE_LIGHT_INTENSITY;
  }
}

/**
 * @brief Recomputes the material's aggregate stage flags from its stages.
 */
void Material_ResolveStageFlags(Material *m) {

  m->stageFlags = STAGE_NONE;

  for (const MaterialStage *s = m->stages; s; s = s->next) {
    m->stageFlags |= s->flags;
  }
}

/**
 * @brief Returns the first `STAGE_LIGHT` stage of the material, or `NULL`.
 */
MaterialStage *Material_LightStage(const Material *m) {

  if (m && (m->stageFlags & STAGE_LIGHT)) {
    for (MaterialStage *s = m->stages; s; s = s->next) {
      if (s->flags & STAGE_LIGHT) {
        return s;
      }
    }
  }

  return NULL;
}

/**
 * @brief Parses a stage block from the material parser into the given stage.
 */
static bool Material_ParseStage(Material *m, MaterialStage *s, Parser *parser) {
  char token[MAX_TOKEN_CHARS];

  while (true) {

    if (!Parse_Token(parser, PARSE_DEFAULT, token, sizeof(token))) {
      break;
    }

    if (!Str_Compare(token, "texture")) {

      if (!Parse_Token(parser, PARSE_NO_WRAP, s->asset.name, sizeof(s->asset.name))) {
        Material_Warn(m, parser, "Missing texture name");
        continue;
      }

      s->flags |= STAGE_TEXTURE;
      continue;
    }

    if (!Str_Compare(token, "portal")) {
      s->flags |= STAGE_PORTAL;
      continue;
    }

    if (!Str_Compare(token, "reflect")) {
      s->flags |= STAGE_REFLECT;
      continue;
    }

    if (!Str_Compare(token, "blend")) {

      if (!Parse_Token(parser, PARSE_NO_WRAP, token, sizeof(token))) {
        Material_Warn(m, parser, "Missing blend src");
        continue;
      }

      s->blend.src = Material_BlendConstByName(token);

      if (s->blend.src == BLEND_INVALID) {
        Material_Warn(m, parser, "Invalid blend src");
      }

      if (!Parse_Token(parser, PARSE_NO_WRAP, token, sizeof(token))) {
        Material_Warn(m, parser, "Missing blend dest");
        continue;
      }

      s->blend.dest = Material_BlendConstByName(token);

      if (s->blend.dest == BLEND_INVALID) {
        Material_Warn(m, parser, "Invalid blend dest");
      }

      s->flags |= STAGE_BLEND;
      continue;
    }

    if (!Str_Compare(token, "color")) {

      const size_t count = Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, s->color.rgba, 4);
      if (count != 4) {
        if (count == 3) {
          s->color.a = 1.f;
        } else {
          Material_Warn(m, parser, "Missing color values");
          continue;
        }
      }

      for (int32_t i = 0; i < 4; i++) {
        if (s->color.rgba[i] < 0.0f) {
          Material_Warn(m, parser, "Invalid value for color");
        }
      }

      s->flags |= STAGE_COLOR;
      continue;
    }

    if (!Str_Compare(token, "pulse")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->pulse.hz, 1) != 1) {
        Material_Warn(m, parser, "No value provided for pulse");
        continue;
      }

      if (s->pulse.hz == 0.0f) {
        Material_Warn(m, parser, "Frequency must not be zero");
      } else {
        s->flags |= STAGE_PULSE;
      }

      float drift;
      if (Parse_PeekPrimitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &drift, 1) == 1) {
        Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &drift, 1);
        Material_Warn(m, parser, "Pulse drift is no longer supported and is ignored");
      }

      continue;
    }

    if (!Str_Compare(token, "stretch")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->stretch.amplitude, 1) != 1) {
        Material_Warn(m, parser, "No value provided for amplitude");
        continue;
      }

      if (s->stretch.amplitude == 0.0f) {
        Material_Warn(m, parser, "Amplitude must not be zero");
      }

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->stretch.hz, 1) != 1) {
        Material_Warn(m, parser, "No value provided for frequency");
        continue;
      }

      if (s->stretch.hz == 0.0f) {
        Material_Warn(m, parser, "Frequency must not be zero");
      }

      if (s->stretch.amplitude != 0.0f &&
        s->stretch.hz != 0.0f) {
        s->flags |= STAGE_STRETCH;
      }

      continue;
    }

    if (!Str_Compare(token, "rotate")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->rotate.hz, 1) != 1) {
        Material_Warn(m, parser, "No value provided for rotate");
        continue;
      }

      if (s->rotate.hz == 0.0f) {
        Material_Warn(m, parser, "Frequency must not be zero");
      } else {
        s->flags |= STAGE_ROTATE;
      }

      continue;
    }

    if (!Str_Compare(token, "scroll.s")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->scroll.s, 1) != 1) {
        Material_Warn(m, parser, "No value provided for scroll.s");
        continue;
      }

      if (s->scroll.s == 0.0f) {
        Material_Warn(m, parser, "scroll.s must not be zero");
      } else {
        s->flags |= STAGE_SCROLL_S;
      }

      continue;
    }

    if (!Str_Compare(token, "scroll.t")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->scroll.t, 1) != 1) {
        Material_Warn(m, parser, "No value provided for scroll.t");
        continue;
      }

      if (s->scroll.t == 0.0) {
        Material_Warn(m, parser, "scroll.t must not be zero");
      } else {
        s->flags |= STAGE_SCROLL_T;
      }

      continue;
    }

    if (!Str_Compare(token, "scale.s")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->scale.s, 1) != 1) {
        Material_Warn(m, parser, "No value provided for scale.s");
        continue;
      }

      if (s->scale.s == 0.0) {
        Material_Warn(m, parser, "scale.s must not be zero");
      } else {
        s->flags |= STAGE_SCALE_S;
      }

      continue;
    }

    if (!Str_Compare(token, "scale.t")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->scale.t, 1) != 1) {
        Material_Warn(m, parser, "No value provided for scale.t");
        continue;
      }

      if (s->scale.t == 0.0) {
        Material_Warn(m, parser, "scale.t must not be zero");
      } else {
        s->flags |= STAGE_SCALE_T;
      }

      continue;
    }

    if (!Str_Compare(token, "fade")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->fade.start, 1) != 1 ||
          Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->fade.end, 1) != 1) {
        Material_Warn(m, parser, "Missing fade near or far distance");
        s->fade.start = s->fade.end = 0.f;
        continue;
      }

      if (s->fade.start < 0.f || s->fade.end <= s->fade.start) {
        Material_Warn(m, parser, "fade requires 0 <= near < far");
        s->fade.start = s->fade.end = 0.f;
        continue;
      }

      s->flags |= STAGE_FADE;
      continue;
    }

    if (!Str_Compare(token, "detail")) {

      if (!Parse_Token(parser, PARSE_NO_WRAP, s->detail.map.name, sizeof(s->detail.map.name)) ||
          Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->detail.size, 1) != 1) {
        Material_Warn(m, parser, "detail requires a map name and the size that it covers");
        *s->detail.map.name = '\0';
        continue;
      }

      if (s->detail.size <= 0.f) {
        Material_Warn(m, parser, "detail size must be positive");
        *s->detail.map.name = '\0';
      } else {
        s->flags |= STAGE_DETAIL;
      }

      continue;
    }

    if (!Str_Compare(token, "terrain")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->terrain.floor, 1) != 1 ||
        Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->terrain.ceil, 1) != 1) {
        Material_Warn(m, parser, "Missing floor or ceiling for terrain");
        continue;
      }

      if (s->terrain.ceil <= s->terrain.floor) {
        Material_Warn(m, parser, "Terrain ceiling must be > floor");
      } else {
        s->flags |= STAGE_TERRAIN;
      }

      continue;
    }

    if (!Str_Compare(token, "dirtmap")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->dirtmap.intensity, 1) != 1) {
        Material_Warn(m, parser, "No value provided for dirtmap");
        continue;
      }

      if (s->dirtmap.intensity <= 0.0 || s->dirtmap.intensity > 1.0) {
        Material_Warn(m, parser, "Dirtmap intensity must be between 0.0 and 1.0");
      } else {
        s->flags |= STAGE_DIRTMAP;
      }

      continue;
    }

    if (!Str_Compare(token, "envmap")) {

      if (Parse_PeekToken(parser, PARSE_NO_WRAP, token, sizeof(token)) && (isdigit((unsigned char) *token) || *token == '.')) {
        Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->envmap.amount, 1);
      } else if (!Str_Compare(token, "sky")) {
        Parse_Token(parser, PARSE_NO_WRAP, token, sizeof(token));
        s->flags |= STAGE_ENVMAP_SKY;
      }

      s->flags |= STAGE_ENVMAP;
      if (s->flags & STAGE_LIGHTING) {
        s->flags |= STAGE_LIGHTING_FLAT;
        s->lighting.mode = STAGE_LIGHTING_MODE_FLAT;
      }
      continue;
    }

    if (!Str_Compare(token, "warp")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->warp.hz, 1) != 1) {
        Material_Warn(m, parser, "No value provided for warp hz");
        continue;
      }

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->warp.amplitude, 1) != 1) {
        Material_Warn(m, parser, "No value provided for warp amplitude");
        continue;
      }

      s->flags |= STAGE_WARP;
    }

    if (!Str_Compare(token, "shell")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->shell.radius, 1) != 1) {
        Material_Warn(m, parser, "No value provided for shell radius");
        continue;
      }

      s->flags |= STAGE_SHELL;
      continue;
    }

    if (!Str_Compare(token, "anim")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_UINT16, &s->animation.numFrames, 1) != 1) {
        Material_Warn(m, parser, "Need number of frames");
        continue;
      }

      if (s->animation.numFrames < 1) {
        Material_Warn(m, parser, "Invalid number of frames");
      }

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->animation.fps, 1) != 1) {
        Material_Warn(m, parser, "Need FPS value");
        continue;
      }

      if (s->animation.fps < 0.0) {
        Material_Warn(m, parser, "Invalid FPS value, must be >= 0.0");
      }

      if (Parse_PeekPrimitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->animation.drift, 1) == 1) {
        Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->animation.drift, 1);
      }

      // the frame images are loaded once the stage is parsed completely
      if (s->animation.numFrames && s->animation.fps >= 0.0) {
        s->flags |= STAGE_ANIMATION;
      }

      continue;
    }

    if (!Str_Compare(token, "lerp")) {
      int32_t value = 0;
      Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_INT32, &value, 1);
      if (value) {
        s->flags |= STAGE_ANIM_LERP;
      }
      continue;
    }

    if (!Str_Compare(token, "lighting")) {
      s->flags |= STAGE_LIGHTING;

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->lighting.intensity, 1) != 1) {
        s->lighting.intensity = 1.f;
      }

      if (s->flags & STAGE_ENVMAP) {
        s->flags |= STAGE_LIGHTING_FLAT;
        s->lighting.mode = STAGE_LIGHTING_MODE_FLAT;
      }

      if (Parse_PeekToken(parser, PARSE_NO_WRAP, token, sizeof(token)) && !Str_Compare(token, "flat")) {
        Parse_Token(parser, PARSE_NO_WRAP, token, sizeof(token));
        s->lighting.mode = STAGE_LIGHTING_MODE_FLAT;
        s->flags |= STAGE_LIGHTING_FLAT;
      }

      continue;
    }

    if (!Str_Compare(token, "emissive")) {
      s->flags |= STAGE_EMISSIVE;

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->emissive, 1) != 1) {
        s->emissive = 1.f;
      }

      continue;
    }

    if (!Str_Compare(token, "light.radius")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->light.radius, 1) != 1) {
        Material_Warn(m, parser, "No value provided for light.radius");
        continue;
      }

      if (s->light.radius <= 0.f) {
        Material_Warn(m, parser, "light.radius must be positive");
        s->light.radius = STAGE_LIGHT_RADIUS;
      }

      s->flags |= STAGE_LIGHT;
      continue;
    }

    if (!Str_Compare(token, "light.color")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, s->light.color.xyz, 3) != 3) {
        Material_Warn(m, parser, "Need 3 values for light.color");
        s->light.color = Vec3_Zero();
        continue;
      }

      s->flags |= STAGE_LIGHT;
      continue;
    }

    if (!Str_Compare(token, "light.intensity")) {

      if (Parse_Primitive(parser, PARSE_NO_WRAP, PARSE_FLOAT, &s->light.intensity, 1) != 1) {
        Material_Warn(m, parser, "No value provided for light.intensity");
        continue;
      }

      s->flags |= STAGE_LIGHT;
      continue;
    }

    if (!Str_Compare(token, "flare")) {

      if (!Parse_Token(parser, PARSE_NO_WRAP, s->asset.name, sizeof(s->asset.name))) {
        Material_Warn(m, parser, "Missing flare asset or index");
        continue;
      }

      s->flags |= STAGE_FLARE;
      continue;
    }

    if (*token == '}') {

      Material_FinalizeStage(s);

      Com_Debug(DEBUG_COLLISION,
                "Parsed stage\n"
                "  flags: %d\n"
                "  texture: %s\n"
                "  blend: %d %d\n"
                "  color: %.1f %.1f %.1f %.1f\n"
                "  pulse: %.1f\n"
                "  stretch: %.1f %.1f\n"
                "  rotate: %.1f\n"
                "  scroll.s: %.1f\n"
                "  scroll.t: %.1f\n"
                "  scale.s: %.1f\n"
                "  scale.t: %.1f\n"
                "  terrain.floor: %.1f\n"
                "  terrain.ceil: %.1f\n"
                "  anim.numFrames: %d\n"
                "  anim.fps: %.1f drift: %.1f\n",
                s->flags,
                (*s->asset.name ? s->asset.name : "NULL"),
                s->blend.src, s->blend.dest,
                s->color.r, s->color.g, s->color.b, s->color.a,
                s->pulse.hz,
                s->stretch.amplitude, s->stretch.hz,
                s->rotate.hz,
                s->scroll.s, s->scroll.t,
                s->scale.s, s->scale.t,
                s->terrain.floor, s->terrain.ceil,
                s->animation.numFrames, s->animation.fps, s->animation.drift);

      return true;
    }
  }

  Material_Warn(m, parser, va("Malformed stage for material %s", m->basename));
  return false;
}

/**
 * @brief Normalizes a material's input name and fills the buffer with the base name.
 */
void Material_Basename(const char *in, char *out, size_t len) {

  if (out != in) {
    Str_Copy(out, in, len);
  }

  if (Str_Length(out) >= 2 && !Str_Compare(out + Str_Length(out) - 2, "_d")) {
    out[Str_Length(out) - 2] = '\0';
  }
}

/**
 * @brief Appends a stage to the end of the material's stage list.
 */
static void Material_AppendStage(Material *m, MaterialStage *s) {

  if (m->stages == NULL) {
    m->stages = s;
  } else {
    MaterialStage *ss = m->stages;
    while (ss->next) {
      ss = ss->next;
    }
    ss->next = s;
  }
}

/**
 * @brief Returns the zero-based index of the stage within the material, or -1.
 */
static int32_t Material_StageIndex(const Material *m, const MaterialStage *stage) {
  int32_t i = 0;

  for (const MaterialStage *s = m->stages; s; s = s->next, i++) {
    if (s == stage) {
      return i;
    }
  }

  return -1;
}

/**
 * @brief Allocates a material, setting up the diffuse stage.
 */
static Material *Material_Alloc(const char *name, AssetContext context) {

  if (!name || !name[0]) {
    Com_Error(ERROR_DROP, "NULL diffuse name\n");
  }

  Material *mat = Mem_TagMalloc(sizeof(Material), MEM_TAG_MATERIAL);

  char stripped[MAX_QPATH];
  StripExtension(name, stripped, sizeof(stripped));

  Str_Copy(mat->name, stripped, sizeof(mat->name));

  Material_Basename(mat->name, mat->basename, sizeof(mat->basename));
  Material_Path(mat->basename, mat->path, sizeof(mat->path), context);

  mat->context = context;

  mat->roughness = MATERIAL_ROUGHNESS;
  mat->hardness = MATERIAL_HARDNESS;
  mat->specularity = MATERIAL_SPECULARITY;
  mat->parallax = MATERIAL_PARALLAX;
  mat->parallaxPlane = MATERIAL_PARALLAX_PLANE;
  mat->alphaTest = MATERIAL_ALPHA_TEST;

  return mat;
}

/**
 * @brief Loads a material by name, allocating it and parsing its .mat file if one exists.
 * @param name The material name (e.g. "common/caulk" for textures).
 * @param context The asset context for path resolution.
 * @return The material (always non-`NULL`).
 */
Material *Material_Load(const char *name, AssetContext context) {

  Material *m = Material_Alloc(name, context);

  void *buf;

  if (Fs_Load(m->path, &buf) == -1) {
    Com_Debug(DEBUG_COLLISION, "Couldn't load %s\n", m->path);
    Material_Resolve(m);
    return m;
  }

  Parser parser = Parse_Init((const char *) buf, PARSER_C_LINE_COMMENTS | PARSER_C_BLOCK_COMMENTS);

  char token[MAX_TOKEN_CHARS];

  if (!Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token)) || *token != '{') {
    Com_Warn("Expected '{' in %s\n", m->path);
    Fs_Free(buf);
    Material_Resolve(m);
    return m;
  }

  while (true) {

    if (!Parse_Token(&parser, PARSE_DEFAULT, token, sizeof(token))) {
      break;
    }

    if (*token == '}') {
      Com_Debug(DEBUG_COLLISION, "Parsed material %s\n", m->path);
      break;
    }

    if (!Str_Compare(token, "diffusemap")) {
      if (!Parse_Token(&parser, PARSE_NO_WRAP, m->diffusemap.name, MAX_QPATH)) {
        Material_Warn(m, &parser, "Invalid diffusemap path");
      }
    }
    else if (!Str_Compare(token, "normalmap")) {
      if (!Parse_Token(&parser, PARSE_NO_WRAP, m->normalmap.name, sizeof(m->normalmap.name))) {
        Material_Warn(m, &parser, "Invalid normalmap path");
      }
    } else if (!Str_Compare(token, "heightmap")) {
      if (!Parse_Token(&parser, PARSE_NO_WRAP, m->heightmap.name, sizeof(m->heightmap.name))) {
        Material_Warn(m, &parser, "Invalid heightmap path");
      }
    } else if (!Str_Compare(token, "specularmap")) {
      if (!Parse_Token(&parser, PARSE_NO_WRAP, m->specularmap.name, sizeof(m->specularmap.name))) {
        Material_Warn(m, &parser, "Invalid specularmap path");
      }
    } else if (!Str_Compare(token, "tintmap")) {
      if (!Parse_Token(&parser, PARSE_NO_WRAP, m->tintmap.name, sizeof(m->tintmap.name))) {
        Material_Warn(m, &parser, "Invalid tintmap path");
      }
    } else if (!Str_CompareN(token, "tintmap.", Str_Length("tintmap."))) {
      static Vec4 unusedColor;
      Vec4 *color = &unusedColor;

      if (!Str_Compare(token, "tintmap.tint_r_default")) {
        color = &m->tintmapDefaults[TINT_R];
      } else if (!Str_Compare(token, "tintmap.tint_g_default")) {
        color = &m->tintmapDefaults[TINT_G];
      } else if (!Str_Compare(token, "tintmap.tint_b_default")) {
        color = &m->tintmapDefaults[TINT_B];
      } else {
        Material_Warn(m, &parser, va("Invalid token \"%s\"", token));
      }

      const size_t numParsed = Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, color->xyzw, 4);
      if (numParsed < 3 || numParsed > 4) {
        Material_Warn(m, &parser, "Invalid color (must be 3 or 4 components)");
      } else {
        if (numParsed != 4) {
          color->w = 1.f;
        }

        for (size_t i = 0; i < numParsed; i++) {
          if (color->xyzw[i] < 0.f || color->xyzw[i] > 1.f) {
            Material_Warn(m, &parser, "Color number out of range (must be between 0.0 and 1.0)");
          }
        }
      }

    } else if (!Str_Compare(token, "roughness")) {

      if (Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, &m->roughness, 1) != 1) {
        Material_Warn(m, &parser, "No roughness specified");
      } else if (m->roughness < 0.f) {
        Material_Warn(m, &parser, "Invalid roughness value, must be >= 0.0");
        m->roughness = MATERIAL_ROUGHNESS;
      }

    } else if (!Str_Compare(token, "hardness")) {

      if (Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, &m->hardness, 1) != 1) {
        Material_Warn(m, &parser, "No hardness specified");
      } else if (m->hardness < 0.f) {
        Material_Warn(m, &parser, "Invalid hardness value, must be >= 0.0");
        m->hardness = MATERIAL_HARDNESS;
      }

    } else if (!Str_Compare(token, "sky_reflection")) {

      if (Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, &m->skyReflection, 1) != 1) {
        Material_Warn(m, &parser, "No sky_reflection specified");
      } else if (m->skyReflection < 0.f) {
        Material_Warn(m, &parser, "Invalid sky_reflection value, must be >= 0.0");
        m->skyReflection = 0.f;
      }

    } else if (!Str_Compare(token, "specularity")) {

      if (Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, &m->specularity, 1) != 1) {
        Material_Warn(m, &parser, "No specularity specified");
      } else if (m->specularity < 0.f) {
        Material_Warn(m, &parser, "Invalid specularity value, must be >= 0.0");
        m->specularity = MATERIAL_SPECULARITY;
      }

    } else if (!Str_Compare(token, "alpha_test")) {

      if (Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, &m->alphaTest, 1) != 1) {
        Material_Warn(m, &parser, "No alpha test specified");
      } else if (m->alphaTest < 0.f || m->alphaTest > 1.f) {
        Material_Warn(m, &parser, "Invalid alpha test value, must be > 0.0 and < 1.0");
        m->alphaTest = MATERIAL_ALPHA_TEST;
      }

      m->surface |= SURF_ALPHA_TEST;

    } else if (!Str_Compare(token, "contents")) {

      if (!Parse_Token(&parser, PARSE_NO_WRAP, token, sizeof(token))) {
        Material_Warn(m, &parser, "No contents specified");
      } else {
        m->contents |= Material_ParseContents(token);
      }

    } else if (!Str_Compare(token, "surface")) {

      if (!Parse_Token(&parser, PARSE_NO_WRAP, token, sizeof(token))) {
        Material_Warn(m, &parser, "No surface flags specified");
      } else {
        m->surface |= Material_ParseSurface(token);
      }

    } else if (!Str_Compare(token, "footsteps")) {

      if (!Parse_Token(&parser, PARSE_NO_WRAP, m->footsteps.name, sizeof(m->footsteps.name))) {
        Material_Warn(m, &parser, "Invalid footsteps value");
      }

    } else if (!Str_Compare(token, "variant")) {

      if (!Parse_Token(&parser, PARSE_NO_WRAP, m->variant, sizeof(m->variant))) {
        Material_Warn(m, &parser, "No variant specified");
      }

    } else if (!Str_Compare(token, "parallax")) {

      if (Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, &m->parallax, 1) != 1) {
        Material_Warn(m, &parser, "No parallax specified");
      } else if (m->parallax < 0.f) {
        Material_Warn(m, &parser, "Invalid parallax, must be >= 0.0");
        m->parallax = MATERIAL_PARALLAX;
      }

    } else if (!Str_Compare(token, "parallax_plane")) {

      if (Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, &m->parallaxPlane, 1) != 1) {
        Material_Warn(m, &parser, "No parallax plane specified");
      } else if (m->parallaxPlane < 0.f || m->parallaxPlane > 1.f) {
        Material_Warn(m, &parser, "Invalid parallax plane, must be between 0.0 and 1.0");
        m->parallaxPlane = MATERIAL_PARALLAX_PLANE;
      }

    } else if (!Str_Compare(token, "shadow")) {

      float shadow;
      if (Parse_Primitive(&parser, PARSE_NO_WRAP, PARSE_FLOAT, &shadow, 1) != 1) {
        Material_Warn(m, &parser, "No shadow specified");
      }

    } else if (*token == '{') {

      MaterialStage *s = (MaterialStage *) Mem_LinkMalloc(sizeof(*s), m);

      if (!Material_ParseStage(m, s, &parser)) {
        Com_Debug(DEBUG_COLLISION, "Couldn't load a stage in %s", m->name);
        Mem_Free(s);
        continue;
      }

      Material_AppendStage(m, s);

      m->stageFlags |= s->flags;
    }
  }

  Fs_Free(buf);

  Material_Resolve(m);

  return m;
}

/**
 * @brief Returns the .mat file path for the given material name and context.
 */
void Material_Path(const char *name, char *path, size_t len, AssetContext context) {

  Asset_Path(name, path, len, context);

  Str_Append(path, ".mat", len);
}

/**
 * @brief Resolves the path of the specified asset by name within the given context.
 */
static bool Material_ResolveAsset(Asset *asset, AssetContext context) {
  const char *extensions[] = { "png", "jpg", "tga" };
  char name[MAX_QPATH];

  Asset_Path(asset->name, name, sizeof(name), context);

  for (size_t i = 0; i < lengthof(extensions); i++) {
    Str_Format(asset->path, sizeof(asset->path), "%s.%s", name, extensions[i]);

    Str_Lower(asset->path, asset->path);

    if (Fs_Exists(asset->path)) {
      return true;
    }
  }

  *asset->path = '\0';
  return false;
}

/**
 * @brief Resolves the frame assets for an animation stage.
 */
static bool Material_ResolveStageAnimation(MaterialStage *stage, AssetContext context) {

  if (!Material_ResolveAsset(&stage->asset, context)) {
    Com_Warn("Failed to resolve animation asset %s\n", stage->asset.name);
    return false;
  }

  const size_t size = sizeof(Asset) * stage->animation.numFrames;
  stage->animation.frames = Mem_LinkMalloc(size, stage);

  char base[MAX_QPATH];
  Str_Copy(base, stage->asset.name, sizeof(base));

  char *c = base + Str_Length(base) - 1;
  while (isdigit(*c)) {
    c--;
  }

  c++;

  int32_t start = (int32_t) strtol(c, NULL, 10);
  *c = '\0';

  for (int32_t i = 0; i < stage->animation.numFrames; i++) {

    Asset *frame = &stage->animation.frames[i];
    Str_Format(frame->name, sizeof(frame->name), "%s%d", base, start + i);

    if (!Material_ResolveAsset(frame, context)) {
      Com_Warn("Failed to resolve frame: %d: %s\n", i, stage->asset.name);
      return false;
    }
  }

  return true;
}

/**
 * @brief Resolves all asset references within the given stage.
 * @details A stage texture resolves in the material's context, and then among the textures, so
 * that a model material can use a shared texture such as an envmap.
 */
static bool Material_ResolveStageAssets(Material *material, MaterialStage *stage, AssetContext context) {

  bool res = false;

  // a subview stage draws the layer its face was rendered into, and a sky's reflection the level's
  // sky, so they name no asset and have nothing to resolve. Without this they fail the material,
  // rather than only themselves
  if (stage->flags & (STAGE_MASK_SUBVIEW | STAGE_ENVMAP_SKY)) {
    return true;
  }

  if (!*stage->asset.name && (stage->flags & STAGE_LIGHT)) {
    return true;
  }

  if (*stage->asset.name) {

    if (stage->flags & STAGE_ANIMATION) {
      res = Material_ResolveStageAnimation(stage, context);
    } else {
      if (stage->flags & STAGE_FLARE) {
        res = Material_ResolveAsset(&stage->asset, ASSET_CONTEXT_SPRITES);
      } else {
        res = Material_ResolveAsset(&stage->asset, context);
        if (res == false && context != ASSET_CONTEXT_TEXTURES) {
          res = Material_ResolveAsset(&stage->asset, ASSET_CONTEXT_TEXTURES);
        }
      }
    }

    if (res == false) {
      Com_Warn("Material %s stage %d: Failed to resolve asset(s) %s\n",
           material->basename, Material_StageIndex(material, stage), stage->asset.name);
    }

    // a detail stage's map is data, among the textures too
    if (res && (stage->flags & STAGE_DETAIL)) {
      if (!Material_ResolveAsset(&stage->detail.map, ASSET_CONTEXT_TEXTURES)) {
        Com_Warn("Material %s stage %d: Failed to resolve detail map %s\n",
             material->basename, Material_StageIndex(material, stage), stage->detail.map.name);
        stage->flags &= ~STAGE_DETAIL;
      }
    }
  } else {
    Com_Warn("Material %s stage %d: Stage does not specify an asset\n",
         material->basename, Material_StageIndex(material, stage));
  }

  return res;
}

/**
 * @brief Resolves the asset for the given material.
 */
static bool Material_ResolveSuffixedAsset(Material *material, Asset *asset, const char **suffix) {

  if (*asset->name) {
    char name[MAX_QPATH];
    Str_Copy(name, asset->name, sizeof(name));
    for (const char **s = suffix; *s; s++) {
      Str_Format(asset->name, sizeof(asset->name), "%s%s", name, *s);
      if (Material_ResolveAsset(asset, material->context)) {
        Com_Debug(DEBUG_COLLISION, "Resolved %s for %s\n", asset->path, material->name);
        return true;
      }
    }
    Str_Copy(asset->name, name, sizeof(asset->name));
    return Material_ResolveAsset(asset, material->context);
  }

  for (const char **s = suffix; *s; s++) {
    Str_Format(asset->name, sizeof(asset->name), "%s%s", material->basename, *s);
    if (Material_ResolveAsset(asset, material->context)) {
      Com_Debug(DEBUG_COLLISION, "Resolved %s for %s\n", asset->path, material->name);
      break;
    }
  }

  if (*asset->path == '\0') {
    *asset->name = '\0';
  }

  return *asset->path != '\0';
}

/**
 * @brief Filesystem enumerator for resolving footstep assets.
 */
static void Material_ResolveFootsteps_Enumerate(const char *file, void *data) {

  MaterialFootsteps *footsteps = data;

  if (footsteps->numSamples == lengthof(footsteps->samples)) {
    Com_Debug(DEBUG_COLLISION, "MAX_FOOTSTEP_SAMPLES\n");
    return;
  }

  Asset *out = footsteps->samples + footsteps->numSamples;

  Str_Copy(out->name, file, sizeof(out->name));
  Str_Copy(out->path, file, sizeof(out->path));

  footsteps->numSamples++;
}

/**
 * @brief Comparator for sorting footstep assets.
 */
static int32_t Material_ResolveFootsteps_Compare(const void *a, const void *b) {

  const Asset *aAsset = a;
  const Asset *bAsset = b;

  return Str_Compare(aAsset->name, bAsset->name);
}

/**
 * @brief Resolves footstep audio sample assets for the given footsteps definition.
 * @remarks The samples are quetoo-data's, in `players/common/`. A product that does not install
 * quetoo-data has none, so its materials keep their footsteps' names, resolve no samples, and say
 * nothing about it. Aces run as a mod of Quetoo still finds them.
 */
static void Material_ResolveFootsteps(MaterialFootsteps *footsteps) {

  if (!Str_Length(footsteps->name)) {
    Str_Copy(footsteps->name, "default", sizeof(footsteps->name));
  }

  if (!PRODUCT_QUETOO_DATA) {
    return;
  }

  const char *pattern = va("players/common/step_%s_*", footsteps->name);

  Fs_Enumerate(pattern, Material_ResolveFootsteps_Enumerate, footsteps);

  if (!footsteps->numSamples) {
    Com_Warn("Footsteps \"%s\" have no samples\n", footsteps->name);
  } else {
    qsort(footsteps->samples, footsteps->numSamples, sizeof(Asset), Material_ResolveFootsteps_Compare);
  }
}

/**
 * @brief Finalizes the stage after an edit, and resolves its assets and the material stage flags.
 */
bool Material_ResolveStage(Material *m, MaterialStage *s) {

  Material_FinalizeStage(s);

  const bool res = Material_ResolveStageAssets(m, s, m->context);

  Material_ResolveStageFlags(m);
  m->dirty = true;

  return res;
}

/**
 * @brief Appends a new stage that draws the material diffusemap.
 */
MaterialStage *Material_AddStage(Material *m) {

  MaterialStage *s = (MaterialStage *) Mem_LinkMalloc(sizeof(*s), m);

  s->flags = STAGE_TEXTURE;
  s->color = COLOR_RGB_WHITE;
  Material_Basename(m->diffusemap.name, s->asset.name, sizeof(s->asset.name));

  Material_AppendStage(m, s);
  Material_ResolveStage(m, s);

  return s;
}

/**
 * @brief Removes and frees the stage.
 */
void Material_RemoveStage(Material *m, MaterialStage *s) {

  for (MaterialStage **ss = &m->stages; *ss; ss = &(*ss)->next) {
    if (*ss == s) {
      *ss = s->next;
      Mem_Free(s);
      break;
    }
  }

  Material_ResolveStageFlags(m);
  m->dirty = true;
}

/**
 * @brief Resolves a material whose textures are each named for a variant, and none for itself, as
 * its own variant's: each map named as one named for itself would be, and resolved as that variant's.
 * As one named for itself, it has no normalmap, heightmap, specularmap or tintmap where its variant has none.
 */
static bool Material_Resolve_variant(Material *m) {

  if (*m->diffusemap.name == '\0') {
    Str_Copy(m->diffusemap.name, m->basename, sizeof(m->diffusemap.name));
  }

  const bool tinted = m->context == ASSET_CONTEXT_PLAYERS || m->context == ASSET_CONTEXT_MODELS;

  Asset *maps[] = { &m->normalmap, &m->heightmap, &m->specularmap, tinted ? &m->tintmap : NULL };
  const char *suffixes[] = { "_norm", "_height", "_spec", "_tint" };

  for (size_t i = 0; i < lengthof(maps); i++) {
    if (maps[i] && *maps[i]->name == '\0') {
      Str_Format(maps[i]->name, sizeof(maps[i]->name), "%s%s", m->basename, suffixes[i]);
    }
  }

  for (MaterialStage *stage = m->stages; stage; stage = stage->next) {
    if (!Material_ResolveStageAssets(m, stage, m->context)) {
      return false;
    }
  }

  Material_ResolveVariant(m, m->variant);

  if (*m->diffusemap.path == '\0') {
    return false;
  }

  for (size_t i = 0; i < lengthof(maps); i++) {
    if (maps[i] && *maps[i]->path == '\0') {
      *maps[i]->name = '\0';
    }
  }

  Material_ResolveFootsteps(&m->footsteps);

  return true;
}

/**
 * @brief Resolves all asset references within the specified material.
 */
bool Material_Resolve(Material *m) {

  assert(m);

  // a material whose textures are each named for a variant has none of its own name
  if (*m->variant) {
    return Material_Resolve_variant(m);
  }

  if (!Material_ResolveSuffixedAsset(m, &m->diffusemap, (const char *[]) { "", "_d", NULL })) {
    return false;
  }

  Material_ResolveSuffixedAsset(m, &m->normalmap, (const char *[]) { "_norm", NULL });
  Material_ResolveSuffixedAsset(m, &m->heightmap, (const char *[]) { "_height", NULL });
  Material_ResolveSuffixedAsset(m, &m->specularmap, (const char *[]) { "_spec", NULL });

  if (m->context == ASSET_CONTEXT_PLAYERS || m->context == ASSET_CONTEXT_MODELS) {
    Material_ResolveSuffixedAsset(m, &m->tintmap, (const char *[]) { "_tint", NULL });
  }

  MaterialStage *stage = m->stages;
  while (stage) {
    if (Material_ResolveStageAssets(m, stage, m->context)) {
      stage = stage->next;
    } else {
      return false;
    }
  }

  Material_ResolveFootsteps(&m->footsteps);

  return true;
}

/**
 * @see material.h
 */
void Material_VariantName(const char *name, const char *suffix, const char *variant, char *out, size_t len) {

  const size_t nameLength = Str_Length(name);
  const size_t suffixLength = suffix ? Str_Length(suffix) : 0;

  if (suffixLength && nameLength > suffixLength && !Str_Compare(name + nameLength - suffixLength, suffix)) {
    Str_Format(out, len, "%.*s-%s%s", (int32_t) (nameLength - suffixLength), name, variant, suffix);
  } else {
    Str_Format(out, len, "%s-%s", name, variant);
  }
}

/**
 * @brief Resolves the asset in the context, or else in the fallback context.
 */
static bool Material_ResolveAssetIn(Asset *asset, AssetContext context, AssetContext fallback) {
  return Material_ResolveAsset(asset, context) || (fallback != context && Material_ResolveAsset(asset, fallback));
}

/**
 * @brief Resolves the path of the asset as the variant's, where the variant has one. Its name is kept.
 * @return True if it resolved as the variant's.
 */
static bool Material_ResolveVariantAsset_as(Asset *asset, const char *suffix, const char *variant,
                                            AssetContext context, AssetContext fallback) {

  if (variant == NULL || *variant == '\0') {
    return false;
  }

  Asset varied = { .path = "" };
  Material_VariantName(asset->name, suffix, variant, varied.name, sizeof(varied.name));

  if (Material_ResolveAssetIn(&varied, context, fallback)) {
    Str_Copy(asset->path, varied.path, sizeof(asset->path));
    return true;
  }

  return false;
}

/**
 * @brief Resolves the path of the asset in the variant, where it has one; else as the material's own
 * variant's, where its textures are each named for one and this has one; and else as itself, in the
 * context or else in the fallback context. Its name is kept.
 * @return True if it resolved in the variant.
 */
static bool Material_ResolveVariantAsset(Asset *asset, const char *suffix, const char *variant, const char *own,
                                         AssetContext context, AssetContext fallback) {

  if (*asset->name == '\0') {
    return false;
  }

  if (Material_ResolveVariantAsset_as(asset, suffix, variant, context, fallback)) {
    return true;
  }

  if (Material_ResolveVariantAsset_as(asset, suffix, own, context, fallback)) {
    return false;
  }

  Material_ResolveAssetIn(asset, context, fallback);
  return false;
}

/**
 * @see material.h
 */
int32_t Material_ResolveVariant(Material *m, const char *variant) {

  assert(m);

  int32_t count = 0;

  // a diffusemap may be named for its suffix, as `_d`, before which the variant goes as it does a map's
  count += Material_ResolveVariantAsset(&m->diffusemap, "_d", variant, m->variant, m->context, m->context);
  count += Material_ResolveVariantAsset(&m->normalmap, "_norm", variant, m->variant, m->context, m->context);
  count += Material_ResolveVariantAsset(&m->heightmap, "_height", variant, m->variant, m->context, m->context);
  count += Material_ResolveVariantAsset(&m->specularmap, "_spec", variant, m->variant, m->context, m->context);
  count += Material_ResolveVariantAsset(&m->tintmap, "_tint", variant, m->variant, m->context, m->context);

  // a stage's texture, as Material_ResolveStageAssets resolves it; but not an animation's frames,
  // which are named for their numbers, nor a flare's sprite, nor a subview, which names none
  for (MaterialStage *stage = m->stages; stage; stage = stage->next) {

    if (stage->flags & (STAGE_ANIMATION | STAGE_FLARE | STAGE_MASK_SUBVIEW)) {
      continue;
    }

    count += Material_ResolveVariantAsset(&stage->asset, NULL, variant, m->variant, m->context, ASSET_CONTEXT_TEXTURES);
  }

  return count;
}

/**
 * @brief Serialize the given stage.
 */
static void Material_WriteStage(const Material *material, const MaterialStage *stage, File *file) {
  Fs_Print(file, "\t{\n");

  if (stage->flags & STAGE_TEXTURE) {
    Fs_Print(file, "\t\ttexture %s\n", stage->asset.name);
  }

  if (stage->flags & STAGE_PORTAL) {
    Fs_Print(file, "\t\tportal\n");
  }

  if (stage->flags & STAGE_REFLECT) {
    Fs_Print(file, "\t\treflect\n");
  }

  if (stage->flags & STAGE_BLEND) {
    Fs_Print(file, "\t\tblend %s %s\n", Material_BlendNameByConst(stage->blend.src), Material_BlendNameByConst(stage->blend.dest));
  }

  if (stage->flags & STAGE_COLOR) {
    Fs_Print(file, "\t\tcolor %0.2f %0.2f %0.2f %0.2f\n", stage->color.r, stage->color.g, stage->color.b, stage->color.a);
  }

  if (stage->flags & STAGE_PULSE) {
    Fs_Print(file, "\t\tpulse %0.2f\n", stage->pulse.hz);
  }

  if (stage->flags & STAGE_STRETCH) {
    Fs_Print(file, "\t\tstretch %0.3f %0.3f\n", stage->stretch.amplitude, stage->stretch.hz);
  }

  if (stage->flags & STAGE_ROTATE) {
    Fs_Print(file, "\t\trotate %0.3f\n", stage->rotate.hz);
  }

  if (stage->flags & STAGE_SCROLL_S) {
    Fs_Print(file, "\t\tscroll.s %0.3f\n", stage->scroll.s);
  }

  if (stage->flags & STAGE_SCROLL_T) {
    Fs_Print(file, "\t\tscroll.t %0.3f\n", stage->scroll.t);
  }

  if (stage->flags & STAGE_SCALE_S) {
    Fs_Print(file, "\t\tscale.s %0.3f\n", stage->scale.s);
  }

  if (stage->flags & STAGE_SCALE_T) {
    Fs_Print(file, "\t\tscale.t %0.3f\n", stage->scale.t);
  }

  if (stage->flags & STAGE_FADE) {
    Fs_Print(file, "\t\tfade %0.3f %0.3f\n", stage->fade.start, stage->fade.end);
  }

  if (stage->flags & STAGE_DETAIL) {
    Fs_Print(file, "\t\tdetail %s %g\n", stage->detail.map.name, stage->detail.size);
  }

  if (stage->flags & STAGE_ANIMATION) {
    if (stage->animation.drift != 0.f) {
      Fs_Print(file, "\t\tanim %u %0.2f %0.3f\n", stage->animation.numFrames, stage->animation.fps, stage->animation.drift);
    } else {
      Fs_Print(file, "\t\tanim %u %0.2f\n", stage->animation.numFrames, stage->animation.fps);
    }
  }

  if (stage->flags & STAGE_ANIM_LERP) {
    Fs_Print(file, "\t\tlerp 1\n");
  }

  if (stage->flags & STAGE_TERRAIN) {
    Fs_Print(file, "\t\tterrain %0.2f %0.2f\n", stage->terrain.floor, stage->terrain.ceil);
  }

  if (stage->flags & STAGE_DIRTMAP) {
    Fs_Print(file, "\t\tdirtmap %0.2f\n", stage->dirtmap.intensity);
  }

  if (stage->flags & STAGE_ENVMAP_SKY) {
    Fs_Print(file, "\t\tenvmap sky\n");
  } else if (stage->flags & STAGE_ENVMAP) {
    if (stage->envmap.amount != STAGE_ENVMAP_AMOUNT) {
      Fs_Print(file, "\t\tenvmap %g\n", stage->envmap.amount);
    } else {
      Fs_Print(file, "\t\tenvmap\n");
    }
  }

  if (stage->flags & STAGE_WARP) {
    Fs_Print(file, "\t\twarp %0.2f %0.2f\n", stage->warp.hz, stage->warp.amplitude);
  }

  if (stage->flags & STAGE_FLARE) {
    Fs_Print(file, "\t\tflare %s\n", stage->asset.name);
  }

  if (stage->flags & STAGE_LIGHTING) {
    if (stage->lighting.mode == STAGE_LIGHTING_MODE_FLAT) {
      Fs_Print(file, "\t\tlighting %0.2f flat\n", stage->lighting.intensity);
    } else {
      Fs_Print(file, "\t\tlighting %0.2f\n", stage->lighting.intensity);
    }
  }

  if (stage->flags & STAGE_EMISSIVE) {
    Fs_Print(file, "\t\temissive %0.2f\n", stage->emissive);
  }

  if (stage->flags & STAGE_SHELL) {
    Fs_Print(file, "\t\tshell %0.2f\n", stage->shell.radius);
  }

  if (stage->flags & STAGE_LIGHT) {
    Fs_Print(file, "\t\tlight.radius %0.2f\n", stage->light.radius);

    if (!Vec3_Equal(stage->light.color, Vec3_Zero())) {
      Fs_Print(file, "\t\tlight.color %0.2f %0.2f %0.2f\n", stage->light.color.x, stage->light.color.y, stage->light.color.z);
    }

    Fs_Print(file, "\t\tlight.intensity %0.2f\n", stage->light.intensity);
  }

  Fs_Print(file, "\t}\n");
}

/**
 * @brief Serialize the given material.
 */
static void Material_Write(const Material *material, File *file) {
  Fs_Print(file, "{\n");

  Fs_Print(file, "\tdiffusemap %s\n", material->name);

  if (*material->normalmap.name && Str_CompareN(material->normalmap.name, material->basename, Str_Length(material->basename))) {
    Fs_Print(file, "\tnormalmap %s\n", material->normalmap.name);
  }
  if (*material->heightmap.name && Str_CompareN(material->heightmap.name, material->basename, Str_Length(material->basename))) {
    Fs_Print(file, "\theightmap %s\n", material->heightmap.name);
  }
  if (*material->specularmap.name && Str_CompareN(material->specularmap.name, material->basename, Str_Length(material->basename))) {
    Fs_Print(file, "\tspecularmap %s\n", material->specularmap.name);
  }
  if (*material->tintmap.name && Str_CompareN(material->tintmap.name, material->basename, Str_Length(material->basename))) {
    Fs_Print(file, "\ttintmap %s\n", material->tintmap.name);
  }

  if (material->roughness != MATERIAL_ROUGHNESS) {
    Fs_Print(file, "\troughness %0.2f\n", material->roughness);
  }
  if (material->hardness != MATERIAL_HARDNESS) {
    Fs_Print(file, "\thardness %0.2f\n", material->hardness);
  }
  if (material->specularity != MATERIAL_SPECULARITY) {
    Fs_Print(file, "\tspecularity %0.2f\n", material->specularity);
  }
  if (material->skyReflection != 0.f) {
    Fs_Print(file, "\tsky_reflection %0.2f\n", material->skyReflection);
  }
  if (material->parallax != MATERIAL_PARALLAX) {
    Fs_Print(file, "\tparallax %0.2f\n", material->parallax);
  }
  if (material->parallaxPlane != MATERIAL_PARALLAX_PLANE) {
    Fs_Print(file, "\tparallax_plane %0.3f\n", material->parallaxPlane);
  }

  if (material->contents) {
    Fs_Print(file, "\tcontents \"%s\"\n", Material_UnparseContents(material->contents));
  }

  if (material->surface) {
    Fs_Print(file, "\tsurface \"%s\"\n", Material_UnparseSurface(material->surface));
  }

  if (material->surface & SURF_ALPHA_TEST) {

    if (material->alphaTest != MATERIAL_ALPHA_TEST) {
      Fs_Print(file, "\talpha_test %0.3f\n", material->alphaTest);
    }
  }

  // if not empty/default, write footsteps
  if (*material->footsteps.name && Str_Compare(material->footsteps.name, "default")) {
    Fs_Print(file, "\tfootsteps %s\n", material->footsteps.name);
  }

  if (*material->variant) {
    Fs_Print(file, "\tvariant %s\n", material->variant);
  }

  // write stages
  for (MaterialStage *stage = material->stages; stage; stage = stage->next) {
    Material_WriteStage(material, stage, file);
  }

  Fs_Print(file, "}\n");
}

/**
 * @brief Serialize the material into the specified file path.
 */
bool Material_Save(const Material *material) {

  File *file = Fs_OpenWrite(material->path);
  if (file) {
    Material_Write(material, file);
    Fs_Close(file);
    Com_Print("Wrote material %s to %s\n", material->name, material->path);
    return true;
  }

  Com_Warn("Failed to open %s for write\n", material->path);
  return false;
}
