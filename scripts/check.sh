#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

./scripts/lint.sh
./scripts/test.sh
./scripts/build.sh
codesign --verify --deep --strict dist/SnapClip.app
