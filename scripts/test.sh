#!/usr/bin/env bash
# Swift tests for the app logic. Needs Swift, but no Apple SDK.
set -euo pipefail
cd "$(dirname "$0")/.."
CORE_ONLY=1 swift test
