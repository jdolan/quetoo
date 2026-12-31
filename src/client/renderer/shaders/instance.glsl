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

#ifndef _INSTANCE_GLSL_
#define _INSTANCE_GLSL_

/**
 * @file instance.glsl
 * @brief The per-instance attributes of an instanced mesh draw, and the transforms they drive.
 * @remarks Include this in a vertex shader compiled with `-DINSTANCED`, after `uniforms.glsl`. The
 * attributes are read from a third vertex buffer, at the instance rate, laid out as
 * `RenderInstanceData` in `r_instance.c`, and numbered after the mesh's two frames' (0 to 8).
 */

/**
 * @brief The instance's origin, and its scale.
 */
layout (location = 9) in vec4 inInstanceOrigin;

/**
 * @brief The instance's angles, in degrees: pitch, yaw and roll.
 */
layout (location = 10) in vec4 inInstanceAngles;

/**
 * @brief The instance's color, which the entity's multiplies.
 */
layout (location = 11) in vec4 inInstanceColor;

/**
 * @return The matrix that rotates a model by the angles, scales it and places it at the origin, as
 * `Mat4_FromRotationTranslationScale` does. Its general case holds for those it takes apart, where
 * a zero angle makes the rest of its terms vanish. The columns here are the rows there.
 */
mat4 instanceMatrix(vec3 angles, vec3 origin, float scale) {

  const vec3 a = angles * (6.28318530717958647692 / 360.0);

  const float sp = sin(a.x), cp = cos(a.x);
  const float sy = sin(a.y), cy = cos(a.y);
  const float sr = sin(a.z), cr = cos(a.z);

  return mat4(
    vec4((cp * cy) * scale, (cp * sy) * scale, (-sp) * scale, 0.0),
    vec4((sr * sp * cy - cr * sy) * scale, (sr * sp * sy + cr * cy) * scale, (sr * cp) * scale, 0.0),
    vec4((cr * sp * cy + sr * sy) * scale, (cr * sp * sy - sr * cy) * scale, (cr * cp) * scale, 0.0),
    vec4(origin, 1.0)
  );
}

/**
 * @return The matrix that places the model at the instance.
 */
mat4 instanceMatrix(void) {
  return instanceMatrix(inInstanceAngles.xyz, inInstanceOrigin.xyz, inInstanceOrigin.w);
}

/**
 * @return The share of the instance's pixels, from 0 to 1, that dissolve as it nears the distance
 * beyond which it is not drawn. A map's models dissolve over the last eighth of that distance, and
 * so do an instance's, by their own distance rather than their batch's.
 * @param fade The distance, and the width of the band in which the instance dissolves, or a
 * distance of 0 for an instance that does not dissolve. Its other components are for the shaders
 * that cull by the model's radius.
 */
float instanceDissolve(vec4 fade, vec3 origin) {

  if (fade.x <= 0.0) {
    return 0.0;
  }

  return clamp((distance(origin, viewOrigin()) - (fade.x - fade.y)) / fade.y, 0.0, 1.0);
}

/**
 * @return The share of the instance's pixels that dissolve, as `instanceDissolve` has it, or, for the distant
 * version of a model, which the instance's model fades into where it fades out, minus the share that it
 * dissolves nearer than that: the pixels that the model keeps, so that the two together leave none bare. The
 * distant version is a negative share, and none of it at all is drawn at -1.
 * @param lod The distance within which the distant version is not yet drawn, and the width of the band in
 * which it fades in, or a distance of 0 for the model's own.
 */
float instanceDissolve(vec4 fade, vec4 lod, vec3 origin) {

  if (lod.x > 0.0) {
    const float d = distance(origin, viewOrigin());
    if (d < lod.x) {
      return -(1.0 - clamp((d - (lod.x - lod.y)) / lod.y, 0.0, 1.0));
    }
  }

  return instanceDissolve(fade, origin);
}

/**
 * @brief The most wakes that lean the instances of one entity, and how many of its radii from its middle a wake
 * reaches.
 * @remarks MUST match `MAX_INSTANCE_WAKES` in `r_instance.h`, and `R_WAKE_REACH` in `r_instance.c`.
 */
#define MAX_INSTANCE_WAKES 4
#define WAKE_REACH 3.0

/**
 * @brief A wake: its start and the radius there, its end and the radius there, the direction that it blows in and
 * its swirl about that, and its speed at its start and at its end. One with no radius is none.
 */
struct InstanceWake {
  vec4 start;
  vec4 end;
  vec4 direction;
  vec4 speed;
};

/**
 * @return The velocity, across the ground, of the wake that blows the strongest at the point. As `Pm_WakeAt` has
 * it, the air blows along a wake the less the farther it is from its middle, and turns about it as a vortex. The
 * stretches of one wake overlap where they meet, so that they are not added.
 */
vec2 instanceWake(vec3 point, InstanceWake wakes[MAX_INSTANCE_WAKES]) {

  vec2 strongest = vec2(0.0);

  for (int i = 0; i < MAX_INSTANCE_WAKES; i++) {
    const InstanceWake wake = wakes[i];

    if (wake.start.w <= 0.0) {
      break;
    }

    const vec3 line = wake.end.xyz - wake.start.xyz;
    const float along = clamp(dot(point - wake.start.xyz, line) / max(dot(line, line), 0.0001), 0.0, 1.0);

    const vec3 offset = point - (wake.start.xyz + along * line);
    const float radius = mix(wake.start.w, wake.end.w, along);
    const float r2 = dot(offset, offset) / (radius * radius);

    const float gauss = exp(-r2);
    const float edge = max(1.0 - sqrt(r2) / WAKE_REACH, 0.0);
    const float vortex = wake.direction.w * (1.0 - gauss) / max(r2, 0.0001) * edge * edge;

    const vec3 velocity = wake.direction.xyz * mix(wake.speed.x, wake.speed.y, along) * gauss * edge
                        - cross(wake.direction.xyz, offset) * vortex;

    if (dot(velocity.xy, velocity.xy) > dot(strongest, strongest)) {
      strongest = velocity.xy;
    }
  }

  return strongest;
}

/**
 * @return How far the wind carries the point of an instance, in world space, from where it stands in still
 * air. It bends by the square of its height above the instance's origin, so that its foot stays put, and its
 * top falls as it leans. The gusts are the pattern that `Pm_WindAt` flies aircraft through, so that one is
 * seen to roll over a field as it is felt above it; and each instance shivers in its own time, by where it
 * stands. A wake that passes over it adds to the wind, and beats at it faster.
 * @param wind The wind's direction, its speed, and its gusts' peak.
 * @param gusts The gusts' wave number, how far the wind has carried them, their age, and the lean of a unit's
 * height at a scale of 1, for each unit per second: 0 for an instance that stands still.
 * @param wakes The wakes that reach the entity.
 * @param rate How fast the instance shivers, in radians per second.
 */
vec3 instanceSway(vec3 position, vec4 wind, vec4 gusts, InstanceWake wakes[MAX_INSTANCE_WAKES], float rate) {

  const float height = position.z - inInstanceOrigin.z;

  if (gusts.w <= 0.0 || height <= 0.0) {
    return vec3(0.0);
  }

  const vec2 origin = inInstanceOrigin.xy;

  const float along = (dot(origin, wind.xy) - gusts.y) * gusts.x;
  const float across = dot(origin, vec2(-wind.y, wind.x)) * gusts.x;
  const float age = gusts.z;

  const float gust = (sin(along + 0.3 * across + age)
                    + sin(0.43 * along - 0.7 * across + 0.59 * age + 1.0)
                    + sin(1.9 * along + 0.2 * across - 1.6 * age + 2.0)) / 3.0;

  const float seconds = float(ticks) * 0.001;
  const float shiver = sin(seconds * rate + dot(origin, vec2(0.71, 1.13)));
  const float beat = sin(seconds * 4.0 * rate + dot(origin, vec2(2.3, 1.7)));

  const vec2 velocity = wind.xy * max(wind.z + wind.w * gust, 0.0) * (1.0 + 0.3 * shiver)
                      + instanceWake(position, wakes) * (1.0 + 0.4 * beat);

  const float speed = length(velocity);
  if (speed <= 0.0) {
    return vec3(0.0);
  }

  // it gives to a light wind the most readily, and never lies flat, however hard it blows
  const float most = 0.7 * height;
  const float lean = most * (1.0 - exp(-gusts.w * speed * height * height / inInstanceOrigin.w / most));

  return vec3(velocity / speed * lean, -0.5 * lean * lean / height);
}

#endif
