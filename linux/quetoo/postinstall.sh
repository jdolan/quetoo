#!/bin/sh
# Post-install: create the @PRODUCT@ system user and reload systemd.
useradd --system \
  --home-dir /var/lib/@PRODUCT@ \
  --create-home \
  --shell /usr/sbin/nologin \
  @PRODUCT@ 2>/dev/null || true

systemctl daemon-reload 2>/dev/null || true
