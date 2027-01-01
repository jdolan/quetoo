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
 * @file The ground's detail stage, which only the `bsp_fs_detail` variant of the BSP fragment shader holds, so that the surfaces that have
 * none do not carry it. Included after `material.glsl`, whose uniforms and samplers it reads.
 */

/**
 * @brief A hash of a lattice point, from PCG: the same on every GPU, and in the offline look's numpy.
 */
uint detailHash(in ivec2 cell) {
  uvec2 q = uvec2(cell) * 1664525u + 1013904223u;
  q.x += q.y * 1664525u;
  q.y += q.x * 1664525u;
  q ^= q >> 16u;
  q.x += q.y * 1664525u;
  q.y += q.x * 1664525u;
  q ^= q >> 16u;
  return q.x ^ q.y;
}

/**
 * @brief Value noise from 0 to 1, smooth, with features about a unit across, and no repeat.
 */
float detailNoise(in vec2 p) {
  const vec2 f = fract(p);
  const ivec2 c = ivec2(floor(p));
  const vec2 u = f * f * (3.0 - 2.0 * f);
  const float a = float(detailHash(c) >> 8u) * (1.0 / 16777216.0);
  const float b = float(detailHash(c + ivec2(1, 0)) >> 8u) * (1.0 / 16777216.0);
  const float d = float(detailHash(c + ivec2(0, 1)) >> 8u) * (1.0 / 16777216.0);
  const float e = float(detailHash(c + ivec2(1, 1)) >> 8u) * (1.0 / 16777216.0);
  return mix(mix(a, b, u.x), mix(d, e, u.x), u.y);
}

/**
 * @brief Samples one of the tiles that a detail stage's texture holds, one above the other: the gravel, the rock and the cobbles, each repeating at its own
 * scale. A sheet of two tiles (an older map's) has no cobbles, and is read as it always was.
 * @details The repeat is taken by hand, so that the gradients are of the coordinate as it runs on, and the filter does not meet the seam, which a half
 * texel's inset keeps from the other tile.
 * @param q The coordinate, in tiles.
 * @param row 0 for the gravel, 1 for the rock, 2 for the cobbles.
 */
vec3 detailTile(in vec2 q, in float row) {
  // the inset is half a texel of the mip that the filter reads, or the filter, which blurs over more than a texel in the distance, reaches the other tile
  const vec2 dx = dFdx(q), dy = dFdy(q);
  const vec2 extent = vec2(textureSize(textureStage, 0));
  const float rows = floor(extent.y / extent.x + 0.5);
  const float level = log2(max(max(length(dx), length(dy)) * extent.x, 1.0));
  const float inset = 0.5 * exp2(level) / extent.x;
  const vec2 f = clamp(fract(q), vec2(inset), vec2(1.0 - inset));
  return textureGrad(textureStage, vec2(f.x, (f.y + row) / rows), dx * vec2(1.0, 1.0 / rows), dy * vec2(1.0, 1.0 / rows)).rgb;
}

/**
 * @brief One texel of the detail map, as the stage reads it: a road in the red, green and blue channels as they are, or, where the land is built and the
 * painter has marked it (blue 255 with red below), no road, and the street's signed distance (red, as blue has a road's) in the fourth of the result's values.
 * @param texel The texel, clamped to the map.
 * @param street Set to the signed distance of a street or a road, the same encoding in either, 128 at the edge.
 * @param built Set to 1 where the texel is marked built, else 0.
 */
vec4 detailTexel(in ivec2 texel, out float street, out float built) {
  const ivec2 last = textureSize(textureStageNext, 0) - 1;
  const vec4 raw = texelFetch(textureStageNext, clamp(texel, ivec2(0), last), 0);
  built = (raw.b * 255.0 > 254.5 && raw.r * 255.0 < 254.5) ? 1.0 : 0.0;
  street = built > 0.5 ? raw.r * 255.0 : raw.b * 255.0;
  return built > 0.5 ? vec4(0.0, 0.0, 0.0, raw.a) : raw;
}

/**
 * @brief The ground's detail near the eye, from the painter's detail map (`terrainfu detailmap`): road edges, a worn verge, ruts.
 * @details The map's red is the road's half width, a sixteenth of a unit a step (the widest road in reach of the pixel, so that it is plain at the road's
 * edge, and large at a square or a junction), its green the direction, its blue the road's edge as a signed distance (128 at the edge, a quarter of a unit a
 * step, more inside the road), and its alpha the distance to the nearest hedge or wall. The distance is filtered, which a signed one survives where an
 * unsigned one would round off its kink. The road is the stage's own texture, whose colors the season's material chooses; it is modulated, never tinted.
 * @return The stage's color, with its cover in alpha, to be blended over the ground by `src_alpha one_minus_src_alpha`.
 */
vec4 detailStage(in vec3 modelPosition, in vec3 modelNormal) {

  const vec2 uv = vec2(modelPosition.x - material.detailX, material.detailY - modelPosition.y) * material.detailScale;
  const vec2 p = modelPosition.xy;

  // every sample is taken before the map's edge is tested, for the derivatives' sake
  const vec2 inside = clamp(uv, vec2(0.0), vec2(1.0));
  // the map, filtered by hand, so that a built texel's marker (see `detailTexel`) is not averaged into a road's numbers
  const vec2 at = inside * vec2(textureSize(textureStageNext, 0)) - 0.5;
  const ivec2 base = ivec2(floor(at));
  const vec2 t = fract(at);
  float s00, s10, s01, s11, b00, b10, b01, b11;
  const vec4 v00 = detailTexel(base, s00, b00), v10 = detailTexel(base + ivec2(1, 0), s10, b10);
  const vec4 v01 = detailTexel(base + ivec2(0, 1), s01, b01), v11 = detailTexel(base + ivec2(1, 1), s11, b11);
  const vec4 filtered = mix(mix(v00, v10, t.x), mix(v01, v11, t.x), t.y);
  const float streetDistance = mix(mix(s00, s10, t.x), mix(s01, s11, t.x), t.y);
  const float builtShare = mix(mix(b00, b10, t.x), mix(b01, b11, t.x), t.y);

  // the edge is not a ruler's: moved by a noise of a few decimeters at two scales, which also hides the stair of the painting
  const float wander = (detailNoise(p * 1.7) - 0.5) * 0.5 + (detailNoise(p * 0.45 + 17.0) - 0.5) * 0.9;
  const float painted = (filtered.b * 255.0 - 128.0) * 0.25;
  const float edge = painted + wander;
  const float width = max(fwidth(edge), 0.02);
  const float halfWidth = filtered.r * 255.0 / 16.0;

  const float road = smoothstep(-width, width, edge);

  // tufts of the verge bite into the road's edge, and the verge itself is patchy
  const float tufts = detailNoise(p * 3.1 + 5.0);
  const float verge = smoothstep(-2.4 + 1.6 * tufts, -0.2 + 0.6 * tufts, edge) * (1.0 - road) * (0.3 + 0.7 * detailNoise(p * 0.9 + 9.0));

  // the stage's texture, at two scales that do not divide each other, the second turned, so that it does not repeat in any way that the eye can find
  const vec3 gravel = detailTile(p * 0.233, 0.0);
  const vec3 broad = detailTile(vec2(p.y, -p.x) * 0.0617 + 0.31, 0.0);
  const float light = 0.65 + 0.7 * dot(broad, vec3(0.333));
  vec3 color = gravel * light;

  // two ruts, a meter and a half apart about the road's middle, and always that far apart: the pair wanders together, by one slow noise. The coordinate across
  // the road is signed by the edge's gradient against the road's normal, which the map's direction gives. Each rut is a soft band, faintly darker than the
  // gravel and strong here and gone there; none where the road is a square or a junction, whose half width is large. A side road has patchy grass between
  // them, in the verge's own muted green.
  const vec2 texel = 1.0 / vec2(textureSize(textureStageNext, 0));
  const float rise = texture(textureStageNext, inside + vec2(texel.x, 0.0)).b - texture(textureStageNext, inside - vec2(texel.x, 0.0)).b;
  const float run = texture(textureStageNext, inside - vec2(0.0, texel.y)).b - texture(textureStageNext, inside + vec2(0.0, texel.y)).b;
  const float bearing = float(floor(filtered.g * 255.0 + 0.5)) * (3.14159265 / 256.0);
  const vec2 normal = vec2(-sin(bearing), cos(bearing));
  const float across = (halfWidth - painted) * (dot(vec2(rise, run), normal) > 0.0 ? -1.0 : 1.0) - 0.4 * (detailNoise(p * 0.11 + 3.0) - 0.5);
  const float lane = 1.0 - smoothstep(3.6, 5.0, halfWidth);
  const float rutsLeft = 1.0 - smoothstep(0.0, 0.3, abs(across + 0.75));
  const float rutsRight = 1.0 - smoothstep(0.0, 0.3, abs(across - 0.75));
  const float use = smoothstep(0.25, 0.65, detailNoise(p * 0.07 + 41.0));
  const float ruts = max(rutsLeft, rutsRight) * use * lane * road;
  const float patches = smoothstep(0.45, 0.7, detailNoise(p * 0.8 + 71.0)) * smoothstep(0.3, 0.6, detailNoise(p * 0.13 + 5.0));
  const float strip = (1.0 - smoothstep(0.25, 0.65, abs(across))) * (1.0 - smoothstep(3.4, 3.8, halfWidth)) * lane * road * patches;
  color *= 1.0 - 0.13 * ruts;
  color = mix(color, color * vec3(0.72, 0.8, 0.5), 0.6 * strip);

  // the verge is the same ground, worn and darker, with the grass coming up through it
  color = mix(color, color * vec3(0.72, 0.8, 0.5), verge * 0.9);

  float alpha = max(road * 0.95, verge * 0.55);
  alpha *= step(0.0, uv.x) * step(uv.x, 1.0) * step(0.0, uv.y) * step(uv.y, 1.0);

  // the cobbles of a village's or a town's street, where the painter marked the land built and a street runs: the same edge as a road's, wandering in the same way,
  // and the sheet's third tile, laid square to the world, in two scales that do not divide each other, so that there is no direction to jump where two
  // straights meet. A sheet of two tiles has none. The color is the stage's, divided by the material's, as the rock is, for it sets the gravel's tone.
  const float rowsOfSheet = floor(float(textureSize(textureStage, 0).y) / float(textureSize(textureStage, 0).x) + 0.5);
  if (rowsOfSheet > 2.5 && builtShare > 0.01) {
    const float pave = (streetDistance - 128.0) * 0.25 + 0.3 * wander;
    const float paveWidth = max(fwidth(pave), 0.02);
    const float paved = smoothstep(-paveWidth, paveWidth, pave) * smoothstep(0.02, 0.25, builtShare);
    const float inStreet = paved * step(0.0, uv.x) * step(uv.x, 1.0) * step(0.0, uv.y) * step(uv.y, 1.0);
    const vec3 cobble = detailTile(p * 0.85 + 0.13, 2.0);
    const vec3 cobbleBroad = detailTile(vec2(p.y, -p.x) * 0.2309 + 0.41, 2.0);
    const vec3 stones = cobble * (0.7 + 0.6 * dot(cobbleBroad, vec3(0.333)));
    color = mix(color, stones / max(material.color.rgb, vec3(0.05)), inStreet);
    alpha = max(alpha * (1.0 - inStreet), inStreet * 0.97);
  }

  // the foot of a hedge or a wall, from the map's alpha, its distance to the line: a soft darkening of the ground a meter or two to either side, with no hard
  // edge, for the hedge's models and the grass to stand in
  const float line = filtered.a * 255.0 * 0.25;
  const float lean = (detailNoise(p * 0.7 + 83.0) - 0.5) * 1.6;
  const float foot = (1.0 - smoothstep(1.0 + lean, 3.0 + lean, line)) * (1.0 - step(60.0, line));
  color = mix(color, gravel * vec3(0.3, 0.27, 0.19), foot);
  alpha = max(alpha, foot * 0.4);

  // bare rock on the steep face, from the geometry's own slope (so it keeps to the face and is as crisp as the ground's triangles): from about 27 degrees,
  // wholly by 42, where the painter's bare chalk is, which it covers. The rock is the stage's second tile, laid from the side: by the height and along the
  // face, in the two upright planes, each by how squarely the face stands to it, so that it is not stretched down a steep face as it is from above. Its
  // layers run level. A broad pass of it at another scale, and a patchy darkening, keep it from being even.
  const vec3 n = normalize(modelNormal);
  // the edge is ragged, but only as far as a narrow band about the rock's own border: the noise is held to a few hundredths of the slope, so that no fleck of it
  // reaches down a plain hillside, whose field is not rock at any slope that a plow works. From about 35 degrees, wholly by 45
  const float ragged = clamp((detailNoise(p * 0.6 + 23.0) - 0.5) * 0.05 + (detailNoise(p * 2.7 + 5.0) - 0.5) * 0.04 + (detailNoise(p * 9.0 + 71.0) - 0.5) * 0.03, -0.035, 0.035);
  const float steep = smoothstep(0.82, 0.70, n.z + ragged);
  vec2 side = pow(abs(n.xy), vec2(4.0));
  side /= side.x + side.y + 0.0001;
  const float tile = 0.2, wide = 0.043;
  const vec2 along = vec2(mix(p.y, p.x, side.x), modelPosition.z);
  // laid from above where the face is gently sloped, as stone is on a hillside, and from the side as it steepens
  const float above = smoothstep(0.5, 0.8, n.z);
  const vec3 rockFine = mix(mix(detailTile(vec2(p.x, modelPosition.z) * tile, 1.0), detailTile(vec2(p.y, modelPosition.z) * tile, 1.0), side.x), detailTile(p * tile, 1.0), above);
  const vec3 rockWide = mix(mix(detailTile(vec2(p.x, modelPosition.z) * wide + 0.37, 1.0), detailTile(vec2(p.y, modelPosition.z) * wide + 0.37, 1.0), side.x), detailTile(p * wide + 0.37, 1.0), above);
  const float patchy = 0.6 * detailNoise(p * 0.35 + 61.0) + 0.4 * detailNoise(vec2(p.x + p.y, modelPosition.z) * 0.9 + 37.0);

  // the texture's grain, stretched in contrast, in a warm gray, as the chalk country's stone
  const float grain = dot(rockFine, vec3(0.333));
  vec3 rock = vec3(0.62, 0.57, 0.5) * (0.3 + 1.5 * grain) * (0.65 + 0.7 * dot(rockWide, vec3(0.333)));

  // ledges: level strata, warped along the face, each darkest at its foot under a lighter lip; and cracks, thin dark lines that wander down it
  const float warp = 2.0 * detailNoise(vec2(along.x * 0.17, modelPosition.z * 0.05) + 13.0);
  const float strata = fract(modelPosition.z * 0.2 + warp + 0.5 * detailNoise(vec2(along.x * 0.3, 3.0)));
  const float broken = smoothstep(0.4, 0.62, detailNoise(vec2(along.x * 0.33, modelPosition.z * 0.27) + 29.0));
  const float ledge = (smoothstep(0.0, 0.05, strata) * (1.0 - smoothstep(0.05, 0.12, strata)) * 0.55 + smoothstep(0.9, 1.0, strata) * 0.4) * broken;
  const float c1 = 1.0 - smoothstep(0.0, 0.012, abs(detailNoise(vec2(along.x * 0.8 + 0.3 * modelPosition.z, modelPosition.z * 0.35) + 91.0) - 0.5));
  const float c2 = 1.0 - smoothstep(0.0, 0.018, abs(detailNoise(vec2(along.x * 2.1, modelPosition.z * 1.3) + 47.0) - 0.5));
  rock *= 1.0 - 0.5 * ledge;
  rock *= 1.0 - 0.55 * max(c1, 0.6 * c2);
  rock *= 0.8 + 0.4 * patchy;

  // its edge breaks up: the rock takes over from the ground early, so that the ground's own shade does not show at the edge
  // the stage's color, which sets the road's tone to the ground's, is not the rock's
  color = mix(color, rock / max(material.color.rgb, vec3(0.05)), steep);
  alpha = max(alpha, smoothstep(0.05, 0.5, steep));

  return vec4(color, alpha);
}
