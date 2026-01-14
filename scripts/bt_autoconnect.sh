#!/usr/bin/env bash
set -euo pipefail

ENV_FILE="/etc/musicbuddy/musicbuddy.env"
if [ -f "$ENV_FILE" ]; then
  set -a
  # shellcheck disable=SC1090
  source "$ENV_FILE"
  set +a
fi

if [ "${BT_AUTO_CONNECT:-0}" != "1" ]; then
  echo "BT_AUTO_CONNECT disabled"
  exit 0
fi

pick_mac () {
  if [ "${BT_DEFAULT_DEVICE:-headphones}" = "speaker" ]; then
    echo "${BT_SPEAKER_MAC:-}"
  else
    echo "${BT_HEADPHONES_MAC:-}"
  fi
}

other_mac () {
  if [ "${BT_DEFAULT_DEVICE:-headphones}" = "speaker" ]; then
    echo "${BT_HEADPHONES_MAC:-}"
  else
    echo "${BT_SPEAKER_MAC:-}"
  fi
}

connect_one () {
  mac="$1"
  if [ -z "$mac" ]; then
    return 1
  fi
  echo "Attempt connect $mac"
  bluetoothctl connect "$mac" >/dev/null 2>&1
}

main () {
  primary="$(pick_mac)"
  secondary="$(other_mac)"

  if connect_one "$primary"; then
    echo "Connected primary $primary"
    exit 0
  fi

  if connect_one "$secondary"; then
    echo "Connected secondary $secondary"
    exit 0
  fi

  echo "No Bluetooth device connected"
  exit 0
}

main
