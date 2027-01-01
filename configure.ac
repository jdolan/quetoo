AC_PREREQ([2.69])

AC_INIT([quetoo], [-1], [jay@jaydolan.com])
AC_USE_SYSTEM_EXTENSIONS

AC_CONFIG_HEADERS(config.h)
AC_CONFIG_MACRO_DIR(m4)
AC_CONFIG_SRCDIR(src/quetoo.h)

AC_CANONICAL_HOST

AM_INIT_AUTOMAKE([foreign subdir-objects])
AM_SILENT_RULES([yes])


dnl ---------------
dnl Check for tools
dnl ---------------

AC_PROG_CC
AC_PROG_CXX
AC_PROG_OBJC
# libtool 2.5+ dropped the ObjC tag; set OBJC=$CC so libtool infers the CC
# tag for Objective-C files (.m), which clang/gcc handles via file extension.
OBJC="$CC"
LT_INIT

dnl --------------------
dnl Check for pkg-config
dnl --------------------

PKG_PROG_PKG_CONFIG

dnl ---------------
dnl Check host type
dnl ---------------

HOST_NAME=""
HOST_CFLAGS=""
HOST_LDFLAGS=""
HOST_LIBS=""
HOST_PROFILE_CFLAGS=""
HOST_PROFILE_LIBS=""
HOST_SO_CFLAGS=""
DEFAULT_PREFIX="/usr/local"

AC_MSG_CHECKING([host type])
case "$host" in
	*-apple-*)
		AC_MSG_RESULT(apple)

		HOST_NAME="APPLE"
		host_cpu="arm64"
		host_os="darwin"

		dnl openal-soft is keg-only in Homebrew (to avoid clobbering macOS's
		dnl built-in OpenAL framework), so its .pc file lives under
		dnl opt/openal-soft rather than anywhere pkg-config searches by
		dnl default. Everything else we depend on (sdl3, physfs, ncurses,
		dnl etc.) is discoverable via pkg-config's own default search path.
		dnl Homebrew's prefix differs between Apple Silicon (/opt/homebrew)
		dnl and Intel (/usr/local), so check both.
		if test -d "/opt/homebrew/opt/openal-soft/lib/pkgconfig"; then
			export PKG_CONFIG_PATH="${PKG_CONFIG_PATH}:/opt/homebrew/opt/openal-soft/lib/pkgconfig"
		elif test -d "/usr/local/opt/openal-soft/lib/pkgconfig"; then
			export PKG_CONFIG_PATH="${PKG_CONFIG_PATH}:/usr/local/opt/openal-soft/lib/pkgconfig"
		fi

		dnl Some dependencies (e.g. a manually built SDL3 family, as
		dnl opposed to a Homebrew bottle) install their shared libraries
		dnl with an @rpath-relative install name and no absolute-path
		dnl fixup. Without an LC_RPATH entry in the consuming binary,
		dnl dyld cannot resolve those libraries at runtime, even though
		dnl they're perfectly discoverable at link time via pkg-config.
		dnl Embed rpaths for both common prefixes so this works
		dnl regardless of which SDL3 (or other) build pkg-config finds.
		HOST_LDFLAGS="-headerpad_max_install_names -Wl,-rpath,/usr/local/lib -Wl,-rpath,/opt/homebrew/lib"
		HOST_LIBS="-ldl -rdynamic"
		HOST_SO_CFLAGS="-fPIC -DPIC"
		;;
	*bsd*)
		AC_MSG_RESULT(bsd)
		HOST_NAME="BSD"
		HOST_SO_CFLAGS="-fPIC -DPIC"
		;;
	*)
		AC_MSG_RESULT(linux)
		HOST_NAME="LINUX"
		HOST_LIBS="-ldl -lm -rdynamic"
		HOST_SO_CFLAGS="-fPIC -DPIC"
		;;
esac

BUILD="${host_cpu}-${host_vendor}-${host_os}"
AC_DEFINE_UNQUOTED(BUILD, "${BUILD}", [The canonical name of the build])

AC_ARG_WITH([build-number],
  [AS_HELP_STRING([--with-build-number=N], [monotonic build number; -1 disables the installer (default: -1)])],
  [BUILD_NUMBER=$withval],
  [BUILD_NUMBER=$PACKAGE_VERSION])
AC_DEFINE_UNQUOTED(BUILD_NUMBER, "${BUILD_NUMBER}", [The monotonic build number, used by the installer])

AC_ARG_WITH([version],
  [AS_HELP_STRING([--with-version=X.Y.Z], [semantic version, e.g. the git tag (default: `git describe` of the product's own tags)])],
  [VERSION=$withval],
  [VERSION=""])

AC_SUBST(ARCH)
AC_SUBST(HOST)
AC_SUBST(HOST_NAME)
AC_SUBST(HOST_CFLAGS)
AC_SUBST(HOST_LIBS)
AC_SUBST(HOST_PROFILE_CFLAGS)
AC_SUBST(HOST_PROFILE_LIBS)

CFLAGS="-pipe $CFLAGS $HOST_CFLAGS"
AC_SUBST(CFLAGS)

SO_CFLAGS="$SO_CFLAGS $HOST_SO_CFLAGS"
AC_SUBST(SO_CFLAGS)

LDFLAGS="$LDFLAGS $HOST_LDFLAGS"
AC_SUBST(LDFLAGS)

CPPFLAGS="$CFLAGS $CPPFLAGS"
AC_SUBST(CPPFLAGS)

AM_CONDITIONAL([APPLE], [test "x$HOST_NAME" = "xAPPLE"])
AM_CONDITIONAL([BSD], [test "x$HOST_NAME" = "xBSD"])
AM_CONDITIONAL([LINUX], [test "x$HOST_NAME" = "xLINUX"])

dnl -----------------
dnl Check for curses
dnl -----------------

PKG_CHECK_MODULES([CURSES], [ncurses >= 5.0],, [
	AC_CHECK_HEADER(curses.h,
		CURSES_LIBS="-lpdcurses",
		[AC_MSG_ERROR([Could not find curses.h, please install curses])]
	)
])

dnl --------------------------
dnl Check for SDL3, SDL3_image
dnl --------------------------

PKG_CHECK_MODULES([SDL3], [sdl3 >= 3.4.12 sdl3-image sdl3-ttf])

dnl Homebrew's sdl3.pc carries its own -Wl,-rpath for the Homebrew prefix,
dnl which HOST_LDFLAGS already embeds on macOS; drop it to keep ld quiet.
case "$host" in
	*darwin*)
		SDL3_LIBS=`echo "$SDL3_LIBS" | sed 's|-Wl,-rpath,/opt/homebrew/lib||;s|-Wl,-rpath,/usr/local/lib||'`
		;;
esac

dnl ----------------
dnl Check for libjxl
dnl ----------------
dnl The engine decodes JPEG-XL itself, so that SDL3_image need not be built with it. Releases link a
dnl static libjxl, which needs the private libraries that its .pc files name.

AC_ARG_WITH(jxl,
	AS_HELP_STRING([--without-jxl],
		[build without JPEG-XL: textures in that format will not load]
	),
	[],
	[with_jxl=yes]
)

if test "x$with_jxl" != "xno"; then
	PKG_CHECK_MODULES_STATIC([JXL], [libjxl >= 0.7 libjxl_threads >= 0.7], [], [
		AC_MSG_ERROR([Could not find libjxl >= 0.7, which JPEG-XL textures need. Install it, or configure --without-jxl])
	])
	AC_DEFINE([HAVE_JXL], [1], [Define to 1 to decode JPEG-XL images with libjxl])
else
	AC_MSG_WARN([Building without JPEG-XL: textures in that format will not load])
fi

AC_SUBST([JXL_CFLAGS])
AC_SUBST([JXL_LIBS])

dnl --------------------
dnl Check for libsndfile
dnl --------------------

PKG_CHECK_MODULES([SNDFILE], [sndfile])

dnl ------------------------
dnl Check for Objectively
dnl ------------------------

PKG_CHECK_MODULES([OBJECTIVELY], [Objectively >= 2.5.2])

dnl ------------------------
dnl Check for ObjectivelyGPU
dnl ------------------------

PKG_CHECK_MODULES([OBJECTIVELYGPU], [ObjectivelyGPU >= 2.4.0])

dnl ------------------------
dnl Check for ObjectivelyMVC
dnl ------------------------

PKG_CHECK_MODULES([OBJECTIVELYMVC], [ObjectivelyMVC >= 2.8.0])

dnl ------------------------------------------------
dnl Check for offline shader cross-compilation tools
dnl ------------------------------------------------
dnl glslc (shaderc) compiles GLSL to SPIR-V; shadercross (SDL_shadercross)
dnl cross-compiles SPIR-V to MSL/DXIL. Only needed to regenerate the versioned
dnl shader blobs via 'make shaders'; normal builds use the committed blobs.
AC_CHECK_PROG([GLSLC], [glslc], [glslc])
AC_CHECK_PROG([SHADERCROSS], [shadercross], [shadercross])

dnl ----------------
dnl Check for OpenAL
dnl ----------------
PKG_CHECK_MODULES([OPENAL], [openal >= 1.20])

dnl --------------
dnl Check for Opus
dnl --------------
PKG_CHECK_MODULES([OPUS], [opus >= 1.3])

dnl -------------------
dnl Check for PhysicsFS
dnl -------------------

PKG_CHECK_MODULES([PHYSFS], [physfs])
dnl PhysicsFS itself links zlib but its .pc doesn't declare the dependency.
PHYSFS_LIBS="$PHYSFS_LIBS -lz"

dnl -------------------------------
dnl Check for execinfo.h (optional)
dnl -------------------------------

AC_CHECK_HEADER(execinfo.h,
	AC_DEFINE(HAVE_EXECINFO, 1,
		[Define to 1 if you have the <execinfo.h> header file.]
	),
)

dnl ----------------------------
dnl Check which product to build
dnl ----------------------------
dnl The product is what the player installs and runs: its name, window title,
dnl icon, executables, app bundle, save folder, the game it starts in, and the
dnl game modules it builds by default. Every product is built from the same
dnl engine; only this identity differs. The MSVC build has no configure, and
dnl spells the same identity in Quetoo.vs15/src/config.h.
dnl
dnl The Linux packages, which linux/Makefile builds, also take:
dnl
dnl   PRODUCT_URL             its website
dnl   PRODUCT_APP_ID          the ID that it has in Linux software centers, which names its metainfo
dnl
dnl The product also names where its installer finds it (#1226):
dnl
dnl   PRODUCT_RELEASES        the GitHub repository whose releases carry its builds
dnl   PRODUCT_RELEASE_PREFIX  what its release tags begin with, before v<version>. Empty takes
dnl                           the repository's latest release; any other lists the releases and
dnl                           takes the newest whose tag begins with it
dnl   PRODUCT_DATA_URL        where its game data is published, file by file, as <url>/<game>/
dnl   PRODUCT_DATA_REPO       the GitHub repository whose latest release carries its data archives
dnl   PRODUCT_DATA_ARCHIVES   those archives, which a fresh installation unpacks in this order. GitHub
dnl                           holds each file of a release to 2 GiB. The one that holds manifest.mf
dnl                           MUST be last: with a manifest the installer takes the data as whole
dnl   PRODUCT_DATA_GAMES      the game directories whose data it syncs, the archives' first

AC_MSG_CHECKING(which product to build)

PRODUCT="quetoo"

AC_ARG_WITH(product,
	AS_HELP_STRING([--with-product=quetoo|aces],
		[build the named product (default: quetoo)]
	)
)

if test "x${with_product}" != x; then
	PRODUCT="${with_product}"
fi

case "$PRODUCT" in
	quetoo)
		PRODUCT_NAME="Quetoo"
		PRODUCT_SHORT_NAME="Quetoo"
		PRODUCT_DESCRIPTION="Free, open-source arena first-person shooter"
		PRODUCT_URL="https://wickedoldgames.com/quetoo"
		PRODUCT_BUNDLE_ID="org.quetoo.quetoo"
		PRODUCT_APP_ID="org.quetoo.Quetoo"
		PRODUCT_GAME="default"
		PRODUCT_GAMES="ctf default lithium race"
		PRODUCT_RELEASES="jdolan/quetoo"
		PRODUCT_RELEASE_PREFIX=""
		PRODUCT_DATA_URL="https://quetoo-data.s3.amazonaws.com"
		PRODUCT_DATA_REPO="jdolan/quetoo-data"
		PRODUCT_DATA_ARCHIVES="quetoo-data.zip"
		PRODUCT_DATA_GAMES="default ctf"
		PRODUCT_QUETOO_DATA=1
		;;
	aces)
		PRODUCT_NAME="Aces: Wind in the Wires"
		PRODUCT_SHORT_NAME="Aces"
		PRODUCT_DESCRIPTION="Free, open-source First World War air combat"
		PRODUCT_URL="https://wickedoldgames.com/aces"
		PRODUCT_BUNDLE_ID="com.wickedoldgames.aces"
		PRODUCT_APP_ID="com.wickedoldgames.Aces"
		PRODUCT_GAME="aces"
		PRODUCT_GAMES="aces"
		dnl Aces is released from the same repository, by tags of its own: aces-v0.1.0
		PRODUCT_RELEASES="jdolan/quetoo"
		PRODUCT_RELEASE_PREFIX="aces-"
		dnl The S3 bucket wickedoldgames-aces-data, to which aces-data publishes its target/
		PRODUCT_DATA_URL="https://wickedoldgames-aces-data.s3.amazonaws.com"
		PRODUCT_DATA_REPO="jdolan/aces-data"
		PRODUCT_DATA_ARCHIVES="aces-data-maps.zip aces-data.zip"
		PRODUCT_DATA_GAMES="aces"
		dnl aces-data stands alone: an Aces installation has none of quetoo-data's default or ctf
		PRODUCT_QUETOO_DATA=0
		;;
	*)
		AC_MSG_ERROR([Unknown product $PRODUCT: expected quetoo or aces])
		;;
esac

AC_MSG_RESULT($PRODUCT_NAME)

AC_DEFINE_UNQUOTED(PRODUCT, "${PRODUCT}",
	[The product in file names: its executable, config, log, icon and URL scheme]
)
AC_DEFINE_UNQUOTED(PRODUCT_NAME, "${PRODUCT_NAME}",
	[The product's full name, which its window bears]
)
AC_DEFINE_UNQUOTED(PRODUCT_SHORT_NAME, "${PRODUCT_SHORT_NAME}",
	[The product's short name: its app bundle, its save folder, and its version string]
)
AC_DEFINE_UNQUOTED(PRODUCT_DESCRIPTION, "${PRODUCT_DESCRIPTION}",
	[The product in one line, for the desktop entry]
)
AC_DEFINE_UNQUOTED(PRODUCT_GAME, "${PRODUCT_GAME}",
	[The game that the product starts in, unless +game names another]
)
AC_DEFINE_UNQUOTED(PRODUCT_RELEASES, "${PRODUCT_RELEASES}",
	[The GitHub repository whose releases carry the product's builds]
)
AC_DEFINE_UNQUOTED(PRODUCT_RELEASE_PREFIX, "${PRODUCT_RELEASE_PREFIX}",
	[What the product's release tags begin with, before v<version>; empty for the latest release]
)
AC_DEFINE_UNQUOTED(PRODUCT_DATA_URL, "${PRODUCT_DATA_URL}",
	[Where the product's game data is published, file by file, as <url>/<game>/]
)
AC_DEFINE_UNQUOTED(PRODUCT_DATA_REPO, "${PRODUCT_DATA_REPO}",
	[The GitHub repository whose latest release carries the product's data archives]
)
PRODUCT_DATA_ARCHIVES_LIST=`echo "${PRODUCT_DATA_ARCHIVES}" | sed -e 's/[[^ ]][[^ ]]*/"&"/g' -e 's/  */, /g'`
AC_DEFINE_UNQUOTED(PRODUCT_DATA_ARCHIVES, ${PRODUCT_DATA_ARCHIVES_LIST},
	[The archives of the product's game data, which a fresh installation starts from, as a list of strings]
)
PRODUCT_DATA_GAMES_LIST=`echo "${PRODUCT_DATA_GAMES}" | sed -e 's/[[^ ]][[^ ]]*/"&"/g' -e 's/  */, /g'`
AC_DEFINE_UNQUOTED(PRODUCT_DATA_GAMES, ${PRODUCT_DATA_GAMES_LIST},
	[The game directories whose data the installer syncs, the archives' first, as a list of strings]
)
AC_DEFINE_UNQUOTED(PRODUCT_QUETOO_DATA, ${PRODUCT_QUETOO_DATA},
	[1 when the product installs quetoo-data, whose shared content, such as the players' footsteps,
	 the engine may then look for; 0 when it does not, so that the engine skips that content]
)

AC_SUBST(PRODUCT)
AC_SUBST(PRODUCT_NAME)
AC_SUBST(PRODUCT_SHORT_NAME)
AC_SUBST(PRODUCT_DESCRIPTION)
AC_SUBST(PRODUCT_URL)
AC_SUBST(PRODUCT_APP_ID)
AC_SUBST(PRODUCT_BUNDLE_ID)
AC_SUBST(PRODUCT_GAME)
AC_SUBST(PRODUCT_RELEASES)
AC_SUBST(PRODUCT_RELEASE_PREFIX)
AC_SUBST(PRODUCT_DATA_REPO)

AM_CONDITIONAL([PRODUCT_ACES], [test "x$PRODUCT" = "xaces"])

dnl A build that is not a release is named by `git describe`, from the product's own last tag. Both
dnl products' tags are in the history of main and aces, and the nearer may be the other product's,
dnl which the installer cannot compare with this product's releases
if test -z "$VERSION"; then
	VERSION=`git describe --tags --always --match "${PRODUCT_RELEASE_PREFIX}v[[0-9]]*" 2>/dev/null || echo $PACKAGE_VERSION`
fi
AC_DEFINE_UNQUOTED(VERSION, "${VERSION}", [The semantic version])

dnl ---------------------------------
dnl Check which game modules to build
dnl ---------------------------------
dnl The product's own games by default. A Quetoo build may add aces to run it
dnl as a mod: --with-games='aces ctf default lithium race'.

AC_MSG_CHECKING(which game modules to build)

GAME_MODULES="${PRODUCT_GAMES}"

AC_ARG_WITH(games,
	AS_HELP_STRING([--with-games='default ...'],
		[build specified game modules (default: the product's)]
	)
)

if test "x${with_games}" != x; then
    GAME_MODULES="${with_games}"
fi

AC_SUBST(GAME_MODULES)
AC_MSG_RESULT($GAME_MODULES)

case " $GAME_MODULES " in
	*" $PRODUCT_GAME "*)
		;;
	*)
		AC_MSG_WARN([$PRODUCT_NAME starts in $PRODUCT_GAME, which is not among the game modules])
		;;
esac

dnl ---------------------------------
dnl Check whether to build unit tests
dnl ---------------------------------

BUILD_TESTS=no

AC_ARG_WITH(tests,
	AS_HELP_STRING([--with-tests],
		[build unit tests]
	)
)

AC_MSG_CHECKING(whether to build unit tests)

if test "x${with_tests}" = xyes; then
	BUILD_TESTS=yes
	PKG_CHECK_MODULES([CHECK], [check >= 0.9.4])
fi
AC_MSG_RESULT($BUILD_TESTS)

AM_CONDITIONAL(BUILD_TESTS, test "x$BUILD_TESTS" = xyes)

dnl -----------------
dnl Compiler warnings
dnl -----------------

AC_MSG_CHECKING(whether to abort on compiler warnings)

WARN_CFLAGS="-Wall -Wextra -Wno-unused-parameter -Wno-unknown-pragmas -Wno-format-truncation"

AC_ARG_ENABLE(warn,
	AS_HELP_STRING(
		[--enable-warn], [abort on compiler warnings]
	),
	AC_MSG_RESULT(yes)
	WARN_CFLAGS="-Werror $WARN_CFLAGS",
	AC_MSG_RESULT(no)
)
AC_SUBST(WARN_CFLAGS)

dnl ----------------------
dnl Compiler optimizations
dnl ----------------------

AC_MSG_CHECKING(whether to enable compiler optimizations)

OPT_CFLAGS=""

AC_ARG_ENABLE(optimizations,
	AS_HELP_STRING(
		[--enable-optimizations=none|default|expensive], [enable compiler optimizations]
	),
	AC_MSG_RESULT($enable_optimizations)
	if test "x${enable_optimizations}" = xnone; then
		OPT_CFLAGS="-O0 $OPT_CFLAGS"
	elif test "x${enable_optimizations}" = xexpensive; then
		OPT_CFLAGS="-O3 $OPT_CFLAGS"
	else
		OPT_CFLAGS="-O2 $OPT_CFLAGS"
	fi,
	AC_MSG_RESULT(no)
)
AC_SUBST(OPT_CFLAGS)

dnl ---------------------
dnl Debugging information
dnl ---------------------

AC_MSG_CHECKING(whether to include debugging information)

DEBUG_CFLAGS="-g"

AC_ARG_ENABLE(debug,
	AS_HELP_STRING(
		[--disable-debug], [omit debugging information]
	),
	AC_MSG_RESULT(no)
	DEBUG_CFLAGS="",
	AC_MSG_RESULT(yes)
)
AC_SUBST(DEBUG_CFLAGS)

dnl ---------------------
dnl Profiling information
dnl ---------------------

AC_MSG_CHECKING(whether to include profiling information)

PROFILE_CFLAGS=""
PROFILE_LIBS=""

AC_ARG_ENABLE(profile,
	AS_HELP_STRING(
		[--enable-profile], [include profiling information]
	),
	AC_MSG_RESULT(yes)
	PROFILE_CFLAGS="-pg $HOST_PROFILE_CFLAGS"
	PROFILE_LIBS="$HOST_PROFILE_LIBS",
	AC_MSG_RESULT(no)
)
AC_SUBST(PROFILE_CFLAGS)
AC_SUBST(PROFILE_LIBS)

dnl ----------------------------------------
dnl Consolidate our core flags and libraries
dnl ----------------------------------------

BASE_CFLAGS=$(echo $CFLAGS $OPT_CFLAGS $DEBUG_CFLAGS $PROFILE_CFLAGS $WARN_CFLAGS)
BASE_LIBS=$(echo $HOST_LIBS $PROFILE_LIBS $WARN_LIBS)
BASE_LDFLAGS=$(echo $LDFLAGS)

AC_SUBST(BASE_CFLAGS)
AC_SUBST(BASE_LIBS)
AC_SUBST(BASE_LDFLAGS)

dnl ----------------------
dnl Fill in path variables
dnl ----------------------
test "$prefix" = "NONE" && prefix=$DEFAULT_PREFIX
test "$exec_prefix" = "NONE" && exec_prefix=$prefix

if test "x${prefix}" = "x/"; then
	eval BINDIR="/bin"
	eval PKGLIBDIR="/lib/$PACKAGE"
	eval PKGDATADIR="/share/$PACKAGE"
else
	eval BINDIR="$prefix/bin"
	eval PKGLIBDIR="$prefix/lib/$PACKAGE"
	eval PKGDATADIR="$prefix/share/$PACKAGE"
fi

AC_DEFINE_UNQUOTED(BINDIR, "$BINDIR",
	[Define to path containing game binaries.]
)
AC_SUBST(BINDIR)

AC_DEFINE_UNQUOTED(PKGLIBDIR, "$PKGLIBDIR",
	[Define to path containing the shared modules.]
)
AC_SUBST(PKGLIBDIR)

AC_DEFINE_UNQUOTED(PKGDATADIR, "$PKGDATADIR",
	[Define to path containing the game data.]
)
AC_SUBST(PKGDATADIR)

AM_CONDITIONAL(BUILD_CLIENT, test "x$BUILD_CLIENT" = xyes)
AM_CONDITIONAL(BUILD_MASTER, test "x$BUILD_MASTER" = xyes)

dnl -----------------------------------------------------------
dnl Configuraton tests complete -- provide a summary of results
dnl -----------------------------------------------------------

AC_CONFIG_FILES([
	Makefile
	product.mk
	apple/Info.plist
	deps/Makefile
	licenses/Makefile
	deps/discord-rpc/Makefile
	deps/discord-rpc/include/Makefile
	deps/discord-rpc/src/Makefile
	deps/minizip/Makefile
	deps/rapidjson/Makefile
	deps/rapidjson/rapidjson/Makefile
	deps/rapidjson/rapidjson/error/Makefile
	deps/rapidjson/rapidjson/internal/Makefile
	deps/rapidjson/rapidjson/msinttypes/Makefile
	src/Makefile
	src/collision/Makefile
	src/cgame/Makefile
	src/cgame/aces/Makefile
	src/cgame/default/Makefile
	src/cgame/ctf/Makefile
	src/cgame/lithium/Makefile
	src/cgame/race/Makefile
	src/client/Makefile
	src/client/renderer/Makefile
	src/client/renderer/shaders/Makefile
	src/client/sound/Makefile
	src/client/ui/Makefile
	src/common/Makefile
	src/game/Makefile
	src/game/aces/Makefile
	src/game/default/Makefile
	src/game/ctf/Makefile
	src/game/lithium/Makefile
	src/game/race/Makefile
	src/main/Makefile
	src/master/Makefile
	src/net/Makefile
	src/quemap/Makefile
	src/server/Makefile
	src/shared/Makefile
	src/tests/Makefile
	src/tools/Makefile
])

AC_OUTPUT

AC_MSG_RESULT([
Automatic configuration OK.

  Configuration summary:
    Product: ........... $PRODUCT_NAME ($PRODUCT)
    Version: ........... $VERSION
    Build number: ...... $BUILD_NUMBER
    Build: ............. $BUILD
    Compiler: .......... $CC
    C flags: ........... $BASE_CFLAGS
    Libraries: ......... $BASE_LIBS
    Linking: ........... $BASE_LDFLAGS

    Game modules: ...... $GAME_MODULES
    Unit tests: ........ $BUILD_TESTS

  Installer:
    Releases: .......... $PRODUCT_RELEASES, tagged ${PRODUCT_RELEASE_PREFIX}v<version>
    Game data: ......... $PRODUCT_DATA_GAMES, from $PRODUCT_DATA_URL
    Data archives: ..... $PRODUCT_DATA_ARCHIVES, from $PRODUCT_DATA_REPO

  Installation directories:
    Program: ........... $BINDIR
    Libraries: ......... $PKGLIBDIR
    Data: .............. $PKGDATADIR

Type 'make' to build $PRODUCT_SHORT_NAME. Type 'make install' to install it.
])
