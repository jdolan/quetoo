#!/bin/bash
# See linux/docker/README.md for usage.
set -e

export PRODUCT="${PRODUCT:-quetoo}"
export PKG_CONFIG_PATH="/usr/local/lib/pkgconfig:${PKG_CONFIG_PATH}"

# Pre-place the cached linuxdeploy where the Makefile expects it.
ARCH=$(uname -m)
mkdir -p /src/linux/target
cp /usr/local/bin/linuxdeploy-${ARCH}.AppImage /src/linux/target/linuxdeploy-${ARCH}.AppImage

cd /src/linux
make configure
make compile
make deb rpm

if [[ -d /out ]]; then
  cp target/${PRODUCT}-*.deb target/${PRODUCT}-*.rpm /out/
  echo ""
  echo "Packages written to /out/:"
  ls -lh /out/${PRODUCT}-*.deb /out/${PRODUCT}-*.rpm
fi
