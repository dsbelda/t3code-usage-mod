#!/usr/bin/env bash
# Builds the static custom frontend into ../t3code-usage-mod/build (pick it with View → Use Custom Frontend… → Browse…).
# Usage: ./build.sh /path/to/patched/t3code
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="${1:-.}"
cd "$repo/apps/web"
VITE_T3_USAGE_HELPER_URL="http://127.0.0.1:${T3_USAGE_HELPER_PORT:-5744}" vp build
rm -rf "$here/build"
cp -R dist "$here/build"
echo "Built: $here/build"
