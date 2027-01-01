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

#include "StageView.h"

#define _Class _StageView

#pragma mark - Delegates

/**
 * @brief A stage effect that a Checkbox enables.
 */
typedef struct {
  const char *identifier;
  const char *box;
  MaterialStageFlags flag;
  ptrdiff_t offset;
  float value;
} StageFlag;

/**
 * @brief The stage effects, and the parameter each one defaults when it is enabled at zero.
 */
static const StageFlag stageFlags[] = {
  { "stageBlend", "stageBlendBox", STAGE_BLEND, -1, 0.f },
  { "stageColor", "stageColorBox", STAGE_COLOR, offsetof(MaterialStage, color.a), 1.f },
  { "stagePulse", "stagePulseBox", STAGE_PULSE, offsetof(MaterialStage, pulse.hz), 1.f },
  { "stageScroll", "stageScrollBox", STAGE_SCROLL_S | STAGE_SCROLL_T, offsetof(MaterialStage, scroll.s), .25f },
  { "stageScale", "stageScaleBox", STAGE_SCALE_S | STAGE_SCALE_T, offsetof(MaterialStage, scale.s), 1.f },
  { "stageRotate", "stageRotateBox", STAGE_ROTATE, offsetof(MaterialStage, rotate.hz), .25f },
  { "stageStretch", "stageStretchBox", STAGE_STRETCH, offsetof(MaterialStage, stretch.hz), 1.f },
  { "stageWarp", "stageWarpBox", STAGE_WARP, offsetof(MaterialStage, warp.hz), 1.f },
  { "stageEmissive", "stageEmissiveBox", STAGE_EMISSIVE, offsetof(MaterialStage, emissive), 1.f },
  { "stageLighting", "stageLightingBox", STAGE_LIGHTING, offsetof(MaterialStage, lighting.intensity), 1.f },
  { "stageDirtmap", "stageDirtmapBox", STAGE_DIRTMAP, offsetof(MaterialStage, dirtmap.intensity), 1.f },
  { "stageLight", "stageLightBox", STAGE_LIGHT, offsetof(MaterialStage, light.intensity), STAGE_LIGHT_INTENSITY },
  { "stageFlare", NULL, STAGE_FLARE, -1, 0.f },
  { "stageEnvmap", "stageEnvmapBox", STAGE_ENVMAP, offsetof(MaterialStage, envmap.amount), STAGE_ENVMAP_AMOUNT },
  { "stageShell", "stageShellBox", STAGE_SHELL, offsetof(MaterialStage, shell.radius), 1.f },
  { "stageAnimation", "stageAnimationBox", STAGE_ANIMATION, offsetof(MaterialStage, animation.fps), 10.f },
  { "stageLerp", NULL, STAGE_ANIM_LERP, -1, 0.f },
  { "stageTerrain", "stageTerrainBox", STAGE_TERRAIN, -1, 0.f },
  { "stageFlat", NULL, STAGE_LIGHTING_FLAT, -1, 0.f },
};

/**
 * @brief The sprite that a stage flares with when the flare flag is checked.
 */
#define STAGE_FLARE_SPRITE "flare_1"

/**
 * @brief A stage parameter that a Slider edits.
 */
typedef struct {
  const char *identifier;
  ptrdiff_t offset;
  bool placement;
} StageParam;

/**
 * @brief The stage parameters. A parameter that affects light placement places the lights again.
 */
static const StageParam stageParams[] = {
  { "stageColorR", offsetof(MaterialStage, color.r), false },
  { "stageColorG", offsetof(MaterialStage, color.g), false },
  { "stageColorB", offsetof(MaterialStage, color.b), false },
  { "stageColorA", offsetof(MaterialStage, color.a), false },
  { "stagePulseHz", offsetof(MaterialStage, pulse.hz), false },
  { "stageRotateHz", offsetof(MaterialStage, rotate.hz), false },
  { "stageStretchAmplitude", offsetof(MaterialStage, stretch.amplitude), false },
  { "stageStretchHz", offsetof(MaterialStage, stretch.hz), false },
  { "stageWarpHz", offsetof(MaterialStage, warp.hz), false },
  { "stageWarpAmplitude", offsetof(MaterialStage, warp.amplitude), false },
  { "stageEnvmapAmount", offsetof(MaterialStage, envmap.amount), false },
  { "stageShellRadius", offsetof(MaterialStage, shell.radius), false },
  { "stageAnimationFps", offsetof(MaterialStage, animation.fps), false },
  { "stageEmissiveValue", offsetof(MaterialStage, emissive), false },
  { "stageLightingIntensity", offsetof(MaterialStage, lighting.intensity), false },
  { "stageDirtmapIntensity", offsetof(MaterialStage, dirtmap.intensity), false },
  { "stageLightRadius", offsetof(MaterialStage, light.radius), true },
  { "stageLightIntensity", offsetof(MaterialStage, light.intensity), false },
  { "stageLightR", offsetof(MaterialStage, light.color.x), false },
  { "stageLightG", offsetof(MaterialStage, light.color.y), false },
  { "stageLightB", offsetof(MaterialStage, light.color.z), false },
};

/**
 * @brief One axis of a scroll or scale effect, which a TextView edits. The flag of the axis is set
 * only while its value is not zero, because the material parser rejects a zero value.
 */
typedef struct {
  const char *identifier;
  ptrdiff_t offset;
  MaterialStageFlags flag;
} StageAxis;

/**
 * @brief The scroll and scale axes.
 */
static const StageAxis stageAxes[] = {
  { "stageScrollSValue", offsetof(MaterialStage, scroll.s), STAGE_SCROLL_S },
  { "stageScrollTValue", offsetof(MaterialStage, scroll.t), STAGE_SCROLL_T },
  { "stageScaleSValue", offsetof(MaterialStage, scale.s), STAGE_SCALE_S },
  { "stageScaleTValue", offsetof(MaterialStage, scale.t), STAGE_SCALE_T },
};

/**
 * @brief A stage value that a TextView edits, and that resolves the stage again when it changes.
 */
typedef struct {
  const char *identifier;
  ptrdiff_t offset;
  bool integer;
} StageField;

/**
 * @brief The animation frame count and the terrain floor and ceiling.
 */
static const StageField stageFields[] = {
  { "stageAnimationFrames", offsetof(MaterialStage, animation.numFrames), true },
  { "stageTerrainFloor", offsetof(MaterialStage, terrain.floor), false },
  { "stageTerrainCeil", offsetof(MaterialStage, terrain.ceil), false },
};

/**
 * @brief The default terrain floor and ceiling, for a stage that has none.
 */
#define STAGE_TERRAIN_FLOOR 0.f
#define STAGE_TERRAIN_CEIL 64.f

/**
 * @brief The blend factors, in the order the blend selections list them.
 */
static const struct {
  const char *name;
  MaterialBlend blend;
} stageBlends[] = {
  { "one", BLEND_ONE },
  { "zero", BLEND_ZERO },
  { "src_alpha", BLEND_SRC_ALPHA },
  { "one_minus_src_alpha", BLEND_ONE_MINUS_SRC_ALPHA },
  { "src_color", BLEND_SRC_COLOR },
  { "dst_color", BLEND_DST_COLOR },
  { "one_minus_src_color", BLEND_ONE_MINUS_SRC_COLOR },
};

/**
 * @return True if the stage parameter at the offset is a channel of the light color.
 */
static bool isLightColor(ptrdiff_t offset) {
  return offset >= (ptrdiff_t) offsetof(MaterialStage, light.color) &&
         offset < (ptrdiff_t) (offsetof(MaterialStage, light.color) + sizeof(Vec3));
}

/**
 * @return The mask of the scroll or scale axes within the flag, or none.
 */
static MaterialStageFlags axesOf(MaterialStageFlags flag) {
  return flag & (STAGE_SCROLL_S | STAGE_SCROLL_T | STAGE_SCALE_S | STAGE_SCALE_T);
}

/**
 * @return The float parameter of the stage at the given offset.
 */
static float *stageFloat(MaterialStage *stage, ptrdiff_t offset) {
  return (float *) ((byte *) stage + offset);
}

/**
 * @brief Sets the flag of each axis within the mask from its value: a zero axis is not written.
 */
static void resolveStageAxes(MaterialStage *stage, MaterialStageFlags mask) {

  for (size_t i = 0; i < lengthof(stageAxes); i++) {
    if (stageAxes[i].flag & mask) {
      if (*stageFloat(stage, stageAxes[i].offset) != 0.f) {
        stage->flags |= stageAxes[i].flag;
      } else {
        stage->flags &= ~stageAxes[i].flag;
      }
    }
  }
}

/**
 * @return The asset name that the stage shows: `portal` or `reflect` for a subview stage, which
 * has no asset, and otherwise its texture or sprite.
 */
static const char *stageAssetName(const MaterialStage *stage) {

  if (stage->flags & STAGE_PORTAL) {
    return "portal";
  }

  if (stage->flags & STAGE_REFLECT) {
    return "reflect";
  }

  return stage->asset.name;
}

/**
 * @return The summary of the stage for its label: whether it is collapsed, its index, its asset
 * and its effects.
 */
static const char *summary(const StageView *this) {
  static char buf[MAX_STRING_CHARS];

  int32_t index = 1;
  for (const MaterialStage *s = this->material->def->stages; s && s != this->stage; s = s->next) {
    index++;
  }

  const char *name = stageAssetName(this->stage);
  if (!*name) {
    name = (this->stage->flags & STAGE_LIGHT) ? "light" : "none";
  }

  const bool collapsed = $((View *) this, hasClassName, "collapsed");

  Str_Format(buf, sizeof(buf), "%s %d: %s", collapsed ? "[+]" : "[-]", index, name);

  const char *sep = " (";
  for (size_t i = 0; i < lengthof(stageFlags); i++) {
    if (this->stage->flags & stageFlags[i].flag) {
      char flag[MAX_QPATH];
      Str_Copy(flag, stageFlags[i].identifier + strlen("stage"), sizeof(flag));
      flag[0] = (char) tolower(flag[0]);
      Str_Append(buf, va("%s%s", sep, flag), sizeof(buf));
      sep = ", ";
    }
  }

  if (strcmp(sep, " (")) {
    Str_Append(buf, ")", sizeof(buf));
  }

  return buf;
}

/**
 * @brief Shows the values of the stage, and its summary.
 */
static void updateStage(StageView *this) {

  MaterialStage *stage = this->stage;

  $(this->stageTexture, setAttributedText, stageAssetName(stage));

  const View *view = (View *) this;

  for (size_t i = 0; i < lengthof(stageFlags); i++) {
    Control *control = (Control *) $(view, descendantWithIdentifier, stageFlags[i].identifier);
    const bool enabled = (stage->flags | this->openAxes) & stageFlags[i].flag;

    if (control) {
      if (enabled) {
        control->state |= ControlStateSelected;
      } else {
        control->state &= ~ControlStateSelected;
      }
      $(control, stateDidChange);
    }

    View *box = stageFlags[i].box ? $(view, descendantWithIdentifier, stageFlags[i].box) : NULL;
    if (box) {
      if (enabled && !$(box, hasClassName, "enabled")) {
        $(box, addClassName, "enabled");
      } else if (!enabled) {
        $(box, removeClassName, "enabled");
      }
    }
  }

  Vec3 lightColor = stage->light.color;
  if ((stage->flags & STAGE_LIGHT) && Vec3_Equal(lightColor, Vec3_Zero())) {
    lightColor = cgi.MaterialLightColor(this->material->def, stage);
  }

  for (size_t i = 0; i < lengthof(stageParams); i++) {
    Slider *slider = (Slider *) $(view, descendantWithIdentifier, stageParams[i].identifier);
    if (slider) {
      const ptrdiff_t offset = stageParams[i].offset;
      if (isLightColor(offset)) {
        $(slider, setValue, (double) lightColor.xyz[(offset - offsetof(MaterialStage, light.color)) / sizeof(float)]);
      } else {
        $(slider, setValue, (double) *stageFloat(stage, offset));
      }
    }
  }

  for (size_t i = 0; i < lengthof(stageAxes); i++) {
    TextView *textView = (TextView *) $(view, descendantWithIdentifier, stageAxes[i].identifier);
    if (textView) {
      $(textView, setAttributedText, va("%g", *stageFloat(stage, stageAxes[i].offset)));
    }
  }

  for (size_t i = 0; i < lengthof(stageFields); i++) {
    TextView *textView = (TextView *) $(view, descendantWithIdentifier, stageFields[i].identifier);
    const void *value = (byte *) stage + stageFields[i].offset;
    if (stageFields[i].integer) {
      $(textView, setAttributedText, va("%d", *(const int32_t *) value));
    } else {
      $(textView, setAttributedText, va("%g", *(const float *) value));
    }
  }

  $(this->stageBlendSrc, selectOptionWithValue, (ident) (intptr_t) stage->blend.src);
  $(this->stageBlendDest, selectOptionWithValue, (ident) (intptr_t) stage->blend.dest);

  $(this->box.label->text, setText, summary(this));
}

/**
 * @brief SelectDelegate callback for the blend factor selections.
 */
static void didSelectBlend(Select *select, Option *option) {

  StageView *this = (StageView *) select->delegate.self;

  if (!this->stage || !option) {
    return;
  }

  const MaterialBlend blend = (MaterialBlend) (intptr_t) option->value;
  MaterialBlend *factor = select == this->stageBlendSrc ? &this->stage->blend.src : &this->stage->blend.dest;

  if (*factor == blend) {
    return;
  }

  *factor = blend;
  this->stage->flags |= STAGE_BLEND;

  cgi.ResolveMaterialStage(this->material->def, this->stage);
  Cg_ReloadEditorMaterialStages(this->material);
  updateStage(this);
}

/**
 * @brief ButtonDelegate callback for the remove stage button.
 */
static void didClickRemoveStage(Button *button) {

  StageView *this = (StageView *) button->delegate.self;

  if (this->delegate.didRemoveStage) {
    this->delegate.didRemoveStage(this);
  }
}

/**
 * @brief TextViewDelegate callback for the stage asset: `portal` or `reflect` makes the stage a
 * subview, and otherwise the asset is a sprite for a flare stage, and a texture for any other
 * stage. An envmap applies to any of them but a flare.
 */
static void didEndEditingStageTexture(TextView *textView) {

  StageView *this = (StageView *) textView->delegate.self;

  if (!this->stage) {
    return;
  }

  const char *name = textView->attributedText->chars;

  if (!Str_Compare(name, stageAssetName(this->stage))) {
    return;
  }

  if (!Str_Compare(name, "portal") || !Str_Compare(name, "reflect")) {
    *this->stage->asset.name = '\0';
    *this->stage->asset.path = '\0';
    this->stage->flags &= ~(STAGE_TEXTURE | STAGE_DRAW | STAGE_FLARE | STAGE_ANIMATION | STAGE_MASK_SUBVIEW);
    this->stage->flags |= !Str_Compare(name, "portal") ? STAGE_PORTAL : STAGE_REFLECT;
  } else if (*name) {
    Str_Copy(this->stage->asset.name, name, sizeof(this->stage->asset.name));
    this->stage->flags &= ~STAGE_MASK_SUBVIEW;
    if (!(this->stage->flags & STAGE_FLARE)) {
      this->stage->flags |= STAGE_TEXTURE;
    }
  } else {
    *this->stage->asset.name = '\0';
    *this->stage->asset.path = '\0';
    this->stage->flags &= ~(STAGE_TEXTURE | STAGE_DRAW | STAGE_FLARE | STAGE_MASK_SUBVIEW);
  }

  if (!cgi.ResolveMaterialStage(this->material->def, this->stage)) {
    Cg_Warn("Failed to resolve stage asset %s\n", name);
  }

  Cg_ReloadEditorMaterialStages(this->material);
  updateStage(this);
}

/**
 * @brief The completions of the stage asset, and the directory that they are relative to.
 */
typedef struct {
  Array *completions;
  const char *dir;
} StageAssetCompletions;

/**
 * @brief FsEnumerator for completionsForStageTexture: adds an image once, without its
 * extension, or a directory with a trailing slash. Normal, specular and tint maps are not stage
 * assets.
 */
static void completionsForStageTexture_enumerate(const char *path, void *data) {

  StageAssetCompletions *assets = data;
  Array *completions = assets->completions;

  const char *name = path + strlen(assets->dir);
  const char *ext = strrchr(name, '.');

  char completion[MAX_QPATH];

  if (ext == NULL) {
    Str_Format(completion, sizeof(completion), "%s/", name);
  } else {
    if (Str_CaseCompare(ext, ".png") && Str_CaseCompare(ext, ".jpg") && Str_CaseCompare(ext, ".tga") &&
        Str_CaseCompare(ext, ".jxl")) {
      return;
    }

    StripExtension(name, completion, sizeof(completion));

    const char *suffixes[] = { "_norm", "_spec", "_tint" };
    for (size_t i = 0; i < lengthof(suffixes); i++) {
      const size_t len = strlen(completion), slen = strlen(suffixes[i]);
      if (len > slen && !Str_Compare(completion + len - slen, suffixes[i])) {
        return;
      }
    }
  }

  for (size_t i = 0; i < completions->count; i++) {
    if (!Str_Compare(((String *) $(completions, objectAtIndex, i))->chars, completion)) {
      return;
    }
  }

  String *string = $$(String, stringWithCharacters, completion);
  $(completions, addObject, string);
  release(string);
}

/**
 * @brief Comparator for completionsForStageTexture.
 */
static Order completionsForStageTexture_compare(const ident a, const ident b) {
  return (Order) Maxi(-1, Mini(1, Str_Compare(((String *) a)->chars, ((String *) b)->chars)));
}

/**
 * @brief TextViewDelegate callback for the stage asset's completions: the sprites of a flare
 * stage, or the textures of a texture material, and their directories.
 */
static Array *completionsForStageTexture(TextView *textView, const char *prefix) {

  StageView *this = (StageView *) textView->delegate.self;

  if (!this->material) {
    return NULL;
  }

  StageAssetCompletions assets = { .dir = "textures/" };

  if (this->stage && (this->stage->flags & STAGE_FLARE)) {
    assets.dir = "sprites/";
  } else if (this->material->def->context != ASSET_CONTEXT_TEXTURES) {
    return NULL;
  }

  assets.completions = $$(Array, array);

  cgi.EnumerateFiles(va("%s%s*", assets.dir, prefix), completionsForStageTexture_enumerate, &assets);

  $(assets.completions, sort, completionsForStageTexture_compare);

  return assets.completions;
}

/**
 * @brief CheckboxDelegate callback for the stage effects.
 */
static void didToggleStageFlag(Checkbox *checkbox) {

  StageView *this = (StageView *) checkbox->delegate.self;
  const StageFlag *flag = checkbox->delegate.data;

  if (!this->stage) {
    return;
  }

  if ($((Control *) checkbox, isSelected)) {
    this->stage->flags |= flag->flag;

    bool zero = true;
    for (size_t i = 0; i < lengthof(stageAxes); i++) {
      if ((stageAxes[i].flag & flag->flag) && *stageFloat(this->stage, stageAxes[i].offset) != 0.f) {
        zero = false;
      }
    }

    if (flag->offset >= 0 && zero && *stageFloat(this->stage, flag->offset) == 0.f) {
      *stageFloat(this->stage, flag->offset) = flag->value;
    }

    resolveStageAxes(this->stage, flag->flag);

    this->openAxes |= axesOf(flag->flag);

    if (flag->flag == STAGE_COLOR && this->stage->color.r + this->stage->color.g + this->stage->color.b == 0.f) {
      this->stage->color = COLOR_RGB_WHITE;
    }

    if (flag->flag == STAGE_FLARE) {
      this->stage->flags &= ~(STAGE_TEXTURE | STAGE_DRAW | STAGE_ANIMATION | STAGE_ENVMAP);
      Str_Copy(this->stage->asset.name, STAGE_FLARE_SPRITE, sizeof(this->stage->asset.name));
    }

    if (flag->flag == STAGE_ANIMATION) {
      this->stage->animation.numFrames = Maxi(1, this->stage->animation.numFrames);
    }

    if (flag->flag == STAGE_TERRAIN && this->stage->terrain.ceil <= this->stage->terrain.floor) {
      this->stage->terrain.floor = STAGE_TERRAIN_FLOOR;
      this->stage->terrain.ceil = STAGE_TERRAIN_CEIL;
    }

    if (flag->flag == STAGE_LIGHTING_FLAT) {
      this->stage->lighting.mode = STAGE_LIGHTING_MODE_FLAT;
    }
  } else {
    this->stage->flags &= ~flag->flag;

    this->openAxes &= ~axesOf(flag->flag);

    if (flag->flag == STAGE_FLARE) {
      this->stage->flags |= STAGE_TEXTURE;
      Str_Copy(this->stage->asset.name, this->material->def->basename, sizeof(this->stage->asset.name));
    }

    if (flag->flag == STAGE_ANIMATION) {
      this->stage->flags &= ~STAGE_ANIM_LERP;
    }

    if (flag->flag == STAGE_LIGHTING_FLAT) {
      this->stage->lighting.mode = STAGE_LIGHTING_MODE_MATERIAL;
    }

    if (!(this->stage->flags & (STAGE_TEXTURE | STAGE_SHELL | STAGE_MASK_SUBVIEW))) {
      this->stage->flags &= ~STAGE_DRAW;
    }
  }

  cgi.ResolveMaterialStage(this->material->def, this->stage);
  Cg_ReloadEditorMaterialStages(this->material);
  updateStage(this);
}

/**
 * @brief TextViewDelegate callback for the scroll and scale axes.
 */
static void didEndEditingStageAxis(TextView *textView) {

  StageView *this = (StageView *) textView->delegate.self;

  if (!this->stage) {
    return;
  }

  const StageAxis *axis = textView->delegate.data;
  float *value = stageFloat(this->stage, axis->offset);

  const char *text = textView->attributedText->chars;

  char *end;
  const float parsed = strtof(text, &end);

  if (end == text || parsed == *value) {
    $(textView, setAttributedText, va("%g", *value));
    return;
  }

  *value = parsed;
  resolveStageAxes(this->stage, axis->flag);

  cgi.ResolveMaterialStage(this->material->def, this->stage);
  Cg_ReloadEditorMaterialStages(this->material);
  updateStage(this);
}

/**
 * @brief TextViewDelegate callback for the animation frame count and the terrain floor and
 * ceiling. A terrain ceiling must be above its floor, as the material parser requires.
 */
static void didEndEditingStageField(TextView *textView) {

  StageView *this = (StageView *) textView->delegate.self;
  const StageField *field = textView->delegate.data;

  void *value = (byte *) this->stage + field->offset;

  const char *text = textView->attributedText->chars;
  char *end;

  if (field->integer) {
    const long parsed = strtol(text, &end, 10);
    if (end == text || parsed < 1) {
      updateStage(this);
      return;
    }
    *(int32_t *) value = (int32_t) parsed;
  } else {
    const float parsed = strtof(text, &end);
    if (end == text) {
      updateStage(this);
      return;
    }

    const float previous = *(float *) value;
    *(float *) value = parsed;

    if (this->stage->terrain.ceil <= this->stage->terrain.floor) {
      Cg_Warn("Terrain ceiling must be above its floor\n");
      *(float *) value = previous;
      updateStage(this);
      return;
    }
  }

  cgi.ResolveMaterialStage(this->material->def, this->stage);
  Cg_ReloadEditorMaterialStages(this->material);
  updateStage(this);
}

/**
 * @brief SliderDelegate callback for the stage parameters.
 */
static void didSetStageValue(Slider *slider, double value) {

  StageView *this = (StageView *) slider->delegate.self;

  if (!this->stage) {
    return;
  }

  const char *identifier = ((View *) slider)->identifier;

  for (size_t i = 0; i < lengthof(stageParams); i++) {
    if (!Str_Compare(identifier, stageParams[i].identifier)) {

      if (isLightColor(stageParams[i].offset) && Vec3_Equal(this->stage->light.color, Vec3_Zero())) {
        this->stage->light.color = cgi.MaterialLightColor(this->material->def, this->stage);
      }

      float *param = stageFloat(this->stage, stageParams[i].offset);
      if (*param == (float) value) {
        return;
      }

      *param = (float) value;
      this->material->def->dirty = true;

      if (stageParams[i].placement) {
        Cg_UpdateEditorMaterialLights(this->material->def);
      }

      return;
    }
  }

  Cg_Debug("Unknown Slider %s\n", identifier);
}

#pragma mark - View

/**
 * @see View::containsPoint(const View *, const SDL_Point *)
 * @remarks The label straddles the top border of the Box, so it is included, so that a click on
 * any part of it reaches this StageView.
 */
static bool containsPoint(const View *self, const SDL_Point *point) {
  return super(View, self, containsPoint, point) || $((View *) ((Box *) self)->label, containsPoint, point);
}

/**
 * @see View::respondToEvent(View *, const SDL_Event *)
 * @remarks A click on the label collapses or shows the details of the stage. Its label and asset
 * row always show.
 */
static bool respondToEvent(View *self, const SDL_Event *event) {

  bool consumed = false;
  if (event->type == SDL_EVENT_MOUSE_BUTTON_UP && event->button.clicks) {
    if ($((View *) ((Box *) self)->label, didReceiveEvent, event)) {
      const bool collapsed = $(self, hasClassName, "collapsed");
      $((StageView *) self, setCollapsed, !collapsed);
      consumed = true;
    }
  }

  const bool bubbled = super(View, self, respondToEvent, event);
  return consumed || bubbled;
}

#pragma mark - StageView

/**
 * @fn StageView *StageView::initWithStage(StageView *self, RenderMaterial *material, MaterialStage *stage)
 * @memberof StageView
 */
static StageView *initWithStage(StageView *self, RenderMaterial *material, MaterialStage *stage) {

  self = (StageView *) super(Box, self, initWithFrame, NULL);
  if (self) {

    self->material = material;
    self->stage = stage;

    Outlet outlets[] = MakeOutlets(
      MakeOutlet("removeStage", &self->removeStage),
      MakeOutlet("stageTexture", &self->stageTexture),
      MakeOutlet("stageBlendSrc", &self->stageBlendSrc),
      MakeOutlet("stageBlendDest", &self->stageBlendDest)
    );

    $((View *) self, awakeWithResourceName, "ui/editor/StageView.json");
    $((View *) self, resolve, outlets);

    self->removeStage->delegate.self = self;
    self->removeStage->delegate.didClick = didClickRemoveStage;

    self->stageTexture->delegate.self = self;
    self->stageTexture->delegate.didEndEditing = didEndEditingStageTexture;
    self->stageTexture->delegate.completionsForPrefix = completionsForStageTexture;

    for (size_t i = 0; i < lengthof(stageBlends); i++) {
      $(self->stageBlendSrc, addOption, stageBlends[i].name, (ident) (intptr_t) stageBlends[i].blend);
      $(self->stageBlendDest, addOption, stageBlends[i].name, (ident) (intptr_t) stageBlends[i].blend);
    }

    self->stageBlendSrc->delegate.self = self;
    self->stageBlendSrc->delegate.didSelectOption = didSelectBlend;

    self->stageBlendDest->delegate.self = self;
    self->stageBlendDest->delegate.didSelectOption = didSelectBlend;

    for (size_t i = 0; i < lengthof(stageFlags); i++) {
      Checkbox *checkbox = (Checkbox *) $((View *) self, descendantWithIdentifier, stageFlags[i].identifier);
      assert(checkbox);
      assert(stageFlags[i].box == NULL || $((View *) self, descendantWithIdentifier, stageFlags[i].box));

      checkbox->delegate.self = self;
      checkbox->delegate.data = (ident) &stageFlags[i];
      checkbox->delegate.didToggle = didToggleStageFlag;
    }

    for (size_t i = 0; i < lengthof(stageAxes); i++) {
      TextView *textView = (TextView *) $((View *) self, descendantWithIdentifier, stageAxes[i].identifier);
      assert(textView);

      textView->delegate.self = self;
      textView->delegate.data = (ident) &stageAxes[i];
      textView->delegate.didEndEditing = didEndEditingStageAxis;
    }

    for (size_t i = 0; i < lengthof(stageFields); i++) {
      TextView *textView = (TextView *) $((View *) self, descendantWithIdentifier, stageFields[i].identifier);
      assert(textView);

      textView->delegate.self = self;
      textView->delegate.data = (ident) &stageFields[i];
      textView->delegate.didEndEditing = didEndEditingStageField;
    }

    for (size_t i = 0; i < lengthof(stageParams); i++) {
      Slider *slider = (Slider *) $((View *) self, descendantWithIdentifier, stageParams[i].identifier);
      assert(slider);

      slider->delegate.self = self;
      slider->delegate.didSetValue = didSetStageValue;
    }

    updateStage(self);
  }

  return self;
}

/**
 * @fn void StageView::setCollapsed(StageView *self, bool collapsed)
 * @memberof StageView
 */
static void setCollapsed(StageView *self, bool collapsed) {

  View *view = (View *) self;

  if (collapsed && !$(view, hasClassName, "collapsed")) {
    $(view, addClassName, "collapsed");
  } else if (!collapsed) {
    $(view, removeClassName, "collapsed");
  }

  $(self->box.label->text, setText, summary(self));
}

/**
 * @fn void StageView::update(StageView *self)
 * @memberof StageView
 */
static void update(StageView *self) {
  updateStage(self);
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

  ((ViewInterface *) clazz->interface)->containsPoint = containsPoint;
  ((ViewInterface *) clazz->interface)->respondToEvent = respondToEvent;

  ((StageViewInterface *) clazz->interface)->initWithStage = initWithStage;
  ((StageViewInterface *) clazz->interface)->setCollapsed = setCollapsed;
  ((StageViewInterface *) clazz->interface)->update = update;
}

/**
 * @fn Class *StageView::_StageView(void)
 * @memberof StageView
 */
Class *_StageView(void) {
  static Class *clazz;
  static Once once;

  do_once(&once, {
    clazz = _initialize(&(const ClassDef) {
      .name = "StageView",
      .superclass = _Box(),
      .instanceSize = sizeof(StageView),
      .interfaceSize = sizeof(StageViewInterface),
      .initialize = initialize,
    });
  });

  return clazz;
}

#undef _Class
