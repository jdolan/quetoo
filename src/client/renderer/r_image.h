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

#pragma once

#include "r_types.h"

/**
 * @brief Screenshot types.
 */
typedef enum {
  SCREENSHOT_NONE,
  SCREENSHOT_DEFAULT,
  SCREENSHOT_VIEW,
} RenderScreenshotType;

/**
 * @brief Decides whether to read back a rendered frame, before its download begins.
 * @param timestamp The time at which the frame was rendered, in nanoseconds since SDL started. The
 * filter may change it to place the frame on its own clock. The `RenderVideoFrameFunc` receives
 * the changed value.
 * @param data The user data given to `R_SetVideoFrameCallback`.
 * @return True to read the frame back, false to skip it.
 */
typedef bool (*RenderVideoFrameFilter)(uint64_t *timestamp, void *data);

/**
 * @brief Receives a rendered frame, which it then owns.
 * @param surface The frame, as a top-down BGR24 surface.
 * @param timestamp The time at which the frame was rendered, in nanoseconds since SDL started, or
 * the value that the `RenderVideoFrameFilter` gave it.
 * @param data The user data given to `R_SetVideoFrameCallback`.
 */
typedef void (*RenderVideoFrameCallback)(SDL_Surface *surface, uint64_t timestamp, void *data);

RenderImage *R_LoadImage(const char *name, RenderImageType type);
RenderScreenshotType R_PendingScreenshot(void);
void R_Screenshot(void);
bool R_SaveScreenshot(const char *path);
void R_SetVideoFrameCallback(RenderVideoFrameCallback callback, RenderVideoFrameFilter filter, void *data);

#if defined(__R_LOCAL_H__)
void R_ReadVideoFrame(void);
void R_FlushVideoFrames(void);
void R_Screenshot_f(void);
void R_DumpImages_f(void);
void R_InitImages(void);
void R_FreeImage(RenderMedia *media);
void R_ReloadImage(RenderImage *image);
bool R_RetainImage(RenderMedia *self);

#endif
