#!/usr/bin/env bash
set -euo pipefail

echo "Audio test"
echo "aplay devices:"
aplay -l || true

if command -v speaker-test >/dev/null 2>&1; then
  echo "Running short speaker-test"
  speaker-test -t sine -l 1 >/dev/null 2>&1 || true
fi

echo "Done"
