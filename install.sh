#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
G='\033[1;32m'; R='\033[0m'
printf "${G}\n OVERSECURITY // INSTALLER\n${R}"
command -v pkg >/dev/null 2>&1 || { echo "Run this on Android in Termux."; exit 1; }
pkg update -y
pkg install -y git curl coreutils
ROOT="$HOME/OverSecurity"
if [ -d "$ROOT/.git" ]; then
  git -C "$ROOT" pull --ff-only
elif [ "$PWD" = "$ROOT" ]; then
  :
else
  git clone https://github.com/zynoveros-web/OverSecurity.git "$ROOT"
fi
mkdir -p "$HOME/.local/bin"
cat > "$HOME/.local/bin/oversecurity" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
exec "$ROOT/oversecurity.sh" "\$@"
EOF
cat > "$HOME/.local/bin/oversecurity-update" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
exec "$ROOT/update.sh" "\$@"
EOF
chmod +x "$ROOT/"*.sh "$HOME/.local/bin/oversecurity" "$HOME/.local/bin/oversecurity-update"
grep -q 'HOME/.local/bin' "$HOME/.bashrc" 2>/dev/null || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
printf "${G}Installed! Restart Termux or run: source ~/.bashrc\nThen type: oversecurity\n${R}"
