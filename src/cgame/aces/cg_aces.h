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

#include "cg_local.h"
#include "bg_aircraft.h"
#include "bg_flight.h"
#include "bg_vehicle.h"
#include "bg_clouds.h"
#include "cg_aces_units.h"
#include "cg_parts.h"

#include <ObjectivelyMVC.h>

/**
 * @file
 * @brief What the aces client game's files share: the functions each offers the others, the types and
 * the tuning they have in common, and the cvars. `cg_module.c` installs the module.
 */

/**
 * @brief The exhaust a running engine leaves, which is seen from afar to find an aircraft by, drawn
 * no farther than CG_EXHAUST_RANGE. Its puffs grow larger with distance beyond CG_EXHAUST_NEAR metres,
 * up to CG_EXHAUST_MAX_SCALE times, to stay seen, and last CG_EXHAUST_LIFETIME milliseconds on average,
 * fading: from half as long to half as long again, so that a trail frays out at its end, rather than
 * ending all at once where its puffs are largest.
 * Where its aircraft hardly moves, as it stands, they come every CG_EXHAUST_INTERVAL milliseconds
 * within CG_EXHAUST_NEAR, at twice that within CG_EXHAUST_FAR, and at three times beyond.
 */
#define CG_EXHAUST_INTERVAL 60
#define CG_EXHAUST_NEAR 150.f
#define CG_EXHAUST_FAR 400.f
#define CG_EXHAUST_RANGE 900.f
#define CG_EXHAUST_MAX_SCALE 5.f
#define CG_EXHAUST_LIFETIME 2500

/**
 * @brief An engine's exhaust, its soot and its steam are trails that its aircraft lays along its path:
 * a puff every CG_TRAIL_SPACING metres, as much farther apart as its puffs are larger with distance,
 * no more than CG_TRAIL_PUFFS of them a frame. Each is CG_TRAIL_FAINT as dark, or as bright, as a puff
 * on its own, as a misfire's is, so that they run together into one trail, no stronger for it.
 */
#define CG_TRAIL_SPACING .25f
#define CG_TRAIL_PUFFS 32
#define CG_TRAIL_FAINT .25f

/**
 * @brief A hot engine's steam, and a rich one's soot, trail as far as a damaged engine's smoke is seen,
 * and are drawn to CG_ENGINE_TRAIL_RANGE. A rich engine smokes from CG_SOOT_FROM of the way to its
 * rich end, thickest there.
 */
#define CG_ENGINE_TRAIL_RANGE 3000.f
#define CG_SOOT_FROM .15f

_Static_assert(CG_SOOT_FROM <= PM_WEAR_RICH_EXCESS, "a rich engine smokes before it is worn");

/**
 * @brief An engine misfires from CG_MISFIRE_FROM of the way to either end of its mixture, coughing
 * every CG_MISFIRE_INTERVAL milliseconds there, and more often toward the end, where it coughs every
 * CG_MISFIRE_INTERVAL_END, each a little sooner or later, until it stops.
 */
#define CG_MISFIRE_FROM .6f

/**
 * @brief A lean engine coughs from CG_MISFIRE_LEAN_FROM of the way to its lean end, as soon as the lean mixture
 * would begin to wear it, where a rich one smokes first and coughs only near its end. It is the wear's own figure,
 * so that the two cannot drift apart.
 */
#define CG_MISFIRE_LEAN_FROM PM_WEAR_LEAN_EXCESS
#define CG_MISFIRE_INTERVAL 1600
#define CG_MISFIRE_INTERVAL_END 250

/**
 * @brief The color of the dust that an aircraft or a road vehicle raises. It is blended, not added:
 * puffs three or four deep add up past 1, and the bloom turns the sum to peach. It is above 1 because
 * the puff is the cloud's neutral gray, as CG_SPRAY_COLOR's is: the smoke's brown cannot be made as
 * pale as dust. The puff is lit, so that it dims at dusk with the ground, and SPRITE_SURFACE, or the
 * scene's depth behind it softens it to nothing, seen from above.
 */
#define CG_DUST_COLOR MakeVec3(1.8f, 1.7f, 1.45f)

/**
 * @brief An aircraft's dust at its thickest, the greater of the two (a vehicle's is
 * `CG_VEHICLE_DUST_OPACITY`) because turf is nearly the color of dust, and a road is not: it is
 * plain behind a flight's wheels, and hides no aircraft behind it.
 */
#define CG_DUST_OPACITY .5f

/**
 * @brief The dust an aircraft raises on the ground: from under its wheels as it rolls, thickest at
 * CG_DUST_SPEED metres per second, and from the turf its propeller's slipstream blows, at up to
 * CG_DUST_WASH of that at full speed, none of it fainter than CG_DUST_MIN. Its puffs come every
 * CG_DUST_INTERVAL milliseconds near, wider apart with distance as the exhaust's are, while its
 * wheels are within CG_DUST_REACH metres of the ground, and last CG_DUST_LIFETIME milliseconds. A
 * move faster than CG_DUST_SPEED_MAX is a respawn, not a roll. None is raised where rain or snow
 * has wet the ground, as `Cg_GroundWet` has it.
 */
#define CG_DUST_SPEED 25.f
#define CG_DUST_SPEED_MAX 100.f
#define CG_DUST_WASH .7f
#define CG_DUST_MIN .1f
#define CG_DUST_INTERVAL 100
#define CG_DUST_REACH .25f
#define CG_DUST_LIFETIME 2500

/**
 * @brief The aircraft the pilot asks to fly, and its livery, as `<aircraft>/<livery>`: the `aircraft`
 * user info, which the respawn menu sets. Their `skin` is the pilot.
 */
extern Cvar *cg_aircraft;

/**
 * @brief The aircraft a pilot asks to fly until they choose one, which the server gives them if it may.
 */
#define CG_DEFAULT_AIRCRAFT "spad-s7/default"

/**
 * @brief Whether every aircraft but the player's own, and every wreck but theirs, is drawn in its
 * aircraft's default livery, as `cg_forceSkin` dresses the other players. The other pilots' liveries
 * are then not loaded, each of which takes much video memory.
 */
extern Cvar *cg_forceLiveries;

/**
 * @brief The density of the grass that a `misc_grass` grows about the camera, and of the trees that a
 * `misc_vegetation` scatters, each as a multiple of the map's, or 0 for none: the Graphics tab's Grass
 * and Trees.
 */
extern Cvar *cg_grassDensity;

/**
 * @brief The distances, in metres, to which a map's buildings, its trees and its grass are drawn, each
 * dissolving over the last eighth of it: the Graphics tab's Draw Distance. A building or a tree is drawn
 * at any distance at 0, and the grass not at all.
 */
extern Cvar *cg_buildingDistance;
extern Cvar *cg_vegetationDistance;
extern Cvar *cg_hedgeDistance;

/**
 * @return The `sway` of an entity of plants that lean downwind by the share `lean` of their height for each metre per second
 * of a light wind, and shiver at `shiver` radians per second. The wind, and the propellers' wakes, are the renderer's to read.
 */
Vec2 Cg_VegetationSway(float lean, float shiver);
extern Cvar *cg_grassDistance;
extern Cvar *cg_objectDistance;
extern Cvar *cg_shadowDistance;

extern Cvar *cg_markers;
extern Cvar *cg_chart;
extern Cvar *cg_chartAlpha;
extern Cvar *cg_chartSize;
extern Cvar *cg_chartZoom;

/**
 * @brief The units that the HUD shows its measures in, a `CGameUnits`.
 */
extern Cvar *cg_units;

extern Cvar *cg_stickCentering;
extern Cvar *cg_stickRange;

/**
 * @brief The pilot's seat in each aircraft, by its index, as they last left it: the metres forward,
 * left and up from where its model seats them. Named for the aircraft, not its index, which a fleet
 * that grows would shift onto another.
 */
extern Cvar *cg_seats[MAX_AIRCRAFT];

/*
 * Each aircraft's media and identity, cg_aces_aircraft.c.
 */

/**
 * @return The aircraft the entity is, by their client info, or for a wreck its corpse's, or -1 if it is
 * none. The server publishes the aircraft a pilot flies as the last field of their client info.
 */
int32_t Cg_AircraftIndex(const ClientEntity *ent);

/**
 * @return The livery the entity wears, by their client info, or for a wreck its corpse's, or `NULL`
 * for the aircraft as modelled. The server publishes the aircraft a pilot flies with its livery, as
 * `<aircraft>/<livery>`; the livery of a bot, whom the server chooses, is no different. With
 * `cg_forceLiveries`, it is `NULL` for all but the player's own aircraft and wreck.
 */
const CGameModelSkin *Cg_AircraftLivery(const ClientEntity *ent);

/**
 * @return The entity's pilot's name, by their client info, without its color escapes. For an entity
 * that is neither a client nor a corpse the name is shared, and the next call overwrites it: copy it
 * to keep it.
 */
const char *Cg_AircraftPilotName(const ClientEntity *ent);

/**
 * @brief Notes that a client's or a corpse's info has changed, so that what it names is resolved
 * again: its aircraft, its livery and its pilot's name are resolved once, not as each entity is drawn.
 * @param index The info's configuration string.
 */
void Cg_ClientInfoChanged(int32_t index);

/**
 * @brief Finds the liveries an aircraft has: its default, and then each `.skin` file in its directory,
 * by name, in order.
 * @param names Receives the names.
 * @param max The most names that `names` holds.
 * @return The number of names, which is at least one for a known aircraft, and otherwise none.
 */
int32_t Cg_EnumerateLiveries(int32_t index, char (*names)[MAX_QPATH], int32_t max);

/**
 * @brief Steps the `aircraft` setting to the next or the previous of the aircraft that the pilot's
 * team flew, by their titles, in its default livery, and around. The server swaps them into it at
 * once, where cheats allow it, and else they fly it as they next spawn.
 */
void Cg_NextAircraft_f(void);
void Cg_PrevAircraft_f(void);

/**
 * @brief Steps the `aircraft` setting to the next or the previous livery of its aircraft, and around:
 * the default, and then the rest by name. A pilot flying that aircraft wears it at once.
 */
void Cg_NextLivery_f(void);
void Cg_PrevLivery_f(void);

/**
 * @brief Loads the aircraft's media, if it is not loaded, for the respawn menu's preview of it.
 * @return The aircraft's model, or `NULL` if it has none.
 */
const RenderModel *Cg_LoadAircraftModel(int32_t index);

/**
 * @return The aircraft's bounds at rest, in its model's space: its airframe's, its parts', its
 * wings and tail among them, and its propellers' at their hubs.
 */
Box3 Cg_AircraftPreviewBounds(int32_t index);

/**
 * @brief Adds an aircraft to a view: its crew, its control surfaces at the deflections, and its
 * propellers and wheels turned to the angles. The propellers are drawn whole, without the blur of
 * speed. It wears the livery, by its name, or the default if it has no such livery.
 * @param cockpit Whether its pilot is out of it, and its cockpit is drawn as they see it.
 * @param propeller The degrees that the propellers have turned.
 * @param wheels The degrees that the wheels have rolled.
 * @param deflections The deflection of each driver, from -1 to 1.
 */
void Cg_AddAircraftPreview(RenderView *view, int32_t index, const char *liveryName, bool cockpit, const Vec3 origin, const Vec3 angles, float propeller,
                           float wheels, const float deflections[CG_NUM_DEFLECTIONS]);

/**
 * @brief Loads the aircraft that a client's or a corpse's info names, if it names one, and its
 * livery, unless `cg_forceLiveries` draws it in its default.
 * @param index The info's configuration string.
 */
void Cg_LoadAircraftByInfo(int32_t index);

/**
 * @brief Loads the aircraft that the level's models name, as a `func_aircraft` parked on a field does, with the
 * level, rather than as the frame that first draws one: its wings, tail, control surfaces, propellers, guns and
 * engine sounds are many files.
 */
void Cg_LoadParkedAircraft(void);

/**
 * @brief Loads the roster: the server's, in its order, once a level's configstrings publish it, so
 * that every aircraft index is the server's; and, before any level, every aircraft in the files.
 */
void Cg_LoadRoster(void);

/**
 * @brief Forgets every aircraft's media and liveries, which were the last level's, so that each is
 * loaded anew as an entity that is it may first be seen.
 */
void Cg_ClearAircraft(void);

/**
 * @return The aircraft's airframe, as loaded for this level, or `NULL` for one that is not loaded, or
 * has none.
 */
const RenderModel *Cg_AircraftModel(int32_t index);

/**
 * @brief Loads the client info that an aircraft's crew wear, its observers and gunners: the module's
 * default pilot, `DEFAULT_PLAYER_MODEL/DEFAULT_PLAYER_SKIN`, with the level's media.
 */
void Cg_LoadCrew(void);

/**
 * @brief Adds the aircraft's crew to the view, the pilot model at each of its seats, seated or standing
 * as the seat has them, at the aircraft entity's pose: in its first, from which it is flown, the pilot,
 * as their client info dresses them, unless it is the cockpit the view is seen from, which the aircraft's
 * `EF_SELF` says; and in the rest its crew, as the default pilot. The pilot runs the sequences the server
 * sends for the entity, `ent`; the crew, and the pilot of a preview, which has no entity and is the
 * player as they dress themselves, run those the client game chooses: at ease, at their guns, which
 * shake them as they fire, and dead in a wreck. A gunner holds his gun, where his airframe does not, in
 * the aircraft's livery.
 */
void Cg_AddCrew(RenderView *view, int32_t index, const RenderEntity *aircraft, ClientEntity *ent,
                const CGameModelSkin *livery);

/**
 * @brief Notes that the entity's aircraft fired the gun at its mount, its bullet at `velocity`: its
 * recoil shakes its gunner, who turns to face the way it fires.
 */
void Cg_CrewFired(const ClientEntity *ent, int32_t mount, const Vec3 velocity);

/**
 * @return Where the gun of the aircraft's mount has its muzzle, in the aircraft's space, as it is drawn:
 * in its gunner's hands, or where its mount has it, if its airframe holds it.
 */
Vec3 Cg_CrewMuzzle(const ClientEntity *ent, int32_t index, int32_t mount);

/**
 * @return The propeller's blades, and what turns with them but its blades, as loaded for this level,
 * or `NULL`.
 */
const RenderModel *Cg_PropellerModel(int32_t index, int32_t propeller);
const RenderModel *Cg_PropellerHubModel(int32_t index, int32_t propeller);

/**
 * @return The client game's way to the files of the game's data, for the readers of `bg_aircraft.h` and `bg_vehicle.h`.
 */
PMoveFiles Cg_PMoveFiles(void);

/**
 * @brief Reads the parts that a model's `aircraft.json` or `vehicle.json` lists, and loads the model of each, from the
 * directory that holds them. A part with no model of its own is drawn with its model's, so that its model is `NULL`.
 * @param reader The reader that read the file, which says what is wrong with it.
 * @param root The file's root, or `NULL` if it could not be read, which is as bad as parts that cannot be.
 * @param directory The model's directory, which the parts' models are named from, e.g. `models/aircraft/sopwith-camel`.
 * @param parts Receives the parts, none where it returns false.
 * @param models Receives the models, by part.
 * @return False if the parts could not be read.
 */
bool Cg_LoadPartModels(PMoveReader *reader, const Dictionary *root, const char *directory, CGameParts *parts,
                       const RenderModel *models[CG_MAX_PARTS]);

/**
 * @return The aircraft's parts, as its model's `aircraft.json` has them, and their models, by part,
 * as loaded for this level.
 */
const CGameParts *Cg_AircraftParts(int32_t index);
const RenderModel *const *Cg_PartModels(int32_t index);

/*
 * The balloons, cg_aces_balloon.c.
 */

/**
 * @brief Loads the kite balloons' models, the observer's parachute, and the balloons' liveries.
 */
void Cg_LoadBalloons(void);

/**
 * @return The kite balloons' model, by which their entities are told apart.
 */
const RenderModel *Cg_BalloonModel(void);

/**
 * @brief Presents a balloon, the observer's parachute, or a balloon's wreck that burns where it fell,
 * which are the entities that are no aircraft and no client: a balloon is drawn as its model, charred as
 * it burns, with its tether to the winch, which is where its entity's termination is, until it burns
 * through; and its fire.
 * @return True if the entity is one of them, and is drawn.
 */
bool Cg_AddBalloon(ClientEntity *ent);

/**
 * @return How bright the fabric of an airship's hull is, from 1, whole, down as its sections burn and char.
 */
float Cg_AirshipChar(const ClientEntity *ent);

/**
 * @brief The burning of an airship's hull, or of its wreck, along each section of it that is alight: flames that wrap
 * its sides and stand off its back, black smoke, and the light of it.
 * @param time When the airship's fire is next due, which is its own.
 */
void Cg_AirshipFire(ClientEntity *ent, const PMoveAircraft *a, uint32_t *time, const Vec3 origin, const Vec3 forward, const Vec3 right, const Vec3 up);

/**
 * @brief A balloon striking the ground, burning: a bomb's burst and its crater, and more: fireballs
 * of burning hydrogen, a column of black smoke that rises high, and flames that it leaves lying about.
 */
void Cg_BalloonCrash(const Vec3 origin);

/*
 * The artillery, cg_aces_artillery.c.
 */

/**
 * @brief An artillery piece, as the server publishes it in `CS_ARTILLERY`: its name, or none; what it
 * is, which marks it without one; the team whose it is, or `TEAM_NONE`; the piece it is, and what it is
 * for; its entity's number; its foot; and whether it has been destroyed.
 */
typedef struct {
  char name[MAX_QPATH];
  char title[MAX_QPATH];
  int32_t team;
  int32_t piece;
  GameArtilleryRole role;
  int32_t entity;
  Vec3 origin;
  bool destroyed;
} CGameArtillery;

/**
 * @brief Loads the shell's model and its whistle, and forgets the reports still on their way, which
 * were the last level's.
 */
void Cg_LoadArtillery(void);

/**
 * @brief Reads the artillery pieces again, as a configstring of theirs changes.
 */
void Cg_ArtilleryChanged(void);

/**
 * @return The level's artillery pieces and their count, as the server publishes them; read again once
 * they change, or the level does.
 */
const CGameArtillery *Cg_Artillery(int32_t *count);

/**
 * @brief Presents an artillery piece, whole, or wrecked, darkened, burning and then smoking; or a shell
 * in flight, to its calibre, whistling.
 * @return True if the entity is one of them, and is drawn.
 */
bool Cg_AddArtillery(ClientEntity *ent);

/**
 * @brief The whistle of a shell, or a falling bomb, in flight, the projectile's own, which it carries
 * with it: heard a few hundred metres off, pitched by its size, `octaves` above the whistle's own, and
 * by its approach and retreat, as OpenAL's Doppler shifts it.
 */
void Cg_AddWhistle(const ClientEntity *ent, float octaves);

/**
 * @brief A piece firing: the flash at its muzzle, and its light, its smoke, the dust its blast raises,
 * and its report, which is heard as far as it carries, when the sound of it reaches the listener.
 */
void Cg_ArtilleryFire(const Vec3 muzzle, const Vec3 dir, int32_t calibre);

/**
 * @brief An anti-aircraft gun's shell, fired from the muzzle along `dir` on a fuse of `fuse` milliseconds:
 * the client game flies it as the game does, and draws the faint, wispy trail it leaves, by which a pilot
 * may follow its burst back to the gun.
 */
void Cg_FlakShell(const Vec3 muzzle, const Vec3 dir, int32_t fuse);

/**
 * @brief Draws the anti-aircraft guns' shells' trails, as far as each has flown, drifting and spreading
 * with the wind, and fading after its burst.
 */
void Cg_AddFlakTrails(void);

/**
 * @brief A shell bursting, to its calibre: on the ground, a flash, a fountain of earth and smoke, and a
 * crater; on the water, a column of spray; and its report.
 */
void Cg_ShellBurst(const Vec3 point, int32_t calibre, bool earth);

/**
 * @brief A column of spray, thrown up from the surface of water at the point by a shell or a bomb bursting
 * there, white, as the spray of a crash in water is. It rises 20 m at most at a scale of 1, a 4.5 inch
 * shell's or a 20 lb bomb's, and as many times that as its scale.
 */
void Cg_WaterSpray(const Vec3 point, float scale);

/**
 * @brief The opacity of water thrown up, by a shell, a bomb or a crash, which covers what is behind it, as spray
 * does, rather than adding light to it.
 */
#define CG_SPRAY_OPACITY .85f

/**
 * @brief The color of water thrown up, by a shell or a crash: the cloud puff's gray, about half, brought
 * up to white, which the renderer lights by the sky and the sun, shaded by the clouds and the world.
 */
#define CG_SPRAY_COLOR MakeVec3(1.8f, 1.85f, 1.9f)

/**
 * @brief An anti-aircraft gun's shell bursting in the air: a red flash, its fragments flung out, and a
 * puff of black smoke, which thins, spreads and pales as the wind carries it off, over half a minute; and
 * its crump, heard when the sound of it reaches the listener.
 */
void Cg_FlakBurst(const Vec3 point);

/**
 * @brief A piece destroyed: a bomb's burst, and its ammunition going up after it.
 */
void Cg_ArtilleryDestroyed(const Vec3 origin);

/**
 * @brief The report and the flash of a structure going up, at its middle: a hangar's, or a vehicle's.
 * @param radius How far its light reaches, in metres, and `decay` how long it lasts, in milliseconds.
 */
void Cg_BlastFlash(const Vec3 middle, float radius, uint32_t decay);

/**
 * @brief A hangar blown up, about its middle, half its extent east to west and north to south as given, in metres: a
 * flash and fireballs over its whole footprint, its timbers and canvas flung, dust and black smoke.
 */
void Cg_HangarDestroyed(const Vec3 middle, float halfX, float halfY);

/**
 * @brief Loads the skins of the level's vehicles, the cars of its trains and its vessels, which its models name.
 */
void Cg_LoadVehicles(void);

/**
 * @brief Adds an entity that is a vehicle, in the skin that it wears. Within `CG_VEHICLE_WHEELS_RANGE` of the view it is its hull and
 * its wheels, each axle's a model of its own, turned by the distance that the vehicle has been drawn to roll, and farther off it
 * is whole. A road vehicle that is driving raises dust, unless the roads are wet. After dark one that has an engine throws a light before it.
 * @param e The entity, as a model and nothing more, in the vehicle's place.
 * @return False if the entity is not a vehicle, which is not added.
 */
bool Cg_AddVehicle(const ClientEntity *ent, RenderEntity *e);

/**
 * @return What the model stands on, as a `PMoveVehicleKind`, if it is a vehicle's, or -1: an entity is known for a vehicle by its
 * `model1`.
 */
int32_t Cg_VehicleKind(int32_t model);

/**
 * @brief Plays the sounds of the vehicles that Cg_AddVehicle has found running and in earshot this frame: a loop each, at one
 * pitch whatever the speed, from the vehicle that is the loudest, up to `CG_VEHICLE_SOUNDS` of them, so that a convoy does not
 * take every channel. Once a frame, after the entities are added.
 */
void Cg_AddVehicleSounds(void);

/**
 * @brief Places an entity that is a vehicle where it is drawn, and turns it as it is: the game sends a driving vehicle's
 * state every `PM_VEHICLE_INTERVAL`, which this draws it smoothly between, as the engine's interpolation cannot, the
 * frames between two states being the same. It is drawn that far behind the game's. One that has jumped, or has just come
 * into the frame, is drawn where it is. It sets the entity's `origin`, `angles` and `absBounds`, once a frame, before
 * what reads them: its `current`, `prev` and `matrix` are the game's, which traces use.
 */
void Cg_InterpolateVehicle(ClientEntity *ent);

/**
 * @brief A vehicle, a car of a train or a vessel destroyed, about its middle, half its extent east to west and north to
 * south as given, in metres: a flash and fireballs, its metal thrown, and black smoke.
 */
void Cg_VehicleDestroyed(const Vec3 middle, float halfX, float halfY);

/**
 * @brief Plays the reports whose sound has reached the listener: the speed of sound carries each from
 * where it was made, across the ground, as the listener flies.
 */
void Cg_AddReports(void);

/*
 * Bullets, cg_aces_bullet.c.
 */

/**
 * @brief Forgets the bullets in flight, which were the last level's.
 */
void Cg_ClearBullets(void);

/**
 * @brief A gun's flash and its report, and the bullet it fires, which the client game moves as the
 * game does. The flash flies on with the aircraft, ahead of the pilot, rather than hanging where it
 * fired while the aircraft flies through it.
 */
void Cg_Gunfire(const ClientEntity *ent, const Vec3 gun, int32_t number, const Vec3 velocity);

/**
 * @brief A machine gun on the ground firing: its flash, its report, and the bullet it fires, and its
 * tracer, which the client game moves as it moves an aircraft's.
 */
void Cg_GroundGunfire(const Vec3 muzzle, int32_t number, const Vec3 velocity);

/**
 * @brief A bullet striking the ground or a building, as Quetoo's own bullets strike, in metres and in
 * the colours of earth: a splash of earth thrown up, and its spikes along the ground, both darkening
 * what lies behind them, clods tossed out that fall, a puff of tan dust, and a mark where it struck.
 * The clods do not bounce, which would trace each one every frame: they fall into the ground.
 */
void Cg_BulletImpact(const Vec3 point, const Vec3 normal);

/**
 * @brief A bullet entering water: a small ring and a few droplets.
 */
void Cg_BulletSplash(const Vec3 point);

/**
 * @brief Ends the tracer of the bullet that the game says struck at the point: the latest fired of
 * that number, as the game reuses a spent bullet's.
 */
void Cg_BulletStruck(int32_t number, const Vec3 point);

/**
 * @brief Moves the bullets in flight, and draws their trails: each is a tracer, a burning streak
 * whose head glows large enough to be seen far off, and leaves faint smoke. A bullet is done where
 * the game says it struck, or when it is spent. The game traces each against everything, and its
 * strike is the game's; here each step is traced against the world alone, so that a bullet ends at
 * the ground even when the word does not come: the game tells of a strike only those who can hear
 * where it lands, which its own pilot, far off, may not, and the bullet would fly on through the hill
 * and out of its far side.
 */
void Cg_AddBullets(void);

/**
 * @brief A bullet striking an aircraft: a small flash, a puff of what it tore through, and shreds of
 * doped fabric and splinters that the slipstream leaves behind, tumbling as they fall. Most are dark,
 * darkening what lies behind them, and seen against the sky; a few light splinters are added.
 */
void Cg_Hit(const Vec3 point, const Vec3 normal);

/*
 * Flying the aircraft, cg_aces_controls.c.
 */

/**
 * @brief Installs the flight controls over the client game's hooks: the stick, the throttle and the
 * levers, the buttons, and the default binds.
 */
void Cg_InstallControls(void);

/**
 * @brief Forgets when our engine next coughs or knocks, which was by the last level's clock.
 */
void Cg_ClearControls(void);

/**
 * @brief The aircraft's controls that an axis may be bound to: the module's own analog functions,
 * from `ANALOG_GAME`, which `Cg_AnalogAxis` names.
 */
typedef enum {
  ANALOG_PITCH = ANALOG_GAME,
  ANALOG_ROLL,
  ANALOG_YAW,
  ANALOG_THROTTLE,
  ANALOG_RADIATOR,
  ANALOG_MIXTURE,
  ANALOG_FLAPS,
} CGameAircraftAnalog;

/**
 * @return True if the server allows the realism, as `CS_REALISM` says.
 */
bool Cg_Allows(GameRealism realism);

/**
 * @brief Tells a player who asks for something that the match has turned off that it is turned off: a key that does
 * nothing looks broken.
 * @param things What it is, and its verb, as in "chart is".
 * @return True if it is turned off.
 */
bool Cg_IsTurnedOff(GameRealism realism, const char *things);

/**
 * @return True if the player flies an aircraft, and not a spectator, a corpse or a demo.
 */
bool Cg_IsFlying(void);

/**
 * @return True if we watch another pilot fly, from their cockpit or behind them: chasing them,
 * live or in a demo, or playing back a demo of their flight with the camera on them rather than
 * flying free. Their aircraft is placed, drawn and heard as our own is, though nothing here flies it
 * or predicts it.
 */
bool Cg_IsWatchingFlight(void);

/**
 * @return True if our aircraft is in the air for the eye: flying, passed through by the developer in
 * no-clip, or flown in a demo that the camera watches it in, which the camera and the drawing treat as
 * flying, but the controls and the movement do not.
 */
bool Cg_IsAloft(void);

/**
 * @return True if our engine's ignition is live, as the pilot has set it this instant, before the
 * game's word of it arrives: its magnetos are on, and its blip switch, if it has one, is not held.
 */
bool Cg_OwnIgnition(const PMoveAircraft *a);

/**
 * @brief Coughs and puffs a dark smoke from our engine, as it will not catch, and tells the pilot
 * why. The engine is stopped, its magnetos on and its tanks not dry, and the controls are not
 * where it catches: its throttle closed, or its mixture hopeless. The controls set right while it
 * coughs catch it; if they are not by its last cough, the try is over, and the magnetos go off, so
 * that it does not start of itself as the throttle is opened later: the pilot tries again. The
 * engine is heard turning over for as long as the try lasts, and each cough.
 */
void Cg_EngineSputter(const ClientEntity *ent, int32_t index, const Vec3 engine, const Vec3 forward, float distance);

/**
 * @brief Rattles and puffs a dark smoke from our engine, as it detonates: its altitude throttle is
 * open below the height that asks for it. The pilot is told once, and the engine loses power, which
 * its speed and the climb show.
 */
void Cg_EngineKnock(const ClientEntity *ent, int32_t index, const Vec3 engine, const Vec3 forward, float distance);

/**
 * @return Our engine's Pm_MixtureExcess, as our levers set it, at our height, and as the game tells
 * us that negative g starves it.
 */
float Cg_OwnMixtureExcess(const PMoveAircraft *a);

/**
 * @brief Tells the pilot, once, that our engine misfires at the excess, and which way to move the
 * mixture lever, if the mixture it sets misfires it so on its own; or else that negative g starves it
 * of fuel, which no lever helps.
 */
void Cg_TellMisfire(const PMoveAircraft *a, float excess);

/**
 * @brief Engages or releases the auto-level.
 */
void Cg_AutoLevel_f(void);

/**
 * @brief Steps the bomb salvo, the bombs that a press of the release drops at once: 1, 2, 4, 8, and
 * 1 again, and tells the pilot.
 */
void Cg_BombSalvo_f(void);

/**
 * @brief Richens the mixture, if the engine has a lever for it.
 */
void Cg_MixtureUp_f(void);

/**
 * @brief Leans the mixture, if the engine has a lever for it.
 */
void Cg_MixtureDown_f(void);

/**
 * @brief Opens the radiator, if the engine has one.
 */
void Cg_RadiatorUp_f(void);

/**
 * @brief Closes the radiator, if the engine has one.
 */
void Cg_RadiatorDown_f(void);

/**
 * @brief Gives the mixture back to its automatic setting, or takes it from it where it is, if the
 * engine has a lever for it.
 */
void Cg_AutoMixture_f(void);

/**
 * @brief Gives the radiator back to its automatic setting, or takes it from it where it is, if the
 * engine has one.
 */
void Cg_AutoRadiator_f(void);

/**
 * @brief Moves the pilot's seat a step up, down, forward, back, left or right, and keeps it there in
 * this aircraft.
 */
void Cg_SeatUp_f(void);
void Cg_SeatDown_f(void);
void Cg_SeatForward_f(void);
void Cg_SeatBack_f(void);
void Cg_SeatLeft_f(void);
void Cg_SeatRight_f(void);

/**
 * @brief Switches the engine's magnetos on, so that the engine catches, standing or windmilling, if
 * it has fuel and is not wrecked; off, so that it stops; or over.
 */
void Cg_EngineStart_f(void);
void Cg_EngineStop_f(void);
void Cg_EngineToggle_f(void);

/**
 * @brief Presses and releases a rotary's blip switch, a circuit of its own, apart from the magnetos.
 */
void Cg_BlipEngine_down_f(void);
void Cg_BlipEngine_up_f(void);

/**
 * @brief Presses and releases the second guns' trigger, the bomb release, and the flare pistol's
 * trigger.
 */
void Cg_Attack2_down_f(void);
void Cg_Attack2_up_f(void);
void Cg_Attack3_down_f(void);
void Cg_Attack3_up_f(void);
void Cg_Attack4_down_f(void);
void Cg_Attack4_up_f(void);

/**
 * @brief Does nothing, for a command of Quetoo's that a config may still bind, and Aces has no use for.
 */
void Cg_NoCommand_f(void);

/**
 * @return How far, in degrees of pitch and yaw, the mouse has turned the pilot's head, while a stick's
 * axes fly the aircraft, and a hit's kick has, which eases back to nothing.
 */
Vec3 Cg_LookAngles(void);

/**
 * @return How far, in metres along the aircraft's axes, the pilot has moved their seat this flight.
 */
Vec3 Cg_Seat(void);

/*
 * What breaks and falls, cg_aces_debris.c.
 */

/**
 * @brief Forgets the pieces and the fires, which were the last level's, and our own crash.
 */
void Cg_ClearDebris(void);

/**
 * @brief Loads the sounds of a crash: an airframe breaking up, and its fuel burning.
 */
void Cg_LoadDebris(void);

/**
 * @return How violent a crash at the speed, in metres per second, is: 1 for one at about 150 km/h, less
 * for a slower one, down to a quarter, and more for a faster one, up to 1.6.
 */
float Cg_CrashScale(float speed);

/**
 * @brief Throws a part off an aircraft, from where it was drawn: it carries on at the aircraft's
 * speed, kicked away from it, and tumbles.
 */
void Cg_ShedPart(const RenderEntity *part, const Vec3 velocity);

/**
 * @brief Throws parts off an aircraft together, as one piece, from where they were drawn, such as a
 * propeller and its hub, at the velocity and the spin, in radians per second about the world's axes:
 * it tumbles, strikes the ground, bounces and skids along it, and lies where it comes to rest, its
 * lowest point on the ground, burning for `burn` milliseconds, if any.
 * @param from A point that the parts are not in the world from, which they begin short of if they are.
 */
void Cg_ThrowParts(const RenderEntity *parts, int32_t count, const Vec3 from, const Vec3 velocity, const Vec3 spin, uint32_t burn);

/**
 * @return The bit of `PMoveLostSurfaces` that is the structure's.
 */
int32_t Cg_StructureBit(CGameBreak structure);

/**
 * @return The index of the structure that the part is, or is nested in, or -1.
 */
int32_t Cg_PartOwner(const CGameParts *parts, int32_t i);

/**
 * @brief Separates a structure from an aircraft, as a piece of its own: the structure's model, and every
 * control surface and wheel that is nested in it, as they were drawn on the aircraft, which now carries
 * them as it tumbles about their middle. It falls with gravity and drag, as `Cg_MoveFragment` moves it,
 * meeting the world as it goes: it strikes the ground wherever it comes down, however high it came
 * apart, bounces and skids along it, comes to rest, settles flat, its lowest point on the ground, lies a
 * while, and fades.
 * @param owner The structure's part.
 * @param aircraft The aircraft's entity as it is drawn, whose pose and livery the piece takes.
 * @param velocity The piece's velocity, as it leaves the aircraft.
 * @param spin Its spin, in radians per second about the world's axes.
 * @param burn How long it burns, in milliseconds, or 0 if it does not.
 */
void Cg_SeparatePiece(const CGameParts *parts, const RenderModel *const *models, int32_t owner, const RenderEntity *aircraft,
                      const CGameModelSkin *livery, const float deflections[CG_NUM_DEFLECTIONS], const float *rolls,
                      const Vec3 velocity, const Vec3 spin, uint32_t burn);

/**
 * @brief Moves the pieces that came away from aircraft, and adds them to the scene: they fall,
 * tumbling, as drag lets them, strike the ground, throwing up dust, bounce and skid, come to rest and
 * settle flat; lie where they rest, the burning ones burning and charring; and fade, and are gone.
 */
void Cg_AddPieces(void);

/**
 * @brief Burns the fires of fuel that crashes spilled, which roar up and die down over half a minute.
 */
void Cg_AddFires(void);

/**
 * @brief A bomb bursting, `scale` times as large as a 20 lb bomb, its `Pm_BombScale`: on the ground, a
 * flash, a fireball, and a column of earth and smoke; on the water, a column of spray.
 */
void Cg_Burst(const Vec3 origin, float scale, bool earth);

/**
 * @brief An aircraft crashing, as violently as the velocity it struck at: a flash and a fireball of its
 * fuel, flung on along its way, and black smoke; splinters of its wood and scraps of its fabric; and on
 * the ground, a fountain and clods of earth, its shock racing out along the ground, a cloud of dust, a
 * crater, and its spilled fuel burning. Its wreck burns on, by its engine's fire. In water, nothing
 * burns: it throws up a plume and a sheet of spray, droplets, foam and a mist, and its wreck sinks.
 * @param origin Where it struck: the ground beneath it, if near, is where its fire and earth go up, and
 * the surface of water that it is in, or that lies beneath it, is where its spray does.
 * @return True if it came down in water.
 */
bool Cg_Crash(const Vec3 origin, const Vec3 velocity);

/**
 * @brief The server's word of an aircraft's crash: its fire and earth where it struck, and its wreck's
 * wings, tail, wheels and propeller scattered from it, as it lies in the frame that carries the word. Our
 * own, which we saw as we struck, ahead of the server, is not seen twice.
 * @param entity The wreck, or -1 for two aircraft that struck each other.
 */
void Cg_AircraftCrash(const Vec3 origin, const Vec3 velocity, int32_t entity);

/**
 * @brief An aircraft in a tree, a trunk's or a crown's: the crash of its boughs, heard from `point`, the louder the faster it flies,
 * at `speed` metres a second. The game tells of it once for each meeting.
 */
void Cg_TreeStruck(const Vec3 point, float speed);

/**
 * @brief Sees our own crash as our prediction strikes, where it strikes, ahead of the server's word of
 * it: its fire and earth, and our aircraft scattered.
 */
void Cg_PredictCrash(const PMove *pm);

/**
 * @brief Forgets our own crash once our prediction no longer has us crashed: we flew on, or flew again.
 */
void Cg_PredictedCrashDidComplete(const PMove *pm);

/**
 * @return True while our prediction has us crashed, and our crash has been seen.
 */
bool Cg_CrashPredicted(void);

/*
 * The engine's sound and its effects, cg_aces_engine.c.
 */

/**
 * @brief Forgets every aircraft's engine sound, and how each entity's engine fired, which were the
 * last level's.
 */
void Cg_ClearEngines(void);

/**
 * @brief Loads the aircraft's engine sound, if its engine has one: a rotary's layers, or an inline
 * engine's loops.
 */
void Cg_LoadEngineSound(int32_t i);

/**
 * @brief Draws a soft, round glow, for this frame alone. A sprite that lives as briefly as it may still stays while the
 * game is paused, and each frame's would add to the last.
 */
void Cg_AddGlow(const Vec3 origin, float size, const Vec3 color);

/**
 * @brief Loads a searchlight's models, and the picture of its beam.
 */
void Cg_LoadSearchlights(void);

/**
 * @brief Draws a searchlight, its trailer, its yoke and its drum, as its entity points, and by night its beam, and lights
 * the aircraft that the beam falls on.
 * @return True if the entity is one, and is drawn.
 */
bool Cg_AddSearchlight(const ClientEntity *ent);

/**
 * @brief A wake that blows the grass, as it lies now, carried aft and downwind, from `start`, its older end, to
 * `end`, its newer. The air in it blows along `direction`, aft, at `startSpeed` at one end and `endSpeed` at the
 * other, in metres per second, within the radii, in metres; and it spins about it at `swirl`, in radians per second.
 * They are in metres, not the view's units.
 */
typedef struct {
  Vec3 start, end, direction;
  float startRadius, endRadius, startSpeed, endSpeed, swirl;
  int32_t owner;
} CGameWake;

/**
 * @brief Forgets every wake, as a level begins.
 */
void Cg_ClearWakes(void);

/**
 * @brief Reads the wakes that the server tells of, `SV_CMD_WAKES`.
 */
void Cg_ParseWakes(void);

/**
 * @brief Notes the wakes that the aircraft's running propellers are leaving, from where they are drawn, which the
 * server has not yet closed, so that the air the aircraft predicts through reaches up to them. `owner` is the
 * client that flies it.
 */
void Cg_AddWakeHeads(int32_t owner, const PMoveAircraft *aircraft, bool running, const Vec3 origin, const Vec3 forward, const Vec3 right, const Vec3 up);

/**
 * @brief Gives the flight model, and everything that reads the wind, the wakes as they lie at the client's time. It
 * does nothing if they are as they were.
 */
void Cg_UpdateWakes(void);

/**
 * @brief Finds the wakes nearest the point, within the distance of it, in metres, and no more than `max` of
 * them, nearest first, into `wakes`. The wake of the aircraft that is viewed is among them.
 * @return How many it found.
 */
int32_t Cg_NearestWakes(const Vec3 point, float distance, CGameWake *wakes, int32_t max);

/**
 * @brief The `wakes` command: reports the wakes that are held, and the nearest to the view.
 */
void Cg_Wakes_f(void);

/**
 * @brief The slipstream of an aircraft's propellers this frame, which spins the way each turns: the
 * aircraft's forward axis, and each propeller's hub, its disc's radius and its slipstream's rate, in
 * radians per second, from `Pm_SlipstreamSwirl`. What its engines trail, and the dust it raises, twist
 * in it.
 */
typedef struct {
  Vec3 axis;
  Vec3 hubs[MAX_AIRCRAFT_PROPELLERS];
  float radii[MAX_AIRCRAFT_PROPELLERS];
  float rates[MAX_AIRCRAFT_PROPELLERS];
  int32_t numPropellers;
} CGamePropwash;

/**
 * @brief Takes the slipstream of the aircraft, at the origin and axes it is drawn at, its engines
 * turning at `rpm`, or 0 for an engine that is not firing, and flying at `speed`.
 */
void Cg_InitPropwash(CGamePropwash *propwash, const PMoveAircraft *a, const Vec3 origin, const Vec3 forward, const Vec3 right, const Vec3 up, float rpm, float speed);

/**
 * @brief Adds a sprite that the wind carries, as `Cg_AddWindSprite` does, released in the slipstream
 * of the propeller nearest it, which twists it about the propeller's axis for a second or two, as it
 * mixes away. With no slipstream, it is only the wind's.
 * @return The sprite, or `NULL` if there was no room for it.
 */
CGameSprite *Cg_AddPropwashSprite(const CGamePropwash *propwash, const CGameSprite *sprite);

/**
 * @brief A thin exhaust that a running engine leaves behind it, so that others can find the
 * aircraft. It darkens the sky behind it, and darkens it more with the engine's speed. A rotary's is
 * a light bluish grey from its castor oil, and an inline's a darker grey-brown.
 * @param density 1 for a puff on its own, as an engine's coughs are, or CG_TRAIL_FAINT for one of its
 * trail.
 */
void Cg_EngineExhaust(const PMoveAircraft *a, const Vec3 engine, const Vec3 forward, float rpm, float distance, float density, const CGamePropwash *propwash);

/**
 * @brief Loads the sprites of the raindrops that land on a pilot's goggles.
 */
void Cg_LoadRaindrops(RenderAtlas *atlas);

/**
 * @brief Lands raindrops on the goggles of a pilot who flies through rain, the more the harder it rains and the
 * faster they fly, each of which the wind runs off in a moment. Seen from the cockpit alone; the oil that a
 * damaged engine spatters on them is the `GogglesView`'s.
 */
void Cg_AddRaindrops(void);

/**
 * @brief Dust that an aircraft raises from the ground under it, beside its wheels: tan, larger
 * and fainter than its exhaust, and thicker as it rolls faster, or as its slipstream, which blows it
 * back along the heading, blows harder.
 */
void Cg_GroundDust(const Vec3 ground, const Vec3 heading, float roll, float wash, const CGamePropwash *propwash);

/**
 * @brief Trails smoke behind an engine that is worn or damaged, darker and thicker as it fails, and
 * flames and black smoke behind one that burns, from just behind its propeller.
 */
void Cg_EngineTrail(const ClientEntity *ent, const Vec3 engine, const CGamePropwash *propwash);

/**
 * @brief Trails white steam behind a water-cooled engine above its safe temperature, boiling from its
 * radiator, larger with distance to stay seen.
 * @param density As `Cg_EngineExhaust`'s.
 */
void Cg_EngineSteam(const Vec3 engine, float distance, float density, const CGamePropwash *propwash);

/**
 * @brief Puffs black smoke from a rich engine's exhaust, the fuel it does not burn, darker and thicker
 * as its soot, from 0 to 1, thickens, and larger with distance to stay seen.
 * @param density As `Cg_EngineExhaust`'s.
 */
void Cg_EngineSoot(const Vec3 engine, const Vec3 forward, float soot, float distance, float density, const CGamePropwash *propwash);

/**
 * @brief Coughs our engine, or another's, as it misfires near either end of its mixture: a rich one
 * puffs soot, and a lean one a pop of exhaust.
 */
void Cg_EngineMisfire(const ClientEntity *ent, int32_t index, const Vec3 engine, const Vec3 forward, float excess, float distance, const CGamePropwash *propwash);

/**
 * @brief Sounds an aircraft's engine, at its speed, and as loud as the power it makes: its idle
 * loop giving way to its running loop as it speeds up. A stopped engine is silent. A rotary is
 * Cg_RotarySound's.
 */
void Cg_EngineSound(const ClientEntity *ent, int32_t index, const Vec3 engine, float rpm, float power, bool firing);

/**
 * @brief Sounds an engine turned over by hand that does not catch, as long as it is called each
 * frame, from its start: the compressions of its cylinders, its valves and its propeller, coasting to
 * a stop within two seconds. An engine that the wind turns over, as it windmills, is not.
 */
void Cg_EngineFailedStartSound(const ClientEntity *ent, int32_t index, const Vec3 engine, float rpm);

/**
 * @brief Sounds one cough of an engine that misfires, each a little apart in pitch.
 */
void Cg_EngineSputterSound(const ClientEntity *ent, int32_t index, const Vec3 engine);

/**
 * @brief Sounds a rattle of detonation, louder as the engine knocks harder, and pitched by its speed
 * against its rated speed, as the firings it knocks on come faster.
 */
void Cg_EngineKnockSound(const ClientEntity *ent, int32_t index, const Vec3 engine, float rpm, float detonation);

/*
 * Drawing an aircraft and what it carries, cg_aces_entity.c.
 */

/**
 * @brief Installs the drawing of aircraft, and of what they carry, the flares and the bombs, and of
 * the balloons, over the client game's hooks.
 */
void Cg_InstallEntities(void);

/**
 * @return The distance, in units, to which hangars and guns are drawn, as `cg_objectDistance` sets it,
 * or 0 for any distance.
 */
float Cg_ObjectDistance(void);

/**
 * @return True if the origin is farther from the eye than `cg_shadowDistance`, so that what stands
 * there casts no shadow.
 */
bool Cg_BeyondShadows(const Vec3 origin);

/**
 * @brief Forgets what was kept of each entity of the last level, by its number: when its exhaust,
 * steam and dust are next due, by the last level's clock; what of it was lost or scattered; how its
 * wheels rolled, how it rode the turf, and how its propellers turned. The next level's entities take
 * the same numbers, and an aircraft first seen with one would inherit what the last holder did.
 */
void Cg_ClearEntities(void);

/**
 * @brief Loads the model a falling bomb is drawn with, and scales it to a bomb's length.
 */
void Cg_LoadBomb(void);

/**
 * @return True if the entity's trail is due another puff at the interval, in milliseconds, and sets
 * the time of the one after.
 */
bool Cg_TrailDue(uint32_t *time, uint32_t interval);

/**
 * @return The interval, in milliseconds, at which a trail of the near interval leaves its puffs, which widens with the distance,
 * in metres, that it is seen from.
 */
uint32_t Cg_TrailInterval(uint32_t interval, float distance);

/**
 * @return The point, in the aircraft's own frame, where the client game draws it: our own where we
 * predict it, and the others where they are interpolated.
 */
Vec3 Cg_AircraftPoint(const ClientEntity *ent, const Vec3 point);

/**
 * @brief Rides the aircraft over the turf, once a frame, and jolts the origin and the angles that it is
 * drawn at by how it rides: from where the movement has it, which they are given as, it bounces and
 * rocks on its gear over the turf's bumps, and rings a cycle or two before it settles back. Every client
 * finds the same turf, but each rides every aircraft that it draws by its own frames: it is how the
 * aircraft is seen, and not how it moves. See cg_aces_turf.h.
 */
void Cg_RideAircraft(const ClientEntity *ent, const PMoveAircraft *a, Vec3 *origin, Vec3 *angles);

/**
 * @brief Scatters an aircraft's structures that are still on it, from a crash, as violently as it
 * struck: each carries on with some of its momentum, flung out and up from where it struck, and
 * tumbling, and some of them burn; and, harder struck, its propellers are torn off and thrown too.
 * What is left of it is the fuselage, on its wheels, which skids to a stop and burns where it lies.
 * @param ent The aircraft that crashed, or its wreck.
 * @param origin Where it struck, and the attitude it struck at.
 * @param velocity The velocity it struck at.
 * @param wet True if it came down in water, where none of it burns.
 * @return What it scattered, as `Cg_ScatteredFrom` takes it.
 */
int32_t Cg_ScatterAircraft(const ClientEntity *ent, const Vec3 origin, const Vec3 angles, const Vec3 velocity, bool wet);

/**
 * @brief Draws the aircraft without what was scattered from it, as `Cg_ScatterAircraft` gave it, without
 * throwing it again: our wreck, which our own aircraft's prediction scattered as it struck.
 */
void Cg_ScatteredFrom(const ClientEntity *ent, int32_t scattered);

/*
 * The wind and the windsocks, cg_aces_wind.c.
 */

/**
 * @brief Takes the level's wind from `CS_WIND`, so that the prediction flies through the air that the
 * server's moves do. A server with none leaves the air calm.
 */
void Cg_ParseWind(void);

/**
 * @brief Blows the level's wind at the client's time, and finds the ground beneath the view, above which
 * the sprites and the debris read it.
 */
void Cg_UpdateWind(void);

/**
 * @return The velocity of the air at the point, in metres per second: the level's wind, at the point's
 * height above the ground beneath the view, which is near enough for a puff of smoke, and cheap. It
 * answers `Cg_WindAt`, which carries the rain, the snow and the ash too.
 */
Vec3 Cg_WindAt_Aces(const Vec3 point);

/**
 * @return The wind at an aircraft at the point, in metres per second, by its height above the ground
 * beneath it, as the game has it: what its instruments and its slipstream are read by.
 */
Vec3 Cg_AircraftWind(const Vec3 origin);

/**
 * @return True if the player reads their measures in imperial units, by `cg_units`, and by the aircraft that they
 * fly or follow, or are to fly, where the setting leaves it to the aircraft.
 */
bool Cg_ImperialUnits(void);

/**
 * @return The speed of the aircraft that is viewed through the air, in metres per second, worked out once a frame.
 */
float Cg_Airspeed(void);

/**
 * @brief Adds a sprite that the wind carries, a puff of smoke, steam, dust or fire: it starts with the
 * wind's velocity, and what slows it, its friction, leaves it drifting downwind, as it fades.
 * @return The sprite, or `NULL` if there was no room for it.
 */
CGameSprite *Cg_AddWindSprite(const CGameSprite *sprite);

/**
 * @brief Loads the sounds of the gusts.
 */
void Cg_LoadWindSound(void);

/**
 * @brief Sounds the gusts about the eye: a rush of the wind that swells as each gust comes, as hard as
 * it blows over the mean, which a strong mean wind is heard a little under, and dies away after it,
 * with a whistle over it as it blows harder. They are heard at rest and taxiing, and drowned out in
 * flight by the slipstream: the rush of the air past the aircraft, which rises with its airspeed
 * from silence at rest to a roar at its never-exceed speed, and the wires, which sing in it in a note
 * that rises with that speed. From the chase camera the slipstream is quieter.
 */
void Cg_AddWindSound(void);

/**
 * @brief Sounds another aircraft's slipstream, at it, as its rush and its wires are heard from outside
 * it, from the ground or from another aircraft: as loud as its airspeed, against its never-exceed
 * speed, and its wires singing from a glide, so that one gliding in with its engine stopped is heard as
 * it comes. Every client hears every aircraft's, from what the game tells it of each, as it hears
 * their engines; our own is Cg_AddWindSound's, about the eye.
 */
void Cg_AircraftWindSound(const ClientEntity *ent, const PMoveAircraft *aircraft, const Vec3 origin);

/**
 * @brief Loads the windsock's models, and finds the level's windsocks among its entities, each hung
 * as the wind at it hangs it now, its tail fluttering in a phase of its own.
 */
void Cg_LoadWindsocks(void);

/**
 * @brief Moves each windsock through the wind at it since the last frame, and adds it to the scene: its
 * pole, its frame turned downwind, and its sock's segments, each bent at its joints.
 */
void Cg_AddWindsocks(void);

/*
 * Friend and foe, cg_aces_team.c.
 */

/**
 * @brief How a team stands to the player in view: a pilot's own team is friendly, any other enemy, and
 * a thing of no team, or a viewer of none, neutral.
 */
typedef enum {
  CG_TEAM_NEUTRAL,
  CG_TEAM_FRIENDLY,
  CG_TEAM_ENEMY
} CGameTeamRelation;

/**
 * @brief Plays a pilot the music of the team that they fly for, and a spectator, or a pilot of no team, both teams'.
 */
void Cg_UpdateMusic(void);

/**
 * @return How the team stands to the player in view.
 */
CGameTeamRelation Cg_TeamRelation(const CGameTeamInfo *team);

/**
 * @brief The colors of friend and foe, which the views that draw their own geometry take from their
 * styles, by `x-aces-friendly-color` and `x-aces-enemy-color`. The palette is spelled once, in
 * ui/aces.css, the module's stylesheet. A view of Labels or Text draws a name in the color escapes
 * instead, which Cg_InstallNameColors gives the same palette.
 */
typedef struct {
  SDL_Color friendly, enemy;
} CGameTeamColors;

/**
 * @brief Binds the colors of friend and foe from the view's style.
 */
void Cg_BindTeamColors(View *view, const Style *style, CGameTeamColors *colors);

/**
 * @brief Resolves the color of a team as the player in view sees it: their own team's is the friendly
 * color, and any other's the enemy's, as a pilot tells friend from foe, whichever team they fly for. A
 * team has no color of its own in aces, where each is known by its aircraft: so a spectator, who
 * flies for neither, sees none.
 * @return True with the color, or false for no team, or for a viewer of no team.
 */
bool Cg_TeamColor(const CGameTeamInfo *team, const CGameTeamColors *colors, SDL_Color *color);

/**
 * @return How the pilot stands to the player in view: the pilot in view is friendly; in team play, a
 * pilot of their team is friendly, of another an enemy, and of none, a spectator, neutral; and without
 * teams, every other pilot is an enemy. A free spectator, who flies for no one, has neither friend nor
 * foe, and a spectator who follows a pilot sees as that pilot does, as the rest of the HUD does.
 */
CGameTeamRelation Cg_ClientRelation(const CGameClientInfo *client);

/**
 * @brief Draws the blue and red color escapes, which Cg_TintNames names friend and foe with, in the
 * palette of the stylesheet, ui/aces.css, while aces is the client game, as the views that draw their
 * own geometry draw friend and foe. Without the stylesheet, or a palette in it, the escapes keep the
 * colors that they have.
 */
void Cg_InstallNameColors(const Stylesheet *stylesheet);

/**
 * @brief Gives the blue and red color escapes back the engine's colors, as aces shuts down.
 */
void Cg_RestoreNameColors(void);

/**
 * @return The color escape that names a pilot or a thing that stands so to the player in view:
 * `ESC_COLOR_BLUE` for a friend and `ESC_COLOR_RED` for a foe, or -1 for neither, which is drawn in the
 * color of the text about it.
 */
int32_t Cg_RelationEscape(CGameTeamRelation relation);

/**
 * @brief Formats the HUD's text that names pilots, `Cg_FormatNames`: each name is drawn in the color of
 * friend or foe, blue or red, as Cg_ClientRelation says, and a neutral one in the color of the text
 * about it, and never in its pilot's own colors.
 */
void Cg_FormatNames_Aces(const char *text, char *out, size_t size);

/*
 * The places to spawn at, ui/respawn/RespawnViewController.c.
 */

/**
 * @brief A place that a pilot may choose to spawn at: an aerodrome, a field, or one aloft, where they
 * start in the air, as the server publishes it in `CS_AERODROMES`, and the chart offers it.
 */
typedef struct {

  /**
   * @brief Its name, which the chart labels it, and the `spawn` setting chooses it by.
   */
  char name[MAX_QPATH];

  /**
   * @brief The middle of its brush, in the world, which bounds its field, or its place aloft.
   */
  Vec3 center;

  /**
   * @brief The team whose place it is, or `TEAM_NONE` for one of no team's.
   */
  int32_t team;

  /**
   * @brief True for one aloft, false for a field.
   */
  bool air;

  /**
   * @brief The number of its spawn points: one with none is offered to no one.
   */
  int32_t spawns;

  /**
   * @brief True while its field is closed, bombed out, until it is repaired: it is offered to no one.
   */
  bool closed;

  /**
   * @brief The names of the aircraft it keeps, separated by spaces, or empty for all of its team's.
   */
  char aircraft[MAX_INFO_STRING_VALUE];
} CGameSpawnPlace;

/**
 * @return The level's aerodromes, which a pilot may choose to spawn at, and their count, as the server
 * publishes them; read again once they change, or the level does.
 */
const CGameSpawnPlace *Cg_SpawnPlaces(int32_t *count);

/**
 * @brief Reads the aerodromes again, as a configstring of theirs changes.
 */
void Cg_SpawnPlacesChanged(void);

/**
 * @return The place the pilot has chosen to spawn at, by their `spawn` setting, if it has spawn points
 * and is of the team their `team` setting names, or of none; or `NULL`.
 */
const CGameSpawnPlace *Cg_ChosenSpawnPlace(void);

/**
 * @return True if the pilot flies: is neither a spectator nor dead.
 */
bool Cg_InFlight(void);

typedef struct RespawnViewController RespawnViewController;

/**
 * @return The respawn menu, made as it is first asked for, and kept from one showing to the next, so
 * that its chart stays where the pilot left it. It is the main menu's teams menu.
 */
RespawnViewController *Cg_Respawn(void);

/**
 * @brief What the flight that the pilot has finished did, as the server tells it.
 */
typedef struct {
  GameFlightEnd end;
  char name[MAX_QPATH * 2]; // the aerodrome, or who shot them down
  char aircraft[MAX_QPATH];
  uint32_t time;
  int32_t points, objectives, kills, assists;
  bool last; // whether they fly no more, having had a single life
} CGameDebrief;

/**
 * @brief Leaves the debrief for the respawn menu.
 */
void Cg_EndDebrief(void);

/**
 * @brief The main menu's Finish Flight, Continue or Fly: flying, asks the game to end the flight; at the
 * debrief of a flight, goes on to the respawn menu; and else flies where, and in what, that menu has chosen.
 * Once the match, or a single life, is over, it does nothing, and tells when the next begins.
 */
void Cg_FlyOrFinishFlight(void);

/**
 * @brief Chooses to spawn at the place, by the `spawn` setting; and to fly for its team, by the `team`
 * setting, if that names another, which the server honours as it would any change of team.
 */
void Cg_ChooseSpawnPlace(const CGameSpawnPlace *place);

/*
 * The camera, cg_aces_view.c.
 */

/**
 * @brief Installs the cockpit and chase cameras, and the following of our wreck, over the client game's
 * hooks, and the prediction of our aircraft.
 */
void Cg_InstallView(void);

/**
 * @return True if the pilot looks through their aircraft's bomb sight: they toggled it, and they fly
 * an aircraft that has one, themselves.
 */
bool Cg_BombSighting(void);

/**
 * @brief Toggles the bomb sight of the aircraft we fly, or tells the pilot that it has none.
 */
void Cg_BombSight_f(void);

/**
 * @return Where our aircraft is, and its attitude, as the camera was placed from it this frame, where
 * it is drawn.
 */
Vec3 Cg_OwnOrigin(void);
Vec3 Cg_OwnAttitude(void);

/**
 * @return The controls our aircraft flew in its last predicted move, which no network delay or loss
 * has touched.
 */
PMoveControls Cg_FlownControls(void);

/*
 * The sky: the season, the sun's glare and the clouds, cg_aces_weather.c.
 */

/**
 * @brief Takes the season the level is loading in from `CS_SUN`, as its load pass begins, before
 * any of its media load: its textures are the season's, and stay so until the next level, though the
 * sun's path follows the season as the server changes it.
 * @return The season, `spring`, `summer`, `autumn` or `winter`.
 */
const char *Cg_LoadSeason(void);

/**
 * @return The season the level loaded in, `spring`, `summer`, `autumn` or `winter`; summer before any.
 */
const char *Cg_Season(void);

/**
 * @brief The grass, `misc_grass`, grown in tiles about the camera, and the trees, `misc_vegetation`,
 * scattered over the ground as the level loads: aces's own entities, which Quetoo's maps have none of.
 * See cg_aces_vegetation.c.
 */
extern const CGameEntityClass cgameMiscGrass;
extern const CGameEntityClass cgameMiscVegetation;
extern const CGameEntityClass cgameMiscHedges;

/**
 * @brief Adds the hedges and walls along the fields' borders to the view, to their own distance.
 */
void Cg_AddHedges(void);

/**
 * @brief Adds the orchards' trees, which the level's borders file plants, to the view: they are trees, drawn as the others are.
 */
void Cg_AddOrchards(void);

/**
 * @brief The allocator that the level's trees and hedges use for what they place: the level's.
 */
void *Cg_VegetationAlloc(size_t size);

/**
 * @brief Forgets the orchards as a level ends.
 */
void Cg_ClearOrchards(void);

/**
 * @brief Forgets the level's hedges, as the level is left.
 */
void Cg_ClearHedges(void);
extern const CGameEntityClass cgameMiscTerraces;

/**
 * @brief Writes the path of one of the level's own files, `<dir>/<map>/<file>`: its chart and its masks
 * are in `charts/<map>/`, and its ground in `textures/<map>/`.
 * @return The path, or an empty string while no level is loaded.
 */
char *Cg_LevelFile(char *out, size_t size, const char *dir, const char *file);

/**
 * @brief Takes the clouds from `CS_CLOUDS`, and builds their field over the world, the same as the
 * game's.
 */
void Cg_ParseClouds(void);

/**
 * @return True if the clouds hide the point from the eye, as they do from the game's bots.
 */
bool Cg_CloudsHide(const Vec3 eye, const Vec3 point);

/**
 * @brief The rain, the snow and the ash fall from the clouds' bases, while there are clouds, and above
 * them the sky is clear: `Cg_PrecipitationCeiling`.
 */
float Cg_PrecipitationCeiling_Aces(void);

/**
 * @brief The clouds' overcast, which hides the sun and the moon whether or not it rains:
 * `Cg_SkyOvercast`.
 */
float Cg_SkyOvercast_Aces(void);

/**
 * @brief The least that rain or snow has to be for the ground to be wet or white, from 0 to 1.
 */
#define CG_GROUND_WET .05f

/**
 * @return True if the rain or the snow is enough to wet the ground: the dust of an aircraft's wheels and of a road
 * vehicle's does not rise from it.
 */
bool Cg_GroundWet(void);

/**
 * @brief The seasons in which an ambient `misc_sound` is heard, by its `seasons` key, and the engine
 * that drowns it: `Cg_AmbientGain`.
 */
float Cg_AmbientGain_Aces(const struct CGameEntity *self);

/**
 * @brief Loads the variants of the clouds' puffs, as many as `sprites/cumulus` holds, into the sprite
 * atlas, whose one texture draws them all, however they are sorted.
 */
void Cg_LoadCloudSprites(RenderAtlas *atlas);

/**
 * @brief Loads the clouds' field.
 */
void Cg_LoadSky(void);

/**
 * @brief Waits for the clouds' shadows that a worker draws, if it draws them, so that the module that
 * holds its code can be unloaded.
 */
void Cg_WaitCloudShadows(void);

/**
 * @brief Whites out the view within a cloud.
 */
void Cg_UpdateSky(void);

/**
 * @brief Adds the glare of the sun to the scene, where the pilot looks into it, and the clouds.
 */
void Cg_AddSky(void);
