# Quetoo

Quetoo is a first-person shooter engine and game derived from id Software's Quake II. It is written
in C, renders through SDL_GPU, and builds for macOS, Linux, BSD and Windows.

This file is the shared instruction set for coding agents. Read this first.

It deliberately records only what a careful reading of the code does **not** reveal: rules that fail
silently, constraints that live outside this repository, and ordering that no call site shows. For
anything else, read the code. It is never out of date.

## Naming

| Category | Convention | Example |
|---|---|---|
| Types | `PascalCase`, with the subsystem prefix | `RenderEntity`, `CGameSprite`, `PMoveParams` |
| Functions | `Prefix_PascalCase`: the subsystem's short prefix, or the type name for a type with a bare name | `R_DrawEntities`, `G_Damage`, `Cm_BoxTrace`, `Material_Load`, `Winding_Clip` |
| Function-pointer members | `PascalCase` | `cgi.AddEntity`, `gi.Multicast` |
| Function-pointer types | `PascalCase` with the subsystem prefix, as any type. A name that ends in a verb or an agent noun needs no suffix; one that ends in any other noun takes `Func`, so that it does not read as data; module hooks take `Hook` | `CmdExecute`, `CvarEnumerator`, `GameAiGoalFunc`, `GameConfigureLevelHook` |
| Variables, parameters, data members | `camelCase` | `numElements`, `oldOrigin` |
| Extern globals | the subsystem prefix, lowercased, then `camelCase` | `renderConfig`, `cgameState`, `gameLevel` |
| File statics | `camelCase`, no subsystem prefix | `aiNodes`, `world` |
| Cvars and console commands | keep the prefix, camelCase the rest | `r_swapInterval`, `cg_addDecals`, `+moveLeft` |
| Enum constants and macros | `UPPER_CASE`, except that an enum belonging to an Objectively class uses Objectively's `PascalCase` constants | `MAX_CLIENTS`, `SURF_ALPHA_TEST`, `BlendViewPickup` |

The rule is not "everything camelCases". **Case encodes a category.** A callable is PascalCase, data
is camelCase. That is why a function-pointer member keeps `cgi.AddEntity`, mirroring the
`Cl_AddEntity` it wraps.

- The type prefix is the subsystem name, not the function prefix. It is spelled out where the
  subsystem is one word (`Render`, `Client`, `Server`, `Game`, `Sound`, `Collision`) and abbreviated
  where it is not (`CGame` for the client game, `PMove` for player movement).
- Map data that is not collision data takes a bare name: `Material`, `MaterialStage`, `Winding`
  and `ManifestEntry` in `src/common`, and `Entity` and `Voxel` in the collision library. The
  compiler's own types for the same concepts take `Map`: `MapMaterial` (which wraps a `Material`),
  `MapEntity`, `MapVoxel`.
- An extern global MUST spell its subsystem prefix as the type names do: `render`, `client`,
  `server`, `sound`, `game`, `cgame`, `pmove`, `collision`, and `master` and `net` for those two
  libraries. The prefix names the subsystem that owns the global, not its type: `clientView` is a
  `RenderView`. It MUST NOT use the function prefix (`rConfig`) or an underscore (`g_level`). An
  underscore after a short prefix marks a cvar, and only a cvar.
- A file static SHOULD NOT carry a subsystem prefix, because its file is its namespace:
  `aiNodes`, `handle`, `world`. Its name MUST NOT match a local or parameter in that file.
- Locals and parameters MUST NOT carry a subsystem prefix. Name them for what they hold.
- A cvar or command with no subsystem prefix camelCases whole: `numPlanes`, `nextMap`.
- A player's userinfo cvar (`CVAR_USER_INFO`) MUST NOT take a prefix: `hand`, `skin`,
  `autoSwitch`. The game and the client game both read it, and its name goes over the network in
  the userinfo string each time it changes, where every character counts. The C variable keeps
  its prefix: `cg_hand` registers `"hand"`.
- Where only one word follows the prefix, nothing moves: `r_bloom`, `m_pitch`.
- A function's private helper takes the function's name and a lowercase role suffix:
  `Cvar_Enumerate_collect`, `R_EnumerateMedia_comparator`. A trailing underscore marks the inner
  version of a public function: `Com_Error_`. A recursive helper is named for what it visits:
  `Cm_TraceToNode`, `G_Ai_KdTreeQueryNode`.
- Test helpers take `Test_`, as `tests.c` does: `Test_WriteFile`, `Test_QueryMaster`.
- `quemap`'s internal functions have no prefix. Its three stages' entry points are named for their
  files: `Qbsp_Main`, `Qlight_Main`, `Qzip_Main`.
- The file-static struct a module uses to collect its file globals is named `module`. A file holding
  more than one keeps descriptive names.
- File names: `snake_case` for a plain C module, `PascalCase` for a file that declares one
  Objectively class and is named after it (`ChatView.c`). This distinction is load-bearing — it tells
  you which kind of file you are opening. Do not "fix" it.
- A file that declares one Objectively class is its own namespace. Its private static functions
  SHOULD NOT take the class name as a prefix: `reloadTiers`, not
  `PracticeViewController_reloadTiers`. Such a name MUST NOT match a local or parameter in that
  file: `entryAtIndex`, not `entry`.
- A plain C module MAY define a private Objectively class that no other file uses, with no header
  (`HeldFlagView` in `cg_ctf.c`). Its method statics MUST take the class name as a prefix, because a
  file can hold several such classes: `SpeedView_init`, `SpeedView_valueForFrame`,
  `SpeedView_initialize`.

`Cvar_Get` and `Cmd_Get` ignore case, but they MUST NOT resolve an older spelling: a lookup is on
the path of every key event. A config or bind that uses a renamed name no longer resolves.

## Sibling repositories

All of these are jdolan's, checked out beside `quetoo/`. **You are free to change them.** When a
fix belongs in one of them, make it there rather than working around it here, and say so.

| Repository | What it is | Reach for it when |
|---|---|---|
| `../Objectively` | The C object system: classes, interfaces, `$(obj, method, ...)` dispatch, collections, threads, JSON, URL sessions | You need the object model itself, or a collection or `Thread` behaves unexpectedly |
| `../ObjectivelyGPU` | The GPU abstraction over SDL_GPU: devices, pipelines, passes, buffers, textures | A renderer call is missing, or a pipeline or pass does not behave as documented |
| `../SDL` | jdolan/SDL at the `ObjectivelyGPU` tag: SDL 3.4.20 plus the SDL_gpu query API. `Quetoo.xcworkspace` builds `SDL3.framework` from it, and the Xcode build fails without it | An SDL_gpu call misbehaves, or the tag moves. See [SDL3 is a fork](#sdl3-is-a-fork) and #1093 |
| `../ObjectivelyMVC` | The UI toolkit: Views, ViewControllers, the Selector / Style / Stylesheet system, `.json` layouts | Anything under `src/cgame/common/ui/` or `src/client/ui/` misbehaves. Read its `README.md` before touching a View |
| `../quetoo-data` | Game content: maps, textures, models, sounds, materials, HUD and UI icons | A `.mat` keyword, a model, a skin or an icon is involved |
| `../aces-data` | The aces game module's content: its maps and terrain, aircraft, liveries, scenery, scenarios, and the scripts that make them | Anything under `target/aces/`, or an aces asset, map or aircraft. Read its `AGENTS.md` |
| `../quetoo-www` | The website and server browser | Server listing or web-facing behaviour |
| `../quetoo-stats` | Stats collection | Player or match statistics |

### The installed copies are what you build against

The three Objectively libraries are consumed from `/usr/local/include` and `/usr/local/lib`, not
from the sibling checkout. Editing `../ObjectivelyMVC` changes nothing until it is rebuilt and
installed. **A stale installed header is invisible and produces confusing errors**, so when a
sibling's API does not match what you read in its source, suspect the installed copy first.

`/usr/local/share/quetoo` normally holds one symlink per game directory: `default`, `ctf` and the
others to `../quetoo-data/target/<game>`, and `aces` to `../aces-data/target/aces`, so content edits
take effect without installing. aces still falls back on `quetoo-data`'s `target/default/` for
anything `aces-data` lacks, silently.

### SDL3 is a fork

Occlusion queries (`r_occlude.c`) need the SDL_gpu query API, which upstream SDL does not ship yet.
Quetoo and ObjectivelyGPU build against the `ObjectivelyGPU` tag of jdolan/SDL. ObjectivelyGPU's
[`Documentation/install.md`](https://github.com/jdolan/ObjectivelyGPU/blob/main/Documentation/install.md)
is the canonical procedure for the whole stack: why the fork exists, how to install it, how CI gets
it, and how to move the tag. Read it before you change anything about SDL.

The failures are silent:

- **Against stock SDL, occlusion queries silently do nothing.** The build emits one warning,
  `SDL3 lacks SDL_GPU_QUERY_API`, and every query reports "not occluded".
- **On macOS, Homebrew's stock `sdl3.pc` wins the `pkg-config` search** unless `PKG_CONFIG_PATH`
  puts `/usr/local/lib/pkgconfig` first. The build succeeds and links stock SDL.
- **SDL3_image and SDL3_ttf MUST be built from source against the fork.** Homebrew's `sdl3_image`
  and `sdl3_ttf` link Homebrew's `sdl3`, so the process loads two copies of SDL3.
- **D3D12 has no queries.** The fork's D3D12 query functions are stubs that fail, and
  `R_InitOcclusionQueries` then exits through ObjectivelyGPU's `GPU_Assert`. `R_InitContext`
  selects Vulkan on Windows by default, so only `r_gpuDriver direct3d12` reaches this.

To confirm what a build loads, run `DYLD_PRINT_LIBRARIES=1 quetoo +set s_volume 0 +quit 2>&1 | grep SDL3`.
Exactly one `libSDL3` MUST appear, from `/usr/local/lib`.

### quetoo-data: `src/` versus `target/`

`src/` holds authoring sources. `target/` holds what ships and what the engine loads, laid out per
game module, with `target/default/` as the shared base every module falls back to. Engine chrome
that renders before a game module loads — backgrounds, fonts, conback, loading, the progress bar,
menu sounds — lives in **this** repo instead. In-game content, including HUD and UI icons under
`pics/`, lives in `quetoo-data`. `aces-data` is laid out the same way, for the `aces` directory alone.

An entity is defined in four places across three repos, and drift runs both ways, including back
from TrenchBroom. Check all of them before concluding a definition is wrong.

## Rules that fail silently

These produce no error. They are the reason this file exists.

### Layout and appearance are CSS

Anything under `src/cgame/common/ui/` or `src/client/ui/` is ObjectivelyMVC. Before touching a View,
a ViewController, a `.json` layout or a `.css` stylesheet, read `../ObjectivelyMVC/README.md`, in
particular "Layout and styling are CSS-driven".

- You MUST NOT assign a `@styled` attribute in C. `alignment`, `autoresizingMask`, `padding`,
  `width` / `height`, `minSize`, `pointerEvents`, `StackView::axis`, `StackView::spacing` and
  friends are bound from the computed Style by `View::applyStyle` on every theme pass, so a C
  assignment is overwritten moments later. Check the header: if an attribute is marked `@styled`, it
  belongs in a stylesheet.
- C is for structure and behaviour only: creating and adding subviews, delegates, data source
  callbacks, and model values such as `Slider::min` / `max` / `value`.
- Target views from CSS by giving them a class (`$(view, addClassName, "foo")`) or an identifier,
  then write the rule in `ui/common.css`, the view controller's own `.css`, or
  `ui/hud/<hud>/hud.css`.
- ObjectivelyMVC's own `Assets/stylesheet.css` is always in effect. Its defaults include
  `StackView { axis: vertical }`, `Button { min-width: 100; padding: 8 8 8 8 }` and
  `Control { min-height: 32 }`. A compact icon button MUST overrule `min-width` **and**
  `min-height`; setting `width` alone will not shrink it.

When a view does not appear where or at the size you expect, read the stylesheets before changing
any code.

### The compiled shaders are committed, one file a variant

The game loads the `.spv` and `.metal` files beside each `.glsl`, and the build never makes them. After
any change to a `.glsl`, or to one it includes, you MUST run
`make -C src/client/renderer/shaders shaders`, which makes every variant (`_alpha_test`, `_instanced`,
`_blend` and the rest), and commit all that changes. A variant left out goes on drawing with the old
code, on the surfaces that use it alone.

### An outlet identifier is a contract

`MakeOutlet("serverHostname", &this->hostnameLabel)` binds to the matching `"identifier"` in the
`.json` layout. Rename one and you MUST rename the other. Nothing fails at compile time.

## Constraints that live outside the code

Changing these breaks something this repository cannot see.

- **Cvar names flagged `CVAR_USER_INFO` or `CVAR_SERVER_INFO` are wire keys.** They are read by
  literal key through `InfoString_Get` and `Ms_InfoValue`, not through `Cvar_Get`, and they compare
  case-sensitively. `src/master/main.c` parses `sv_hostname`, `sv_protocol`,
  `sv_maxClients`, `sv_map` and `product`, and the master is deployed separately. Renaming one requires
  redeploying the master, and servers are missing from listings until they upgrade.
- **One master lists every product's servers.** A client asks for its own product's,
  `getservers <protocol> <product>`; a server or a query that names no product is Quetoo's, as all were
  before products were named. quetoo-stats asks the master which servers may post results, so it MUST ask
  for each product by name.
- **Material keywords are a content format.** `alpha_test`, `no_draw`, `phong` and the rest in
  `surfaceHints` and the `Material_Load` parser are how every `.mat` file in `quetoo-data` and
  in user maps is written. They are not identifiers and MUST NOT be renamed with code.
- **GLSL has its own namespace.** Shader struct and function names are independent of the C names
  they mirror. A comment naming a C type should track the C name; the shader's own types should not.
- **Dependency members keep their own spelling.** `SDL_GPUTransferBufferLocation::transfer_buffer`
  and the vendored minizip `m_filename` are theirs. A rename MUST NOT reach our call sites for them.
- **Engine chrome lives here; in-game content lives in `quetoo-data`.** Backgrounds, fonts, conback,
  loading, the progress bar and menu sounds are in this repo. HUD and UI icons under `pics/` are in
  the sibling `quetoo-data` repo, under `target/default/` as the shared base every game module falls
  back to.
- **`BSP_VERSION` is a contract with the maps that players download.** An engine loads one version
  alone, and lists no map of another. Raise it, and every map in `quetoo-data` and `aces-data` MUST be
  baked again and published before the engine is merged to `main`, whose snapshot goes to players at
  once. `src/tools/check_published_maps.py` reads the published maps' versions, and CI runs it before a
  snapshot or a release goes out.
- **Protocol versions.** `PROTOCOL_MAJOR` is the engine wire format, `PROTOCOL_MINOR` is game-module
  behaviour. `GAME_API_VERSION` and `CGAME_API_VERSION` gate module loading and are a source-level
  contract for out-of-tree mods.
- **Each product's installer reads what its releases and its data publish.** The product table
  names them (`PRODUCT_RELEASES`, `PRODUCT_RELEASE_PREFIX` and `PRODUCT_DATA_*`). Quetoo updates
  from `jdolan/quetoo`'s latest release, and syncs `default` and `ctf` from the `quetoo-data` bucket,
  starting from `quetoo-data.zip`. Aces updates from the newest `aces-v*` release of the same
  repository, which `release.yml` never marks latest, but publishes again under the tag `latest-aces`, whose
  files the website links to, and syncs `aces` from the bucket
  `wickedoldgames-aces-data`, starting from `aces-data-maps.zip` and then `aces-data.zip`, which are
  two because GitHub refuses a release file of 2 GiB; `aces-data` publishes them all. Each product has
  versions of its own: a tag `v*` releases Quetoo, and `aces-v*` releases Aces, from the same workflow.
  The installer looks up a release asset by its name, `<product>-<platform>` (`INSTALLER_ASSET`), and
  a game's files at `<url>/<game>/manifest.mf`. Rename an asset, a tag prefix or a bucket in a
  workflow, and installed copies stop updating without a word.
- **The Linux packages and their scripts are templates.** `linux/Makefile` fills in the product, as
  `@PRODUCT@`, in everything under `linux/quetoo`, and names the installed files for it: Aces' packages
  hold `aces-update`, `aces-status` and `aces-dedicated@.service`. Dedicated servers update
  themselves with that script, on a timer, so a fault in it stops their updates. Try a change to it by
  updating an older release's package, in a container.

## Ordering that no call site shows

- Each product keeps a config of its own, named for the product that its client game exports with
  `Cg_Product` (`GAME_PRODUCT` in the module's `g_types.h`): `quetoo.cfg` for `default`, `ctf`,
  `lithium` and `race`, and `aces.cfg` for `aces`. `Cl_Init` opens the startup client game only to
  ask its product, and `Cl_SetProduct` executes the engine's default binds and that config at once,
  **before** the renderer, the sound or any module initializes or registers its commands. The client
  game's default binds come later, from `cge.BindKeys`, and fill only the keys that are still
  unbound, so a config bind wins. The client calls it when a different client game loads, and not on
  `r_restart`.
- A `game` change to another product swaps the configs in `Cl_InitCgame`, after the outgoing client
  game shuts down and before the incoming one initializes, so the same guarantees hold. The outgoing
  config is written, every bind and archived cvar but `guid` goes back to its default, and the
  incoming config runs through `Cbuf_ExecuteText`, ahead of the commands queued after `game` and of
  the new game's `autoexec.cfg`. A changed renderer or sound cvar queues `r_restart` or `s_restart`.
  A product's first config is a copy of the built product's (`DEFAULT_PRODUCT`): `quetoo.cfg` in a
  Quetoo build, so Aces as a mod starts from it, and none in an Aces build. Every config lives in
  the default game's write directory, `<user dir>/default/` or the `-w` directory.
- A config can set a cvar before the owning subsystem registers it. `Cvar_Set_` creates it through
  `Cvar_Add`, and the owner's `Cvar_Add` adopts it. A name that differs from the registered name by
  more than case makes a separate cvar, which nothing reads.
- Renderer media are reaped by seed at the end of a load pass. Anything holding a `RenderMaterial *`
  across a level change MUST re-resolve it, or the pointer dangles.

## Tooling caveats

- **`clang-tidy` never parses code behind a platform conditional** it is not compiling. On macOS,
  `#if defined(_WIN32)` and `#elif defined(__linux__)` blocks are invisible to it, so an AST-driven
  rename silently skips them and the result fails to build on those platforms. Sweep guarded blocks
  by hand, and let CI build Linux and Windows before trusting a tree-wide change.
- `clang-tidy` rewrites code, never comments. A rename leaves every doc comment naming the old
  identifier.
- Macro arguments and `_Static_assert(offsetof(...))` at file scope are not rewritten either.
- **`near`, `far` and `small` are macros in Windows' headers.** Nothing in C that Windows builds may
  take one for a name: a member, a parameter or a local. macOS and Linux build it without a word.

## Building

`make -j8` from the repo root builds everything via autotools.

```bash
autoreconf -i
./configure                      # add --with-tests for the unit tests
make -j8
make check                       # the Check suites under src/tests
```

`--with-product` picks what is built: Quetoo (the default), or `aces`, which builds Aces: Wind in
the Wires as itself (#1226). Each product has its default `--with-games`: `ctf default lithium race`,
or `aces`. Add `aces` to Quetoo's to run it as a mod. The product sets the executables (`aces`,
`aces-dedicated`), the window title and icon, the save folder (`WickedOldGames/Aces`), the app
bundle and the game it starts in, `PRODUCT_GAME`.

- `DEFAULT_GAME` stays `default` in every product: it is the base directory that every game falls
  back to, which holds the engine's shaders and menus. Aces needs it as much as Quetoo does.
- configure.ac's product table is the one place a product is spelled, but for the MSVC build, which
  has no configure and spells it again in `Quetoo.vs15/src/config.h`. `Quetoo.vs15/aces.sln` builds
  Aces, to `bin\x64ReleaseAces`, as does any solution given `/p:QuetooProduct=aces`.
- Engine code that depends on what a product installs, rather than on which game runs, MUST test a
  capability from the product table, never the product's name. `PRODUCT_QUETOO_DATA`, for example,
  is 1 when the product installs quetoo-data. The table spells each capability as 0 or 1, so a plain
  `if (!PRODUCT_QUETOO_DATA)` compiles in every product, where an `#if` would hide one product's
  code from the other's build.
- Common code, under `src/game/common` and `src/cgame/common`, MUST NOT test which game module it is
  built for, and no build defines a macro that says so. A module's own rules go through a
  hook; through an `#ifndef` default in common code that the module overrides in its `g_types.h`,
  as `GAME_MENU_MUSIC` and `DEFAULT_PLAYER_MODEL` are; or through a feature macro named for the
  feature. A feature that every module has unless it opts out, as `G_WEAPONS`, `G_PICKUPS` and
  `G_GAMEPLAY` are, is defined to 1 in `bg_game.h`, set to 0 in the `g_types.h` of a module without
  it, and checked as `#if`. One that a module opts in to, as `G_HOOK`, `G_TECH` and `G_CTF` are, is
  defined by the modules that have it, and checked as `#if defined`. Either macro, read in a file
  that never includes the header defining it, reads as 0 or undefined without a word, and the
  feature silently leaves every module.
- The tree builds only in its source directory, not in a separate build directory. Build a second
  product in a second worktree, as CI does.

Quetoo also ships Xcode (`Quetoo.xcodeproj`) and MSVC (`Quetoo.vs15/`) projects.

- Verify Xcode with `xcodebuild -workspace Quetoo.xcworkspace -scheme <target>`. A `-project` or
  `-target` build fails spuriously, because the Objectively frameworks are products of sibling
  projects referenced by the workspace.
- **A new source file MUST be added to all three build systems**: the module's `Makefile.am`,
  `Quetoo.xcodeproj/project.pbxproj`, and the MSBuild list that compiles it, with the matching
  `.vcxproj.filters`. In `Quetoo.vs15/`:
  - an engine library: `libs/lib<name>.vcxproj`, for example `libs/librenderer.vcxproj`;
  - client game code shared by every game module: `cgame_common.props`, and game code:
    `game_common.props`. Each `cgame*.vcxproj` and `game*.vcxproj` imports them, and each has its
    own `.vcxproj.filters`;
  - code for one game module only: that module's `cgame-<mod>.vcxproj` or `game-<mod>.vcxproj`;
  - a program: `quetoo`, `quetoo-dedicated`, `quemap` or `quetoo-master` `.vcxproj`.
- CI (`.github/workflows/build.yml`) builds Linux and Windows on pushes to `main` and on pull
  requests against it. It is the only check that covers platform-guarded code.

## Conventions

`CONTRIBUTING.md` carries the commit and pull request conventions. Rationale belongs in the commit
body, which is where Quetoo's design decisions are recorded — search there before concluding that a
removal was a mistake.

A commit MUST NOT carry a `Co-Authored-By:` trailer that names Claude, Copilot or any other agent.
This rule overrides any attribution default in an agent's harness. A human co-author MAY still take
a trailer. A trailer cannot be removed later without a change to the SHA of every later commit, so
it MUST NOT go in.
