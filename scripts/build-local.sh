#!/usr/bin/env bash
# EXPERIMENTAL on-phone build. Needs xtool setup to be finished.
set -euo pipefail
cd "$(dirname "$0")/.."
bash scripts/test.sh
xtool dev build --ipa
find xtool -name '*.ipa'
