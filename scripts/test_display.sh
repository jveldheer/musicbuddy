#!/usr/bin/env bash
set -euo pipefail

echo "Display test"
if [ -d "$HOME/Whisplay/example" ]; then
  echo "Running Whisplay example test"
  cd "$HOME/Whisplay/example"
  sudo bash run_test.sh || true
else
  echo "Whisplay example not found at ~/Whisplay/example"
  echo "Install Whisplay repo first or update this script"
fi

echo "Done"
