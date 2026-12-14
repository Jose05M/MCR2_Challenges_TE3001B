#!/bin/bash
WS="$(cd "$(dirname "$0")/.." && pwd)"
xhost +local:docker >/dev/null 2>&1 || true

docker run -it --rm \
  --name mcr2-challenges \
  --network host \
  -e DISPLAY="$DISPLAY" \
  -e ROS_DOMAIN_ID="${ROS_DOMAIN_ID:-0}" \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v "$WS":/workspace \
  mi-ros2
