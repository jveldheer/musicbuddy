#!/usr/bin/env bash
set -euo pipefail

echo "Power test"

if systemctl -q is-active pisugar-server; then
  echo "pisugar-server active"
elif systemctl -q is-active pisugar-power-manager; then
  echo "pisugar-power-manager active"
else
  echo "PiSugar service not active"
fi

if command -v i2cdetect >/dev/null 2>&1; then
  echo "i2c scan bus 1"
  i2cdetect -y 1 || true
fi

echo "Done"
