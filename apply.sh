#!/usr/bin/env bash
# Applies the usage mod patch to a T3 Code checkout: ./apply.sh /path/to/t3code
set -euo pipefail
target="${1:-.}"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$target"
test -d apps/web || { echo "Not a T3 Code checkout: $target" >&2; exit 1; }
git apply --check "$here/t3code-usage-mod.patch"
git apply "$here/t3code-usage-mod.patch"
echo "Mod applied. Run: pnpm install && vp run dev:web"
