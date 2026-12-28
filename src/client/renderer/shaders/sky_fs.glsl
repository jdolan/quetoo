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

#version 450

/**
 * @file sky_fs.glsl
 * @brief Samples the sky cubemap or an azimuthal sky stage.
 */

#include "uniforms.glsl"

#define BINDING_UNIFORMS_MATERIAL  1

#include "common.glsl"
#include "material.glsl"

layout (location = 0) in vec3 cubemapCoord;
layout (location = 1) in vec4 stageColor;

layout (location = 0) out vec4 outColor;

/**
 * @brief Projects a direction into azimuthal equidistant UV space.
 */
vec2 directionToAzimuthalEquidistant(in vec3 direction) {

  float theta = acos(clamp(direction.z, -1.0, 1.0));
  float phi = atan(direction.y, direction.x);

  float r = theta / PI;

  return 0.5 + r * vec2(cos(phi), sin(phi)) * 0.5;
}

/**
 * @return The light of the moon's disc in the direction, a unit vector in world space: the part of the
 * moon that the sun lights, as a sphere lit from `sunDirection`, its seas darker, and the rest of it
 * faintly, by the earth's light; nothing outside its disc, whose limb is softened over a fraction of
 * its radius.
 */
vec3 moonLight(in vec3 dir) {

  const float c = dot(dir, moonDirection.xyz);
  const float sinRadius = sqrt(max(1.0 - moonDirection.w * moonDirection.w, 1e-8));
  const float edge = moonDirection.w - sinRadius * sinRadius * .2;

  if (c < edge) {
    return vec3(0.0);
  }

  // the point of the disc, in its radii from its middle, and the moon's surface there, which faces
  // back toward the eye at the middle
  const vec3 point = (dir - moonDirection.xyz * c) / sinRadius;
  const float r = length(point);
  const vec3 normal = point - moonDirection.xyz * sqrt(max(1.0 - r * r, 0.0));

  const float limb = 1.0 - smoothstep(.9, 1.05, r);
  const float lit = smoothstep(-.04, .04, dot(normal, sunDirection.xyz));

  // its seas, as the eye sees them, darker blotches toward its upper left, from the moon's own up,
  // which is the sky's, as it stands above the horizon
  vec3 up = vec3(0.0, 0.0, 1.0) - moonDirection.xyz * moonDirection.z;
  up = length(up) > 1e-4 ? normalize(up) : vec3(1.0, 0.0, 0.0);
  const vec3 right = cross(moonDirection.xyz, up);
  const vec2 p = vec2(dot(point, right), dot(point, up));

  float seas = 0.0;
  seas += 1.0 - smoothstep(.1, .3, distance(p, vec2(-.25, .3)));
  seas += 1.0 - smoothstep(.12, .32, distance(p, vec2(.05, .15)));
  seas += 1.0 - smoothstep(.08, .25, distance(p, vec2(-.35, -.15)));
  seas += .7 * (1.0 - smoothstep(.06, .2, distance(p, vec2(.3, .35))));
  seas += .5 * (1.0 - smoothstep(.1, .3, distance(p, vec2(.1, -.35))));

  const float albedo = 1.0 - .3 * min(seas, 1.0);

  return moonColor.rgb * albedo * limb * (lit + .025);
}

/**
 * @return The halo about the moon in the direction, of the cosine `c` of its angle from the moon: its
 * light that the air scatters, bright at the limb of its disc and fading over some degrees beyond it,
 * as bright as `moonColor.w` times its disc, and none over the disc, whose seas it would wash out.
 */
vec3 moonHalo(in float c) {

  const float beyond = acos(clamp(c, -1.0, 1.0)) - acos(moonDirection.w);
  if (beyond <= 0.0) {
    return vec3(0.0);
  }

  // within a degree of the limb, and within some six
  const float near = exp(-beyond / 0.016);
  const float far = exp(-beyond / 0.1);

  return moonColor.rgb * moonColor.w * (.5 * near + .15 * far);
}

/**
 * @brief Applies the material stage transform to sky UVs.
 */
vec2 transformStageUv(in vec2 uv) {

  if ((material.flags & STAGE_ROTATE) == STAGE_ROTATE) {
    vec2 center = uv - 0.5;
    float theta = ticks * 0.001 * material.rotate * TWO_PI;
    center = mat2(cos(theta), -sin(theta), sin(theta), cos(theta)) * center;
    uv = center + 0.5;
  }

  if ((material.flags & STAGE_SCROLL_S) == STAGE_SCROLL_S) {
    uv.s += material.scroll.s * ticks * 0.001;
  }

  if ((material.flags & STAGE_SCROLL_T) == STAGE_SCROLL_T) {
    uv.t += material.scroll.t * ticks * 0.001;
  }

  if ((material.flags & (STAGE_SCALE_S | STAGE_SCALE_T)) != 0) {
    vec2 center = uv - 0.5;
    center /= vec2(
      (material.flags & STAGE_SCALE_S) == STAGE_SCALE_S ? material.scale.s : 1.0,
      (material.flags & STAGE_SCALE_T) == STAGE_SCALE_T ? material.scale.t : 1.0
    );
    uv = center + 0.5;
  }

  return uv;
}

/**
 * @brief Shades sky surfaces from the cubemap or the active material stage.
 */
void main(void) {

  if (wireframe != 0) {
    outColor = vec4(1.0);
    return;
  }

  if (material.flags == STAGE_NONE) {

    outColor = texture(textureSky, normalize(cubemapCoord));

    // the cubemap is addressed with x mirrored (see skyProjection), and the sun is not
    const vec3 dir = normalize(cubemapCoord) * vec3(-1.0, 1.0, 1.0);

    outColor.rgb = skyLight(outColor.rgb, dir);

    // the sun and the moon go out below the level, a pixel's width softened, as behind a sea's
    // horizon: the land of a flat world, carried on, meets the sky there and hides them. Faded into
    // the sky, the land shows the sky without them, and so must what stands where it would, beyond
    // it: the sky's walls, and the far sky behind land that is culled beyond the horizon
    const float level = clamp(dir.z / max(fwidth(dir.z), 1e-6) + 0.5, 0.0, 1.0);

    // the sun's disc, its limb softened over a fraction of its radius, and the corona about it,
    // which blooms; the fog veils them as it does the sky behind them
    const float c = dot(dir, sunDirection.xyz);
    const float limb = (1.0 - sunDirection.w) * .15;
    const float disc = smoothstep(sunDirection.w - limb, sunDirection.w + limb, c);
    outColor.rgb += sunColor.rgb * (disc + .02 * pow(max(c, 0.0), 4096.0)) * level;

    // and the moon's, where there is one, and its halo
    if (moonColor.r + moonColor.g + moonColor.b > 0.0) {
      outColor.rgb += moonLight(dir) * level;

      if (moonColor.w > 0.0) {
        outColor.rgb += moonHalo(dot(dir, moonDirection.xyz)) * level;
      }
    }

    outColor.rgb = mix(outColor.rgb, fogColor.rgb, skyFogFactor(cubemapCoord));

  } else {

    vec2 st = directionToAzimuthalEquidistant(normalize(cubemapCoord));
    st = transformStageUv(st);

    outColor = sampleMaterialStage(st) * stageColor;

    // the haze takes its part of a stage drawn over the hazed sky, by approaching the value that
    // leaves the sky as it is, as the fog does a stage over the world; an opaque one is hazed
    const float haze = hazeFactor(cubemapCoord);
    if (material.neutralColor < 0.0) {
      outColor.rgb = mix(outColor.rgb, fogColor.rgb, haze);
    } else {
      outColor = mix(vec4(vec3(material.neutralColor), material.neutralAlpha), outColor, 1.0 - haze);
    }
  }
}
