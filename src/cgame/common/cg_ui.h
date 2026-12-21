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

#include <ObjectivelyMVC/Image.h>

#include "cg_types.h"

/**
 * @brief Loads the named pic as an Image: an SVG rasterized at the window's pixel density
 * times `scale`, so that it is sharp at the size it is drawn, or else whatever raster
 * `cgi.LoadSurface` finds.
 * @param name The pic name without extension, e.g. `pics/shotgun`.
 * @param scale The factor the image is drawn at relative to its intrinsic size, so that a
 * vector drawn smaller than its canvas is rasterized at that size rather than minified.
 * Ignored for the raster fallback. The Image still reports its intrinsic size in points, so
 * the caller applies `scale` to the frame as before.
 * @return The Image, or `NULL` if none was found. The caller owns a reference.
 */
Image *Cg_LoadImageScaled(const char *name, float scale);

/**
 * @brief Cg_LoadImageScaled at the intrinsic size.
 */
Image *Cg_LoadImage(const char *name);

/**
 * @brief Registers a TTF from the game filesystem with MVC under the given family, so that
 * stylesheets can name it. MVC keeps one face for each family, and draws its bold and italic
 * from it, so a weight of its own is a family of its own: `Libre Franklin SemiBold`.
 * @param path The TTF's path, e.g. `ui/fonts/Rajdhani-Bold.ttf`.
 * @param family The family that stylesheets name it by, in `font-family`.
 */
void Cg_CacheFont(const char *path, const char *family);

/**
 * @brief Initializes the user interface.
 */
void Cg_InitUi(void);

/**
 * @brief Installs the HUD, once the modules are initialized.
 */
void Cg_InitHudUi(void);
void Cg_ShutdownUi(void);
void Cg_ClearUi(void);
void Cg_Drop(const char *message, const char *address);
void Cg_UpdateLoading(const ClientLoading loading);
int32_t Cg_UpdateInstaller(const InstallerStatus *status);

#if defined(__CG_LOCAL_H__)
void Cg_BindCvar(const Inlet *inlet, ident obj);

/**
 * @brief Makes the offscreen framebuffer that a model preview is drawn to, at the size given: a
 * framebuffer of another size is dropped first, with the picture of it that the view holds. It
 * clears to the view's background color, or to the dark of Quetoo's panels if the view has none.
 * @param framebuffer The preview's framebuffer, which is `NULL` before it is made.
 * @param view The view that shows the preview.
 * @param size The size of the preview's viewport.
 */
void Cg_ResizePreviewFramebuffer(Framebuffer **framebuffer, ImageView *view, SDL_Size size);

/**
 * @brief Drops the preview's framebuffer, and the picture of it that the view holds.
 */
void Cg_ReleasePreviewFramebuffer(Framebuffer **framebuffer, ImageView *view);

/**
 * @brief Resolves the preview that was drawn to the framebuffer, and shows it in the view.
 */
void Cg_PresentPreview(Framebuffer *framebuffer, ImageView *view);
#endif
