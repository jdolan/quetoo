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

#include "cg_aces.h"
#include "cg_aces_preview.h"

/**
 * @brief How fast the propellers turn, in degrees per millisecond: under 10 degrees a frame at 60, so that no rotary seems to run
 * backward.
 */
#define PREVIEW_PROPELLER .5f

/**
 * @brief How fast the propellers and wheels of an aircraft that is animated turn, in degrees per millisecond, and how long each
 * control takes through its range and back, in milliseconds. The controls' differ, so that a part that moves with the wrong one
 * shows.
 */
#define PREVIEW_ANIMATE_TURN .045f
#define PREVIEW_ANIMATE_ELEVATOR 5000.f
#define PREVIEW_ANIMATE_AILERON 6000.f
#define PREVIEW_ANIMATE_RUDDER 7000.f

/**
 * @brief The aircraft that `viewModel` shows.
 */
static CGameAircraftPreview viewed;

static CGamePrepareModelViewHook previous;

/**
 * @brief `Populate` for an aircraft.
 */
static void Cg_PopulateAircraft(ModelView *view, const Vec3 origin, const Vec3 angles) {

  CGameAircraftPreview *preview = view->data;

  const uint32_t ticks = cgi.client->ticks;
  if (preview->animating) {
    preview->animated += ticks - preview->ticks;
  }
  preview->ticks = ticks;

  const float turn = fmodf(preview->animated * PREVIEW_ANIMATE_TURN, 360.f);

  const float deflections[CG_NUM_DEFLECTIONS] = {
    [CG_DEFLECTION_ELEVATOR] = sinf(2.f * (float) M_PI * preview->animated / PREVIEW_ANIMATE_ELEVATOR),
    [CG_DEFLECTION_AILERON] = sinf(2.f * (float) M_PI * preview->animated / PREVIEW_ANIMATE_AILERON),
    [CG_DEFLECTION_RUDDER] = sinf(2.f * (float) M_PI * preview->animated / PREVIEW_ANIMATE_RUDDER),
  };

  Cg_AddAircraftPreview(&view->assetView.scene, preview->aircraft, preview->livery, preview->cockpit, origin, angles,
                        preview->still ? turn : fmodf(ticks * PREVIEW_PROPELLER, 360.f), turn, deflections);
}

/**
 * @brief `Reset` for an aircraft, whose moving parts come to rest.
 */
static void Cg_ResetAircraft(ModelView *view) {
  ((CGameAircraftPreview *) view->data)->animated = 0;
}

/**
 * @brief Has the view, whose model is the aircraft's, show the whole of it.
 */
static void Cg_ShowAircraft(ModelView *view, CGameAircraftPreview *preview) {

  view->bounds = Cg_AircraftPreviewBounds(preview->aircraft);
  view->Populate = Cg_PopulateAircraft;
  view->Reset = Cg_ResetAircraft;
  view->data = preview;
}

void Cg_PreviewAircraft(ModelView *view, CGameAircraftPreview *preview, const char *setting) {

  char name[MAX_QPATH];
  Str_Copy(name, setting ?: "", sizeof(name));

  char *slash = strchr(name, '/');
  if (slash) {
    *slash = '\0';
  }

  Str_Copy(preview->livery, slash ? slash + 1 : "", sizeof(preview->livery));

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    if (!Str_CaseCompare(a->name, name)) {
      preview->aircraft = i;

      if ($((AssetView *) view, setAsset, va("aircraft/%s", Pm_AircraftModel(a)))) {
        Cg_ShowAircraft(view, preview);
      }
      return;
    }
  }

  $((AssetView *) view, setAsset, NULL);
}

/**
 * @return The index of the aircraft whose model is in the folder, which is the one of the folder's name if several share it, or -1.
 */
static int32_t Cg_AircraftOfModel(const char *folder) {

  int32_t aircraft = -1;

  for (int32_t i = 0; i < Pm_NumAircraft(); i++) {
    const PMoveAircraft *a = Pm_Aircraft(i);

    if (!Str_Compare(a->name, folder)) {
      return i;
    }

    if (aircraft < 0 && !Str_Compare(Pm_AircraftModel(a), folder)) {
      aircraft = i;
    }
  }

  return aircraft;
}

/**
 * @brief ButtonDelegate for Pilot, which takes the pilot out of the cockpit and seats them again.
 */
static void Cg_DidClickPilot(Button *button) {
  viewed.cockpit = !viewed.cockpit;
}

/**
 * @brief ButtonDelegate for Animate, which moves what moves of the aircraft, and stops it where it is.
 */
static void Cg_DidClickAnimate(Button *button) {
  viewed.animating = !viewed.animating;
  $(button->title, setText, viewed.animating ? "Stop" : "Animate");
}

/**
 * @brief Adds a Button to the viewer's controls.
 */
static void Cg_AddControl(View *controls, const char *title, void (*didClick)(Button *button)) {

  Button *button = $(alloc(Button), initWithTitle, title);
  button->delegate.didClick = didClick;

  $(controls, addSubview, (View *) button);
  release(button);
}

static void Cg_PrepareModelView_Aces(ModelView *view, View *controls) {

  char folder[MAX_QPATH];
  Str_Copy(folder, view->path, sizeof(folder));

  char *file = strrchr(folder, '/');
  if (file) {
    *file++ = '\0';
  }

  // the airframe is the folder's own model, and the others in it are parts
  const char *name = Basename(folder);
  const int32_t aircraft = file && Str_HasPrefix(folder, "models/aircraft/") && !Str_Compare(file, name) ? Cg_AircraftOfModel(name) : -1;

  if (aircraft < 0) {
    previous(view, controls);
    return;
  }

  // another livery is worn as the aircraft was, and another aircraft is shown at rest
  if (view->data != &viewed || viewed.aircraft != aircraft) {
    viewed = (CGameAircraftPreview) { .aircraft = aircraft, .still = true };
  }

  Str_Copy(viewed.livery, view->skin, sizeof(viewed.livery));

  Cg_ShowAircraft(view, &viewed);

  Cg_AddControl(controls, "Pilot", Cg_DidClickPilot);
  Cg_AddControl(controls, viewed.animating ? "Stop" : "Animate", Cg_DidClickAnimate);
}

void Cg_InstallPreview(void) {
  previous = Cg_PrepareModelView;
  Cg_PrepareModelView = Cg_PrepareModelView_Aces;
}
