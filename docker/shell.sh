#!/bin/bash
if ! docker ps --format '{{.Names}}' | grep -qx mcr2-challenges; then
  echo "mcr2-challenges container isn't running. Run ./docker/run.sh first" >&2
  exit 1
fi
docker exec -it mcr2-challenges bash
