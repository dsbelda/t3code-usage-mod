#!/usr/bin/env bash
# Starts the local usage helper the static build talks to (needs Node 26). Usage: ./start-helper.sh /path/to/patched/t3code
set -euo pipefail
repo="${1:-.}"
exec node "$repo/apps/web/vite/threadUsageServer.ts"
