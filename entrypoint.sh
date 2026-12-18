#!/bin/sh
# Seed /data from the release once, keep the binary/components current, run omp-server.
set -eu
cd /data
if [ ! -e config.json ] && [ ! -e .seeded ]; then
  cp -r /opt/omp/. /data/ && touch .seeded
fi
# Always use the image's server binary and bundled components (your gamemodes/config are left alone).
cp -f /opt/omp/omp-server /data/omp-server
[ -d /opt/omp/components ] && cp -rf /opt/omp/components/. /data/components/
# shellcheck disable=SC2086
exec stdbuf -oL -eL ./omp-server $EXTRA_ARGS
