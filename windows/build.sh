#!/usr/bin/env bash
# Build the Windows launcher from WSL/Linux.
#   ./windows/build.sh            -> windows/launcher/Delistd.exe
set -euo pipefail
cd "$(dirname "$0")/launcher"
GOOS=windows GOARCH=amd64 CGO_ENABLED=0 \
  go build -trimpath -ldflags "-H windowsgui -s -w" -o Delistd.exe .
ls -lh Delistd.exe
