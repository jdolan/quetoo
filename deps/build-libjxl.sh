#!/bin/sh
# Builds the libjxl that the releases link, static and without its tools, and installs it to a prefix, with the
# brotli, highway and skcms that its tag names. Give configure <prefix>/lib/pkgconfig in PKG_CONFIG_PATH.
#
# usage: build-libjxl.sh PREFIX
#
# The Windows build downloads the same version: see Quetoo.vs15/GET_LIBJXL.ps1.
set -e

TAG=v0.13.0
COMMIT=5a7da83447212fe4900fc29ce97430b881caa67e

[ $# = 1 ] || { echo "usage: $0 PREFIX" >&2; exit 1; }
prefix=$1

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

git -c advice.detachedHead=false clone --depth 1 --branch "$TAG" https://github.com/libjxl/libjxl.git "$work/libjxl"
[ "$(git -C "$work/libjxl" rev-parse HEAD)" = "$COMMIT" ] || { echo "libjxl's $TAG is not $COMMIT" >&2; exit 1; }
git -C "$work/libjxl" submodule update --init --depth 1 third_party/brotli third_party/highway third_party/skcms

cmake -S "$work/libjxl" -B "$work/build" \
	-DCMAKE_BUILD_TYPE=Release \
	-DCMAKE_INSTALL_PREFIX="$prefix" \
	-DCMAKE_INSTALL_LIBDIR=lib \
	-DCMAKE_POSITION_INDEPENDENT_CODE=ON \
	-DBUILD_SHARED_LIBS=OFF \
	-DBUILD_TESTING=OFF \
	-DJPEGXL_ENABLE_BENCHMARK=OFF \
	-DJPEGXL_ENABLE_DOXYGEN=OFF \
	-DJPEGXL_ENABLE_EXAMPLES=OFF \
	-DJPEGXL_ENABLE_JNI=OFF \
	-DJPEGXL_ENABLE_MANPAGES=OFF \
	-DJPEGXL_ENABLE_OPENEXR=OFF \
	-DJPEGXL_ENABLE_SJPEG=OFF \
	-DJPEGXL_ENABLE_SKCMS=ON \
	-DJPEGXL_ENABLE_TOOLS=OFF
cmake --build "$work/build" -j"$(getconf _NPROCESSORS_ONLN)"

sudo=
mkdir -p "$prefix" 2>/dev/null && [ -w "$prefix" ] && [ -w "$prefix/lib" -o ! -e "$prefix/lib" ] || sudo=sudo
$sudo cmake --install "$work/build"
