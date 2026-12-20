#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

GREEN='\033[1;32m'
RESET='\033[0m'
fail() { printf '\n\033[1;31m[ERROR]\033[0m %s\n' "$*" >&2; exit 1; }
info() { printf '%b[OVERSECURITY]%b %s\n' "$GREEN" "$RESET" "$*"; }

[[ -n "${PREFIX:-}" && -d "$PREFIX" ]] || fail "This installer is for Termux on Android. Open the Termux app and run it there."
command -v pkg >/dev/null 2>&1 || fail "Termux package manager (pkg) was not found."
command -v git >/dev/null 2>&1 || { info "Installing Git and required utilities..."; pkg update -y; pkg install -y git curl coreutils; }
command -v curl >/dev/null 2>&1 || pkg install -y curl
command -v sha256sum >/dev/null 2>&1 || pkg install -y coreutils

REPO="https://github.com/zynoveros-web/OverSecurity.git"
DEFAULT_ROOT="$HOME/OverSecurity"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

if [[ -d "$SCRIPT_DIR/.git" ]]; then
  ROOT="$SCRIPT_DIR"
  info "Using existing checkout: $ROOT"
  git -C "$ROOT" fetch origin
  git -C "$ROOT" pull --ff-only origin main
elif [[ -d "$DEFAULT_ROOT/.git" ]]; then
  ROOT="$DEFAULT_ROOT"
  info "Updating existing installation..."
  git -C "$ROOT" fetch origin
  git -C "$ROOT" pull --ff-only origin main
else
  ROOT="$DEFAULT_ROOT"
  if [[ -e "$ROOT" && ! -d "$ROOT/.git" ]]; then
    ROOT="$HOME/OverSecurity-install"
    [[ ! -e "$ROOT" ]] || fail "$ROOT already exists and is not a Git checkout. Rename it or remove it, then retry."
  fi
  info "Downloading OverSecurity into $ROOT ..."
  git clone --depth 1 "$REPO" "$ROOT" || fail "Git clone failed. Check your internet connection and try: pkg install git"
fi

[[ -f "$ROOT/oversecurity.sh" && -f "$ROOT/update.sh" ]] || fail "Project files are incomplete in $ROOT. Remove that checkout and run the installer again."
chmod +x "$ROOT/install.sh" "$ROOT/update.sh" "$ROOT/oversecurity.sh"

BIN="$PREFIX/bin"
mkdir -p "$BIN"
cat > "$BIN/oversecurity" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
exec "$ROOT/oversecurity.sh" "\$@"
EOF
cat > "$BIN/oversecurity-update" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
exec "$ROOT/update.sh" "\$@"
EOF
chmod +x "$BIN/oversecurity" "$BIN/oversecurity-update"

info "Installation complete."
printf '\n  Launch:  %boversecurity%b\n  Update:  %boversecurity-update%b\n  Folder:  %s\n\n' "$GREEN" "$RESET" "$GREEN" "$RESET" "$ROOT"
info "If the command is not found, close and reopen Termux."
