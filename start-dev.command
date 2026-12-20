#!/usr/bin/env bash
# Arranca el frontend del mod (http://127.0.0.1:5733) y lo deja corriendo mientras la ventana siga abierta.
# Uso: doble clic en Finder, o ./start-dev.command [ruta/al/checkout/de/t3code]
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="${1:-${T3CODE_REPO:-$HOME/Developer/t3code}}"

# T3 Code firma el Custom Frontend con ML-DSA: hace falta Node 24+ (el Node 22 de nvm no vale).
vite_plus="$HOME/.local/share/vite-plus"
if [ -d "$vite_plus/fallback-bin" ]; then
  export PATH="$vite_plus/fallback-bin:$PATH"
fi

node_major="$(node -p 'process.versions.node.split(".")[0]' 2>/dev/null || echo 0)"
if [ "$node_major" -lt 24 ]; then
  echo "Hace falta Node 24 o superior (idealmente 26). Node actual: $(node -v 2>/dev/null || echo ninguno)." >&2
  exit 1
fi

if [ ! -d "$repo/apps/web" ]; then
  echo "No encuentro el checkout de T3 Code en: $repo" >&2
  echo "Uso: $0 [ruta/al/checkout/de/t3code]" >&2
  exit 1
fi

vp="$vite_plus/current/bin/vp"
if [ ! -x "$vp" ]; then
  vp="$(command -v vp || true)"
fi
if [ -z "$vp" ]; then
  echo "No encuentro el comando vp (Vite+)." >&2
  exit 1
fi

cd "$repo"
echo "Arrancando el frontend del mod en $repo (Node $(node -v)). Deja esta ventana abierta; Ctrl+C lo para."
exec "$vp" run dev:web
