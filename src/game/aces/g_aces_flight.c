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

#include "g_aces_flight.h"

/**
 * @file
 * @brief The flight model's server half, which the client game does not build: see g_aces_flight.h.
 */

/**
 * @see g_aces_flight.h
 */
void G_AirshipTear(GameAirshipHull *hull) {
  hull->leaked = Clampf01(hull->leaked + 1.f / G_AIRSHIP_SECTIONS);
}

/**
 * @see g_aces_flight.h
 */
int32_t G_AirshipSection(const PMoveAircraft *a, float x) {

  const Box3 gas = Pm_AirshipGas(a);

  const float length = Maxf(gas.maxs.x - gas.mins.x, FLT_EPSILON);
  const int32_t section = (int32_t) floorf((gas.maxs.x - x) / length * G_AIRSHIP_SECTIONS);

  return Maxi(0, Mini(section, G_AIRSHIP_SECTIONS - 1));
}

/**
 * @see g_aces_flight.h
 */
bool G_AirshipHit(GameAirshipHull *hull, int32_t section, float damage) {

  hull->leaked = Clampf01(hull->leaked + damage * G_AIRSHIP_LEAK);

  // a section that burns is past heating
  if (hull->burnt[section] > 0.f) {
    return false;
  }

  hull->heat[section] += damage;
  if (hull->heat[section] < G_AIRSHIP_IGNITE) {
    return false;
  }

  hull->heat[section] = 0.f;
  hull->burnt[section] = .01f;
  return true;
}

/**
 * @see g_aces_flight.h
 */
void G_AirshipBurn(GameAirshipHull *hull, float dt) {

  float burnt[G_AIRSHIP_SECTIONS];
  memcpy(burnt, hull->burnt, sizeof(burnt));

  for (int32_t i = 0; i < G_AIRSHIP_SECTIONS; i++) {

    hull->heat[i] = Maxf(0.f, hull->heat[i] - G_AIRSHIP_COOL * dt);

    if (burnt[i] <= 0.f) {
      continue;
    }

    hull->burnt[i] = Minf(1.f, burnt[i] + dt / G_AIRSHIP_BURN);

    // it lights the sections either side of it, once enough of it has burnt
    if (burnt[i] >= G_AIRSHIP_SPREAD) {
      for (int32_t j = i - 1; j <= i + 1; j += 2) {
        if (j >= 0 && j < G_AIRSHIP_SECTIONS && hull->burnt[j] <= 0.f) {
          hull->burnt[j] = .01f;
        }
      }
    }
  }
}

/**
 * @return The share of the hull that has burnt away, 0 to 1: its sections' burnt, over their number.
 */
static float G_AirshipBurnt(const GameAirshipHull *hull) {

  float burnt = 0.f;
  for (int32_t i = 0; i < G_AIRSHIP_SECTIONS; i++) {
    burnt += hull->burnt[i];
  }

  return burnt / G_AIRSHIP_SECTIONS;
}

/**
 * @see g_aces_flight.h
 */
float G_AirshipGas(const GameAirshipHull *hull) {
  return (1.f - hull->leaked) * (1.f - G_AirshipBurnt(hull));
}

/**
 * @see g_aces_flight.h
 */
int32_t G_AirshipBurning(const GameAirshipHull *hull) {

  int32_t burning = 0;
  for (int32_t i = 0; i < G_AIRSHIP_SECTIONS; i++) {
    if (hull->burnt[i] > 0.f && hull->burnt[i] < 1.f) {
      burning |= 1 << i;
    }
  }

  return burning;
}

/**
 * @see g_aces_flight.h
 */
int32_t G_AirshipLit(const GameAirshipHull *hull) {

  int32_t lit = 0;
  for (int32_t i = 0; i < G_AIRSHIP_SECTIONS; i++) {
    if (hull->burnt[i] > 0.f) {
      lit |= 1 << i;
    }
  }

  return lit;
}

/**
 * @see g_aces_flight.h
 */
bool G_AirshipBroken(const GameAirshipHull *hull) {
  return G_AirshipBurnt(hull) >= G_AIRSHIP_BREAK;
}

/**
 * @see g_aces_flight.h
 */
float Pm_AircraftMass(const PMoveAircraft *a, float fuel, int32_t bullets, float bombs) {

  return a->emptyMass + a->crew * PM_CREW_MASS + fuel * PM_FUEL_DENSITY + bullets * PM_BULLET_MASS + bombs;
}

/**
 * @brief Pm_FlyTowardInWind's time, in seconds, to roll most of the way to the wanted bank, for a slow roller,
 * and for a fast one, which turns by inertia and wants longer, from PM_FLY_QUICK_FROM degrees per
 * second of rated roll rate, over PM_FLY_QUICK_RANGE of it; its damping of that roll rate, as a share
 * of its aileron for each share of its rated roll rate that it rolls at; its rudder, as a share of
 * its travel, for each radian per second of the roll that its aileron asks for; its elevator, as a share of
 * its travel, for each radian the direction lies above the nose; the angles, in radians, from the
 * direction within which it holds the wings level, and beyond which it banks toward it; the bank, in
 * radians, that it allows for each radian that it is off the direction, so that it can roll out of it
 * in time; the angle below the nose within which it pushes rather than rolling inverted to pull;
 * the bank, in degrees, of its turn toward a direction behind its wings; and the share of the
 * stalling angle short of which it pulls.
 */
#define PM_FLY_ROLL .4f
#define PM_FLY_ROLL_FAST .6f
#define PM_FLY_QUICK_FROM 25.f
#define PM_FLY_QUICK_RANGE 90.f
#define PM_FLY_DAMP_ROLL 1.f
#define PM_FLY_COORDINATE .35f
#define PM_FLY_PULL 4.f
#define PM_FLY_LEVEL .035f
#define PM_FLY_BANK .17f
#define PM_FLY_BANK_GAIN 3.f
#define PM_FLY_INVERT 1.f
#define PM_FLY_HARD_BANK 70.f
#define PM_FLY_STALL_MARGIN .85f

/**
 * @brief What Pm_FlyTowardInBank's `handling` takes from an ace's, at a handling of 0, a novice's: the share of
 * the stalling angle that the stick pulls to, which is wide of the stall's edge, and the share of the roll
 * rate that the ailerons ask, which is a clumsy turn.
 */
#define PM_FLY_STALL_MARGIN_NOVICE .55f
#define PM_FLY_ROLL_NOVICE .7f

/**
 * @brief The multiple of its stalling speed that the stick keeps an aircraft's stall below its airspeed by in
 * a turn that it holds to a bank, and that Pm_BankLimit keeps a turn to.
 */
#define PM_BANK_STALL 1.15f

/**
 * @brief The share of its stalling angle that the stick's pull is eased by, near the ground, with the ailerons
 * fully over against the bank; the multiple of its stalling speed below which it is; and the bank, in degrees,
 * beyond which.
 */
#define PM_FLY_ROLL_EASE .25f
#define PM_FLY_ROLL_SLOW 1.5f
#define PM_FLY_ROLL_BANK 20.f

/**
 * @brief On the ground, Pm_FlyTowardInWind's rudder, as a share of its travel, for each radian that the
 * nose points off the direction, which holds the propeller's swing, and against each radian per
 * second that it swings, which catches a swing before it grows; and its elevator, as a share of its
 * travel, which holds the stick back, so that the aircraft lifts off on its three-point attitude as
 * soon as its wing flies.
 */
#define PM_FLY_STEER 4.f
#define PM_FLY_STEER_DAMP 4.f
#define PM_FLY_ELEVATOR .5f

/**
 * @see g_aces_flight.h
 */
Vec3 Pm_CrabCourse(const Vec3 direction, const Vec3 wind, float airspeed) {

  if (Vec3_Equal(wind, Vec3_Zero()) || airspeed < 1.f) {
    return direction;
  }

  // the wind's part across the course is what the nose must lean against, so that the track is the
  // course; if it is more than the airspeed, the nose points as far upwind as it can
  const Vec3 course = Vec3_Normalize(direction);
  const Vec3 across = Vec3_Subtract(wind, Vec3_Scale(course, Vec3_Dot(wind, course)));
  const float along = sqrtf(Maxf(0.f, airspeed * airspeed - Vec3_Dot(across, across)));

  return Vec3_Normalize(Vec3_Subtract(Vec3_Scale(course, along), across));
}

/**
 * @brief The angle, in degrees, of a heading that the helmsman's rudder is slack at, and the vertical speed, in metres a second,
 * that he asks of his height's error, for each metre of it, within the limit.
 */
#define PM_AIRSHIP_HELM 8.f
#define PM_AIRSHIP_HEIGHT_GAIN .03f
#define PM_AIRSHIP_HEIGHT_RATE 2.f

/**
 * @see g_aces_flight.h
 */
void Pm_AirshipCourse(const PMoveAircraft *a, const PMoveState *s, float mass, float gas, const Vec3 course, const Vec3 wind,
                      float height, float speed, PMoveControls *controls) {

  *controls = (PMoveControls) { 0 };

  // the heading to point the nose, to make the course good, and the rudder to turn toward it: a left turn is a left rudder
  const Vec3 heading = Pm_CrabCourse(MakeVec3(course.x, course.y, 0.f), MakeVec3(wind.x, wind.y, 0.f), speed);
  const float wanted = Degrees(atan2f(heading.y, heading.x));
  const float error = AngleDelta(s->viewAngles.y, wanted);

  controls->rudder = -Clampf(error / PM_AIRSHIP_HELM, -1.f, 1.f);

  // the speed that its throttle holds it to: the cube of it, over the thin air's drag, from full power at its top speed
  // (what its engines give for a throttle at its height, by `Pm_EngineOutput`)
  const float cube = powf(Clampf(speed / Maxf(a->maxSpeed, 1.f), 0.f, 1.f), 3.f);

  PMoveControls full = { .throttle = 1.f, .radiator = 1.f, .mixture = Pm_IdealMixture(a, s->origin.z) };
  const float output = Pm_EngineOutput(a, &full, s->origin.z, 1.f);

  controls->throttle = Clampf01(cube * Pm_AirDensity(s->origin.z) / Maxf(output, .1f));
  controls->radiator = 1.f;
  controls->mixture = full.mixture;

  // its height: the vertical speed that its error asks, less what its gas already gives it, by its elevator
  const float rise = Clampf((height - s->origin.z) * PM_AIRSHIP_HEIGHT_GAIN, -PM_AIRSHIP_HEIGHT_RATE, PM_AIRSHIP_HEIGHT_RATE);
  const float settle = Clampf((Pm_AirshipHeight(a, mass, gas) - s->origin.z) / PM_AIRSHIP_SETTLE, -PM_AIRSHIP_CLIMB, PM_AIRSHIP_CLIMB);

  const float flow = Clampf01(Vec3_Length(Vec3_Subtract(s->velocity, MakeVec3(wind.x, wind.y, 0.f))) / Maxf(a->maxSpeed, 1.f));
  controls->elevator = Clampf((rise - settle) / (PM_AIRSHIP_ELEVATOR * Maxf(flow * flow, .1f)), -1.f, 1.f);
}

/**
 * @see g_aces_flight.h
 */
void Pm_FlyTowardInBank(const PMoveAircraft *a, const PMoveState *s, const Vec3 direction, const Vec3 wind, float maxBank,
                        float handling, float panic, PMoveControls *controls) {

  const float margin = Mixf(PM_FLY_STALL_MARGIN_NOVICE, PM_FLY_STALL_MARGIN, Clampf01(handling));

  Vec3 forward, right, up;
  Vec3_Vectors(s->viewAngles, &forward, &right, &up);

  // on the ground, with a wind of any strength from ahead or abeam, it turns toward it to take off, as
  // far as its field allows; a wind from behind, which would turn it back across its field toward the
  // sheds, it takes off with
  Vec3 heading = direction;
  const Vec3 headwind = MakeVec3(-wind.x, -wind.y, 0.f);
  if ((s->flags & PMF_ON_GROUND) && Vec3_Length(headwind) >= PM_FLY_WIND_TAKEOFF) {
    const Vec3 ahead = Vec3_Normalize(MakeVec3(direction.x, direction.y, 0.f));
    const float into = Degrees(atan2f(ahead.x * headwind.y - ahead.y * headwind.x, Vec3_Dot(ahead, headwind)));

    if (fabsf(into) <= 90.f) {
      const float turn = Radians(Clampf(into, -PM_FLY_WIND_TAKEOFF_TURN, PM_FLY_WIND_TAKEOFF_TURN));
      heading = MakeVec3(ahead.x * cosf(turn) - ahead.y * sinf(turn), ahead.x * sinf(turn) + ahead.y * cosf(turn), 0.f);
    }
  }

  // on the ground, it holds the nose to the direction with the rudder, against the propeller's
  // swing, and leads it against the rate at which the nose swings, as a pilot catches a swing before
  // it grows into a ground loop; and the stick back, so that it flies off as its wing lifts it
  if (s->flags & PMF_ON_GROUND) {
    const float yaw = atan2f(heading.x * right.x + heading.y * right.y, heading.x * forward.x + heading.y * forward.y);

    controls->aileron = 0.f;
    controls->rudder = Clampf(yaw * PM_FLY_STEER - s->angularVelocity.y * PM_FLY_STEER_DAMP, -1.f, 1.f);

    controls->elevator = PM_FLY_ELEVATOR;
    return;
  }

  const Vec3 dir = Vec3_Normalize(direction);
  const float dx = Vec3_Dot(dir, forward), dy = Vec3_Dot(dir, right), dz = Vec3_Dot(dir, up);
  const float error = acosf(Clampf(dx, -1.f, 1.f));

  // far from the direction, the lift is rolled toward it, inverted to pull down into a steep dive;
  // a little below the nose, it banks only for the direction's side, and pushes for the rest; near
  // it, the wings come level, so that it is held without wandering
  const bool below = dz < 0.f && error < PM_FLY_INVERT;
  const float roll = Pm_Roll(right, up);
  const float toward = atan2f(dy, below ? -dz : dz);
  const float level = -Radians(roll);
  const float offset = below ? fabsf(atan2f(dy, dx)) : error;
  const float bank = Clampf((offset - PM_FLY_LEVEL) / (PM_FLY_BANK - PM_FLY_LEVEL), 0.f, 1.f);
  float rollError = Mixf(level, toward, bank);

  // it banks no more than the error allows, which it can roll out of by the time that it is on the
  // direction: an aircraft that turns by inertia, and rolls slowly, swings through it, banked, otherwise
  if (!below && dx > 0.f) {
    const float limit = PM_FLY_BANK_GAIN * offset;
    rollError = Clampf(Radians(roll) + rollError, -limit, limit) - Radians(roll);
  }

  // behind the wings, it turns hard toward the direction's side, or the way it already banks, rather
  // than looping, which a weak aircraft can not fly over the top
  if (dx < 0.f) {
    const float side = fabsf(dy) > .05f ? copysignf(1.f, dy) : (roll < 0.f ? -1.f : 1.f);
    rollError = Radians(side * PM_FLY_HARD_BANK - roll);
  }

  // held to a bank, it banks no further, whatever the direction
  const float banked = Radians(roll) + rollError;
  const bool held = maxBank > 0.f && fabsf(banked) > maxBank;
  if (held) {
    rollError = copysignf(maxBank, banked) - Radians(roll);
  }

  // an aircraft that turns by inertia is aimed with its rates as well as its errors, as a pilot leads
  // it, so that it comes onto the direction rather than swinging through it and back
  const float quick = Clampf01((a->rollRate - PM_FLY_QUICK_FROM) / PM_FLY_QUICK_RANGE);
  const float roller = Mixf(PM_FLY_ROLL_NOVICE, 1.f, Clampf01(handling));
  controls->aileron = roller * Clampf(Degrees(rollError) / (a->rollRate * Mixf(PM_FLY_ROLL, PM_FLY_ROLL_FAST, quick)) - quick * PM_FLY_DAMP_ROLL * s->angularVelocity.z / Radians(a->rollRate), -1.f, 1.f);

  // the elevator, short of the stall at the speed, pulls toward the direction as the wings come
  // round to it, and pushes, more gently, for a direction below the nose
  const float speed = Vec3_Length(Vec3_Subtract(s->velocity, wind));
  const float pressure = .5f * PM_AIR_DENSITY * Pm_AirDensity(s->origin.z) * speed * speed;
  const float liftLimit = a->gLimit * a->mass * PM_GRAVITY / (Maxf(pressure, 1.f) * a->wingArea * PM_LIFT_SLOPE);
  const float alphaUp = Minf(PM_ELEVATOR_STALL * a->stallAngle, liftLimit);
  const float ceiling = Clampf((margin * a->stallAngle - PM_TRIM_ANGLE) / Maxf(alphaUp - PM_TRIM_ANGLE, .01f), 0.f, 1.f);

  const float pitchError = dx < 0.f ? error : atan2f(dz, dx);
  const float aligned = cosf(Clampf(rollError, -(float) M_PI_2, (float) M_PI_2));
  float elevator = pitchError * PM_FLY_PULL * aligned;

  // held to its bank, it pulls as its turn takes, to lift its weight across its bank, and against how far
  // its flight path is off as steep as the direction, rather than round after the direction, which would
  // climb it into a stall. It pulls its wing no further than flies it level a margin above its stall, and
  // less while its wings have yet to come round: at the stall's edge it wound into a spiral that its
  // ailerons could not lift it out of
  if (held) {
    const Vec3 air = Vec3_Subtract(s->velocity, wind);
    const float path = asinf(Clampf(air.z / Maxf(speed, 1.f), -1.f, 1.f));
    const float lift = a->mass * PM_GRAVITY / (Maxf(pressure, 1.f) * a->wingArea * PM_LIFT_SLOPE * Maxf(cosf(Radians(roll)), .2f));
    const float slow = PM_BANK_STALL * a->stallSpeed;
    const float most = a->mass * PM_GRAVITY /
      (.5f * PM_AIR_DENSITY * Pm_AirDensity(s->origin.z) * slow * slow * a->wingArea * PM_LIFT_SLOPE);
    elevator = (lift - PM_TRIM_ANGLE) / Maxf(alphaUp - PM_TRIM_ANGLE, .01f) +
      (asinf(Clampf(dir.z, -1.f, 1.f)) - path) * PM_FLY_PULL;
    elevator = Minf(elevator, (most - PM_TRIM_ANGLE) / Maxf(alphaUp - PM_TRIM_ANGLE, .01f)) * aligned;
  }
  controls->elevator = Clampf(elevator, -.6f, ceiling);

  // near the ground and slow, the further it holds its ailerons over against its bank, the less it pulls:
  // rolling against a wake or a gust at the stall's edge, it dropped the wing that it lifted, and wound into
  // a spiral
  if (maxBank > 0.f && speed < PM_FLY_ROLL_SLOW * a->stallSpeed && fabsf(roll) > PM_FLY_ROLL_BANK &&
      controls->aileron * roll < 0.f) {
    const float eased = margin - PM_FLY_ROLL_EASE * fabsf(controls->aileron);
    controls->elevator = Minf(controls->elevator,
                              Maxf(0.f, (eased * a->stallAngle - PM_TRIM_ANGLE) / Maxf(alphaUp - PM_TRIM_ANGLE, .01f)));
  }

  // and it coordinates the turn with the rudder, which holds the nose to the roll against the yaw
  // that the ailerons make
  controls->rudder = Clampf(PM_FLY_COORDINATE * Radians(a->rollRate) * controls->aileron, -.7f, .7f);

  // a pilot in a panic hauls the stick back, past the stall, and kicks the rudder into the turn
  if (panic > 0.f) {
    controls->elevator = Mixf(controls->elevator, 1.f, Clampf01(panic));
    controls->rudder = Mixf(controls->rudder, roll < 0.f ? -1.f : 1.f, Clampf01(panic));
  }
}

/**
 * @see g_aces_flight.h
 */
void Pm_FlyTowardInWind(const PMoveAircraft *a, const PMoveState *s, const Vec3 direction, const Vec3 wind, PMoveControls *controls) {
  Pm_FlyTowardInBank(a, s, direction, wind, 0.f, 1.f, 0.f, controls);
}

/**
 * @brief Pm_FormationCourse's gain, in metres per second of closing speed for each metre from the slot;
 * the most it closes at near the slot and the share of the distance it adds to that, in metres per
 * second; the heading, in degrees, it may turn from the leader's near the slot and the further turn
 * it is given as it is far, over PM_FORM_FAR metres, beyond PM_FORM_NEAR; the turn, in degrees, it is
 * given to avoid another aircraft, and how fast it pushes clear of one, in metres per second; the speed
 * it keeps above its stall, as a share of its stalling speed; and its throttle's gain on its speed's
 * error, per metre per second, and its trim's, per second. Pm_FormationSpeed's cruising speed of a
 * flight, as a share of its slowest aircraft's top speed, the least of it, as a multiple of its highest
 * stalling speed, and the most of the slowest's top speed that the least may come to. The rate at which
 * the wingman learns the sink to cancel, per second, and the most of it, as a share of the leader's
 * airspeed: the tangent of the angle by which the stick may leave the nose short, which is as much as
 * Pm_ClimbAngle may learn; and the most of its speed's error, in metres per second, from which it learns
 * either its trim or its sink.
 */
#define PM_FORM_GAIN .12f
#define PM_FORM_CLOSE 6.f
#define PM_FORM_CLOSE_RATE .1f
#define PM_FORM_NEAR 80.f
#define PM_FORM_FAR 250.f
#define PM_FORM_TURN_NEAR 22.f
#define PM_FORM_TURN_FAR 68.f
#define PM_FORM_TURN_AVOID 55.f
#define PM_FORM_AVOID 25.f
#define PM_FORM_SPEED_FLOOR 1.3f
#define PM_FORM_THROTTLE .12f
#define PM_FORM_TRIM .005f
#define PM_FORM_CRUISE .75f
#define PM_FORM_CRUISE_FLOOR 1.4f
#define PM_FORM_CRUISE_CEILING .95f
#define PM_FORM_SINK .03f
#define PM_FORM_SINK_MAX .35f
#define PM_FORM_LEARN 3.f

/**
 * @see g_aces_flight.h
 */
float Pm_FormationSpeed(float slowestTop, float highestStall) {

  const float floor = PM_FORM_CRUISE_FLOOR * highestStall;
  if (floor > PM_FORM_CRUISE_CEILING * slowestTop) {
    return 0.f;
  }

  return Maxf(PM_FORM_CRUISE * slowestTop, floor);
}

/**
 * @see g_aces_flight.h
 */
Vec3 Pm_LimitTurn(const Vec3 heading, const Vec3 direction, float degrees) {

  const float off = acosf(Clampf(Vec3_Dot(direction, heading), -1.f, 1.f));
  if (off <= Radians(degrees)) {
    return direction;
  }

  const Vec3 side = Vec3_Normalize(Vec3_Fmaf(direction, -Vec3_Dot(direction, heading), heading));
  return Vec3_Normalize(Vec3_Fmaf(Vec3_Scale(heading, cosf(Radians(degrees))), sinf(Radians(degrees)), side));
}

/**
 * @see g_aces_flight.h
 */
Vec3 Pm_Separation(const Vec3 origin, const Vec3 velocity, const Vec3 otherOrigin, const Vec3 otherVelocity, float keep) {

  const Vec3 r = Vec3_Subtract(origin, otherOrigin);
  const Vec3 v = Vec3_Subtract(velocity, otherVelocity);

  const float vv = Vec3_Dot(v, v);
  const float t = vv > 1.f ? Clampf(-Vec3_Dot(r, v) / vv, 0.f, 3.f) : 0.f;

  Vec3 closest = Vec3_Fmaf(r, t, v);
  const float distance = Vec3_Length(closest);
  if (distance >= keep) {
    return Vec3_Zero();
  }

  // dead on, it breaks to its side of the other's path, rather than choosing no way
  if (distance < .5f) {
    closest = Vec3_Cross(v, Vec3_Up());
    if (Vec3_Length(closest) < .01f) {
      closest = Vec3_Up();
    }
  }

  Vec3 away = Vec3_Normalize(closest);
  away.z *= .5f;

  return Vec3_Scale(away, (keep - distance) / keep);
}

/**
 * @see g_aces_flight.h
 */
void Pm_FormationCourse(const PMoveAircraft *a, const PMoveState *s, const Vec3 slot, const Vec3 slotVelocity, const Vec3 wind, const Vec3 avoid, float dt, PMoveFormation *f, Vec3 *direction, float *throttle) {

  const Vec3 error = Vec3_Subtract(slot, s->origin);
  const float distance = Vec3_Length(error);

  // the leader's heading is the way its nose points, through the air, not its track over the ground
  const Vec3 leaderAir = Vec3_Subtract(slotVelocity, wind);
  const float leaderSpeed = Vec3_Length(leaderAir);
  const Vec3 heading = leaderSpeed > 1.f ? Vec3_Scale(leaderAir, 1.f / leaderSpeed) : Vec3_Normalize(Vec3_Subtract(s->velocity, wind));

  Vec3 close = Vec3_Scale(error, PM_FORM_GAIN);
  const float most = PM_FORM_CLOSE + PM_FORM_CLOSE_RATE * Minf(distance, PM_FORM_FAR);
  if (Vec3_Length(close) > most) {
    close = Vec3_Scale(Vec3_Normalize(close), most);
  }

  const Vec3 wanted = Vec3_Fmaf(Vec3_Add(Vec3_Add(slotVelocity, close), Vec3_Scale(Vec3_Up(), f->sink)), PM_FORM_AVOID, avoid);
  const Vec3 wantedAir = Vec3_Subtract(wanted, wind);
  const float wantedSpeed = Vec3_Length(wantedAir);

  // near the slot it keeps within a few degrees of the leader's heading, and far from it, turns freely.
  // It turns and climbs through the air, where it flies: into a wind, a climb over the ground is steeper
  // than the same climb through the air, and the turn it is given over the ground would leave it little
  Vec3 dir = wantedSpeed > 1.f ? Vec3_Scale(wantedAir, 1.f / wantedSpeed) : heading;

  const float strayed = Clampf01((distance - PM_FORM_NEAR) / (PM_FORM_FAR - PM_FORM_NEAR));
  float turn = PM_FORM_TURN_NEAR + (PM_FORM_TURN_FAR - PM_FORM_TURN_NEAR) * strayed;
  if (Vec3_Length(avoid) > 0.f) {
    turn = Maxf(turn, PM_FORM_TURN_AVOID);
  }

  dir = Pm_LimitTurn(heading, dir, turn);

  // and its course is that path over the ground, at its airspeed, which Pm_CrabCourse turns back into it
  const float airspeed = Maxf(Vec3_Length(Vec3_Subtract(s->velocity, wind)), a->stallSpeed);
  *direction = Vec3_Normalize(Vec3_Fmaf(wind, airspeed, dir));

  // the throttle is set for the airspeed and the climb that the closing asks of it, as the flight model
  // gives them, never slower than it can fly: so that a slow wingman low on its slot, with little power
  // to spare, opens up to climb back to it, rather than holding its airspeed below it. Its trim learns
  // what the model leaves short, and it saturates where the aircraft has no more to give: into a wind, a
  // slow leader's ground speed may be less than any airspeed the wingman can fly at, and a ground speed
  // held above it never falls back
  const float wantSpeed = Maxf(wantedSpeed, PM_FORM_SPEED_FLOOR * a->stallSpeed);
  const float speedError = wantSpeed - Vec3_Length(Vec3_Subtract(s->velocity, wind));

  const float set = Pm_ClimbThrottle(a, s->origin.z, wantSpeed, slotVelocity.z + close.z, 1.f);
  *throttle = Clampf(set + f->trim + PM_FORM_THROTTLE * speedError, 0.f, 1.f);

  // its trim stops climbing once the throttle is full, or falling once it is closed, and it learns from
  // a steady error, not from the closing, in which the error is the closing's to take up
  if ((*throttle < 1.f || speedError < 0.f) && (*throttle > 0.f || speedError > 0.f)) {
    f->trim = Clampf(f->trim + PM_FORM_TRIM * Clampf(speedError, -PM_FORM_LEARN, PM_FORM_LEARN) * dt, -1.f, 1.f);
  }

  // the stick leaves a steady sink, which it learns near the slot and forgets far from it: the nose of
  // a slow aircraft, at the angle of attack that holds it up, flies well short of its direction. It
  // learns it only near the speed it wants: slower, it is short of power, not of stick, and a climb
  // asked of it then only slows it further
  if (distance < PM_FORM_FAR) {
    if (fabsf(speedError) < PM_FORM_LEARN) {
      const float most = PM_FORM_SINK_MAX * Maxf(leaderSpeed, a->stallSpeed);
      f->sink = Clampf(f->sink + PM_FORM_SINK * dt * error.z, -most, most);
    }
  } else {
    f->sink = 0.f;
  }
}

/**
 * @brief Pm_ClimbLimit's gain, in radians of the flight path for each metre per second that the
 * aircraft flies faster than its climbing speed, which it trades for height, or slower, which it
 * dives to win back; the steepest it climbs, as it zooms, and the steepest it dives, in radians.
 */
#define PM_CLIMB_GAIN .012f
#define PM_CLIMB_STEEPEST .3f
#define PM_CLIMB_DIVE .17f

/**
 * @brief Pm_ClimbAngle's flight path, in radians for each metre that the aircraft is short of its
 * altitude, so that it levels off over a hundred metres or so; and the steepest, in radians, at which
 * it comes down to an altitude below it.
 */
#define PM_CLIMB_LEVEL .002f
#define PM_CLIMB_DESCENT .1f

/**
 * @brief The rate, per second, at which Pm_ClimbAngle learns the angle by which the stick leaves the
 * flight path short of the angle it is flown toward, and the most of it, in radians; and the bank, in
 * degrees, and the airspeed short of its climbing speed, in metres per second, at which it holds none
 * of it.
 */
#define PM_CLIMB_TRIM .3f
#define PM_CLIMB_TRIM_MAX .35f
#define PM_CLIMB_TRIM_BANK 40.f
#define PM_CLIMB_TRIM_SPEED 8.f

/**
 * @brief The most, in radians, that Pm_ClimbAngle flies the aircraft above its flight path, or above
 * level from a dive, beyond what it has learned the stick leaves short, so that it eases into a climb.
 */
#define PM_CLIMB_PULL .1f

/**
 * @see g_aces_flight.h
 */
float Pm_ClimbThrottle(const PMoveAircraft *a, float altitude, float airspeed, float rate, float condition) {

  float low = 0.f, high = 1.f;

  // its climb grows with its throttle, from a glide closed to its best open
  for (int32_t i = 0; i < 16; i++) {
    const float throttle = .5f * (low + high);
    if (Pm_ClimbRate(a, altitude, airspeed, throttle, condition) < rate) {
      low = throttle;
    } else {
      high = throttle;
    }
  }

  return high;
}

/**
 * @brief Pm_LeadThrottle's gain, in throttle for each metre per second that the leader is slow, and the
 * least throttle that it holds.
 */
#define PM_LEAD_THROTTLE .06f
#define PM_LEAD_THROTTLE_LEAST .2f

/**
 * @see g_aces_flight.h
 */
float Pm_LeadThrottle(const PMoveAircraft *a, float altitude, float airspeed, float speed, float rate, float condition, float most) {

  const float set = Pm_ClimbThrottle(a, altitude, speed, rate, condition);

  return Clampf(set + PM_LEAD_THROTTLE * (speed - airspeed), PM_LEAD_THROTTLE_LEAST, most);
}

/**
 * @brief The steps Pm_FlightClimb takes through the speeds between its aircraft's climbing speeds.
 */
#define PM_FLIGHT_CLIMB_STEPS 8

/**
 * @return The rate at which a flight climbs at the speed: the slowest of its aircraft whose bit is set
 * in `climbs`.
 */
static float Pm_FlightClimb_rate(const PMoveAircraft *const *aircraft, const float *condition, uint32_t climbs, int32_t count, float altitude, float speed, float throttle) {

  float rate = FLT_MAX;
  for (int32_t i = 0; i < count; i++) {
    if (climbs & (1u << i)) {
      rate = Minf(rate, Pm_ClimbRate(aircraft[i], altitude, speed, throttle, condition[i]));
    }
  }

  return rate;
}

/**
 * @see g_aces_flight.h
 */
void Pm_FlightClimb(const PMoveAircraft *const *aircraft, const float *condition, int32_t count, float altitude, float throttle, float *speed, float *rate) {

  // each climbs the fastest at its own climbing speed, and slower either side of it, so that the slowest
  // climber of them climbs the fastest between their climbing speeds; but none flies slower than it keeps
  // in formation, which in the thinner air, as its stall, comes at a higher speed through it
  const float thin = 1.f / sqrtf(Pm_AirDensity(altitude));

  // and a wingman climbs with it if it can climb at all, at its own climbing speed; the leader always
  count = Mini(count, 32);
  uint32_t climbs = 0;

  float slowest = FLT_MAX, fastest = 0.f, least = 0.f;
  for (int32_t i = 0; i < count; i++) {
    const float climbSpeed = Pm_ClimbSpeed(aircraft[i], altitude);
    slowest = Minf(slowest, climbSpeed);
    fastest = Maxf(fastest, climbSpeed);
    least = Maxf(least, PM_FORM_SPEED_FLOOR * aircraft[i]->stallSpeed * thin);

    if (i == 0 || Pm_ClimbRate(aircraft[i], altitude, climbSpeed, throttle, condition[i]) > 0.f) {
      climbs |= 1u << i;
    }
  }

  const float from = Clampf(slowest, least, fastest);

  // from the fastest down, so that of two as good, it climbs at the faster, further from any stall
  *speed = fastest;
  *rate = Pm_FlightClimb_rate(aircraft, condition, climbs, count, altitude, fastest, throttle);

  for (int32_t i = 1; i <= PM_FLIGHT_CLIMB_STEPS; i++) {
    const float s = fastest - (fastest - from) * i / PM_FLIGHT_CLIMB_STEPS;
    const float r = Pm_FlightClimb_rate(aircraft, condition, climbs, count, altitude, s, throttle);
    if (r > *rate) {
      *speed = s;
      *rate = r;
    }
  }
}

/**
 * @see g_aces_flight.h
 */
float Pm_FlareAngle(const PMoveAircraft *a, const PMoveState *s, const Vec3 wind, float sink) {

  const Vec3 air = Vec3_Subtract(s->velocity, wind);
  const float airspeed = Maxf(Vec3_Length(air), 1.f);

  const float wanted = asinf(Clampf(-sink / airspeed, -1.f, 0.f));
  const float path = asinf(Clampf(air.z / airspeed, -1.f, 1.f));

  // the angle at which its wing carries its weight, short of the stall
  const float pressure = .5f * PM_AIR_DENSITY * Pm_AirDensity(s->origin.z) * airspeed * airspeed;
  const float carries = Minf(a->mass * PM_GRAVITY / (Maxf(pressure, 1.f) * a->wingArea * PM_LIFT_SLOPE),
                             PM_FLY_STALL_MARGIN * a->stallAngle);

  // and the stick, which works by how far the nose is off the direction, holds that angle with the nose
  // short of it by so much
  const float alphaUp = PM_ELEVATOR_STALL * a->stallAngle;
  const float shortBy = (carries - PM_TRIM_ANGLE) / Maxf(alphaUp - PM_TRIM_ANGLE, .01f) / PM_FLY_PULL;

  return wanted + (wanted - path) + carries + shortBy;
}

/**
 * @brief Pm_BankLimit's share of an aircraft's spare power that a turn may take, the rest to climb by; and
 * the least bank, in radians, that it gives, which any aircraft needs to turn at all.
 */
#define PM_BANK_SPARE .5f
#define PM_BANK_LEAST .35f

/**
 * @see g_aces_flight.h
 */
float Pm_BankLimit(const PMoveAircraft *a, float altitude, float airspeed, float condition) {

  const float climbSpeed = Pm_ClimbSpeed(a, altitude);
  const float rate = Maxf(0.f, Pm_ClimbRate(a, altitude, climbSpeed, 1.f, condition));

  // the drag that its wing's lift makes, level, which grows with the square of the lift, and the force
  // that its spare power would spend on more of it
  const float weight = a->mass * PM_GRAVITY;
  const float pressure = .5f * PM_AIR_DENSITY * Pm_AirDensity(altitude) * airspeed * airspeed;
  const float drag = a->dragInduced * weight * weight / Maxf(pressure * a->wingArea, 1.f);
  const float spare = PM_BANK_SPARE * rate * weight / Maxf(airspeed, 1.f);

  // the lift that it may make, as a multiple of its weight: what that spare power holds, and no more
  // than its wing gives short of the stall, whose speed grows with the root of the lift
  const float margin = airspeed / (PM_BANK_STALL * a->stallSpeed);
  const float load = Maxf(1.f, Minf(sqrtf(1.f + spare / Maxf(drag, 1.f)), margin * margin));

  return Maxf(PM_BANK_LEAST, acosf(1.f / load));
}

/**
 * @see g_aces_flight.h
 */
float Pm_ClimbLimit(const PMoveState *s, const Vec3 wind, float speed, float rate) {

  const float airspeed = Vec3_Length(Vec3_Subtract(s->velocity, wind));

  // at its climbing speed, it climbs as steeply as its power holds; faster, it trades the speed for
  // height, and slower, it climbs less steeply, or noses down, to win the speed back, as a pilot flies
  // the climb by the airspeed, and never hangs on the propeller
  const float sustained = asinf(Clampf(rate / Maxf(speed, 1.f), -1.f, 1.f));

  return Clampf(sustained + PM_CLIMB_GAIN * (airspeed - speed), -PM_CLIMB_DIVE, PM_CLIMB_STEEPEST);
}

/**
 * @return The share of what the pilot has learned of the stick, in a PMoveClimb, that it holds the nose
 * above the flight path by, at its climbing speed, `speed`; and its bank, in degrees, in `bank`. The
 * stick holds the nose a little short of where it is flown, which in a steady climb is a flight path
 * degrees shallower than the climb's; the pilot learns how much, wings level, and flies that much above
 * it. Banked, the stick turns the aircraft as much as it lifts it, and a nose held high through a turn,
 * or as the speed falls below the climb's, climbs it into a stall: so it holds less of it there.
 */
static float Pm_ClimbHeld(const PMoveState *s, const Vec3 wind, float speed, float *bank) {

  Vec3 right, up;
  Vec3_Vectors(s->viewAngles, NULL, &right, &up);

  const float airspeed = Vec3_Length(Vec3_Subtract(s->velocity, wind));

  *bank = fabsf(Pm_Roll(right, up));

  const float level = Clampf01(1.f - *bank / PM_CLIMB_TRIM_BANK);
  const float slow = Clampf01(1.f - (speed - airspeed) / PM_CLIMB_TRIM_SPEED);

  return level * slow;
}

/**
 * @see g_aces_flight.h
 */
float Pm_ClimbTrim(const PMoveState *s, const Vec3 wind, float speed, const PMoveClimb *c) {

  float bank;
  return Pm_ClimbHeld(s, wind, speed, &bank) * c->trim;
}

/**
 * @see g_aces_flight.h
 */
float Pm_ClimbAngle(const PMoveState *s, const Vec3 wind, float altitude, float speed, float rate, float dt, PMoveClimb *c) {

  const float toward = Clampf(PM_CLIMB_LEVEL * (altitude - s->origin.z), -PM_CLIMB_DESCENT, PM_CLIMB_STEEPEST);
  const float wanted = Minf(toward, Pm_ClimbLimit(s, wind, speed, rate));

  float bank;
  const float held = Pm_ClimbHeld(s, wind, speed, &bank);

  const Vec3 air = Vec3_Subtract(s->velocity, wind);
  const float airspeed = Vec3_Length(air);

  if (airspeed < 1.f) {
    return wanted + held * c->trim;
  }

  // it learns what the stick leaves short with its wings level, and not in a turn
  const float path = asinf(Clampf(air.z / airspeed, -1.f, 1.f));
  if (bank < .5f * PM_CLIMB_TRIM_BANK) {
    c->trim = Clampf(c->trim + PM_CLIMB_TRIM * (wanted - path) * dt, -PM_CLIMB_TRIM_MAX, PM_CLIMB_TRIM_MAX);
  }

  // and it pulls out of a dive to level, and eases the flight path up from there toward the climb,
  // rather than pulling into it, which zooms it through the climb and out of its speed
  return Minf(wanted + held * c->trim, Maxf(path, 0.f) + held * c->trim + PM_CLIMB_PULL);
}

/**
 * @see g_aces_flight.h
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
 * @see g_aces_flight.h
 */
Vec3 Pm_GunDirection(const PMoveAircraft *a, int32_t gun, const Vec3 forward, const Vec3 right, const Vec3 up) {

  // a gun mounted at an angle fires along it: along the nose, to the left, and up
  const Vec3 d = a->gunDirections[gun];
  if (!Vec3_Equal(d, Vec3_Zero())) {
    Vec3 dir = Vec3_Scale(forward, d.x);
    dir = Vec3_Fmaf(dir, -d.y, right);
    dir = Vec3_Fmaf(dir, d.z, up);
    return Vec3_Normalize(dir);
  }

  // a gun's point is along the nose, to the left, and up, as the aircraft's extremities are
  const Vec3 g = a->guns[gun];

  Vec3 dir = Vec3_Scale(forward, PM_GUN_CONVERGENCE - g.x);
  dir = Vec3_Fmaf(dir, g.y, right);
  dir = Vec3_Fmaf(dir, -g.z, up);

  return Vec3_Normalize(dir);
}

/**
 * @see g_aces_flight.h
 */
float Pm_GunnerSpread(float skill) {
  return Mixf(.07f, .03f, Clampf01(skill));
}

/**
 * @see g_aces_flight.h
 */
uint32_t Pm_GunnerReaction(float skill) {
  return (uint32_t) Mixf(2500.f, 900.f, Clampf01(skill));
}

/**
 * @see g_aces_flight.h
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
 * @see g_aces_flight.h
 */
void Pm_SlumpCreep(PMoveControls *controls, float dt) {
  controls->elevator = Maxf(PM_SLUMP_FLOOR, controls->elevator - PM_SLUMP_CREEP * dt);
}

/**
 * @brief The engine's friction and compression, as a fraction of its rated torque. The Pup's Le
 * Rhone, its ignition cut on the ground, ran down from 530 to 300 rpm in 2 s, by the swish of its
 * propeller's blades: its inertia, against its propeller's drag, leaves this much to friction.
 */
#define PM_ENGINE_FRICTION .07f

/**
 * @brief How much more torque an engine has, firing again below the speed it settles to, than the
 * load's difference alone leaves it: its torque is greater at low speeds, where its cylinders fill
 * best. A Gnome-engined Camel caught at 190 to 340 rpm/s, after a blip, where the engine without
 * it caught at 110 to 130.
 */
#define PM_ENGINE_CATCH 2.4f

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
 * @see g_aces_flight.h
 */
float Pm_EngineSpool(const PMoveAircraft *a, float rpm, bool running, float output, float speed, float dt) {

  const float settled = Pm_EngineRpm(a, running, output, speed);
  const float radians = 2.f * (float) M_PI / 60.f;

  // whatever holds the engine at the speed it settles to, its fuel or the air, is the load there,
  // and the difference from the load where it turns now accelerates it
  float torque = Pm_EngineLoad(a, settled * radians, speed) - Pm_EngineLoad(a, rpm * radians, speed);

  // an engine that is catching, firing again, turns up faster than the load alone lets it
  if (running && rpm < settled) {
    torque *= PM_ENGINE_CATCH;
  }

  const float next = rpm + torque / Pm_EngineInertia(a) * dt / radians;

  // it turns toward that speed, and not past it, where a long command's step would carry it
  return rpm < settled ? Minf(next, settled) : Maxf(next, settled);
}

/**
 * @see g_aces_flight.h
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
 * @see g_aces_flight.h
 */
float Pm_BalloonFall(float speed, float dt) {
  return Minf(PM_BALLOON_TERMINAL, speed + PM_GRAVITY * PM_BALLOON_GRAVITY * dt);
}

/**
 * @see g_aces_flight.h
 */
float Pm_BalloonClimb(uint32_t elapsed, float height) {
  return Minf(height, PM_BALLOON_CLEARANCE + PM_BALLOON_HAUL_SPEED * elapsed / 1000.f);
}

/**
 * @see g_aces_flight.h
 */
int32_t Pm_MostDamage(const float *damage, int32_t count) {

  int32_t credit = -1;
  float most = 0.f;

  for (int32_t i = 0; i < count; i++) {
    if (damage[i] > most) {
      most = damage[i];
      credit = i;
    }
  }

  return credit;
}

/**
 * @brief How far aft of the wings' trailing edge, in metres, a point of the airframe off the fuselage
 * must be to be a boom's or a tailplane's, rather than the wings': a collision's point lies where the
 * boxes that met overlap, which for a wing struck at its trailing edge is that edge.
 */
#define PM_COLLISION_MARGIN .25f

/**
 * @see g_aces_flight.h
 */
int32_t Pm_AirframeStructure(const PMoveAircraft *a, const Vec3 point, bool other) {

  // the tail begins where the boxes of its elevator and rudder do
  float tail = -FLT_MAX;
  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] == PM_ZONE_ELEVATOR || a->hitZones[i] == PM_ZONE_RUDDER) {
      tail = Maxf(tail, a->hitBoxes[i].maxs.x);
    }
  }

  if (point.x < tail) {
    return 2;
  }

  if (fabsf(point.y) < .1f) {
    return other ? 1 : 0;
  }

  return point.y > 0.f ? 0 : 1;
}

/**
 * @see g_aces_flight.h
 */
bool Pm_HitBoxGone(const PMoveAircraft *a, int32_t box, const Vec3 point, int32_t broken) {

  if (!broken) {
    return false;
  }

  int32_t structure;
  Pm_CollisionPart(a, box, point, &structure);

  return (structure & broken) != 0;
}

/**
 * @see g_aces_flight.h
 */
PMoveCollisionPart Pm_CollisionPart(const PMoveAircraft *a, int32_t box, const Vec3 point, int32_t *structure) {

  const int32_t side = point.y > 0.f ? PM_LOST_WING_LEFT : PM_LOST_WING_RIGHT;

  *structure = 0;

  switch (a->hitZones[box]) {
    case PM_ZONE_ENGINE:
      return PM_PART_NOSE;
    case PM_ZONE_PILOT:
      return PM_PART_PILOT;
    case PM_ZONE_GUNNER:
    case PM_ZONE_GUNNER_1:
    case PM_ZONE_GUNNER_2:
      return PM_PART_GUNNER;
    case PM_ZONE_ELEVATOR:
    case PM_ZONE_RUDDER:
      *structure = PM_LOST_TAIL;
      return PM_PART_TAIL;
    case PM_ZONE_AILERONS:
      *structure = side;
      return PM_PART_WING;
    case PM_ZONE_GAS:
      return PM_PART_HULL;
    case PM_ZONE_AIRFRAME:
      break;
  }

  // the tail begins where the boxes of its elevator and rudder do, and the crew's places end where
  // the rearmost crewman's box does
  float tail = -FLT_MAX, crew = FLT_MAX;
  Vec3 pilot = Vec3_Zero();
  bool piloted = false;

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    switch (a->hitZones[i]) {
      case PM_ZONE_ELEVATOR:
      case PM_ZONE_RUDDER:
        tail = Maxf(tail, a->hitBoxes[i].maxs.x);
        break;
      case PM_ZONE_PILOT:
        if (!piloted) {
          pilot = Box3_Center(a->hitBoxes[i]);
          piloted = true;
        }
        crew = Minf(crew, a->hitBoxes[i].mins.x);
        break;
      case PM_ZONE_GUNNER:
      case PM_ZONE_GUNNER_1:
      case PM_ZONE_GUNNER_2:
        crew = Minf(crew, a->hitBoxes[i].mins.x);
        break;
      default:
        break;
    }
  }

  // the wings are the airframe's widest box, and the fuselage its narrowest about the pilot
  Box3 wings = Box3_Null(), fuselage = Box3_Null();
  float span = 0.f, width = FLT_MAX;

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    if (a->hitZones[i] != PM_ZONE_AIRFRAME) {
      continue;
    }

    const Box3 b = a->hitBoxes[i];
    const float w = b.maxs.y - b.mins.y;

    if (w > span) {
      span = w;
      wings = b;
    }

    if (piloted && w < width && pilot.x >= b.mins.x && pilot.x <= b.maxs.x && pilot.y >= b.mins.y && pilot.y <= b.maxs.y) {
      width = w;
      fuselage = b;
    }
  }

  if (point.x < tail) {
    *structure = PM_LOST_TAIL;
    return PM_PART_TAIL;
  }

  // on the fuselage, the rear fuselage that carries the tail, and the stiff fuselage about the crew
  if (width < FLT_MAX && point.y >= fuselage.mins.y && point.y <= fuselage.maxs.y &&
      point.z >= fuselage.mins.z && point.z <= fuselage.maxs.z) {
    if (point.x < crew) {
      *structure = PM_LOST_TAIL;
      return PM_PART_TAIL;
    }
    return PM_PART_FUSELAGE;
  }

  // off it, a boom or a tailplane aft of the wings, which carries the tail, or the wings
  if (span > 0.f && point.x < wings.mins.x - PM_COLLISION_MARGIN) {
    *structure = PM_LOST_TAIL;
    return PM_PART_TAIL;
  }

  *structure = side;
  return PM_PART_WING;
}

/**
 * @return True if the part is hard: a nose, a cockpit, or the fuselage about them.
 */
static bool Pm_CollisionHard(PMoveCollisionPart part) {
  return part != PM_PART_WING && part != PM_PART_TAIL && part != PM_PART_HULL;
}

/**
 * @return True if a collision at the closing speed in the parts destroys both aircraft: two hard parts
 * that crush, or any two that meet more nearly head on than across.
 */
static bool Pm_CollisionDestroys(PMoveCollisionPart a, PMoveCollisionPart b, float speed) {
  return speed >= PM_COLLISION_DESTROY || (speed >= PM_COLLISION_CRUSH && Pm_CollisionHard(a) && Pm_CollisionHard(b));
}

/**
 * @see g_aces_flight.h
 */
int32_t Pm_CollisionLosses(PMoveCollisionPart part, PMoveCollisionPart other, float speed) {

  if (speed < PM_COLLISION_TOUCH) {
    return 0;
  }

  // an airship's hull is torn, and no more, by whatever flies into it
  if (part == PM_PART_HULL) {
    return PM_LOSE_GAS;
  }

  if (Pm_CollisionDestroys(part, other, speed)) {
    return PM_LOSE_PILOT | PM_LOSE_ENGINE | (Pm_CollisionHard(part) ? PM_LOSE_WINGS : PM_LOSE_STRUCTURE);
  }

  switch (part) {
    case PM_PART_NOSE:
      return PM_LOSE_ENGINE;
    case PM_PART_PILOT:
      return PM_LOSE_PILOT;
    case PM_PART_GUNNER:
      return PM_LOSE_GUNNER;
    case PM_PART_FUSELAGE:
    case PM_PART_HULL:
      return 0;
    case PM_PART_WING:
    case PM_PART_TAIL:
      return PM_LOSE_STRUCTURE;
  }

  return 0;
}

/**
 * @see g_aces_flight.h
 */
PMoveCollisionContact Pm_CollisionContact(PMoveCollisionPart a, PMoveCollisionPart b, float speed) {

  if (Pm_CollisionDestroys(a, b, speed)) {
    return PM_CONTACT_TANGLE;
  }

  if (speed < PM_COLLISION_TOUCH || (Pm_CollisionHard(a) && Pm_CollisionHard(b))) {
    return PM_CONTACT_REBOUND;
  }

  return PM_CONTACT_TEAR;
}

/**
 * @brief The artillery pieces. Their models are scaled by their wheels, and their bounds and muzzles are
 * those that aces-data's scripts/aces/artillery.py prints. Each drag is that which lets the full charge
 * reach the piece's recorded greatest range at its greatest elevation, flown as Pm_ShellRange flies it.
 *
 * - The QF 18-pounder, as it fought in 1916, on its pole-trail carriage: an 83.8 mm shell of 18.5 lb at
 *   492 m/s, elevating to 16 degrees, for 5,966 m (6,525 yd); 4 rounds a minute sustained.
 * - The QF 4.5-inch howitzer: a 114.3 mm shell of 35 lb at 308 m/s, its fifth charge, elevating to 45
 *   degrees, for 6,200 m (6,800 yd); five charges; 4 rounds a minute.
 * - The BL 6-inch 26 cwt howitzer: a 152.4 mm shell of 100 lb at 430 m/s, elevating to 45 degrees, for
 *   8,700 m (9,500 yd); 2 rounds a minute. Its charges are given as the 4.5-inch's.
 *
 * The drag is the air's at the ground: so that the greatest range is the real piece's, a lower trajectory
 * flies a little shorter than it would have. A shell's burst is the explosive it carries: about 0.4 kg in
 * the 18-pounder's, 1.8 kg in the 4.5-inch's and 4.5 to 9 kg in the 6-inch's, beside the 2 kg of a 20 lb
 * bomb, whose 200 damage reaches 30 m.
 *
 * And the guns that fire at aircraft, whose models, bounds and muzzles are those of aces-data's
 * scripts/aces/groundguns.py:
 *
 * - The anti-aircraft gun, "Archie" to the pilots it fired at, stands for the 3-inch guns that every army
 *   had by 1916: the British 13-pounder 9 cwt, an 18-pounder's barrel lined down to 76.2 mm on a high
 *   angle mounting; the German 7.7 cm BAK, the Ballonabwehrkanone, on its lorry; and the French 75 mm
 *   autocanon, on its De Dion-Bouton. Its shell of some 5.7 kg leaves at 580 m/s, about what theirs did,
 *   its drag reckoned from the 18-pounder's by the shell's size and weight; its barrel elevates from 10 to
 *   80 degrees, and its time fuse runs 20 s, some 5 km. Its crew fires 15 rounds a minute, and engages
 *   within 4 km. Its shell bursts into a thousand fragments, each a bullet's 10 damage, spent at 60 m: a
 *   burst within 5 m of an aircraft cripples it, within 10 m tears it, and within 20 m holes it.
 * - The machine gun, on an anti-aircraft mounting, stands for the Vickers, the Maxim MG 08 and the
 *   Hotchkiss, which every aerodrome, balloon winch and trench line had by 1917: a rifle-calibre gun,
 *   whose bullet is an aircraft gun's, at 500 rounds a minute from a belt of 250, which its crew changes
 *   in 8 s. It engages aircraft within 700 m, its spread a Vickers'.
 */
static const PMoveArtillery pmArtillery[PM_NUM_ARTILLERY] = {
  [PM_ARTILLERY_LIGHT_GUN] = {
    .name = "light-gun",
    .model = "models/mapobjects/artillery/light-gun/light-gun.obj",
    .title = "Field Gun",
    .bounds = { .mins = { .x = -2.20f, .y = -1.03f, .z = 0.f }, .maxs = { .x = 2.20f, .y = 1.03f, .z = 1.63f } },
    .muzzle = { .x = 2.20f, .y = 0.f, .z = 1.47f },
    .calibre = .0838f,
    .velocity = 492.f,
    .drag = 1.605e-4f,
    .elevation = 16.f,
    .charges = 1,
    .rate = 4.f,
    .health = 250,
    .damage = 120,
    .radius = 15.f,
  },
  [PM_ARTILLERY_FIELD_HOWITZER] = {
    .name = "field-howitzer",
    .model = "models/mapobjects/artillery/field-howitzer/field-howitzer.obj",
    .title = "Howitzer",
    .bounds = { .mins = { .x = -2.50f, .y = -1.74f, .z = 0.f }, .maxs = { .x = 2.50f, .y = 1.74f, .z = 2.22f } },
    .muzzle = { .x = 2.50f, .y = 0.f, .z = 1.96f },
    .calibre = .1143f,
    .velocity = 308.f,
    .drag = 7.952e-5f,
    .elevation = 45.f,
    .charges = 5,
    .rate = 4.f,
    .health = 300,
    .damage = 180,
    .radius = 22.f,
  },
  [PM_ARTILLERY_HEAVY_HOWITZER] = {
    .name = "heavy-howitzer",
    .model = "models/mapobjects/artillery/heavy-howitzer/heavy-howitzer.obj",
    .title = "Heavy Howitzer",
    .bounds = { .mins = { .x = -2.10f, .y = -1.41f, .z = 0.f }, .maxs = { .x = 2.10f, .y = 1.41f, .z = 2.23f } },
    .muzzle = { .x = 2.10f, .y = 0.f, .z = 1.95f },
    .calibre = .1524f,
    .velocity = 430.f,
    .drag = 9.451e-5f,
    .elevation = 45.f,
    .charges = 5,
    .rate = 2.f,
    .health = 450,
    .damage = 300,
    .radius = 35.f,
  },
  [PM_ARTILLERY_AA_GUN] = {
    .name = "aa-gun",
    .model = FLAK_MODEL,
    .title = "Anti-Aircraft Gun",
    .role = ARTILLERY_FLAK,
    .bounds = { .mins = { .x = -1.50f, .y = -1.30f, .z = 0.f }, .maxs = { .x = 1.50f, .y = 1.30f, .z = 1.85f } },
    .muzzle = { .x = 1.75f, .y = 0.f, .z = FLAK_TRUNNIONS },
    .trunnions = FLAK_TRUNNIONS,
    .calibre = .0762f,
    .velocity = PM_FLAK_VELOCITY,
    .drag = PM_FLAK_DRAG,
    .elevation = 80.f,
    .charges = 1,
    .rate = 15.f,
    .health = 250,
    .damage = 10,
    .radius = 60.f,
    .range = 4000.f,
    .least = 10.f,
    .fuse = 20.f,
    .fragments = 1000,
  },
  [PM_ARTILLERY_MACHINE_GUN] = {
    .name = "machine-gun",
    .model = NEST_MODEL,
    .title = "Machine Gun",
    .role = ARTILLERY_MACHINE_GUN,
    .bounds = { .mins = { .x = -1.20f, .y = -1.20f, .z = 0.f }, .maxs = { .x = 1.20f, .y = 1.20f, .z = 2.00f } },
    .muzzle = { .x = .76f, .y = 0.f, .z = NEST_TRUNNIONS },
    .trunnions = NEST_TRUNNIONS,
    .calibre = .0077f,
    .velocity = PM_BULLET_SPEED,
    .drag = PM_BULLET_DRAG,
    .elevation = 85.f,
    .charges = 1,
    .rate = 500.f,
    .health = 150,
    .damage = 10,
    .range = 700.f,
    .least = -10.f,
    .spread = .006f,
    .belt = 250,
    .reload = 8000,
  },
};

/**
 * @see g_aces_flight.h
 */
const PMoveArtillery *Pm_Artillery(int32_t index) {
  return index >= 0 && index < PM_NUM_ARTILLERY ? &pmArtillery[index] : NULL;
}

/**
 * @see g_aces_flight.h
 */
int32_t Pm_ArtilleryIndex(const char *model) {

  if (!model) {
    return -1;
  }

  for (int32_t i = 0; i < PM_NUM_ARTILLERY; i++) {
    if (!Str_CaseCompare(pmArtillery[i].model, model) || !Str_CaseCompare(pmArtillery[i].name, model)) {
      return i;
    }
  }

  return -1;
}

/**
 * @see g_aces_flight.h
 */
float Pm_ArtilleryCharge(const PMoveArtillery *piece, int32_t charge) {

  if (piece->charges < 2) {
    return piece->velocity;
  }

  const float share = (Clampf(charge, 1, piece->charges) - 1.f) / (piece->charges - 1.f);
  return piece->velocity * Mixf(PM_ARTILLERY_LEAST_CHARGE, 1.f, share);
}

/**
 * @see g_aces_flight.h
 */
float Pm_ShellRange(float velocity, float drag, float elevation, float height, float *time) {

  const float pitch = Radians(elevation);

  Vec3 origin = MakeVec3(0.f, 0.f, height);
  Vec3 v = MakeVec3(velocity * cosf(pitch), 0.f, velocity * sinf(pitch));

  bool above = origin.z > 0.f;

  for (float t = 0.f; t < PM_SHELL_LIFE; t += QUETOO_TICK_SECONDS) {
    const Vec3 prev = origin;

    Pm_ProjectileMove(&origin, &v, drag, QUETOO_TICK_SECONDS);

    if (origin.z > 0.f) {
      above = true;
    } else if (above) {
      const float f = prev.z / (prev.z - origin.z);
      if (time) {
        *time = t + f * QUETOO_TICK_SECONDS;
      }
      return Mixf(prev.x, origin.x, f);
    } else if (v.z <= 0.f) {
      break; // it falls without having risen to its target
    }
  }

  return -1.f;
}

/**
 * @return The elevation, in degrees, at which a shell reaches farthest toward a target `height` metres
 * below it, to which a barrel elevates, and that range, in `range`: a coarse search brackets it, and a
 * golden section finds it.
 */
static float Pm_ShellPeak(float velocity, float drag, float limit, float height, float *range) {

  const float step = 2.5f;

  float peak = PM_ARTILLERY_DEPRESSION, farthest = -1.f;
  for (int32_t i = 0; PM_ARTILLERY_DEPRESSION + i * step < limit + step; i++) {
    const float elevation = Minf(PM_ARTILLERY_DEPRESSION + i * step, limit);
    const float r = Pm_ShellRange(velocity, drag, elevation, height, NULL);
    if (r > farthest) {
      farthest = r;
      peak = elevation;
    }
  }

  const float ratio = .618034f;

  float a = Maxf(peak - step, PM_ARTILLERY_DEPRESSION), b = Minf(peak + step, limit);
  float c = b - ratio * (b - a), d = a + ratio * (b - a);
  float rc = Pm_ShellRange(velocity, drag, c, height, NULL);
  float rd = Pm_ShellRange(velocity, drag, d, height, NULL);

  for (int32_t i = 0; i < 16; i++) {
    if (rc > rd) {
      b = d; d = c; rd = rc;
      c = b - ratio * (b - a);
      rc = Pm_ShellRange(velocity, drag, c, height, NULL);
    } else {
      a = c; c = d; rc = rd;
      d = a + ratio * (b - a);
      rd = Pm_ShellRange(velocity, drag, d, height, NULL);
    }
  }

  const float found = .5f * (a + b);
  const float r = Pm_ShellRange(velocity, drag, found, height, NULL);

  if (r >= farthest) {
    peak = found;
    farthest = r;
  }

  *range = farthest;
  return peak;
}

/**
 * @return The elevation between `low` and `high`, in degrees, at which a shell reaches the distance, by
 * halving: its range `rising` with the elevation between them, as on the low arc, or falling, as on the
 * high.
 */
static float Pm_ShellElevation(float velocity, float drag, float height, float distance, float low, float high, bool rising) {

  for (int32_t i = 0; i < 24; i++) {
    const float mid = .5f * (low + high);
    const float r = Pm_ShellRange(velocity, drag, mid, height, NULL);

    if ((r < distance) == rising) {
      low = mid;
    } else {
      high = mid;
    }
  }

  return .5f * (low + high);
}

/**
 * @see g_aces_flight.h
 */
PMoveFiringData Pm_FiringData(const PMoveArtillery *piece, float distance, float height) {

  PMoveFiringData data = { 0 };

  for (int32_t charge = 1; charge <= piece->charges; charge++) {

    const float velocity = Pm_ArtilleryCharge(piece, charge);

    float farthest;
    const float peak = Pm_ShellPeak(velocity, piece->drag, piece->elevation, height, &farthest);

    data = (PMoveFiringData) {
      .charge = charge,
      .velocity = velocity,
      .elevation = peak,
      .range = farthest,
      .reaches = farthest >= distance,
    };

    if (!data.reaches) {
      continue;
    }

    if (piece->charges > 1 && peak < piece->elevation &&
        Pm_ShellRange(velocity, piece->drag, piece->elevation, height, NULL) <= distance) {
      data.elevation = Pm_ShellElevation(velocity, piece->drag, height, distance, peak, piece->elevation, false);
    } else if (Pm_ShellRange(velocity, piece->drag, PM_ARTILLERY_DEPRESSION, height, NULL) >= distance) {
      data.elevation = PM_ARTILLERY_DEPRESSION;
    } else {
      data.elevation = Pm_ShellElevation(velocity, piece->drag, height, distance, PM_ARTILLERY_DEPRESSION, peak, true);
    }

    break;
  }

  // beyond its reach, it fires its full charge at its greatest range
  data.range = Pm_ShellRange(data.velocity, piece->drag, data.elevation, height, &data.time);

  return data;
}

/**
 * @return True if the anti-aircraft gun's shell, fired from the muzzle along `dir`, passes through the
 * plane square to `line`, the line of sight to a point `distance` metres off, before its fuse runs out,
 * flown as the game flies it, a tick at a time; and where, in `pass`, and when, in `time`. A shell that no
 * longer closes on the plane, falling away short of it, never passes it.
 */
static bool Pm_FlakPass(const PMoveArtillery *piece, const Vec3 muzzle, const Vec3 dir, const Vec3 line, float distance,
                        Vec3 *pass, float *time) {

  Vec3 origin = muzzle, velocity = Vec3_Scale(dir, piece->velocity);
  float along = 0.f;

  for (int32_t tick = 0; tick * QUETOO_TICK_SECONDS < piece->fuse; tick++) {
    const Vec3 prev = origin;
    const float before = along;

    Pm_ProjectileMove(&origin, &velocity, piece->drag, QUETOO_TICK_SECONDS);

    along = Vec3_Dot(Vec3_Subtract(origin, muzzle), line);
    if (along >= distance) {
      const float f = (distance - before) / Maxf(along - before, 1e-6f);
      *pass = Vec3_Mix(prev, origin, f);
      *time = (tick + f) * QUETOO_TICK_SECONDS;
      return *time <= piece->fuse;
    }

    if (Vec3_Dot(velocity, line) <= 0.f) {
      break;
    }
  }

  return false;
}

/**
 * @see g_aces_flight.h
 */
PMoveFlakData Pm_FlakAim(const PMoveArtillery *piece, const Vec3 muzzle, const Vec3 point) {

  PMoveFlakData data = { .point = point, .time = piece->fuse };

  float distance;
  const Vec3 line = Vec3_NormalizeLength(Vec3_Subtract(point, muzzle), &distance);
  if (distance < 1.f) {
    data.dir = Vec3_Up();
    return data;
  }

  // the shell falls and slows on its way, so the bore is aimed off the point by as much as it misses it,
  // which is near enough the same for a little change of aim that a few corrections find it
  Vec3 aim = point;
  float miss = FLT_MAX;

  for (int32_t i = 0; i < 8 && miss > .05f; i++) {
    const Vec3 dir = Vec3_Normalize(Vec3_Subtract(aim, muzzle));

    Vec3 pass;
    float time;
    if (!Pm_FlakPass(piece, muzzle, dir, line, distance, &pass, &time)) {
      data.dir = dir;
      return data;
    }

    data.dir = dir;
    data.time = time;

    const Vec3 delta = Vec3_Subtract(point, pass);
    miss = Vec3_Length(delta);
    aim = Vec3_Add(aim, delta);
  }

  // a barrel elevates no farther than its mounting lets it, which leaves the sky above it unguarded
  const float elevation = Degrees(asinf(Clampf(data.dir.z, -1.f, 1.f)));
  data.reaches = miss < 1.f && elevation <= piece->elevation;

  return data;
}

/**
 * @see g_aces_flight.h
 */
PMoveFlakData Pm_FlakLead(const PMoveArtillery *piece, const Vec3 muzzle, const Vec3 target, const Vec3 velocity) {

  // where the aircraft will be when the shell gets there, which takes the longer, the farther it is
  float time = Vec3_Distance(muzzle, target) / piece->velocity;

  PMoveFlakData data = { 0 };

  for (int32_t i = 0; i < 8; i++) {
    data = Pm_FlakAim(piece, muzzle, Vec3_Fmaf(target, time, velocity));
    if (!data.reaches || fabsf(data.time - time) < .001f) {
      break;
    }
    time = data.time;
  }

  return data;
}

/**
 * @see g_aces_flight.h
 */
float Pm_FlakSettle(float settle, const Vec3 course, const Vec3 velocity) {

  if (Vec3_Distance(course, velocity) > PM_FLAK_JINK) {
    return Clampf01(settle) * PM_FLAK_UNSETTLE;
  }

  return Minf(Clampf01(settle) + PM_FLAK_SETTLE, 1.f);
}

/**
 * @see g_aces_flight.h
 */
Vec3 Pm_FlakDisperse(const Vec3 muzzle, const Vec3 point, float settle, const float dice[3]) {

  float slant;
  const Vec3 line = Vec3_NormalizeLength(Vec3_Subtract(point, muzzle), &slant);

  // square to the line of sight: level, and up, as the layers see the aircraft in their sights
  Vec3 across = Vec3_Cross(line, Vec3_Up());
  across = Vec3_Length(across) > .001f ? Vec3_Normalize(across) : MakeVec3(1.f, 0.f, 0.f);
  const Vec3 up = Vec3_Cross(across, line);

  const float s = Clampf01(settle);
  const float along = PM_FLAK_RANGE_ERROR + slant * Mixf(PM_FLAK_RANGE_ERROR_UNSETTLED, PM_FLAK_RANGE_ERROR_SETTLED, s);
  const float aside = PM_FLAK_CROSS_ERROR + slant * Mixf(PM_FLAK_CROSS_ERROR_UNSETTLED, PM_FLAK_CROSS_ERROR_SETTLED, s);

  Vec3 burst = Vec3_Fmaf(point, along * dice[0], line);
  burst = Vec3_Fmaf(burst, aside * dice[1], across);

  return Vec3_Fmaf(burst, aside * dice[2], up);
}

/**
 * @see g_aces_flight.h
 */
float Pm_AircraftArea(const PMoveAircraft *a, const Vec3 dir, float *areas) {

  float area = 0.f;

  for (int32_t i = 0; i < a->numHitBoxes; i++) {
    const Vec3 size = Box3_Size(a->hitBoxes[i]);
    const float shadow = size.y * size.z * fabsf(dir.x) + size.x * size.z * fabsf(dir.y) + size.x * size.y * fabsf(dir.z);

    if (areas) {
      areas[i] = shadow;
    }

    area += shadow;
  }

  return area;
}

/**
 * @see g_aces_flight.h
 */
float Pm_FlakHits(const PMoveArtillery *piece, float area, float distance) {

  if (distance >= piece->radius) {
    return 0.f;
  }

  // no nearer than a metre, where half of them could strike it at the most
  const float d = Maxf(distance, 1.f);
  return Minf(piece->fragments * area / (4.f * (float) M_PI * d * d), .5f * piece->fragments);
}
