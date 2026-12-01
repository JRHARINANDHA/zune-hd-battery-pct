#!/bin/bash
# Rebuild feed/ from the current package (manifest + binaries).
# Requires LYRA_ROOT. Optional FEED_BASE_URL (default: GitHub Pages placeholder).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [[ -z "${LYRA_ROOT:-}" ]]; then
    echo "Set LYRA_ROOT to a Project Lyra checkout." >&2
    exit 2
fi
BASE_URL="${FEED_BASE_URL:-https://jrharinandha.github.io/zune-hd-battery-pct}"
PKG="$ROOT/out/battery-pct"
if [[ ! -f "$PKG/manifest.json" || ! -f "$PKG/battpctd.exe" || ! -f "$PKG/battpct_ui.dll" ]]; then
    echo "Missing $PKG. Run ./build.sh or copy a package there." >&2
    exit 2
fi
OUT="$ROOT/feed"
rm -rf "$OUT"
mkdir -p "$OUT"
python3 "$LYRA_ROOT/modkit/mod-apply.py" feed --no-build \
    --out "$OUT" --base-url "$BASE_URL" "$PKG"
mkdir -p "$ROOT/releases"
cp -f "$OUT"/mods/battery-pct-*.zmod "$ROOT/releases/"
(cd "$ROOT/releases" && sha256sum battery-pct-*.zmod > SHA256SUMS)
echo "Feed base URL: $BASE_URL"
