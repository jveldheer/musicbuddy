#!/usr/bin/env bash
set -euo pipefail

echo "MusicBuddy doctor"
echo

pass=0
fail=0

check () {
  name="$1"
  shift
  if "$@"; then
    echo "PASS  $name"
    pass=$((pass+1))
  else
    echo "FAIL  $name"
    fail=$((fail+1))
  fi
}

check "bluetooth service active" systemctl -q is-active bluetooth

if [ -f "/etc/musicbuddy/musicbuddy.env" ]; then
  set -a
  # shellcheck disable=SC1091
  source /etc/musicbuddy/musicbuddy.env
  set +a
fi

if [ "${BT_AUTO_CONNECT:-0}" = "1" ]; then
  if [ -n "${BT_HEADPHONES_MAC:-}" ] || [ -n "${BT_SPEAKER_MAC:-}" ]; then
    check "bluetoothctl available" command -v bluetoothctl >/dev/null 2>&1
  else
    echo "INFO  BT_AUTO_CONNECT enabled but no MAC addresses set"
  fi
else
  echo "INFO  BT_AUTO_CONNECT not enabled"
fi

check "audio devices list works" aplay -l >/dev/null 2>&1

if aplay -l 2>/dev/null | grep -qi wm8960; then
  echo "PASS  whisplay wm8960 detected"
  pass=$((pass+1))
else
  echo "INFO  whisplay wm8960 not detected in aplay output"
fi

check "i2c tools present" command -v i2cdetect >/dev/null 2>&1

if command -v i2cdetect >/dev/null 2>&1; then
  if i2cdetect -y 1 2>/dev/null | grep -Eq "57|68"; then
    echo "PASS  pisugar addresses present on i2c bus 1"
    pass=$((pass+1))
  else
    echo "INFO  pisugar addresses not found on i2c bus 1"
  fi
fi

if systemctl -q is-active pisugar-server; then
  echo "PASS  pisugar-server active"
  pass=$((pass+1))
elif systemctl -q is-active pisugar-power-manager; then
  echo "PASS  pisugar-power-manager active"
  pass=$((pass+1))
else
  echo "INFO  pisugar service not detected as active"
fi

echo
echo "Summary"
echo "Pass: $pass"
echo "Fail: $fail"

if [ "$fail" -gt 0 ]; then
  exit 1
fi
