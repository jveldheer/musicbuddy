#!/usr/bin/env bash
set -euo pipefail

# Usage:
# scripts/deploy.sh pi@musicbuddy.local:/home/pi/musicbuddy

TARGET="${1:-}"
if [ -z "$TARGET" ]; then
  echo "Usage: scripts/deploy.sh user@host:/path"
  exit 1
fi

rsync -az --delete --exclude '.git' --exclude '.venv' --exclude '__pycache__' ./ "$TARGET"
echo "Deploy complete"
