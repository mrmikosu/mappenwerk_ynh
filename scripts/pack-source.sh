#!/usr/bin/env bash
# Run on your Mac from mappenwerk_ynh/:
#   ./scripts/pack-source.sh [/path/to/bewerber-portal]
# Creates a release tarball checksum and prints the manifest.toml lines to paste.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP_SRC="${1:-$ROOT/../bewerber-portal}"
OUT_DIR="${ROOT}/.src"
STAMP="$(date -u +%Y%m%d%H%M%S)"
TAR="$OUT_DIR/bewerber-portal-${STAMP}.tar.gz"

mkdir -p "$OUT_DIR"
rm -f "$OUT_DIR"/bewerber-portal-*.tar.gz

tar -czf "$TAR" \
  --exclude=node_modules \
  --exclude=.next \
  --exclude=uploads \
  --exclude=.git \
  --exclude='*.db' \
  --exclude='*.db-journal' \
  --exclude='*.db-wal' \
  --exclude='*.db-shm' \
  --exclude=.env \
  --exclude=tsconfig.tsbuildinfo \
  -C "$(dirname "$APP_SRC")" "$(basename "$APP_SRC")"

SUM="$(shasum -a 256 "$TAR" | awk '{print $1}')"
echo "Tarball: $TAR"
echo "sha256:  $SUM"
echo
echo "After pushing bewerber-portal to GitHub (main), update manifest.toml:"
echo "  url = \"https://github.com/mrmikosu/bewerber-portal/archive/refs/heads/main.tar.gz\""
echo "  sha256 = \"$SUM\""
echo
echo "Note: GitHub archive checksum changes when the commit changes — re-run after each push,"
echo "or tag a release and point url at refs/tags/vX.Y.Z.tar.gz."
