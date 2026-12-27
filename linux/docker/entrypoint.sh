#!/bin/bash
# Docker entrypoint for the dedicated server of $PRODUCT, which the image sets: quetoo or aces.
# Reads /etc/$PRODUCT-dedicated/<instance>.cfg and passes each non-blank,
# non-comment line as a +command argument to the binary.
# On bare-metal installs the systemd unit calls <product>-dedicated-start instead.

INSTANCE="${1:-default}"
CFG="/etc/${PRODUCT}-dedicated/${INSTANCE}.cfg"
BINARY="/usr/lib/${PRODUCT}/bin/${PRODUCT}-dedicated"

OPTS=()
if [ -f "${CFG}" ]; then
  while IFS= read -r line || [ -n "${line}" ]; do
    line="${line%%//*}"
    line="${line#"${line%%[![:space:]]*}"}"
    line="${line%"${line##*[![:space:]]}"}"
    [ -z "${line}" ] && continue
    eval "OPTS+=(+${line})"
  done < "${CFG}"
fi

exec "${BINARY}" "${OPTS[@]}"
