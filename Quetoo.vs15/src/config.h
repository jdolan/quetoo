#define _USE_MATH_DEFINES

#if defined(__clang__)
  #define stat _stat64
  #define unlink _unlink
  #define S_IFDIR _S_IFDIR

  #define isascii __isascii
  #define itoa _itoa
  #define getpid _getpid
  #define strdup _strdup
  #define stricmp _stricmp
#endif

#ifdef _WIN64
  typedef signed __int64 ssize_t;
#else
  typedef signed int     ssize_t;
#endif

#ifndef S_ISDIR
  #define S_ISDIR(m) (((m) & S_IFDIR) == S_IFDIR)
#endif

#ifdef _WIN64
  typedef signed __int64 ssize_t;
#else
  typedef signed int     ssize_t;
#endif

#define _WINSOCKAPI_

/* Set to the canonical name of the target machine
 */
#define _strngf(s) #s
#define _strngfx(s) _strngf(s)

#if defined(__clang__)
  #define BUILD_MACHINE "MSVC "  _strngfx(_MSC_VER) " using Clang " __clang_version__
#elif defined(_MSC_VER)
  #define BUILD_MACHINE "MSVC " _strngfx(_MSC_VER)
#endif

#if defined(_WIN64)
  #define BUILD_HOST "Win64 " BUILD_MACHINE
  #define BUILD "x86_64-pc-windows"
#elif defined(_WIN32)
  #define BUILD_HOST "Win32 " BUILD_MACHINE
  #define BUILD "i686-pc-windows"
#else
  #define BUILD_HOST "Windows " BUILD_MACHINE
  #define BUILD "unknown-pc-windows"
#endif

/* Define to the sub-directory where libtool stores uninstalled libraries. */
#define LT_OBJDIR ".libs/"

/* Name of package */
#define PACKAGE "quetoo"

/* Define to the address where bug reports for this package should be sent. */
#define PACKAGE_BUGREPORT "me@paril.ca"

/* Define to the full name of this package. */
#define PACKAGE_NAME "quetoo"

/* Define to the full name and version of this package. */
#define PACKAGE_STRING "quetoo 0.1.0"

/* Define to the one symbol short name of this package. */
#define PACKAGE_TARNAME "quetoo"

/* Define to the home page for this package. */
#define PACKAGE_URL ""

/* Define to the version of this package. */
#define PACKAGE_VERSION "-1"

/* The product, as configure.ac's product table spells it: Quetoo, unless the
 * configuration defines PRODUCT_ACES, as the Aces configurations do. */
#if defined(PRODUCT_ACES)
  #define PRODUCT "aces"
  #define PRODUCT_NAME "Aces: Wind in the Wires"
  #define PRODUCT_SHORT_NAME "Aces"
  #define PRODUCT_DESCRIPTION "Free, open-source First World War air combat"
  #define PRODUCT_GAME "aces"
  /* Aces is released from the same repository, by tags of its own: aces-v0.1.0 */
  #define PRODUCT_RELEASES "jdolan/quetoo"
  #define PRODUCT_RELEASE_PREFIX "aces-"
  /* The S3 bucket wickedoldgames-aces-data, to which aces-data publishes its target/ */
  #define PRODUCT_DATA_URL "https://wickedoldgames-aces-data.s3.amazonaws.com"
  #define PRODUCT_DATA_REPO "jdolan/aces-data"
  #define PRODUCT_DATA_ARCHIVES "aces-data-maps.zip", "aces-data.zip"
  #define PRODUCT_DATA_GAMES "aces"
  #define PRODUCT_QUETOO_DATA 0
#else
  #define PRODUCT "quetoo"
  #define PRODUCT_NAME "Quetoo"
  #define PRODUCT_SHORT_NAME "Quetoo"
  #define PRODUCT_DESCRIPTION "Free, open-source arena first-person shooter"
  #define PRODUCT_GAME "default"
  #define PRODUCT_RELEASES "jdolan/quetoo"
  #define PRODUCT_RELEASE_PREFIX ""
  #define PRODUCT_DATA_URL "https://quetoo-data.s3.amazonaws.com"
  #define PRODUCT_DATA_REPO "jdolan/quetoo-data"
  #define PRODUCT_DATA_ARCHIVES "quetoo-data.zip"
  #define PRODUCT_DATA_GAMES "default", "ctf"
  #define PRODUCT_QUETOO_DATA 1
#endif

/* Define to path containing the game data.
 */
#define PKGDATADIR "/share"

/* Define to path containing the shared modules.
 */
#define BINDIR "/bin"

/* Define to path containing the shared modules.
 */
#define PKGLIBDIR "/lib"

/* Define to 1 if you have the ANSI C header files. */
#define STDC_HEADERS 1

/* Monotonic build number, used by the installer */
#ifndef BUILD_NUMBER
#define BUILD_NUMBER "-1"
#endif

/* Human-readable release version */
#ifndef VERSION
#define VERSION "-1"
#endif

#undef HAVE_UNISTD_H

#define REVISION "unversioned"

#ifndef QUETOO_WINMAIN
#define main quetoo_main
#endif

int quetoo_main(int argc, char **argv);
