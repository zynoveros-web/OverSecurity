#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
G='\033[1;32m'; R='\033[0m'
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if ! command -v git >/dev/null 2>&1; then echo "Install Git first: pkg install git"; exit 1; fi
if [ ! -d "$ROOT/.git" ]; then echo "Not a Git checkout. Reinstall using the README."; exit 1; fi
cd "$ROOT"
OLD="$(cat VERSION 2>/dev/null || echo unknown)"
git fetch origin
git pull --ff-only origin main
NEW="$(cat VERSION 2>/dev/null || echo unknown)"
if [ "$OLD" = "$NEW" ]; then printf "${G}Already current: v%s\n${R}" "$NEW"
else printf "${G}Updated successfully: v%s → v%s\n${R}" "$OLD" "$NEW"; fi
