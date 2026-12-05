#!/bin/bash

# The container name, the host port and the database directory can be overridden
NAME=${NAME:-overpass}
PORT=${PORT:-8989}
DB=${DB:-db}

mkdir -p "$DB"

docker rm -f "$NAME" 2>/dev/null || true

docker run -d \
  -e OVERPASS_STOP_AFTER_INIT=false \
  -e OVERPASS_DIFF_URL=https://planet.openstreetmap.org/replication/minute/ \
  -e OVERPASS_UPDATE_SLEEP=60 \
  -v "$(realpath "$DB"):/db" \
  -i -t \
  --name "$NAME" \
  -p "$PORT:80" \
  wiktorn/overpass-api
