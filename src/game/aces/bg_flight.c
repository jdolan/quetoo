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

#include "bg_flight.h"

/**
 * @brief The engine's speed, as a fraction of its rated speed, at idle, and at full throttle
 * standing still; the rest of its rated speed is the air's, which unloads the propeller as the
 * square of the airspeed, up to the aircraft's maximum speed. The Shuttleworth Collection's rotaries
 * run up to 0.82 to 0.95 of their rated speeds on the ground: its Camel's Clerget to 1130 rpm, its
 * Triplane's to 1020, its Pup's Le Rhone to 1030 and its Bristol M.1C's to 1120, and a Gnome in a
 * Camel to 1185, measured from their firing. The two Clergets differ as much as any two engines do,
 * so one figure serves every engine, an inline's too, for which none was found: 0.87, a little under
 * their mean of 0.89, which is the most that still overspeeds every engine at its aircraft's vne.
 */
#define PM_RPM_IDLE .25f
#define PM_RPM_STATIC .87f

/**
 * @brief The engine's speed, as a fraction of its rated speed, with its ignition cut at the
 * aircraft's maximum speed, where the air windmills its propeller, in proportion to the airspeed. No
 * source was found for a fixed-pitch propeller's windmilling speed: it is kept at the 0.3 that the
 * engine windmilled at before its static speed was raised.
 */
#define PM_RPM_WINDMILL .3f

/**
 * @brief The least throttle, from 0 to 1, with which a stopped engine catches, and the least
 * efficiency of its mixture, from 0 to 1. A pilot starting an engine opens the throttle a crack, a
 * tenth or so, and sets the mixture near what the air asks for: a closed throttle passes no charge,
 * and a mixture off the ideal by a third of its travel is too lean or too rich to light, though an
 * engine already firing runs on it a little further. The automatic mixture is always the ideal.
 */
#define PM_START_THROTTLE .1f
#define PM_START_MIXTURE .6f

/**
 * @brief Detonation, the knock of an over-compressed engine whose altitude throttle is opened below
 * the height that asks for it. Its cylinders stand a lever .08 leaner than the altitude's ideal, a
 * quarter of the valve's travel, and knock fully by .2, two thirds; they knock only under load, from
 * 0.3 of the throttle, to the full by .7. At its worst it costs half the power.
 */
#define PM_DETONATION_MARGIN .08f
#define PM_DETONATION_RANGE .12f
#define PM_DETONATION_THROTTLE .3f
#define PM_DETONATION_POWER_LOSS .5f

/**
 * @brief The engine's friction and compression, as a fraction of its rated torque. The Pup's Le
 * Rhone, its ignition cut on the ground, ran down from 530 to 300 rpm in 2 s, by the swish of its
 * propeller's blades: its inertia, against its propeller's drag, leaves this much to friction.
 */
#define PM_ENGINE_FRICTION .07f

/**
 * @brief The inertia of each kind of engine with its propeller, in kilogram square metres per
 * kilowatt of its rated power, which sets how quickly its speed changes. A rotary's cylinders and
 * crankcase spin with its propeller: the Clerget 9B weighs 173 kg across 1.02 m, and the Le Rhone 9C
 * 121.5 kg across 0.945 m. Taking nine tenths of that to turn, its crankshaft alone fixed, at a
 * radius of gyration of half the engine's, its cylinders and their heads lying outboard, they hold
 * 10.1 and 6.1 kg m^2. A two-bladed wooden propeller, its blades thinning to their tips, turns at a
 * radius of gyration of 0.46 of its own: the 2.51 m, 8.6 kg Integrale of an 80 hp Le Rhone holds 2.9
 * kg m^2, the Camel's 2.59 m, scaled from it, 3.4, and the 2.43 m, 14.1 kg Hartzell of a 180 hp
 * Hispano-Suiza 4.4. So a rotary with its propeller holds 0.14 to 0.15 kg m^2 per kW, and an inline,
 * whose crankshaft adds little to its propeller, 0.033, under a quarter as much. A counter-rotary's
 * cylinders and propeller each turn at half the speed its rpm counts, which stores a quarter of the
 * energy that a rotary's would.
 */
#define PM_INERTIA_ROTARY .15f
#define PM_INERTIA_INLINE .033f
#define PM_INERTIA_COUNTER_ROTARY (PM_INERTIA_ROTARY / 4.f)

/**
 * @brief The aircraft. Their figures are each type's published maximum speed, climb, mass, wing
 * area and power where those are known; the stalling speeds, the rates of roll, pitch and yaw, the
 * never-exceed speeds, the engines' safe speeds and temperatures, the fuel and the g limits are
 * estimates. Their parts are measured from their models. Their empty masses are solved so that, with
 * their crew, their fuel, their guns' 500 bullets each and their bombs, they weigh their published
 * loaded mass: the published empty masses, where found, are noted beside them, and differ by what
 * the published figures leave unsaid, as oil, water and ammunition boxes. A bomb is 20 lb (9.1 kg)
 * unless a published bomb load says otherwise, from which it is the load shared among the bombs.
 */
static PMoveAircraft aircraft[] = {
  {
    // SPAD S.VII, Hispano-Suiza 8Aa, 110 kW (150 hp)
    .name = "spad-s7",
    .title = "SPAD S.VII",
    .faction = PM_FACTION_ENTENTE,
    // Empty 498 kg: its loaded mass less its crew, fuel, bullets and bombs.
    // Bombs: 20 lb (9.1 kg) bombs, as the Camel carried (estimate for this type).
    .mass = 705.f,
    .emptyMass = 498.f,
    .crew = 1,
    .bullets = 500,
    .bombMass = 9.1f,
    .wingArea = 17.85f,
    .bounds = { { { -3.f, -3.f, -1.3f } }, { { 3.f, 3.f, 1.2f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 110.f,
    .rpm = 1900.f,
    .rpmMax = 2100.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 100.f,
    .stallSpeed = 20.8f,
    .maxSpeed = 53.3f,
    .climbRate = 5.5f,
    .climbSpeed = 31.f,
    .vne = 100.f,
    .rollRate = 120.f,
    .pitchRate = 90.f,
    .yawRate = 35.f,
    .gLimit = 6.f,
    .crashSpeed = 4.f,
    .wheels = { { 2.3f, 0.f, -1.32f } },
    .skid = { { -2.09f, 0.f, -.17f } },
    .track = 1.43f,
    .propellers = { { "propeller", { { 2.953f, 0.f, .129f } }, 1.f, 1.193f } },
    .numPropellers = 1,
    .guns = { { { 2.25f, -.12f, .45f } } },
    .numGuns = 1,
    .maxBombs = 4,
    .hitBoxes = {
      { { { .45f, -.35f, -.25f } }, { { 1.35f, .35f, .95f } } },
      { { { 1.75f, -.45f, -.55f } }, { { 2.95f, .45f, .5f } } },
      { { { -3.02f, -1.41f, -.2f } }, { { -2.4f, 1.41f, .25f } } },
      { { { -3.02f, -.12f, .25f } }, { { -2.45f, .12f, 1.22f } } },
      { { { .88f, 2.4f, .7f } }, { { 1.35f, 3.9f, 1.f } } },
      { { { .88f, -3.9f, .7f } }, { { 1.35f, -2.4f, 1.f } } },
      { { { -3.02f, -.45f, -.6f } }, { { 1.75f, .45f, .65f } } },
      { { { .88f, -3.9f, -.35f } }, { { 2.28f, 3.9f, 1.f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Fokker Dr.I, Oberursel Ur.II rotary, 82 kW (110 hp)
    .name = "fokker-dr1",
    .title = "Fokker Dr.I",
    .faction = PM_FACTION_CENTRAL,
    // Empty 422 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 586.f,
    .emptyMass = 422.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 18.7f,
    .bounds = { { { -2.85f, -2.85f, -1.45f } }, { { 2.85f, 2.85f, 1.45f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 82.f,
    .rpm = 1200.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 72.f,
    .stallSpeed = 18.f,
    .maxSpeed = 51.4f,
    .climbRate = 5.7f,
    .climbSpeed = 28.f,
    .vne = 75.f,
    .rollRate = 150.f,
    .pitchRate = 110.f,
    .yawRate = 50.f,
    .gLimit = 6.f,
    .crashSpeed = 4.f,
    .wheels = { { 2.14f, 0.f, -1.48f } },
    .skid = { { -2.07f, 0.f, -.21f } },
    .track = 1.53f,
    .propellers = { { "propeller", { { 2.834f, .003f, .073f } }, 1.f, 1.153f } },
    .numPropellers = 1,
    .guns = { { { 2.23f, .15f, .63f } }, { { 2.23f, -.15f, .63f } } },
    .numGuns = 2,
    .maxBombs = 0,
    .hitBoxes = {
      { { { .5f, -.34f, 0.f } }, { { 1.15f, .34f, 1.f } } },
      { { { 2.f, -.5f, -.45f } }, { { 2.85f, .5f, .55f } } },
      { { { -2.87f, -1.45f, -.21f } }, { { -2.3f, 1.45f, .2f } } },
      { { { -2.87f, -.1f, .2f } }, { { -2.3f, .1f, .9f } } },
      { { { .9f, 2.3f, 1.25f } }, { { 1.5f, 3.6f, 1.48f } } },
      { { { .9f, -3.6f, 1.25f } }, { { 1.5f, -2.3f, 1.48f } } },
      { { { -2.87f, -.4f, -.5f } }, { { 2.f, .4f, .6f } } },
      { { { .89f, -3.6f, -.63f } }, { { 2.34f, 3.6f, 1.48f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Fokker E.III, Oberursel U.I rotary, 75 kW (100 hp); it rolls by warping its wings, whose
    // outer panels are its ailerons' zones
    .name = "fokker-e3",
    .title = "Fokker E.III",
    .faction = PM_FACTION_CENTRAL,
    // Empty 454 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 610.f,
    .emptyMass = 454.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 16.f,
    .bounds = { { { -3.6f, -3.6f, -1.34f } }, { { 3.6f, 3.6f, 1.34f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 75.f,
    .rpm = 1200.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 80.f,
    .stallSpeed = 22.f,
    .maxSpeed = 38.9f,
    .climbRate = 3.f,
    .climbSpeed = 28.f,
    .vne = 60.f,
    .rollRate = 70.f,
    .pitchRate = 90.f,
    .yawRate = 45.f,
    .gLimit = 5.f,
    .crashSpeed = 4.f,
    .wheels = { { 2.53f, 0.f, -1.34f } },
    .skid = { { -3.17f, 0.f, -.34f } },
    .track = 2.03f,
    .propellers = { { "propeller", { { 3.504f, 0.f, .141f } }, 1.f, 1.197f } },
    .numPropellers = 1,
    .guns = { { { 3.16f, -.05f, .73f } } },
    .numGuns = 1,
    .maxBombs = 0,
    .hitBoxes = {
      { { { 1.43f, -.31f, -.21f } }, { { 2.f, .31f, .86f } } },
      { { { 3.04f, -.48f, -.32f } }, { { 3.59f, .48f, .63f } } },
      { { { -3.47f, -1.44f, .12f } }, { { -2.68f, 1.44f, .23f } } },
      { { { -3.59f, -.06f, -.13f } }, { { -2.74f, .06f, .85f } } },
      { { { .91f, 1.47f, .09f } }, { { 2.46f, 4.72f, .33f } } },
      { { { .91f, -4.72f, .09f } }, { { 2.46f, -1.47f, .33f } } },
      { { { -2.93f, -.52f, -.28f } }, { { 3.04f, .52f, .69f } } },
      { { { .91f, -4.72f, .09f } }, { { 2.69f, 4.72f, .33f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Albatros B.II, Mercedes D.II, 89 kW (120 hp); no gun, its pilot in front, as its model has
    // him, and its observer behind with a few light bombs, which he dropped over the side
    .name = "albatros-b2",
    .autoMixture = true,
    .title = "Albatros B.II",
    .faction = PM_FACTION_CENTRAL,
    // Empty 735 kg: its loaded mass less its crew, fuel, bullets and bombs (published: 723 kg empty).
    // Bombs: eight 10 kg Carbonit bombs (an estimate for the type), within its published loaded mass.
    .mass = 1071.f,
    .emptyMass = 735.f,
    .crew = 2,
    .bullets = 500,
    .bombMass = 10.f,
    .wingArea = 41.9f,
    .bounds = { { { -3.8f, -3.8f, -1.54f } }, { { 3.8f, 3.8f, 1.54f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 89.f,
    .rpm = 1400.f,
    .rpmMax = 1550.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 120.f,
    .stallSpeed = 17.5f,
    .maxSpeed = 33.3f,
    .climbRate = 2.f,
    .climbSpeed = 25.f,
    .vne = 50.f,
    .rollRate = 60.f,
    .pitchRate = 60.f,
    .yawRate = 30.f,
    .gLimit = 4.5f,
    .crashSpeed = 3.5f,
    .wheels = { { 2.37f, 0.f, -1.55f } },
    .skid = { { -2.95f, 0.f, -.54f } },
    .track = 2.21f,
    .propellers = { { "propeller", { { 3.745f, 0.f, .213f } }, 1.f, 1.328f } },
    .numPropellers = 1,
    .numGuns = 0,
    .maxBombs = 8,
    .hitBoxes = {
      { { { 1.586f, -.32f, -.146f } }, { { 2.286f, .32f, .958f } } },
      { { { 2.55f, -.463f, -.377f } }, { { 3.714f, .463f, .899f } } },
      { { { -3.81f, -1.678f, .014f } }, { { -3.085f, 1.678f, .394f } } },
      { { { -3.824f, -.19f, -.014f } }, { { -3.24f, .19f, 1.285f } } },
      { { { .789f, 3.656f, 1.349f } }, { { 1.472f, 6.382f, 1.437f } } },
      { { { .789f, -6.382f, 1.349f } }, { { 1.472f, -3.656f, 1.437f } } },
      { { { -3.24f, -.48f, -.446f } }, { { 2.55f, .48f, .714f } } },
      { { { .789f, -6.382f, -.48f } }, { { 2.597f, 6.382f, 1.535f } } },
      { { { -3.085f, -1.569f, .179f } }, { { -.321f, 1.569f, .229f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 9,
  },  {
    // Sopwith Camel F.1, its ailerons on both wings. It is fitted to fight the Dr.I on its own
    // terms, not to its spec sheet, on which it turned no better than the SPAD: as tight a turn,
    // at a little more speed, 3-5 mph faster level, climbing a little slower, with less rudder. Its
    // 88 kW (118 hp) lies between its two engines', the Le Rhone 9J's and the Clerget 9B's
    .name = "sopwith-camel",
    .title = "Sopwith Camel",
    .faction = PM_FACTION_ENTENTE,
    // Empty 409 kg: its loaded mass less its crew, fuel, bullets and bombs (published: 421 kg
    // empty).
    // Bombs: four 20 lb (9.1 kg) Cooper bombs, as it carried.
    .mass = 659.f,
    .emptyMass = 409.f,
    .crew = 1,
    .bullets = 500,
    .bombMass = 9.1f,
    .wingArea = 21.5f,
    .bounds = { { { -2.9f, -2.9f, -1.47f } }, { { 2.9f, 2.9f, 1.47f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 88.f,
    .rpm = 1250.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 140.f,
    .stallSpeed = 20.f,
    .maxSpeed = 53.2f,
    .climbRate = 5.5f,
    .climbSpeed = 28.f,
    .vne = 80.f,
    .rollRate = 140.f,
    .pitchRate = 110.f,
    .yawRate = 42.f,
    .gLimit = 6.f,
    .crashSpeed = 4.f,
    .wheels = { { 1.97f, 0.f, -1.48f } },
    .skid = { { -2.45f, 0.f, -.31f } },
    .track = 1.32f,
    .propellers = {
      { "propeller", { { 2.781f, -.002f, .055f } }, 1.f, 1.428f },
    },
    .numPropellers = 1,
    .guns = { { { 2.629f, .141f, .618f } }, { { 2.629f, -.145f, .618f } } },
    .numGuns = 2,
    .maxBombs = 4,
    .hitBoxes = {
      { { { 1.027f, -.31f, -.349f } }, { { 2.095f, .31f, .859f } } },
      { { { 2.28f, -.541f, -.477f } }, { { 2.71f, .537f, .71f } } },
      { { { -2.734f, -1.218f, .147f } }, { { -1.711f, 1.214f, .389f } } },
      { { { -2.899f, -.13f, -.112f } }, { { -1.692f, .126f, .846f } } },
      { { { .546f, 2.479f, -.255f } }, { { 1.468f, 4.237f, 1.311f } } },
      { { { .546f, -4.241f, -.255f } }, { { 1.468f, -2.483f, 1.311f } } },
      { { { -2.308f, -.532f, -.416f } }, { { 2.28f, .528f, .795f } } },
      { { { .54f, -4.241f, -.41f } }, { { 2.354f, 4.237f, 1.311f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Nieuport 11 Bebe, Le Rhone 9C rotary, 60 kW (80 hp); its Lewis on the upper wing, firing
    // over the propeller
    .name = "nieuport-11",
    .title = "Nieuport 11",
    .faction = PM_FACTION_ENTENTE,
    // Empty 331 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 480.f,
    .emptyMass = 331.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 13.3f,
    .bounds = { { { -2.9f, -2.9f, -1.28f } }, { { 2.9f, 2.9f, 1.28f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 60.f,
    .rpm = 1200.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 70.f,
    .stallSpeed = 21.f,
    .maxSpeed = 43.3f,
    .climbRate = 4.f,
    .climbSpeed = 28.f,
    .vne = 65.f,
    .rollRate = 130.f,
    .pitchRate = 100.f,
    .yawRate = 50.f,
    .gLimit = 5.5f,
    .crashSpeed = 4.f,
    .wheels = { { 2.15f, 0.f, -1.3f } },
    .skid = { { -2.18f, 0.f, -.15f } },
    .track = 1.58f,
    .propellers = {
      { "propeller", { { 2.842f, 0.f, .077f } }, 1.f, 1.029f },
    },
    .numPropellers = 1,
    .guns = { { { 2.015f, 0.f, 1.23f } } },
    .numGuns = 1,
    .maxBombs = 0,
    .hitBoxes = {
      { { { .889f, -.248f, -.158f } }, { { 1.976f, .248f, .798f } } },
      { { { 2.306f, -.481f, -.384f } }, { { 2.89f, .481f, .584f } } },
      { { { -2.612f, -1.429f, .291f } }, { { -1.657f, 1.429f, .534f } } },
      { { { -2.901f, -.06f, .142f } }, { { -2.065f, .06f, .915f } } },
      { { { .84f, 2.132f, .834f } }, { { 1.349f, 3.77f, .965f } } },
      { { { .84f, -3.77f, .834f } }, { { 1.349f, -2.132f, .965f } } },
      { { { -2.196f, -.419f, -.414f } }, { { 2.306f, .419f, .701f } } },
      { { { .84f, -3.77f, -.357f } }, { { 2.346f, 3.77f, 1.025f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // RAF S.E.5a, Hispano-Suiza 8A, 112 kW (150 hp); its Lewis on the upper wing, and its Vickers,
    // which its model lacks, where it would be
    .name = "raf-se5a",
    .title = "RAF S.E.5a",
    .faction = PM_FACTION_ENTENTE,
    // Empty 638 kg: its loaded mass less its crew, fuel, bullets and bombs.
    // Bombs: 20 lb (9.1 kg) bombs, as the Camel carried (estimate for this type).
    .mass = 902.f,
    .emptyMass = 638.f,
    .crew = 1,
    .bullets = 500,
    .bombMass = 9.1f,
    .wingArea = 22.7f,
    .bounds = { { { -3.2f, -3.2f, -1.48f } }, { { 3.2f, 3.2f, 1.48f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 112.f,
    .rpm = 1700.f,
    .rpmMax = 1900.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 160.f,
    .stallSpeed = 22.5f,
    .maxSpeed = 53.f,
    .climbRate = 4.8f,
    .climbSpeed = 32.f,
    .vne = 90.f,
    .rollRate = 100.f,
    .pitchRate = 80.f,
    .yawRate = 40.f,
    .gLimit = 6.5f,
    .crashSpeed = 4.f,
    .wheels = { { 1.84f, 0.f, -1.49f } },
    .skid = { { -2.9f, 0.f, -.49f } },
    .track = 1.29f,
    .propellers = {
      { "propeller", { { 3.101f, 0.f, .035f } }, -1.f, 1.273f },
    },
    .numPropellers = 1,
    .guns = { { { 2.85f, .12f, .55f } }, { { 1.68f, 0.f, 1.341f } } },
    .numGuns = 2,
    .maxBombs = 4,
    .hitBoxes = {
      { { { -.144f, -.246f, -.193f } }, { { .943f, .248f, .764f } } },
      { { { 1.712f, -.347f, -.307f } }, { { 2.998f, .347f, .581f } } },
      { { { -3.141f, -1.533f, -.008f } }, { { -2.143f, 1.533f, .111f } } },
      { { { -3.175f, -.1f, -.492f } }, { { -1.639f, .1f, 1.032f } } },
      { { { .162f, 2.636f, -.201f } }, { { 1.134f, 4.031f, 1.365f } } },
      { { { .162f, -4.031f, -.201f } }, { { 1.134f, -2.636f, 1.365f } } },
      { { { -2.71f, -.26f, -.4f } }, { { 1.712f, .26f, .681f } } },
      { { { .162f, -4.031f, -.411f } }, { { 2.113f, 4.031f, 1.369f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Breguet 14 B.2, Renault 12Fcx, 224 kW (300 hp); its model carries no guns
    .name = "breguet-14",
    .title = "Breguet 14",
    .faction = PM_FACTION_ENTENTE,
    // Empty 1037 kg: its loaded mass less its crew, fuel, bullets and bombs (published: 1017 kg published empty).
    // Bombs: up to 355 kg over its 12 (Wikipedia, 14 B.2).
    .mass = 1769.f,
    .emptyMass = 1037.f,
    .crew = 2,
    .bullets = 500,
    .bombMass = 30.f,
    .wingArea = 49.f,
    .bounds = { { { -4.4f, -4.4f, -1.65f } }, { { 4.4f, 4.4f, 1.65f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 224.f,
    .rpm = 1600.f,
    .rpmMax = 1750.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 280.f,
    .stallSpeed = 20.5f,
    .maxSpeed = 51.f,
    .climbRate = 3.5f,
    .climbSpeed = 33.f,
    .vne = 70.f,
    .rollRate = 70.f,
    .pitchRate = 70.f,
    .yawRate = 35.f,
    .gLimit = 4.5f,
    .crashSpeed = 3.5f,
    .wheels = { { 2.86f, 0.f, -1.65f } },
    .skid = { { -3.83f, 0.f, -.28f } },
    .track = 2.1f,
    .propellers = {
      { "propeller", { { 4.274f, 0.f, .134f } }, 1.f, 1.359f },
    },
    .numPropellers = 1,
    .numGuns = 0,
    .mounts = {
      // the observer, behind the pilot
      { { { .22f, 0.f, .8f } }, 122.f, 170.f, 10.f, 78.f },
    },
    .numMounts = 1,
    .maxBombs = 12,
    .hitBoxes = {
      { { { .888f, -.35f, -.093f } }, { { 1.918f, .35f, 1.058f } } },
      { { { 2.488f, -.452f, -.429f } }, { { 4.202f, .452f, .787f } } },
      { { { -3.965f, -2.177f, .517f } }, { { -2.32f, 2.177f, .735f } } },
      { { { -4.377f, -.109f, -.005f } }, { { -2.012f, .109f, 1.49f } } },
      { { { .52f, 3.465f, 1.214f } }, { { 1.394f, 7.154f, 1.646f } } },
      { { { .52f, -7.154f, 1.214f } }, { { 1.394f, -3.465f, 1.646f } } },
      { { { -3.488f, -.452f, -.408f } }, { { 2.488f, .452f, .981f } } },
      { { { .52f, -7.154f, -.464f } }, { { 2.967f, 7.154f, 1.646f } } },
      { { { -.232f, -.36f, .158f } }, { { .528f, .36f, 1.158f } } },
      { { { -.08f, -.3f, -.05f } }, { { .52f, .3f, 1.1f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
      PM_ZONE_AIRFRAME,
      PM_ZONE_GUNNER,
    },
    .numHitBoxes = 10,
  },
  {
    // Caudron G.3, Le Rhone 9C rotary, 60 kW (80 hp); unarmed, its pilot behind its observer
    .name = "caudron-g3",
    .title = "Caudron G.3",
    .faction = PM_FACTION_ENTENTE,
    // Empty 448 kg: its loaded mass less its crew, fuel, bullets and bombs.
    // Bombs: no figure found; estimated at hand-dropped bombs of 10 kg.
    .mass = 710.f,
    .emptyMass = 448.f,
    .crew = 2,
    .bullets = 500,
    .bombMass = 10.f,
    .wingArea = 27.f,
    .bounds = { { { -3.4f, -3.4f, -1.59f } }, { { 3.4f, 3.4f, 1.59f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 60.f,
    .rpm = 1200.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 100.f,
    .stallSpeed = 17.5f,
    .maxSpeed = 29.4f,
    .climbRate = 2.f,
    .climbSpeed = 23.f,
    .vne = 45.f,
    .rollRate = 50.f,
    .pitchRate = 60.f,
    .yawRate = 30.f,
    .gLimit = 4.f,
    .crashSpeed = 3.5f,
    .wheels = { { 2.53f, 0.f, -1.59f } },
    .skid = { { -2.61f, 0.f, -.83f } },
    .track = 3.8f,
    .propellers = {
      { "propeller", { { 3.318f, 0.f, .269f } }, 1.f, 1.316f },
    },
    .numPropellers = 1,
    .numGuns = 0,
    .maxBombs = 2,
    .hitBoxes = {
      { { { .6f, -.3f, -.05f } }, { { 1.35f, .3f, 1.05f } } },
      { { { 2.809f, -.44f, -.161f } }, { { 3.263f, .445f, .715f } } },
      { { { -3.369f, -2.284f, -.441f } }, { { -2.205f, 2.284f, .142f } } },
      { { { -3.261f, .611f, -.172f } }, { { -2.208f, .898f, 1.199f } } },
      { { { -3.261f, -.898f, -.172f } }, { { -2.208f, -.611f, 1.199f } } },
      { { { .994f, 3.79f, .722f } }, { { 1.616f, 6.539f, 1.338f } } },
      { { { .994f, -6.539f, .722f } }, { { 1.616f, -3.79f, 1.338f } } },
      { { { .136f, -.47f, -.396f } }, { { 3.212f, .47f, .85f } } },
      { { { -2.62f, 1.55f, -1.33f } }, { { 2.74f, 1.62f, 1.2f } } },
      { { { -2.62f, -1.62f, -1.33f } }, { { 2.74f, -1.55f, 1.2f } } },
      { { { .994f, -6.539f, -.636f } }, { { 2.519f, 6.539f, 1.194f } } },
      { { { 1.4f, -.3f, -.05f } }, { { 2.05f, .3f, 1.05f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_RUDDER, PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME,
      PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 12,
  },
  {
    // Caudron G.4, two Le Rhone 9C rotaries, 60 kW (80 hp) each; unarmed, its pilot behind its
    // observer
    .name = "caudron-g4",
    .title = "Caudron G.4",
    .faction = PM_FACTION_ENTENTE,
    // Empty 754 kg: its loaded mass less its crew, fuel, bullets and bombs (published: 733 kg published empty).
    // Bombs: 113 kg (250 lb) over its 8 (Wikipedia).
    .mass = 1180.f,
    .emptyMass = 754.f,
    .crew = 2,
    .bullets = 500,
    .bombMass = 14.f,
    .wingArea = 46.f,
    .bounds = { { { -3.6f, -3.6f, -1.59f } }, { { 3.6f, 3.6f, 1.59f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 120.f,
    .rpm = 1200.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 200.f,
    .stallSpeed = 17.3f,
    .maxSpeed = 34.4f,
    .climbRate = 2.5f,
    .climbSpeed = 26.f,
    .vne = 50.f,
    .rollRate = 45.f,
    .pitchRate = 50.f,
    .yawRate = 25.f,
    .gLimit = 4.f,
    .crashSpeed = 3.5f,
    .wheels = { { 2.73f, 0.f, -1.59f } },
    .skid = { { -2.75f, 0.f, -.66f } },
    .track = 3.8f,
    .propellers = {
      { "propeller-left", { { 3.552f, 1.562f, .269f } }, 1.f, 1.316f },
      { "propeller-right", { { 3.552f, -1.562f, .269f } }, 1.f, 1.317f },
    },
    .numPropellers = 2,
    .numGuns = 0,
    .mounts = {
      // the observer, in the nose of its nacelle, who fires over the propellers
      { { { 2.65f, 0.f, .7f } }, 0.f, 90.f, 40.f, 78.f },
    },
    .numMounts = 1,
    .maxBombs = 8,
    .hitBoxes = {
      { { { 1.06f, -.3f, -.04f } }, { { 1.7f, .3f, 1.05f } } },
      { { { 2.99f, 1.03f, -.165f } }, { { 3.51f, 2.09f, .78f } } },
      { { { 2.99f, -2.09f, -.165f } }, { { 3.51f, -1.03f, .78f } } },
      { { { -3.61f, -2.24f, -.32f } }, { { -2.24f, 2.24f, .27f } } },
      { { { -3.54f, -1.86f, .01f } }, { { -2.66f, 1.86f, 1.36f } } },
      { { { 1.21f, 5.83f, .81f } }, { { 1.86f, 8.5f, 1.42f } } },
      { { { 1.21f, -8.5f, .81f } }, { { 1.86f, -5.83f, 1.42f } } },
      { { { .58f, -.36f, -.4f } }, { { 3.43f, .36f, .77f } } },
      { { { -2.75f, 1.5f, -.85f } }, { { 1.19f, 1.66f, .5f } } },
      { { { -2.75f, -1.66f, -.85f } }, { { 1.19f, -1.5f, .5f } } },
      { { { 1.21f, -8.5f, -.64f } }, { { 2.85f, 8.5f, 1.42f } } },
      { { { 1.97f, -.3f, -.04f } }, { { 2.6f, .3f, 1.05f } } },
      { { { 2.35f, -.3f, -.15f } }, { { 2.95f, .3f, 1.f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR,
      PM_ZONE_RUDDER, PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME,
      PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
      PM_ZONE_GUNNER,
    },
    .numHitBoxes = 13,
  },
  {
    // Caproni Ca.3, three Isotta-Fraschini V.4B, 112 kW (150 hp) each: two tractors and a pusher;
    // its gunners' guns are not its pilots'
    .name = "caproni-ca3",
    .title = "Caproni Ca.3",
    .faction = PM_FACTION_ENTENTE,
    // Empty 2084 kg: its loaded mass less its crew, fuel, bullets and bombs (published: 2300 kg published empty).
    // Bombs: 800 kg of bombs over its 16 (Wikipedia, Ca.36).
    .mass = 3800.f,
    .emptyMass = 2084.f,
    .crew = 4,
    .bullets = 500,
    .bombMass = 50.f,
    .wingArea = 95.6f,
    .bounds = { { { -5.9f, -5.9f, -1.85f } }, { { 5.9f, 5.9f, 2.06f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 336.f,
    .rpm = 1450.f,
    .rpmMax = 1600.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 800.f,
    .stallSpeed = 21.5f,
    .maxSpeed = 38.f,
    .climbRate = 2.f,
    .climbSpeed = 28.f,
    .vne = 55.f,
    .rollRate = 30.f,
    .pitchRate = 35.f,
    .yawRate = 20.f,
    .gLimit = 3.5f,
    .crashSpeed = 3.f,
    .wheels = { { 1.88f, 0.f, -1.96f } },
    .skid = { { -4.81f, 0.f, -.78f } },
    .track = 4.8f,
    .propellers = {
      { "propeller", { { -.329f, 0.f, -.104f } }, 1.f, 1.154f },
      { "propeller-left", { { 2.849f, 2.09f, -.112f } }, 1.f, 1.154f },
      { "propeller-right", { { 2.849f, -2.09f, -.112f } }, 1.f, 1.154f },
    },
    .numPropellers = 3,
    .numGuns = 0,
    .mounts = {
      // the nose gunner
      { { { 4.55f, 0.f, .55f } }, 0.f, 92.f, 2.f, 78.f },
      // the rear gunner, behind the pusher
      { { { -.9f, 0.f, 1.25f } }, 122.f, 178.f, 10.f, 78.f },
    },
    .numMounts = 2,
    .maxBombs = 16,
    .hitBoxes = {
      { { { 3.13f, .063f, -.583f } }, { { 4.074f, .575f, .624f } } },
      { { { 3.13f, -.514f, -.583f } }, { { 4.074f, -.002f, .624f } } },
      { { { 1.216f, 1.654f, -.274f } }, { { 2.731f, 2.338f, .645f } } },
      { { { 1.216f, -2.527f, -.274f } }, { { 2.731f, -1.843f, .645f } } },
      { { { -.43f, -.248f, -.265f } }, { { 1.085f, .437f, .645f } } },
      { { { -5.233f, -3.978f, -.089f } }, { { -4.592f, 3.978f, .268f } } },
      { { { -5.917f, 2.116f, .139f } }, { { -3.648f, 2.527f, 1.427f } } },
      { { { -5.917f, -.044f, .139f } }, { { -3.648f, .044f, 1.427f } } },
      { { { -5.917f, -2.527f, .139f } }, { { -3.648f, -2.116f, 1.427f } } },
      { { { .254f, 7.641f, -1.032f } }, { { 1.163f, 11.36f, 1.736f } } },
      { { { .254f, -11.36f, -1.032f } }, { { 1.163f, -7.641f, 1.736f } } },
      { { { -.28f, -.632f, -.621f } }, { { 5.031f, .632f, .46f } } },
      { { { -4.326f, 1.806f, -.629f } }, { { 2.741f, 2.375f, .065f } } },
      { { { -4.326f, -2.375f, -.629f } }, { { 2.741f, -1.806f, .065f } } },
      { { { .254f, -11.36f, -1.032f } }, { { 2.623f, 11.36f, 1.736f } } },
      { { { -5.233f, -3.978f, -.089f } }, { { -3.572f, 3.978f, .268f } } },
      { { { 4.186f, -.234f, -.51f } }, { { 4.871f, .274f, 1.047f } } },
      { { { -.537f, -.274f, .63f } }, { { .149f, .234f, 2.187f } } },
      { { { 4.25f, -.3f, -.3f } }, { { 4.85f, .3f, .85f } } },
      { { { -1.2f, -.3f, .4f } }, { { -.6f, .3f, 1.55f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ENGINE,
      PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER, PM_ZONE_RUDDER,
      PM_ZONE_RUDDER, PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME,
      PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
      PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
      PM_ZONE_GUNNER,
      PM_ZONE_GUNNER_1,
    },
    .numHitBoxes = 20,
  },
  {
    // Gotha G.V, two Mercedes D.IVa, 194 kW (260 hp) each, pushing; a bomber, its propellers
    // turning opposite ways, as its model has them, and no gun for its pilot
    .name = "gotha-g5",
    .autoMixture = true,
    .title = "Gotha G.V",
    .faction = PM_FACTION_CENTRAL,
    // Empty 2722 kg: its loaded mass less its crew, fuel, bullets and bombs (published: 2740 kg published empty).
    // Bombs: 14 bombs of 25 kg, 350 kg, spread over its 20 (Wikipedia).
    .mass = 3975.f,
    .emptyMass = 2722.f,
    .crew = 3,
    .bullets = 500,
    .bombMass = 17.5f,
    .wingArea = 89.5f,
    .bounds = { { { -6.3f, -6.3f, -2.21f } }, { { 6.3f, 6.3f, 2.21f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 388.f,
    .rpm = 1400.f,
    .rpmMax = 1550.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 900.f,
    .stallSpeed = 22.8f,
    .maxSpeed = 38.9f,
    .climbRate = 2.f,
    .climbSpeed = 28.f,
    .vne = 55.f,
    .rollRate = 30.f,
    .pitchRate = 35.f,
    .yawRate = 20.f,
    .gLimit = 3.5f,
    .crashSpeed = 3.f,
    .wheels = { { 3.12f, 0.f, -2.23f } },
    .skid = { { -4.54f, 0.f, -.58f } },
    .track = 5.4f,
    .propellers = {
      { "propeller-left", { { 1.621f, 2.155f, .249f } }, 1.f, 1.565f },
      { "propeller-right", { { 1.621f, -2.155f, .249f } }, -1.f, 1.565f },
    },
    .numPropellers = 2,
    .numGuns = 0,
    .mounts = {
      // the nose gunner
      { { { 5.42f, 0.f, .85f } }, 0.f, 90.f, -45.f, 78.f },
      // the rear gunner
      { { { 1.65f, 0.f, .85f } }, 122.f, 152.f, -45.f, 78.f },
    },
    .numMounts = 2,
    .maxBombs = 20,
    .hitBoxes = {
      { { { 3.513f, -.045f, -.379f } }, { { 4.455f, .466f, .827f } } },
      { { { 1.841f, 1.888f, .062f } }, { { 4.077f, 2.665f, 1.058f } } },
      { { { 1.841f, -2.432f, .062f } }, { { 4.077f, -1.655f, 1.058f } } },
      { { { -5.662f, -2.097f, .234f } }, { { -3.473f, 2.097f, .447f } } },
      { { { -6.306f, -.049f, .097f } }, { { -5.026f, .049f, 2.196f } } },
      { { { .824f, 7.904f, -.656f } }, { { 2.48f, 11.826f, 2.183f } } },
      { { { .824f, -11.826f, -.656f } }, { { 2.48f, -7.904f, 2.183f } } },
      { { { -5.691f, -.588f, -.739f } }, { { 6.085f, .649f, 1.376f } } },
      { { { .824f, -11.826f, -.817f } }, { { 3.971f, 11.826f, 2.208f } } },
      { { { 4.888f, -.234f, -.48f } }, { { 5.63f, .279f, 1.077f } } },
      { { { 1.225f, -.279f, -.48f } }, { { 1.967f, .234f, 1.077f } } },
      { { { 5.12f, -.3f, 0.f } }, { { 5.72f, .3f, 1.15f } } },
      { { { 1.35f, -.3f, 0.f } }, { { 1.95f, .3f, 1.15f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR,
      PM_ZONE_RUDDER, PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME,
      PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
      PM_ZONE_GUNNER,
      PM_ZONE_GUNNER_1,
    },
    .numHitBoxes = 13,
  },
  {
    // Handley Page O/400, two Rolls-Royce Eagle VIII, 268 kW (360 hp) each; a bomber, though its
    // model is the airliner, and unarmed
    .name = "handley-page-o400",
    .title = "Handley Page O/400",
    .faction = PM_FACTION_ENTENTE,
    // Empty 3730 kg: its loaded mass less its crew, fuel, bullets and bombs (published: 3856 kg published empty).
    // Bombs: up to 910 kg (2000 lb) over its 20 (Wikipedia).
    .mass = 6060.f,
    .emptyMass = 3730.f,
    .crew = 4,
    .bullets = 500,
    .bombMass = 45.5f,
    .wingArea = 153.f,
    .bounds = { { { -9.6f, -9.6f, -3.34f } }, { { 9.6f, 9.6f, 3.34f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 536.f,
    .rpm = 1800.f,
    .rpmMax = 1950.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 1500.f,
    .stallSpeed = 21.5f,
    .maxSpeed = 43.6f,
    .climbRate = 2.f,
    .climbSpeed = 30.f,
    .vne = 60.f,
    .rollRate = 20.f,
    .pitchRate = 25.f,
    .yawRate = 15.f,
    .gLimit = 3.f,
    .crashSpeed = 3.f,
    .wheels = { { 5.23f, 0.f, -3.35f } },
    .skid = { { -7.38f, 0.f, -1.27f } },
    .track = 4.36f,
    .propellers = {
      { "propeller-left", { { 6.952f, 2.38f, -.245f } }, 1.f, 1.621f },
      { "propeller-right", { { 6.952f, -2.38f, -.245f } }, 1.f, 1.621f },
    },
    .numPropellers = 2,
    .numGuns = 0,
    .mounts = {
      // the nose gunner
      { { { 8.88f, 0.f, -.05f } }, 0.f, 95.f, -45.f, 78.f },
      // the rear gunner, whose cabin is closed: his arc is its roof and what the wings leave
      { { { .5f, 0.f, -.1f } }, 122.f, 155.f, -45.f, 78.f },
    },
    .numMounts = 2,
    .maxBombs = 20,
    .hitBoxes = {
      { { { 7.56f, -.47f, -1.06f } }, { { 8.46f, .01f, .16f } } },
      { { { 3.903f, 1.961f, -.715f } }, { { 6.849f, 2.799f, .576f } } },
      { { { 3.903f, -2.799f, -.715f } }, { { 6.849f, -1.961f, .576f } } },
      { { { -8.667f, -2.954f, -.49f } }, { { -8.005f, 2.954f, 1.808f } } },
      { { { -9.204f, 2.183f, -.241f } }, { { -7.683f, 2.26f, 1.557f } } },
      { { { -9.204f, -2.26f, -.241f } }, { { -7.683f, -2.183f, 1.557f } } },
      { { { 2.282f, 8.774f, 1.929f } }, { { 4.635f, 14.937f, 2.944f } } },
      { { { 2.282f, -14.937f, 1.929f } }, { { 4.635f, -8.774f, 2.944f } } },
      { { { -9.563f, -.71f, -1.685f } }, { { 9.563f, .71f, .436f } } },
      { { { 2.282f, -14.937f, -1.738f } }, { { 5.903f, 14.937f, 2.944f } } },
      { { { 8.7f, -.45f, -.96f } }, { { 9.5f, .45f, .79f } } },
      { { { 8.58f, -.3f, -.9f } }, { { 9.18f, .3f, .25f } } },
      { { { .2f, -.3f, -.95f } }, { { .8f, .3f, .2f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR,
      PM_ZONE_RUDDER, PM_ZONE_RUDDER, PM_ZONE_AILERONS, PM_ZONE_AILERONS,
      PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
      PM_ZONE_GUNNER,
      PM_ZONE_GUNNER_1,
    },
    .numHitBoxes = 13,
  },
  {
    // Airco DH.2, Gnome Monosoupape rotary, 75 kW (100 hp), pushing; its Lewis in the nose of its
    // nacelle, its tail on booms
    .name = "airco-dh2",
    .title = "Airco DH.2",
    .faction = PM_FACTION_ENTENTE,
    // Empty 483 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 654.f,
    .emptyMass = 483.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 21.2f,
    .bounds = { { { -4.3f, -4.3f, -1.48f } }, { { 4.3f, 4.3f, 1.48f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 75.f,
    .rpm = 1300.f,
    .rpmMax = 1450.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 100.f,
    .stallSpeed = 20.3f,
    .maxSpeed = 41.7f,
    .climbRate = 3.5f,
    .climbSpeed = 28.f,
    .vne = 60.f,
    .rollRate = 90.f,
    .pitchRate = 90.f,
    .yawRate = 50.f,
    .gLimit = 5.f,
    .crashSpeed = 4.f,
    .wheels = { { 1.87f, 0.f, -1.48f } },
    .skid = { { -3.28f, 0.f, -.48f } },
    .track = 1.81f,
    .propellers = {
      { "propeller", { { .701f, 0.f, .204f } }, -1.f, 1.273f },
    },
    .numPropellers = 1,
    .guns = { { { 3.903f, 0.f, .415f } } },
    .numGuns = 1,
    .maxBombs = 0,
    .hitBoxes = {
      { { { 2.326f, -.25f, -.31f } }, { { 3.415f, .309f, .764f } } },
      { { { .774f, -.478f, -.257f } }, { { 1.115f, .478f, .693f } } },
      { { { -3.446f, -1.451f, .503f } }, { { -1.995f, 1.451f, 1.096f } } },
      { { { -3.904f, -.213f, -.17f } }, { { -2.923f, .213f, 1.199f } } },
      { { { .618f, 2.463f, -.239f } }, { { .939f, 4.293f, 1.426f } } },
      { { { .618f, -4.293f, -.239f } }, { { .939f, -2.463f, 1.426f } } },
      { { { .97f, -.328f, -.39f } }, { { 3.775f, .328f, .512f } } },
      { { { -1.965f, .19f, -.2f } }, { { .618f, .962f, .908f } } },
      { { { -1.965f, -.962f, -.2f } }, { { .618f, -.19f, .908f } } },
      { { { -2.936f, -.034f, -.133f } }, { { -1.866f, .034f, .729f } } },
      { { { .618f, -4.293f, -.4f } }, { { 1.979f, 4.293f, 1.426f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
      PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 11,
  },
  {
    // Ansaldo SVA.5, SPA 6A, 153 kW (205 hp); its two Vickers, which its model lacks, where they
    // would be
    .name = "ansaldo-sva5",
    .title = "Ansaldo SVA.5",
    .faction = PM_FACTION_ENTENTE,
    // Empty 721 kg: its loaded mass less its crew, fuel, bullets and bombs.
    // Bombs: 20 lb (9.1 kg) bombs, as the Camel carried (estimate for this type).
    .mass = 1050.f,
    .emptyMass = 721.f,
    .crew = 1,
    .bullets = 500,
    .bombMass = 9.1f,
    .wingArea = 26.9f,
    .bounds = { { { -4.55f, -4.55f, -1.69f } }, { { 4.55f, 4.55f, 1.69f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 153.f,
    .rpm = 1600.f,
    .rpmMax = 1750.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 250.f,
    .stallSpeed = 22.8f,
    .maxSpeed = 63.9f,
    .climbRate = 4.5f,
    .climbSpeed = 35.f,
    .vne = 85.f,
    .rollRate = 60.f,
    .pitchRate = 60.f,
    .yawRate = 35.f,
    .gLimit = 5.f,
    .crashSpeed = 4.f,
    .wheels = { { 2.74f, 0.f, -1.69f } },
    .skid = { { -2.97f, 0.f, -.58f } },
    .track = 1.66f,
    .propellers = {
      { "propeller", { { 3.955f, 0.f, .136f } }, 1.f, 1.551f },
    },
    .numPropellers = 1,
    .guns = { { { 2.7f, .12f, .77f } }, { { 2.7f, -.12f, .77f } } },
    .numGuns = 2,
    .maxBombs = 4,
    .hitBoxes = {
      { { { .497f, -.264f, -.157f } }, { { 1.587f, .295f, .916f } } },
      { { { 2.887f, -.372f, -.503f } }, { { 3.863f, .372f, .773f } } },
      { { { -4.002f, -1.579f, -.003f } }, { { -2.722f, 1.579f, .186f } } },
      { { { -4.042f, -.158f, -.211f } }, { { -2.133f, .158f, 1.236f } } },
      { { { .896f, 2.146f, .986f } }, { { 1.63f, 4.547f, 1.21f } } },
      { { { .896f, -4.547f, .986f } }, { { 1.63f, -2.146f, 1.21f } } },
      { { { -3.364f, -.393f, -.576f } }, { { 2.887f, .393f, .774f } } },
      { { { .896f, -4.547f, -.549f } }, { { 2.865f, 4.547f, 1.21f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // SPAD S.XIII, Hispano-Suiza 8Be, 164 kW (220 hp); its two Vickers sit on its cowl
    .name = "spad-s13",
    .title = "SPAD S.XIII",
    .faction = PM_FACTION_ENTENTE,
    // Empty 610 kg: its loaded mass less its crew, fuel, bullets and bombs.
    // Bombs: 20 lb (9.1 kg) bombs, as the Camel carried (estimate for this type).
    .mass = 845.f,
    .emptyMass = 610.f,
    .crew = 1,
    .bullets = 500,
    .bombMass = 9.1f,
    .wingArea = 20.f,
    .bounds = { { { -3.f, -3.f, -1.37f } }, { { 3.f, 3.f, 1.37f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 164.f,
    .rpm = 1900.f,
    .rpmMax = 2100.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 120.f,
    .stallSpeed = 22.5f,
    .maxSpeed = 62.2f,
    .climbRate = 6.f,
    .climbSpeed = 33.f,
    .vne = 105.f,
    .rollRate = 100.f,
    .pitchRate = 80.f,
    .yawRate = 32.f,
    .gLimit = 6.f,
    .crashSpeed = 4.f,
    .wheels = { { 2.264f, 0.f, -1.37f } },
    .skid = { { -2.115f, 0.f, -.173f } },
    .track = 1.46f,
    .propellers = { { "propeller", { { 2.971f, 0.f, .16f } }, 1.f, 1.22f } },
    .numPropellers = 1,
    .guns = { { { 2.641f, .155f, .633f } }, { { 2.641f, -.155f, .633f } } },
    .numGuns = 2,
    .maxBombs = 4,
    .hitBoxes = {
      { { { .85f, -.35f, -.3f } }, { { 1.72f, .35f, .9f } } },
      { { { 1.72f, -.5f, -.4f } }, { { 2.86f, .5f, .65f } } },
      { { { -2.83f, -1.41f, .3f } }, { { -2.02f, 1.41f, .6f } } },
      { { { -3.05f, -.12f, .14f } }, { { -2.44f, .12f, 1.23f } } },
      { { { .7f, 2.02f, .8f } }, { { 1.19f, 3.9f, 1.1f } } },
      { { { .7f, -3.9f, .8f } }, { { 1.19f, -2.02f, 1.1f } } },
      { { { -3.05f, -.5f, -.45f } }, { { 1.72f, .5f, .65f } } },
      { { { .7f, -3.9f, -.3f } }, { { 2.3f, 3.9f, 1.05f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Fokker D.VII, Mercedes D.IIIa, 134 kW (180 hp), its ailerons on the upper wing alone. Its
    // mass, wing area and maximum speed are the published ones, for the 170 hp engine's 906 kg,
    // 20.5 m^2 and 189 km/h; its climb is the 3.92 m/s it took to 1000 m in 4 minutes 15 seconds,
    // a little over at sea level.
    .name = "fokker-d7",
    .autoMixture = true,
    .title = "Fokker D.VII",
    .faction = PM_FACTION_CENTRAL,
    // Empty 722 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 906.f,
    .emptyMass = 722.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 20.5f,
    .bounds = { { { -3.35f, -3.35f, -1.45f } }, { { 3.35f, 3.35f, 1.45f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 134.f,
    .rpm = 1400.f,
    .rpmMax = 1500.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 100.f,
    .stallSpeed = 21.f,
    .maxSpeed = 52.5f,
    .climbRate = 4.f,
    .climbSpeed = 28.f,
    .vne = 70.f,
    .rollRate = 90.f,
    .pitchRate = 70.f,
    .yawRate = 40.f,
    .gLimit = 5.5f,
    .crashSpeed = 4.f,
    .wheels = { { 2.086f, 0.f, -1.446f } },
    .skid = { { -2.928f, 0.f, -.274f } },
    .track = 1.87f,
    .propellers = { { "propeller", { { 3.248f, 0.f, .11f } }, 1.f, 1.337f } },
    .numPropellers = 1,
    .guns = { { { 1.893f, .123f, .717f } }, { { 1.893f, -.123f, .717f } } },
    .numGuns = 2,
    .maxBombs = 0,
    .hitBoxes = {
      { { { .2f, -.33f, .17f } }, { { 1.f, .33f, 1.3f } } },
      { { { 1.62f, -.4f, -.34f } }, { { 3.18f, .4f, .72f } } },
      { { { -3.256f, -1.387f, .45f } }, { { -2.5f, 1.387f, .64f } } },
      { { { -3.353f, -.15f, -.03f } }, { { -2.6f, .15f, 1.246f } } },
      { { { .88f, 2.27f, 1.05f } }, { { 1.42f, 4.483f, 1.19f } } },
      { { { .88f, -4.483f, 1.05f } }, { { 1.42f, -2.27f, 1.19f } } },
      { { { -2.83f, -.35f, -.34f } }, { { 1.62f, .35f, .72f } } },
      { { { .635f, -4.483f, -.308f } }, { { 2.489f, 4.483f, 1.282f } } },
      { { { -2.76f, -1.01f, .45f } }, { { -1.53f, 1.01f, .6f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 9,
  },
  {
    // Fokker D.VIIF, BMW IIIa, 150 kW (200 hp), on the D.VII's airframe, model and liveries. The
    // engine is rated 138 kW (185 hp) at 1400 rpm, but its altitude throttle, the Hoehengas, which
    // it works on the mixture lever, held about 200 hp from sea level to a little over 2000 m, in the
    // NACA's tests: its power here is that, and it holds it to 2100 m. Published: its wing area of
    // 20.5 m^2 and 200 km/h; its rating, its 200 hp and its full-throttle height; its 9.52 m/s initial
    // climb and 1000 m in 1 minute 40 seconds against the D.VII's 3.92 m/s, which are not fitted, as
    // no propeller thrust the model can fit from 150 kW climbs an aircraft of its mass at that rate:
    // its 7.0 m/s, estimated, is the most it can fit, and it climbs 1.8 times as fast as the D.VII
    // there, and far more above 1000 m, where the D.VII's power fails. Estimated: its mass, which is
    // the D.VII's, 906 kg, no D.VIIF mass having been found; its stall, rates, never-exceed speed, g
    // limit, climbing speed and fuel, which are the D.VII's too. Its ceiling, published as about
    // 7000 m against the D.VII's 6000 m, is not fitted: the model's thin air ends its climb near
    // 5500 m, about two kilometres above where the D.VII's ends, which follows from its power.
    .name = "fokker-d7f",
    .model = "fokker-d7",
    .title = "Fokker D.VIIF",
    .faction = PM_FACTION_CENTRAL,
    // Empty 722 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 906.f,
    .emptyMass = 722.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 20.5f,
    .bounds = { { { -3.35f, -3.35f, -1.45f } }, { { 3.35f, 3.35f, 1.45f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 150.f,
    .fullThrottleHeight = 2100.f,
    .rpm = 1400.f,
    .rpmMax = 1500.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 100.f,
    .stallSpeed = 21.f,
    .maxSpeed = 55.5f,
    .climbRate = 7.f,
    .climbSpeed = 28.f,
    .vne = 70.f,
    .rollRate = 90.f,
    .pitchRate = 70.f,
    .yawRate = 40.f,
    .gLimit = 5.5f,
    .crashSpeed = 4.f,
    .wheels = { { 2.086f, 0.f, -1.446f } },
    .skid = { { -2.928f, 0.f, -.274f } },
    .track = 1.87f,
    .propellers = { { "propeller", { { 3.248f, 0.f, .11f } }, 1.f, 1.337f } },
    .numPropellers = 1,
    .guns = { { { 1.893f, .123f, .717f } }, { { 1.893f, -.123f, .717f } } },
    .numGuns = 2,
    .maxBombs = 0,
    .hitBoxes = {
      { { { .2f, -.33f, .17f } }, { { 1.f, .33f, 1.3f } } },
      { { { 1.62f, -.4f, -.34f } }, { { 3.18f, .4f, .72f } } },
      { { { -3.256f, -1.387f, .45f } }, { { -2.5f, 1.387f, .64f } } },
      { { { -3.353f, -.15f, -.03f } }, { { -2.6f, .15f, 1.246f } } },
      { { { .88f, 2.27f, 1.05f } }, { { 1.42f, 4.483f, 1.19f } } },
      { { { .88f, -4.483f, 1.05f } }, { { 1.42f, -2.27f, 1.19f } } },
      { { { -2.83f, -.35f, -.34f } }, { { 1.62f, .35f, .72f } } },
      { { { .635f, -4.483f, -.308f } }, { { 2.489f, 4.483f, 1.282f } } },
      { { { -2.76f, -1.01f, .45f } }, { { -1.53f, 1.01f, .6f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 9,
  },
  {
    // Pfalz D.III, Mercedes D.IIIa, 130 kW (180 hp), its ailerons on the upper wing alone. Its mass,
    // wing area and maximum speed are the published ones, for 933 kg gross, 22.17 m^2 and 165 km/h.
    // No published rate of climb was found: its is an estimate, and low, for a sturdy aircraft
    // known as a good diver and not a climber.
    .name = "pfalz-d3",
    .autoMixture = true,
    .title = "Pfalz D.III",
    .faction = PM_FACTION_CENTRAL,
    // Empty 748 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 933.f,
    .emptyMass = 748.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 22.17f,
    .bounds = { { { -3.5f, -3.5f, -1.51f } }, { { 3.5f, 3.5f, 1.51f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 130.f,
    .rpm = 1400.f,
    .rpmMax = 1500.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 100.f,
    .stallSpeed = 22.5f,
    .maxSpeed = 45.8f,
    .climbRate = 3.5f,
    .climbSpeed = 27.f,
    .vne = 75.f,
    .rollRate = 75.f,
    .pitchRate = 60.f,
    .yawRate = 35.f,
    .gLimit = 6.f,
    .crashSpeed = 4.f,
    .wheels = { { 2.207f, 0.f, -1.513f } },
    .skid = { { -3.062f, 0.f, -.235f } },
    .track = 1.58f,
    .propellers = { { "propeller", { { 3.349f, .003f, .174f } }, 1.f, 1.342f } },
    .numPropellers = 1,
    .guns = { { { 3.18f, .16f, .68f } }, { { 3.18f, -.16f, .68f } } },
    .numGuns = 2,
    .maxBombs = 0,
    .hitBoxes = {
      { { { .5f, -.3f, 0.f } }, { { 1.6f, .3f, .96f } } },
      { { { 1.9f, -.45f, -.35f } }, { { 3.4f, .45f, .78f } } },
      { { { -3.2f, -1.33f, .05f } }, { { -2.75f, 1.33f, .32f } } },
      { { { -3.54f, -.11f, .3f } }, { { -2.47f, .11f, 1.28f } } },
      { { { .8f, 2.41f, 1.02f } }, { { 1.55f, 4.7f, 1.2f } } },
      { { { .8f, -4.7f, 1.02f } }, { { 1.55f, -2.41f, 1.2f } } },
      { { { -3.09f, -.4f, -.4f } }, { { 1.9f, .4f, .8f } } },
      { { { .8f, -4.46f, -.4f } }, { { 2.5f, 4.46f, 1.3f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Albatros D.Va, Mercedes D.IIIa, 134 kW (180 hp), its ailerons on the upper wing alone. Its mass
    // of 937 kg, wing area of 21.2 m^2, maximum speed of 187 km/h and initial climb of 4.17 m/s (821
    // feet a minute) are the published ones. The D.IIIaue was rated up to 150 kW (200 hp): the lower
    // figure is kept, as the D.VII's engine, whose sound it shares. Its stall speed is an estimate. Its
    // vne is modest: the D.V's lower wing failed in dives, and the D.Va's stronger spars and ribs did
    // not entirely cure it. Its controls were heavy, so its rates are low.
    .name = "albatros-d5",
    .autoMixture = true,
    .title = "Albatros D.Va",
    .faction = PM_FACTION_CENTRAL,
    // Empty 752 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 937.f,
    .emptyMass = 752.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 21.2f,
    .bounds = { { { -3.73f, -3.73f, -1.53f } }, { { 3.73f, 3.73f, 1.53f } } },
    .engine = PM_ENGINE_INLINE,
    .power = 134.f,
    .rpm = 1400.f,
    .rpmMax = 1500.f,
    .temperatureMin = 60.f,
    .temperatureMax = 85.f,
    .fuel = 100.f,
    .stallSpeed = 23.f,
    .maxSpeed = 51.9f,
    .climbRate = 4.17f,
    .climbSpeed = 28.f,
    .vne = 65.f,
    .rollRate = 65.f,
    .pitchRate = 55.f,
    .yawRate = 33.f,
    .gLimit = 5.f,
    .crashSpeed = 4.f,
    .wheels = { { 2.2f, 0.f, -1.533f } },
    .skid = { { -2.907f, 0.f, -.423f } },
    .track = 1.73f,
    .propellers = { { "propeller", { { 3.404f, 0.f, .133f } }, 1.f, 1.4f } },
    .numPropellers = 1,
    .guns = { { { 2.32f, .2f, .745f } }, { { 2.32f, -.2f, .745f } } },
    .numGuns = 2,
    .maxBombs = 0,
    .hitBoxes = {
      { { { .55f, -.27f, 0.f } }, { { 1.65f, .27f, .98f } } },
      { { { 2.f, -.4f, -.35f } }, { { 3.5f, .4f, .95f } } },
      { { { -3.74f, -1.21f, .1f } }, { { -2.9f, 1.21f, .32f } } },
      { { { -3.3f, -.12f, .3f } }, { { -2.2f, .12f, 1.22f } } },
      { { { .7f, 2.1f, 1.f } }, { { 1.36f, 4.48f, 1.2f } } },
      { { { .7f, -4.48f, 1.f } }, { { 1.36f, -2.1f, 1.2f } } },
      { { { -3.4f, -.45f, -.45f } }, { { 2.f, .45f, .95f } } },
      { { { .7f, -4.48f, -.42f } }, { { 2.4f, 4.48f, 1.25f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Sopwith Triplane, Clerget 9B rotary, 97 kW (130 hp), its ailerons on all three wings and its
    // one Vickers on the centre line. Its mass, wing area, maximum speed and climb are the
    // published ones, for 699 kg gross, 21.46 m^2 (231 square feet), 117 mph and 1,000 feet a
    // minute; its stalling speed, rates, limits and fuel (158 pounds) are estimates. It was known
    // for its climb and its roll, and for wings that did not take a long dive well.
    .name = "sopwith-triplane",
    .title = "Sopwith Triplane",
    .faction = PM_FACTION_ENTENTE,
    // Empty 528 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 699.f,
    .emptyMass = 528.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 21.46f,
    .bounds = { { { -3.f, -3.f, -1.68f } }, { { 3.f, 3.f, 1.68f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 97.f,
    .rpm = 1250.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 100.f,
    .stallSpeed = 19.f,
    .maxSpeed = 52.3f,
    .climbRate = 5.1f,
    .climbSpeed = 27.f,
    .vne = 75.f,
    .rollRate = 150.f,
    .pitchRate = 100.f,
    .yawRate = 45.f,
    .gLimit = 5.5f,
    .crashSpeed = 4.f,
    .wheels = { { 2.f, 0.f, -1.667f } },
    .skid = { { -2.559f, 0.f, -.289f } },
    .track = 1.71f,
    .propellers = { { "propeller", { { 2.862f, -.038f, -.163f } }, 1.f, 1.22f } },
    .numPropellers = 1,
    .guns = { { { 2.275f, -.029f, .454f } } },
    .numGuns = 1,
    .maxBombs = 0,
    .hitBoxes = {
      { { { .833f, -.285f, -.424f } }, { { 1.921f, .228f, .532f } } },
      { { { 2.25f, -.5f, -.67f } }, { { 2.95f, .5f, .4f } } },
      { { { -2.86f, -1.2f, .2f } }, { { -1.6f, 1.2f, .5f } } },
      { { { -2.95f, -.1f, -.2f } }, { { -2.1f, .1f, 1.05f } } },
      { { { .6f, 2.5f, -.3f } }, { { 1.86f, 4.02f, 1.68f } } },
      { { { .6f, -4.02f, -.3f } }, { { 1.86f, -2.5f, 1.68f } } },
      { { { -2.66f, -.5f, -.67f } }, { { 2.25f, .5f, .45f } } },
      { { { .6f, -4.06f, -.4f } }, { { 2.45f, 4.06f, 1.68f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
  {
    // Siemens-Schuckert D.IV, Siemens-Halske Sh.III, 120 kW (160 PS is 117.7 kW), its ailerons on both
    // wings. Its mass of 735 kg, wing area of 15.1 m^2 and maximum speed of 190 km/h are the published
    // ones. Its published climb is 1000 m in 1 minute 54 seconds (8.8 m/s on average); 8 m/s, the best
    // of the fleet, is as much as the drag fit allows with an induced drag as low as the lightest
    // others' (more leaves it next to none). The Sh.III was an 11-cylinder counter-rotary, crankshaft
    // and cylinders turning opposite ways at 900 rpm each, driving a large four-bladed propeller, to
    // which that climb is owed. Its rpm is the 1800 of the one against the other, so that its torque
    // (power over speed) is the mild one that the two turning opposite ways leave. Its stall speed,
    // rates, g limit and fuel are estimates, and its vne is the lowest that its engine's overspeed
    // check allows.
    .name = "siemens-schuckert-d4",
    .title = "Siemens-Schuckert D.IV",
    .faction = PM_FACTION_CENTRAL,
    // Empty 561 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 735.f,
    .emptyMass = 561.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 15.1f,
    .bounds = { { { -2.87f, -2.87f, -1.58f } }, { { 2.87f, 2.87f, 1.58f } } },
    .engine = PM_ENGINE_COUNTER_ROTARY,
    .power = 120.f,
    .rpm = 1800.f,
    .rpmMax = 1930.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 85.f,
    .stallSpeed = 22.f,
    .maxSpeed = 52.8f,
    .climbRate = 8.f,
    .climbSpeed = 30.f,
    .vne = 70.f,
    .rollRate = 100.f,
    .pitchRate = 75.f,
    .yawRate = 42.f,
    .gLimit = 6.5f,
    .crashSpeed = 4.f,
    .wheels = { { 1.943f, 0.f, -1.579f } },
    .skid = { { -2.04f, 0.f, -.384f } },
    .track = 1.72f,
    .propellers = { { "propeller", { { 2.601f, .005f, .153f } }, 1.f, 1.427f } },
    .numPropellers = 1,
    .guns = { { { 2.096f, .125f, .734f } }, { { 2.096f, -.125f, .734f } } },
    .numGuns = 2,
    .maxBombs = 0,
    .hitBoxes = {
      { { { .39f, -.27f, 0.f } }, { { 1.48f, .27f, .96f } } },
      { { { 1.5f, -.47f, -.4f } }, { { 2.87f, .47f, .85f } } },
      { { { -2.84f, -1.06f, 0.f } }, { { -1.75f, 1.06f, .22f } } },
      { { { -2.87f, -.12f, .25f } }, { { -1.72f, .12f, 1.28f } } },
      { { { .9f, 2.68f, .95f } }, { { 1.51f, 4.2f, 1.15f } } },
      { { { .9f, -4.2f, .95f } }, { { 1.51f, -2.68f, 1.15f } } },
      { { { .64f, 2.68f, -.4f } }, { { 1.3f, 4.2f, -.2f } } },
      { { { .64f, -4.2f, -.4f } }, { { 1.3f, -2.68f, -.2f } } },
      { { { -2.45f, -.5f, -.42f } }, { { 1.5f, .5f, .85f } } },
      { { { .6f, -4.2f, -.42f } }, { { 2.1f, 4.2f, 1.15f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AILERONS,
      PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 10,
  },
  {
    // Nieuport 17, Le Rhone 9J rotary, 82 kW (110 hp), its single Vickers on the cowl. Its mass of
    // 560 kg (loaded), wing area of 14.75 m^2 and maximum speed of 170 km/h are the published ones; its
    // climb is that of 2000 m in 5 minutes 30 seconds (6.1 m/s on average) and 3000 m in 9 minutes. Its
    // stall speed, rates, vne, g limit and fuel are estimates.
    .name = "nieuport-17",
    .title = "Nieuport 17",
    .faction = PM_FACTION_ENTENTE,
    // Empty 411 kg: its loaded mass less its crew, fuel, bullets and bombs.
    .mass = 560.f,
    .emptyMass = 411.f,
    .crew = 1,
    .bullets = 500,
    .wingArea = 14.75f,
    .bounds = { { { -3.f, -3.f, -1.33f } }, { { 3.f, 3.f, 1.33f } } },
    .engine = PM_ENGINE_ROTARY,
    .power = 82.f,
    .rpm = 1200.f,
    .rpmMax = 1350.f,
    .temperatureMin = 130.f,
    .temperatureMax = 210.f,
    .fuel = 70.f,
    .stallSpeed = 20.f,
    .maxSpeed = 47.2f,
    .climbRate = 6.f,
    .climbSpeed = 28.f,
    .vne = 68.f,
    .rollRate = 130.f,
    .pitchRate = 100.f,
    .yawRate = 50.f,
    .gLimit = 5.5f,
    .crashSpeed = 4.f,
    .wheels = { { 2.236f, 0.f, -1.33f } },
    .skid = { { -2.239f, 0.f, -.154f } },
    .track = 1.47f,
    .propellers = { { "propeller", { { 2.951f, 0.f, .119f } }, 1.f, 1.22f } },
    .numPropellers = 1,
    .guns = { { { 2.762f, 0.f, .668f } } },
    .numGuns = 1,
    .maxBombs = 0,
    .hitBoxes = {
      { { { 1.01f, -.27f, -.15f } }, { { 1.95f, .27f, .85f } } },
      { { { 2.46f, -.47f, -.33f } }, { { 3.05f, .47f, .59f } } },
      { { { -2.58f, -1.23f, .12f } }, { { -1.67f, 1.23f, .52f } } },
      { { { -3.05f, -.1f, .2f } }, { { -1.98f, .1f, 1.25f } } },
      { { { .86f, 2.54f, .85f } }, { { 1.41f, 4.08f, 1.15f } } },
      { { { .86f, -4.08f, .85f } }, { { 1.41f, -2.54f, 1.15f } } },
      { { { -2.24f, -.52f, -.45f } }, { { 2.46f, .52f, .78f } } },
      { { { .72f, -4.08f, -.35f } }, { { 2.5f, 4.08f, 1.13f } } },
    },
    .hitZones = {
      PM_ZONE_PILOT, PM_ZONE_ENGINE, PM_ZONE_ELEVATOR, PM_ZONE_RUDDER,
      PM_ZONE_AILERONS, PM_ZONE_AILERONS, PM_ZONE_AIRFRAME, PM_ZONE_AIRFRAME,
    },
    .numHitBoxes = 8,
  },
};

/**
 * @see bg_flight.h
 */
void Pm_ProjectileMove(Vec3 *origin, Vec3 *velocity, float drag, float seconds) {
  Pm_ProjectileMoveInAir(origin, velocity, drag, seconds, Vec3_Zero());
}

/**
 * @see bg_flight.h
 */
void Pm_ProjectileMoveInAir(Vec3 *origin, Vec3 *velocity, float drag, float seconds, const Vec3 wind) {

  const int32_t steps = (int32_t) ceilf(seconds / .005f);

  for (int32_t i = 0; i < steps; i++) {
    const float dt = seconds / steps;

    // the air slows what moves through it, so the velocity is the air's plus what is left of its own
    const Vec3 relative = Vec3_Subtract(*velocity, wind);
    *velocity = Vec3_Add(Vec3_Scale(relative, 1.f / (1.f + drag * Vec3_Length(relative) * dt)), wind);
    velocity->z -= PM_GRAVITY * dt;

    *origin = Vec3_Fmaf(*origin, dt, *velocity);
  }
}

/**
 * @brief How much more thrust a counter-rotary's slower, larger propeller keeps than another's
 * between standing and the maximum speed: a tenth more at the climbing speed, where the climb is
 * fit. Standing, it is held to another's, which a take-off's bite already multiplies, so that it
 * can not hang on its propeller; and at the maximum speed it is the same, and joins it smoothly.
 */
#define PM_COUNTER_ROTARY_GRIP 1.75f

/**
 * @see bg_flight.h
 */
float Pm_Thrust(const PMoveAircraft *aircraft, float output, float speed) {

  const float power = PM_PROPELLER_EFFICIENCY * aircraft->power * 1000.f * output;

  if (speed < aircraft->maxSpeed) {

    // a propeller on the ground, its pitch fine for the take-off, bites the still air harder than
    // a fixed pitch for the top speed would, until the climbing speed, where the fit to the
    // aircraft's climb is made
    const float standing = Clampf01(1.f - speed / aircraft->climbSpeed);
    const float bite = 1.f + PM_STATIC_THRUST * standing * standing;

    // its thrust is its thrust at the maximum speed, times 1 + s, where s is how far short of it it
    // flies; a counter-rotary's propeller adds to that between the two ends, as far as the climb
    const float slip = 1.f - speed / aircraft->maxSpeed;
    float slipping = 1.f + slip;
    if (aircraft->engine == PM_ENGINE_COUNTER_ROTARY) {
      slipping += PM_COUNTER_ROTARY_GRIP * slip * slip * (1.f - slip);
    }

    return bite * power * slipping / aircraft->maxSpeed;
  }

  return power / speed;
}

/**
 * @return The net turn of the aircraft's propellers, from -1 to 1: each carries its engine's share of
 * the power.
 */
static float Pm_PropellerSpin(const PMoveAircraft *a) {

  float spin = 0.f;
  for (int32_t i = 0; i < a->numPropellers; i++) {
    spin += a->propellers[i].spin;
  }

  return a->numPropellers ? spin / a->numPropellers : 0.f;
}

/**
 * @see bg_flight.h
 */
float Pm_PropellerTorque(const PMoveAircraft *a, float output) {

  const float omega = a->rpm * 2.f * (float) M_PI / 60.f;
  const float torque = output * a->power * 1000.f / omega;

  return Pm_PropellerSpin(a) * torque / (a->mass * PM_GRAVITY) / PM_TORQUE_UNIT;
}

/**
 * @brief The engine power times its speed, per kilogram of the aircraft, of a Camel's.
 */
#define PM_GYRO_UNIT 150.f

/**
 * @see bg_flight.h
 */
float Pm_EngineGyro(const PMoveAircraft *a, float rpm) {

  if (a->engine != PM_ENGINE_ROTARY) {
    return 0.f;
  }

  return Pm_PropellerSpin(a) * a->power * rpm / a->mass / PM_GYRO_UNIT;
}

/**
 * @brief Adds the point to the aircraft's extremities, unless it is one already.
 */
static void Pm_AddExtremity(PMoveAircraft *a, Vec3 point) {

  // nothing behind its wheels hangs below the line from them to its tail skid, the lowest point
  // aft, though the corners of its parts' boxes do
  if (point.x < a->wheels.x && a->wheels.x > a->skid.x) {
    const float slope = (a->skid.z - a->wheels.z) / (a->skid.x - a->wheels.x);
    point.z = Maxf(point.z, a->wheels.z + (point.x - a->wheels.x) * slope);
  }

  for (int32_t i = 0; i < a->numExtremities; i++) {
    if (Vec3_Distance(a->extremities[i], point) < .01f) {
      return;
    }
  }

  if (a->numExtremities < MAX_AIRCRAFT_EXTREMITIES) {
    a->extremities[a->numExtremities++] = point;
  }
}

/**
 * @brief Solves the aircraft's reach from its parts: the farthest any corner of their boxes, or any
 * of its propellers' blades, is from its middle; and its extremities: its hubs, and the corners at
 * its wingtips, its nose and its tail, none below the line from its wheels to its tail skid.
 */
static void Pm_InitAircraftReach(PMoveAircraft *a) {

  float span = 0.f, nose = 0.f, tail = 0.f;

  a->radius = 0.f;
  a->numExtremities = 0;

  for (int32_t i = 0; i < a->numPropellers; i++) {
    a->radius = Maxf(a->radius, Vec3_Length(a->propellers[i].hub) + a->propellers[i].radius);
    Pm_AddExtremity(a, a->propellers[i].hub);
  }

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    Vec3 corners[8];
    Box3_ToPoints(a->hitBoxes[i], corners);

    for (size_t j = 0; j < lengthof(corners); j++) {
      a->radius = Maxf(a->radius, Vec3_Length(corners[j]));
      span = Maxf(span, fabsf(corners[j].y));
      nose = Maxf(nose, corners[j].x);
      tail = Minf(tail, corners[j].x);
    }
  }

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    Vec3 corners[8];
    Box3_ToPoints(a->hitBoxes[i], corners);

    for (size_t j = 0; j < lengthof(corners); j++) {
      const Vec3 c = corners[j];
      if (fabsf(c.y) > span - .01f || c.x > nose - .01f || c.x < tail + .01f) {
        Pm_AddExtremity(a, c);
      }
    }
  }
}

/**
 * @brief Solves the aircraft's coefficients from its spec sheet. Its stalling speed sets its
 * maximum lift. Its drag is solved so that, at full power at sea level, thrust meets drag at its
 * maximum speed, and the power to spare at its best climbing speed lifts it at its best climb.
 */
static void Pm_InitAircraft(PMoveAircraft *a) {

  const float weight = a->mass * PM_GRAVITY;
  const float area = a->wingArea;

  a->liftMax = 2.f * weight / (PM_AIR_DENSITY * area * a->stallSpeed * a->stallSpeed);
  a->stallAngle = a->liftMax / PM_LIFT_SLOPE;
  const float top = PM_TRIM_TOP * a->maxSpeed;
  a->trimAngle = Maxf(PM_TRIM_ANGLE, a->stallAngle * (a->stallSpeed * a->stallSpeed) / (top * top));
  a->takeoffAngle = Maxf(a->trimAngle, a->stallAngle / (PM_TRIM_SPEED * PM_TRIM_SPEED));
  a->groundPitch = Degrees(atan2f(a->skid.z - a->wheels.z, a->wheels.x - a->skid.x));

  // drag times speed, the power it takes, is dragZero * q S V + dragInduced * W^2 V / (q S)
  const float qm = .5f * PM_AIR_DENSITY * a->maxSpeed * a->maxSpeed;
  const float qy = .5f * PM_AIR_DENSITY * a->climbSpeed * a->climbSpeed;

  // in the climb, the wing lifts only the part of the weight across the flight path
  const float climbLift = weight * sqrtf(1.f - Clampf(a->climbRate / a->climbSpeed, 0.f, 1.f) * Clampf(a->climbRate / a->climbSpeed, 0.f, 1.f));

  const float a11 = qm * area * a->maxSpeed, a12 = weight * weight * a->maxSpeed / (qm * area);
  const float a21 = qy * area * a->climbSpeed, a22 = climbLift * climbLift * a->climbSpeed / (qy * area);

  const float b1 = Pm_Thrust(a, 1.f, a->maxSpeed) * a->maxSpeed;
  const float b2 = Pm_Thrust(a, 1.f, a->climbSpeed) * a->climbSpeed - weight * a->climbRate;

  const float det = a11 * a22 - a12 * a21;

  a->dragZero = (b1 * a22 - a12 * b2) / det;
  a->dragInduced = (a11 * b2 - a21 * b1) / det;

  // it flies at full power with its radiator open, which adds its own drag
  if (a->engine == PM_ENGINE_INLINE) {
    a->dragZero -= PM_RADIATOR_DRAG;
  }

  Pm_InitAircraftReach(a);
}

/**
 * @see bg_flight.h
 */
const PMoveAircraft *Pm_Aircraft(int32_t index) {
  static bool initialized;

  if (!initialized) {
    for (size_t i = 0; i < lengthof(aircraft); i++) {
      Pm_InitAircraft(&aircraft[i]);
    }
    initialized = true;
  }

  if (index < 0 || index >= (int32_t) lengthof(aircraft)) {
    index = 0;
  }

  return &aircraft[index];
}

/**
 * @see bg_flight.h
 */
const char *Pm_AircraftModel(const PMoveAircraft *a) {
  return a->model ?: a->name;
}

/**
 * @see bg_flight.h
 */
float Pm_AircraftMass(const PMoveAircraft *a, float fuel, int32_t bullets, int32_t bombs) {

  return a->emptyMass + a->crew * PM_CREW_MASS + fuel * PM_FUEL_DENSITY +
         bullets * PM_BULLET_MASS + bombs * a->bombMass;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_AircraftIndex(const char *name) {

  for (size_t i = 0; i < lengthof(aircraft); i++) {
    if (name && !Str_CaseCompare(aircraft[i].name, name)) {
      return (int32_t) i;
    }
  }

  return 0;
}

/**
 * @see bg_flight.h
 */
bool Pm_AircraftAllowed(int32_t index, int32_t team) {

  const PMoveAircraft *a = Pm_Aircraft(index);

  switch (team) {
    case TEAM_RED:
      return a->faction == PM_FACTION_ENTENTE;
    case TEAM_BLUE:
      return a->faction == PM_FACTION_CENTRAL;
    default:
      return true;
  }
}

/**
 * @see bg_flight.h
 */
bool Pm_AircraftKept(const char *kept, int32_t index) {

  if (!kept || !*kept) {
    return true;
  }

  const char *name = Pm_Aircraft(index)->name;
  const size_t length = strlen(name);

  // the name, whole, among the names separated by spaces
  for (const char *s = kept; (s = Str_Find(s, name)); s += length) {
    if ((s == kept || s[-1] == ' ') && (s[length] == '\0' || s[length] == ' ')) {
      return true;
    }
  }

  return false;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_NumAircraft(void) {


  return lengthof(aircraft);
}

/**
 * @return The angle, from -180 to 180 degrees, that a command's angle carries.
 */
static float Pm_ControlAngle(float angle) {
  return fmodf(angle + 540.f, 360.f) - 180.f;
}

/**
 * @see bg_flight.h
 */
PMoveControls Pm_Controls(const PMoveCmd *cmd) {

  const uint16_t levers = (uint16_t) cmd->up;

  return (PMoveControls) {
    .elevator = Clampf(-Pm_ControlAngle(cmd->angles.x) / PM_CONTROL_ANGLE, -1.f, 1.f),
    .aileron = Clampf(Pm_ControlAngle(cmd->angles.z) / PM_CONTROL_ANGLE, -1.f, 1.f),
    .rudder = Clampf(cmd->right / PM_CONTROL_RUDDER, -1.f, 1.f),
    .throttle = Clampf(Pm_ControlAngle(cmd->angles.y) / PM_CONTROL_ANGLE, 0.f, 1.f),
    .mixture = Clampf(cmd->forward / PM_CONTROL_MIXTURE, 0.f, 1.f),
    .radiator = (levers & 0xff) / 255.f,
    .flaps = (levers >> 8) / 255.f,
  };
}

/**
 * @see bg_flight.h
 */
void Pm_EncodeControls(const PMoveControls *c, PMoveCmd *cmd) {

  // a nose up elevator is a negative pitch, as looking up is
  cmd->angles = MakeVec3(-c->elevator * PM_CONTROL_ANGLE, c->throttle * PM_CONTROL_ANGLE, c->aileron * PM_CONTROL_ANGLE);

  cmd->right = (int16_t) (Clampf(c->rudder, -1.f, 1.f) * PM_CONTROL_RUDDER);
  cmd->forward = (int16_t) (Clampf(c->mixture, 0.f, 1.f) * PM_CONTROL_MIXTURE);

  const uint16_t radiator = (uint16_t) lroundf(Clampf(c->radiator, 0.f, 1.f) * 255.f);
  const uint16_t flaps = (uint16_t) lroundf(Clampf(c->flaps, 0.f, 1.f) * 255.f);

  cmd->up = (int16_t) (radiator | (flaps << 8));
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_GunDirection(const PMoveAircraft *a, int32_t gun, const Vec3 forward, const Vec3 right, const Vec3 up) {

  // a gun's point is along the nose, to the left, and up, as the aircraft's extremities are
  const Vec3 g = a->guns[gun];

  Vec3 dir = Vec3_Scale(forward, PM_GUN_CONVERGENCE - g.x);
  dir = Vec3_Fmaf(dir, g.y, right);
  dir = Vec3_Fmaf(dir, -g.z, up);

  return Vec3_Normalize(dir);
}

/**
 * @see bg_flight.h
 */
bool Pm_MountBears(const PMoveAircraft *a, int32_t mount, const Vec3 dir) {

  if (mount < 0 || mount >= a->numMounts) {
    return false;
  }

  const float length = Vec3_Length(dir);
  if (length < .001f) {
    return false;
  }

  const PMoveMount *m = &a->mounts[mount];

  // the arcs are rectangles of bearing and elevation about the nose: the bearing is taken in the
  // plane of the horizon, to either side alike, and the elevation from it
  const float flat = sqrtf(dir.x * dir.x + dir.y * dir.y);
  const float bearing = Degrees(atan2f(fabsf(dir.y), dir.x));
  const float elevation = Degrees(atan2f(dir.z, flat));

  // to a hundredth of a degree, so that the arcs' own edges are within them
  const float e = .01f;
  return bearing >= m->bearingMin - e && bearing <= m->bearingMax + e && elevation >= m->elevationMin - e && elevation <= m->elevationMax + e;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_MountChoose(const PMoveAircraft *a, int32_t mount, const Vec3 *positions, int32_t count, float range) {

  if (mount < 0 || mount >= a->numMounts) {
    return -1;
  }

  int32_t best = -1;
  float nearest = range;

  for (int32_t i = 0; i < count; i++) {
    const Vec3 offset = Vec3_Subtract(positions[i], a->mounts[mount].gun);
    const float distance = Vec3_Length(offset);

    if (distance < PM_GUNNER_RANGE_MIN || distance > nearest) {
      continue;
    }

    if (Pm_MountBears(a, mount, offset)) {
      best = i;
      nearest = distance;
    }
  }

  return best;
}

/**
 * @see bg_flight.h
 */
float Pm_GunnerSpread(float skill) {
  return Mixf(.035f, .01f, Clampf01(skill));
}

/**
 * @see bg_flight.h
 */
uint32_t Pm_GunnerReaction(float skill) {
  return (uint32_t) Mixf(1500.f, 350.f, Clampf01(skill));
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_GunLead(const Vec3 origin, const Vec3 velocity, const Vec3 target, const Vec3 targetVelocity) {

  // the bullet's path, which leaves at its speed along the guns on top of the aircraft's velocity,
  // is a line in the world, its speed falling by its drag with each metre: so the time it takes to
  // fly a distance is (e^(drag s) - 1) / (drag speed), and the guns point where, added to the
  // aircraft's velocity, they send it along the line to where the target will be
  Vec3 path = Vec3_Normalize(Vec3_Subtract(target, origin)), guns = path;

  float t = 0.f;
  for (int32_t i = 0; i < 4; i++) {
    Vec3 meet = Vec3_Fmaf(target, t, targetVelocity);
    meet.z += .5f * PM_GRAVITY * t * t;

    const Vec3 line = Vec3_Subtract(meet, origin);
    const float distance = Vec3_Length(line);
    path = Vec3_Scale(line, 1.f / Maxf(distance, .001f));

    const float along = Vec3_Dot(path, velocity);
    const float speed = along + sqrtf(Maxf(0.f, along * along - Vec3_Dot(velocity, velocity) + PM_BULLET_SPEED * PM_BULLET_SPEED));

    guns = Vec3_Normalize(Vec3_Subtract(Vec3_Scale(path, speed), velocity));
    t = (expf(PM_BULLET_DRAG * distance) - 1.f) / (PM_BULLET_DRAG * Maxf(speed, 1.f));
  }

  return guns;
}

/**
 * @brief The eight bits of a lost surface's deflection, -128, which no deflection is, and the three
 * values above it that tell a broken structure: the elevator's byte of a tail that is lost, and the
 * ailerons' of a left wing, a right wing, and both. A deflection spans no more than a 123rd either way.
 */
#define PM_LOST_DEFLECTION 0x80
#define PM_LOST_STRUCTURE 0x81
#define PM_DEFLECTION_STEPS 123.f

/**
 * @return The deflection, from -1 to 1, as eight signed bits.
 */
static uint32_t Pm_PackDeflection(float deflection) {
  return (uint32_t) lroundf(Clampf(deflection, -1.f, 1.f) * PM_DEFLECTION_STEPS) & 0xff;
}

/**
 * @return The eight signed bits as a deflection, from -1 to 1.
 */
static float Pm_UnpackDeflection(uint32_t bits) {
  const int32_t value = (int32_t) (bits & 0xff) - ((bits & 0x80) ? 0x100 : 0);
  return Clampf(value / PM_DEFLECTION_STEPS, -1.f, 1.f);
}

/**
 * @return True if the eight bits are not a deflection, but a lost surface's.
 */
static bool Pm_IsLostDeflection(uint32_t bits) {
  const int32_t value = (int32_t) (bits & 0xff) - ((bits & 0x80) ? 0x100 : 0);
  return value <= -(int32_t) PM_DEFLECTION_STEPS - 1;
}

/**
 * @see bg_flight.h
 */
int32_t Pm_LostWithStructures(int32_t lost) {

  if (lost & PM_LOST_TAIL) {
    lost |= PM_LOST_ELEVATOR | PM_LOST_RUDDER;
  }
  if (lost & (PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT)) {
    lost |= PM_LOST_AILERONS;
  }

  return lost;
}

/**
 * @see bg_flight.h
 */
uint32_t Pm_PackAircraftData(const PMoveControls *controls, float rpm, int32_t lost) {

  const uint32_t speed = (uint32_t) Clampf(lroundf(rpm / 10.f), 0.f, 0xff);

  lost = Pm_LostWithStructures(lost);

  uint32_t elevator = (lost & PM_LOST_ELEVATOR) ? PM_LOST_DEFLECTION : Pm_PackDeflection(controls->elevator);
  uint32_t aileron = (lost & PM_LOST_AILERONS) ? PM_LOST_DEFLECTION : Pm_PackDeflection(controls->aileron);
  const uint32_t rudder = (lost & PM_LOST_RUDDER) ? PM_LOST_DEFLECTION : Pm_PackDeflection(controls->rudder);

  if (lost & PM_LOST_TAIL) {
    elevator = PM_LOST_STRUCTURE;
  }

  const int32_t wings = lost & (PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT);
  if (wings) {
    aileron = PM_LOST_STRUCTURE + (wings == PM_LOST_WING_LEFT ? 0 : wings == PM_LOST_WING_RIGHT ? 1 : 2);
  }

  return elevator | aileron << 8 | rudder << 16 | speed << 24;
}

/**
 * @see bg_flight.h
 */
void Pm_UnpackAircraftData(uint32_t data, PMoveControls *controls, float *rpm, int32_t *lost) {

  *lost = 0;

  if (Pm_IsLostDeflection(data)) {
    *lost |= PM_LOST_ELEVATOR;
  }
  if (Pm_IsLostDeflection(data >> 8)) {
    *lost |= PM_LOST_AILERONS;
  }
  if (Pm_IsLostDeflection(data >> 16)) {
    *lost |= PM_LOST_RUDDER;
  }

  if ((data & 0xff) == PM_LOST_STRUCTURE) {
    *lost |= PM_LOST_TAIL;
  }

  switch ((data >> 8) & 0xff) {
    case PM_LOST_STRUCTURE:
      *lost |= PM_LOST_WING_LEFT;
      break;
    case PM_LOST_STRUCTURE + 1:
      *lost |= PM_LOST_WING_RIGHT;
      break;
    case PM_LOST_STRUCTURE + 2:
      *lost |= PM_LOST_WING_LEFT | PM_LOST_WING_RIGHT;
      break;
    default:
      break;
  }

  controls->elevator = (*lost & PM_LOST_ELEVATOR) ? 0.f : Pm_UnpackDeflection(data);
  controls->aileron = (*lost & PM_LOST_AILERONS) ? 0.f : Pm_UnpackDeflection(data >> 8);
  controls->rudder = (*lost & PM_LOST_RUDDER) ? 0.f : Pm_UnpackDeflection(data >> 16);

  *rpm = ((data >> 24) & 0xff) * 10.f;
}

/**
 * @see bg_flight.h
 */
float Pm_AirDensity(float altitude) {
  return expf(-altitude / 9500.f);
}

static PMoveWind wind;
static uint32_t windTime;

/**
 * @brief The exponent of the power law that grows the wind's speed with the height: open country.
 */
#define PM_WIND_EXPONENT .2f

/**
 * @brief The heights, in metres, between which the wind grows: below the floor the ground drags it
 * no further, and above the ceiling it grows no more.
 */
#define PM_WIND_FLOOR 1.f
#define PM_WIND_CEILING 300.f

/**
 * @brief The height, in metres, above which the low-level turbulence has died away, and below which
 * the ground damps its vertical eddies.
 */
#define PM_WIND_TURBULENCE_HEIGHT 120.f
#define PM_WIND_EDDY_HEIGHT 15.f

/**
 * @see bg_flight.h
 */
void Pm_SetWind(const PMoveWind *w) {
  wind = w ? *w : (PMoveWind) { 0 };
}

/**
 * @see bg_flight.h
 */
const PMoveWind *Pm_GetWind(void) {
  return &wind;
}

/**
 * @see bg_flight.h
 */
void Pm_SetWindTime(uint32_t time) {
  windTime = time;
}

/**
 * @brief The size, in metres, of the gusts: fronts that run long across the wind, so that an aircraft
 * flying at 50 m/s meets one every few seconds to half a minute, as it does in a real wind.
 */
#define PM_WIND_GUST_SIZE 600.0

/**
 * @brief The size, in metres, of the eddies near the ground, about which an aircraft is bumped once or
 * twice a second, low down.
 */
#define PM_WIND_EDDY_SIZE 120.0

/**
 * @brief The time, in seconds, over which the gusts and the eddies change as the wind carries them, so
 * that no pattern of them is ever met twice.
 */
#define PM_WIND_GUST_LIFE 90.0
#define PM_WIND_EDDY_LIFE 30.0

/**
 * @brief A smooth pattern in -1 to 1 over the air: three waves of unrelated lengths and headings, in
 * radians of the pattern's size along the wind and across it, which change slowly over its life.
 */
static double Pm_WindPattern(double along, double across, double seconds, double life, double seed) {
  const double age = 2. * M_PI * seconds / life;

  return (sin(along + .3 * across + age + seed)
        + sin(.43 * along - .7 * across + .59 * age + 2.1 * seed + 1.)
        + sin(1.9 * along + .2 * across - 1.6 * age + 3.3 * seed + 2.)) / 3.;
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_WindAt(const Vec3 origin, float height) {

  if (wind.speed <= 0.f && wind.gust <= 0.f && wind.turbulence <= 0.f) {
    return Vec3_Zero();
  }

  const float yaw = Radians(wind.angle);
  const Vec3 dir = MakeVec3(cosf(yaw), sinf(yaw), 0.f);
  const Vec3 side = MakeVec3(-dir.y, dir.x, 0.f);

  const float profile = powf(Clampf(height, PM_WIND_FLOOR, PM_WIND_CEILING) / PM_WIND_REFERENCE_HEIGHT, PM_WIND_EXPONENT);

  // the gusts and the eddies are a pattern in the air, which the wind carries along, and which
  // changes only slowly as it goes: where a point is in it is where it is in the moving air, and an
  // aircraft meets them as it flies through them, as often as its speed and their size have it
  const double seconds = fmod(windTime * .001, 100000.);
  const double along = (double) Vec3_Dot(origin, dir) - wind.speed * seconds;
  const double across = (double) Vec3_Dot(origin, side);

  float speed = wind.speed * profile;
  if (wind.gust > 0.f) {
    const double scale = 2. * M_PI / PM_WIND_GUST_SIZE;
    speed += wind.gust * profile * (float) Pm_WindPattern(along * scale, across * scale, seconds, PM_WIND_GUST_LIFE, 0.);
  }

  Vec3 velocity = Vec3_Scale(dir, Maxf(0.f, speed));

  // the eddies near the ground die away with height; the ground damps those that rise and fall
  if (wind.turbulence > 0.f && height < PM_WIND_TURBULENCE_HEIGHT) {
    const float strength = wind.turbulence * (1.f - Clampf01(height / PM_WIND_TURBULENCE_HEIGHT));
    const double scale = 2. * M_PI / PM_WIND_EDDY_SIZE;
    const double u = along * scale, v = across * scale, w = origin.z * scale;

    const float a = (float) Pm_WindPattern(u, v + .5 * w, seconds, PM_WIND_EDDY_LIFE, 1.);
    const float b = (float) Pm_WindPattern(v, u - .5 * w, seconds, PM_WIND_EDDY_LIFE * 1.3, 2.);
    const float c = (float) Pm_WindPattern(u + w, v, seconds, PM_WIND_EDDY_LIFE * .8, 3.);

    velocity = Vec3_Fmaf(velocity, strength * a, dir);
    velocity = Vec3_Fmaf(velocity, strength * b, side);
    velocity.z += strength * c * .5f * Clampf01(height / PM_WIND_EDDY_HEIGHT);
  }

  return velocity;
}

/**
 * @see bg_flight.h
 */
float Pm_IdealMixture(const PMoveAircraft *a, float altitude) {

  if (a->fullThrottleHeight > 0.f) {
    return .9f - PM_ALTITUDE_THROTTLE_TRAVEL * Clampf(altitude / a->fullThrottleHeight, 0.f, 1.f);
  }

  return .2f + .7f * Pm_AirDensity(altitude);
}

/**
 * @see bg_flight.h
 */
float Pm_Mixture(const PMoveAircraft *a, const PMoveControls *controls, float altitude) {
  return a->autoMixture ? Pm_IdealMixture(a, altitude) : controls->mixture;
}

/**
 * @see bg_flight.h
 */
float Pm_MixtureEfficiency(const PMoveAircraft *a, const PMoveControls *controls, float altitude) {

  const float error = Pm_Mixture(a, controls, altitude) - Pm_IdealMixture(a, altitude);

  if (error < -.35f || error > .4f) {
    return 0.f;
  }

  return 1.f - 4.f * error * error;
}

/**
 * @see bg_flight.h
 */
float Pm_Detonation(const PMoveAircraft *a, const PMoveControls *controls, float altitude) {

  if (a->fullThrottleHeight <= 0.f) {
    return 0.f;
  }

  const float lean = Pm_IdealMixture(a, altitude) - Pm_Mixture(a, controls, altitude);
  const float load = Clampf((controls->throttle - PM_DETONATION_THROTTLE) / .4f, 0.f, 1.f);

  return load * Clampf((lean - PM_DETONATION_MARGIN) / PM_DETONATION_RANGE, 0.f, 1.f);
}

/**
 * @see bg_flight.h
 */
bool Pm_Ignition(const PMoveAircraft *aircraft, uint8_t buttons) {

  if (buttons & BUTTON_ENGINE_OFF) {
    return false;
  }

  return !(aircraft->engine == PM_ENGINE_ROTARY && (buttons & BUTTON_BLIP));
}

/**
 * @see bg_flight.h
 */
bool Pm_EngineCatches(const PMoveAircraft *a, const PMoveControls *controls, float altitude) {
  return controls->throttle >= PM_START_THROTTLE && Pm_MixtureEfficiency(a, controls, altitude) >= PM_START_MIXTURE;
}

/**
 * @see bg_flight.h
 */
float Pm_EngineOutput(const PMoveAircraft *a, const PMoveControls *controls, float altitude, float condition) {

  // an engine without a supercharger breathes thinner air as it climbs
  float altitudeFactor = Maxf(0.f, 1.13f * Pm_AirDensity(altitude) - .13f);

  // an over-compressed one holds its power to its full-throttle height, and breathes thinner air
  // above it
  if (a->fullThrottleHeight > 0.f) {
    const float height = Minf(altitude, a->fullThrottleHeight);
    altitudeFactor = Maxf(0.f, 1.13f * Pm_AirDensity(altitude - height) - .13f);
  }

  const float detonation = 1.f - PM_DETONATION_POWER_LOSS * Pm_Detonation(a, controls, altitude);

  return condition * controls->throttle * Pm_MixtureEfficiency(a, controls, altitude) * altitudeFactor * detonation;
}

/**
 * @see bg_flight.h
 */
float Pm_EngineRpm(const PMoveAircraft *a, bool running, float output, float speed) {

  const float air = Maxf(0.f, speed) / a->maxSpeed;

  if (!running) {
    return PM_RPM_WINDMILL * a->rpm * air;
  }

  const float idle = PM_RPM_IDLE * a->rpm, standing = PM_RPM_STATIC * a->rpm;

  return idle + (standing - idle) * output + (a->rpm - standing) * air * air;
}

/**
 * @return The inertia, in kilogram square metres, of the aircraft's engines and propellers, which
 * turn as one.
 */
static float Pm_EngineInertia(const PMoveAircraft *a) {

  switch (a->engine) {
    case PM_ENGINE_ROTARY:
      return PM_INERTIA_ROTARY * a->power;
    case PM_ENGINE_COUNTER_ROTARY:
      return PM_INERTIA_COUNTER_ROTARY * a->power;
    default:
      return PM_INERTIA_INLINE * a->power;
  }
}

/**
 * @return The torque, in newton metres, with which the propeller and the engine's friction resist
 * the engine turning at `omega`, in radians per second, at the airspeed, less a constant of the
 * airspeed's, which Pm_EngineSpool's difference of two loads cancels.
 */
static float Pm_EngineLoad(const PMoveAircraft *a, float omega, float speed) {

  const float rated = a->rpm * 2.f * (float) M_PI / 60.f;
  const float torque = a->power * 1000.f / rated;

  // the propeller's torque is k w (w - w0): it absorbs torque turning faster than w0, at which the
  // air alone would turn it, and drives the engine turning slower. At the aircraft's maximum speed,
  // it absorbs the engine's rated torque at its rated speed, and the air windmilling it overcomes
  // the engine's friction at PM_RPM_WINDMILL of it, which puts w0 there. Standing still, w0 is
  // nothing, and it absorbs the rated torque at PM_RPM_STATIC of its rated speed. Its blades stall
  // standing still, so that k is the less there, and it passes from the one to the other
  const float windmill = (PM_RPM_WINDMILL * PM_RPM_WINDMILL + PM_ENGINE_FRICTION) / (PM_RPM_WINDMILL + PM_ENGINE_FRICTION);
  const float air = Maxf(0.f, speed) / a->maxSpeed;

  const float standing = torque / (PM_RPM_STATIC * rated * PM_RPM_STATIC * rated);
  const float flying = torque / ((1.f - windmill) * rated * rated);
  const float k = Mixf(standing, flying, Minf(air, 1.f));
  const float w0 = windmill * rated * air;

  // k w (w - w0) is k (w - w0 / 2)^2, less that constant; mirrored below w0 / 2, where the air would
  // drive a slower propeller less, so that the engine always turns toward the speed it settles to
  const float slip = omega - .5f * w0;
  float load = k * slip * fabsf(slip);

  // the engine's friction and compression hold it still once it stops
  if (omega > 0.f) {
    load += torque * PM_ENGINE_FRICTION;
  }

  return load;
}

/**
 * @see bg_flight.h
 */
float Pm_EngineSpool(const PMoveAircraft *a, float rpm, bool running, float output, float speed, float dt) {

  const float settled = Pm_EngineRpm(a, running, output, speed);
  const float radians = 2.f * (float) M_PI / 60.f;

  // whatever holds the engine at the speed it settles to, its fuel or the air, is the load there,
  // and the difference from the load where it turns now accelerates it
  const float torque = Pm_EngineLoad(a, settled * radians, speed) - Pm_EngineLoad(a, rpm * radians, speed);
  const float next = rpm + torque / Pm_EngineInertia(a) * dt / radians;

  // it turns toward that speed, and not past it, where a long command's step would carry it
  return rpm < settled ? Minf(next, settled) : Maxf(next, settled);
}

/**
 * @see bg_flight.h
 */
PMoveControls Pm_Slump(const PMoveControls *held, const float dice[4]) {

  PMoveControls controls = *held;

  if (dice[0] < PM_SLUMP_FORWARD) {
    controls.elevator = -Mixf(PM_SLUMP_PUSH_MIN, PM_SLUMP_PUSH_MAX, dice[1]);
  } else {
    controls.elevator = Mixf(PM_SLUMP_PULL_MIN, PM_SLUMP_PULL_MAX, dice[1]);
  }

  controls.aileron = (2.f * dice[2] - 1.f) * PM_SLUMP_ROLL;
  controls.rudder = (2.f * dice[3] - 1.f) * PM_SLUMP_YAW;

  return controls;
}

/**
 * @see bg_flight.h
 */
void Pm_SlumpCreep(PMoveControls *controls, float dt) {
  controls->elevator = Maxf(PM_SLUMP_FLOOR, controls->elevator - PM_SLUMP_CREEP * dt);
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_BalloonSway(uint32_t time, float phase, Vec3 *angles) {

  const float t = time / 1000.f + phase;
  const float tau = 2.f * (float) M_PI;

  // it wanders slowly, about 16 m in two minutes, and swings on its tether in gusts, a few metres
  // every half minute, and heaves on the air a metre or so
  const Vec3 offset = {
    .x = 9.f * sinf(tau * t / 120.f) + 5.f * sinf(tau * t / 31.f + 1.3f) + 1.8f * sinf(tau * t / 9.7f),
    .y = 9.f * cosf(tau * t / 120.f + .7f) + 5.f * sinf(tau * t / 37.f + 2.6f) + 1.8f * sinf(tau * t / 11.3f + 4.f),
    .z = 1.2f * sinf(tau * t / 6.9f + .4f) + .5f * sinf(tau * t / 3.7f),
  };

  if (angles) {
    *angles = (Vec3) {
      .x = -4.f + 2.f * sinf(tau * t / 8.3f + 1.f), // nose up, as it lies to the wind, and pitching
      .y = 9.f * sinf(tau * t / 29.f + 3.f) + 3.f * sinf(tau * t / 7.1f), // veering with the wind
      .z = 3.f * sinf(tau * t / 10.9f + 2.f), // and rolling
    };
  }

  return offset;
}

/**
 * @see bg_flight.h
 */
Vec3 Pm_BalloonTether(const Vec3 origin, const Vec3 angles) {

  Vec3 up;
  Vec3_Vectors(angles, NULL, NULL, &up);

  return Vec3_Fmaf(origin, -PM_BALLOON_TETHER_DEPTH, up);
}

/**
 * @see bg_flight.h
 */
float Pm_BalloonFall(float speed, float dt) {
  return Minf(PM_BALLOON_TERMINAL, speed + PM_GRAVITY * PM_BALLOON_GRAVITY * dt);
}


/**
 * @see bg_flight.h
 */
float Pm_BalloonClimb(uint32_t elapsed, float height) {
  return Minf(height, PM_BALLOON_CLEARANCE + PM_BALLOON_HAUL_SPEED * elapsed / 1000.f);
}

/**
 * @see bg_flight.h
 */
int32_t Pm_BalloonCredit(const float *harm, int32_t count) {

  int32_t credit = -1;
  float most = 0.f;

  for (int32_t i = 0; i < count; i++) {
    if (harm[i] > most) {
      most = harm[i];
      credit = i;
    }
  }

  return credit;
}
