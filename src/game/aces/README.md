![Albatros D.Va on cappy](aces.jpg)

# AirQuetoo: Aces

AirQuetoo: Aces is a World War I flight combat simulator total conversion for [Quetoo](../../../README.md). It ships with Quetoo.

Start it with `quetoo +game aces`, or click _Aces_ from the _Games_ menu.

Aces is a flight simulator, not an arcade game. It sits between _WarThunder_ and _Flying Circus_ on the realism scale.
While you can fly with a keyboard and mouse, for a good experience, you should use a joystick with a twist rudder. For 
the best experience, bring your HOTAS and head tracking hardware.

## Overview

Two factions fly. The **Entente** spawn at the west end of a map, and the **Central Powers** 
at the east. A pilot picks a side and an aircraft that side flew. Spawn at an airfield to takeoff,
or chose an air start to dive right into the action.

There are currently 23 flyable aircraft, 14 Entente and 9 Central Powers:

### Entente
| Aircraft | Debut | Overview |
|---|---|---|
| SPAD S.VII | 1916 | ... | 
| SPAD S.XIII | 1917 | ... |
| Sopwith Camel | 1917 | ... |
| | Sopwith Triplane |
RAF S.E.5a, Nieuport 11, Nieuport 17, Airco DH.2, Ansaldo SVA.5, Breguet 14, Caudron G.3, Caudron G.4, Caproni Ca.3, Handley Page O/400 |
| Central Powers | Fokker Dr.I, Fokker E.III, Fokker D.VII, Fokker D.VIIF, Albatros B.II, Albatros D.Va, Pfalz D.III, Siemens-Schuckert D.IV, Gotha G.V |

The Gotha G.V and the Handley Page O/400 are bombers that only bots fly.

There is one map so far, **cappy**: rolling farmland on the Somme, 16 km across, with woods, villages,
rivers and an aerodrome at each end (Bertangles for the Entente, Cappy for the Central Powers). Each
side's pilots start on their own field or in the air above it, according to their `spawn` setting.

Bots fly too. They hunt enemies, defend teammates on their tails, and form flights behind a leader.
`sv_minClients` fills a match with them.

## Features

- **Flight model.** Inertia, stalls and spins, and engines with a power curve, a spool and wear.
  Rotary engines have gyroscopic coupling and a blip switch; water-cooled engines have a radiator.
  Rotaries and the Entente's engines have a mixture to manage. The Central Powers' Mercedes inlines
  (Fokker D.VII, Pfalz D.III, Albatros D.Va and B.II, Gotha G.V) set their own, and their pilots work
  the radiator only: the mixture keys do nothing there. The Fokker D.VIIF's BMW IIIa is the exception
  among the Central Powers' inlines: its lever is its altitude throttle, the Höhengas. Take off with
  it closed (lever full), and open it a quarter of its travel in each 500 m you climb, fully open
  by about 2,100 m. Opened early, the engine knocks, loses power and wears out.
- **Damage.** Bullets break airframes. Engines wear, steam and catch fire, and trail smoke and flame
  as they fail; a burning engine hurts its pilot.
- **Weapons.** Guns, bombs and flares, each fired on its own button.
- **Scenery.** Trees, buildings and grass are instanced, so a map can have thousands of them.
- **Rivers** are carved into the terrain, with water in them.
- **Liveries** are coming (#1198).

## Commands and binds

These are the defaults. A bind in `quetoo.cfg` wins over a default, and `quetoo.cfg` and its binds are
shared by every game you play. Change them under Controls, or with the `bind` command.

| Command | Key | Does |
|---|---|---|
| `+attack` | Mouse 1 | Fires the guns |
| `+attack2` | X | Releases a bomb, one each press |
| `+attack3` | F | Fires a flare, one each press |
| `engineToggle` | Shift+E | Switches the magnetos on or off |
| `engineStart`, `engineStop` | | Switch the magnetos on, and off |
| `+blipEngine` | B | Holds a rotary engine's blip switch |
| `mixtureUp`, `mixtureDown` | =, - | Richen and lean the mixture, where the aircraft has a lever; on the D.VIIF, close and open the Höhengas |
| `radiatorUp`, `radiatorDown` | Shift+=, Shift+- | Open and close the radiator |
| `autoMixture`, `autoRadiator` | Shift+M, Shift+R | Give the lever back to its automatic setting |
| `autoLevel` | L | Engages or releases the auto-level |
| `timeScaleUp`, `timeScaleDown` | ], [ | Double and halve the time scale, from 0.25 to 8 |
| `seatUp`, `seatDown` | Page Up, Page Down | Raise and lower the pilot's seat |
| `seatForward`, `seatBack` | Insert, Delete | Move the seat forward and back |
| `seatLeft`, `seatRight` | | Move the seat left and right |
| `camera` | | Cycles the camera |

The auto-level is only ever engaged by you. Pulling a mixture or radiator lever takes it from its
automatic setting for the rest of the flight.

## Input modes

**Mouse stick.** The mouse is the stick: moving it deflects pitch and roll. `cg_stickRange` is the
mouse movement, in degrees of looking around, that deflects the stick fully (default `15`).
`cg_stickCentering` is the time, in seconds, in which it eases back to the middle (default `0.4`; `0`
holds it where you leave it). `m_sensitivity` and `m_invert` apply as ever.

**Keys.** The stick, rudder and throttle can all be keys:

| Command | Key | Does |
|---|---|---|
| `+left`, `+right` | Left, Right | Roll left and right |
| `+lookUp`, `+lookDown` | | Nose up and down |
| `+moveLeft`, `+moveRight` | A, D | Rudder left and right |
| `+forward`, `+back` | W, S | Throttle up and down |

**Joysticks and gamepads.** Controls > Joysticks binds an axis to each of `pitch`, `roll`, `yaw`,
`throttle`, `mixture`, `radiator` and `flaps`, and calibrates them.

**Head tracking.** `cl_headTracking` (default `0`) turns the view with your head, from OpenTrack's
"UDP over network" output, which it reads on `cl_headTrackingPort` (default `4242`).
`cl_headTrackingX`, `cl_headTrackingY` and `cl_headTrackingZ` scale how the view moves as your head
leans (default `1`).

**Seat.** The seat commands move the pilot's eye, and each aircraft keeps its own seat, in a cvar named
for it: `cg_seat<Aircraft>`, for example `cg_seatSopwithCamel`. Its value is the offset in metres,
forward, left and up (default `0 0 0`).

## Settings

| Cvar | Default | Does |
|---|---|---|
| `spawn` | `any` | Where to spawn in team play: the name of one of your side's aerodromes, `air`, or `any`. A user info setting |
| `cg_vegetationDensity` | `1` | The density of trees and plants, as a multiple of the map's; `0` for none |
| `cg_grassDensity` | `1` | The density of grass, as a multiple of the map's; `0` for none. Low, Medium and High in Graphics settings are `1`, `2` and `4` |
| `cg_thirdPerson` | `0` | The chase camera |
| `cg_thirdPersonX`, `cg_thirdPersonY`, `cg_thirdPersonZ` | `-14`, `0`, `3.5` | The chase camera's distance behind, to the side and above the aircraft, in metres. These are aces's defaults; other games use `-200`, `0` and `40` |
| `cg_thirdPersonPitch`, `cg_thirdPersonYaw` | `0` | The chase camera's angles |
| `g_scoreLimit` | `default` | The score that ends a match: `default` is 100, and `0` is no limit. A kill scores 5, and an assist 1 |

The server decides which aids its pilots may use, with five realism settings. Each is `0` or `1`, and
`default` defers to the level: first its `maps.lst` entry's key, then its worldspawn's, else `1`. Any
other value is the admin's, and wins. A setting changed mid-level takes effect at once, and every pilot
is told.

| Cvar | Map list or worldspawn key | Does |
|---|---|---|
| `g_allowIcons` | `allow_icons` | The markers of the aerodromes and other places on your screen, which `cg_markers` shows or hides |
| `g_allowAutoMixture` | `allow_auto_mixture` | Holds a mixture lever at its ideal until you move it, and `autoMixture`. An aircraft whose carburettor sets its own mixture is unaffected |
| `g_allowAutoRadiator` | `allow_auto_radiator` | Holds the radiator at its automatic setting until you move it, and `autoRadiator` |
| `g_allowAutoLevel` | `allow_auto_level` | The auto-level, and `autoLevel` |
| `g_allowMap` | `allow_map` | A map view. There is none yet, so this changes nothing |

A disallowed aid is withheld on your client, which the server cannot tell from your own hand. A lever
whose aid is withdrawn in flight stays where it is, and an engaged auto-level is released.

## Map authoring

A map is built from a heightmap and a terrain map, which are painted sources, and a map of hand-placed
entities. [quetoo-data](https://github.com/jdolan/quetoo-data)'s `src/aces/maps/Makefile` runs the
pipeline; read its comments for the numbers. Run `make` there to write the map and its ground
texture, and `make bsp` to compile it with `quemap`. `make heightmap` and `make terrain` make the two
painted sources again.

The tools are in [`src/tools`](../../tools/README.md); `make install-tools` there sets up their Python
environment. In the order the Makefile runs them:

1. `terrainfu heights` makes a heightmap from fractal noise, with the aerodrome fields levelled.
2. `terrainfu map` draws a terrain map for it: roads (red), woods (green) and rivers (blue).
3. `terrainfu brushes` builds the terrain as brushwork, in a box of sky. `--water` carves the rivers
   where the terrain map's blue is, and fills them.
4. `sceneryfu` scatters buildings over the ground, and merges the entities map into the result.
5. `terrainfu ground` paints the ground texture, with its normal and specular maps, and
   `terrainfu mask` makes the mask of the fields that grass grows in.
6. `grassfu` makes the grass models from a pack of grass cards.
7. `quemap` compiles the `.map` into a BSP.

The entities map holds the spawn points, the sun, the aerodromes (`func_aerodrome`) and the plants:
a `misc_vegetation` for each species of tree, scattered by the client game as the level loads from
the terrain map beside it, and a `misc_grass`, which grows grass around the camera where the mask
says.

## Aircraft authoring

An aircraft is a directory in quetoo-data, `target/aces/models/aircraft/<aircraft>/`, built by the
scripts in `scripts/aces`:

- **Converters** turn a source model into Quetoo's OBJ convention: `ac2obj.py` (FlightGear AC3D),
  `xp2obj.py` (X-Plane OBJ8), `fbx2obj.py` and `blend2obj.py`.
- `acparts.py` lifts the control surfaces out of an airframe into parts of their own, with the
  `parts.cfg` that says how each turns. `acwheels.py` does the same for the main wheels, one
  model for all of an axle's, whose block of `parts.cfg` has `"driver" "wheels"`, the `pivot` and
  `axis` of the axle (which points toward the left wing) and the tyre's `radius` in metres, and no
  `table`: the client game turns them by the distance the aircraft rolls on the ground over that
  radius.
- `pilots.py` seats a pilot figure in each aircraft.
- `acsurfaces.py` makes an aircraft's normal and specular maps, part by part, from a recipe in
  `scripts/aces/surfaces`. `acsurfaces.py labels` draws the overlay to check a recipe by eye.
- `acview.py` previews an aircraft without the game.
- `LIVERIES.md` is the guide to painting a livery.

The aircraft themselves, their performance and their engines, are the table in `bg_flight.c`. An
aircraft's `name` is its identity and the aircraft of a pilot's `skin`; its `model`, if set, names the
directory it shares with another aircraft: the Fokker D.VIIF flies the D.VII's model and wears its
liveries.
`aircraftfu` in `src/tools` views one, with its pilot, propeller and control surfaces.
