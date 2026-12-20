#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

GREEN='\033[1;32m'
RESET='\033[0m'
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
cd "$ROOT"

if ! command -v git >/dev/null 2>&1; then
  printf 'Git is missing. Run: pkg install git\n' >&2
  exit 1
fi
if [[ ! -d .git ]]; then
  printf 'This folder is not a Git checkout. Reinstall using the README instructions.\n' >&2
  exit 1
fi

OLD="$(cat VERSION 2>/dev/null || printf 'unknown')"
printf '%b[OVERSECURITY]%b Checking GitHub for updates...\n' "$GREEN" "$RESET"
git fetch origin
git pull --ff-only origin main
NEW="$(cat VERSION 2>/dev/null || printf 'unknown')"

if [[ "$OLD" == "$NEW" ]]; then
  printf '%bAlready up to date: v%s%b\n' "$GREEN" "$NEW" "$RESET"
else
  printf '%bUpdated: v%s → v%s%b\n' "$GREEN" "$OLD" "$NEW" "$RESET"
fi
