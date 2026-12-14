#!/bin/bash
# Bridge micro-ROS between ESP32 and ROS 2.
# Run: ./docker/agent.sh [serial [DEVICE] | wifi [PORT] | help]

usage() {
  echo "Usage:"
  echo "  ./docker/agent.sh                    serial on /dev/ttyUSB0 (default)"
  echo "  ./docker/agent.sh serial [DEVICE]    serial on DEVICE (e.g. /dev/ttyACM0)"
  echo "  ./docker/agent.sh wifi [PORT]        UDP over WiFi (default port 8888)"
}

MODE="${1:-serial}"
case "$MODE" in
  serial)
    DEV="${2:-/dev/ttyUSB0}"
    if [ ! -e "$DEV" ]; then
      echo "$DEV is not available. Is the ESP32 connected?" >&2
      exit 1
    fi
    DOCKER_ARGS=(--device "$DEV")
    AGENT_ARGS=(serial --dev "$DEV")
    ;;
  wifi)
    PORT="${2:-8888}"
    HOST_IP="$(ip -4 route get 1.1.1.1 2>/dev/null | awk '{for (i = 1; i < NF; i++) if ($i == "src") print $(i + 1)}')"
    echo "Listening on UDP port $PORT."
    echo "In the firmware, set agent_ip to ${HOST_IP:-the IP of this computer} and port to $PORT."
    DOCKER_ARGS=()
    AGENT_ARGS=(udp4 --port "$PORT")
    ;;
  help|-h|--help)
    usage
    exit 0
    ;;
  *)
    echo "Unknown mode: $MODE" >&2
    usage >&2
    exit 1
    ;;
esac

docker run -it --rm \
  --name micro-ros-agent \
  --network host \
  -e ROS_DOMAIN_ID="${ROS_DOMAIN_ID:-0}" \
  "${DOCKER_ARGS[@]}" \
  microros/micro-ros-agent:humble "${AGENT_ARGS[@]}"
