#!/bin/bash

# The container name and the host port can be overridden
NAME=${NAME:-overpass}
PORT=${PORT:-8989}

mkdir -p db

docker rm -f "$NAME" 2>/dev/null || true

docker run -d \
  -e OVERPASS_STOP_AFTER_INIT=false \
  -e OVERPASS_DIFF_URL=https://planet.openstreetmap.org/replication/minute/ \
  -e OVERPASS_UPDATE_SLEEP=60 \
  -v ./db/:/db \
  -i -t \
  --name "$NAME" \
  -p "$PORT:80" \
  wiktorn/overpass-api
