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

/**
 * @file gamma.glsl
 * @brief Decodes colors to linear light, and encodes them again.
 */

/**
 * @brief The gamma by which colors are encoded: textures, lights, and the scene as it is drawn, as the
 * display takes them. Light is summed, reflected and tone mapped decoded, in linear terms, as light
 * adds, and the result encoded again.
 */
#define GAMMA 2.2

/**
 * @return The gamma-encoded color, decoded to linear.
 */
vec3 toLinear(in vec3 color) {
  return pow(max(color, vec3(0.0)), vec3(GAMMA));
}

/**
 * @return The linear color, gamma-encoded.
 */
vec3 toGamma(in vec3 color) {
  return pow(max(color, vec3(0.0)), vec3(1.0 / GAMMA));
}
