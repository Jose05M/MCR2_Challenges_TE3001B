#!/bin/bash
# Bridge micro-ROS between ESP32 and ROS 2.
# Run: .docker/agent.sh [/dev/ttyUSB0] 
DEV="${1:-/dev/ttyUSB0}"
if [ ! -e "$DEV" ]; then
  echo "$DEV is not available. Is the ESP32 connected?" >&2
  exit 1
fi
docker run -it --rm \
  --name micro-ros-agent \
  --network host \
  -e ROS_DOMAIN_ID="${ROS_DOMAIN_ID:-0}" \
  --device "$DEV" \
  microros/micro-ros-agent:humble serial --dev "$DEV"
