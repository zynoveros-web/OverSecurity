#!/data/data/com.termux/files/usr/bin/bash
set -u

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
VERSION="$(cat "$ROOT/VERSION" 2>/dev/null || printf 'unknown')"
GREEN='\033[1;32m'
DIM='\033[2;32m'
RESET='\033[0m'
REPORTS="$HOME/OverSecurity-Reports"
mkdir -p "$REPORTS"

line() { printf '%b━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━%b\n' "$DIM" "$RESET"; }
pause() { printf '\n'; read -r -p "Press Enter to return..." _ || true; }
section() { clear 2>/dev/null || true; printf '%b\n  OVERSECURITY // SENTINEL EDITION%b\n' "$GREEN" "$RESET"; line; }

check_update() {
  local latest
  latest="$(curl -fsSL --connect-timeout 3 --max-time 6 https://raw.githubusercontent.com/zynoveros-web/OverSecurity/main/VERSION 2>/dev/null | head -n1 || true)"
  if [[ -n "$latest" && "$latest" != "$VERSION" ]]; then
    printf '%b[UPDATE AVAILABLE]%b Installed v%s | Latest v%s\nRun: oversecurity-update\n' "$GREEN" "$RESET" "$VERSION" "$latest"
  else
    printf '%b[VERSION]%b v%s\n' "$DIM" "$RESET" "$VERSION"
  fi
}

scanner() {
  local target out count=0
  read -r -p "Folder to inspect [~/storage/downloads]: " target || return
  target="${target:-$HOME/storage/downloads}"
  target="${target/#\~/$HOME}"
  [[ -d "$target" ]] || { echo "Folder does not exist or is not accessible."; return; }
  out="$REPORTS/file-inventory_$(date +%Y%m%d_%H%M%S).txt"
  {
    echo "OverSecurity file inventory"
    echo "Created: $(date)"
    echo "Target: $target"
    echo "NOTE: hashes and file types are review data, not malware detection."
    echo
    while IFS= read -r -d '' file; do
      ((count+=1))
      case "${file,,}" in
        *.apk|*.xapk|*.dex|*.jar|*.sh|*.so) printf 'REVIEW FILE TYPE: %s\n' "$file" ;;
      esac
      sha256sum "$file" 2>/dev/null || printf 'HASH UNAVAILABLE: %s\n' "$file"
    done < <(find "$target" -type f -print0 2>/dev/null)
    printf '\nFiles inspected: %s\n' "$count"
  } > "$out"
  printf 'Inventory saved: %s\n' "$out"
  echo "No files were changed or deleted. File-type flags are not malware verdicts."
}

privacy() {
  section
  echo "PRIVACY CENTER"
  if command -v termux-info >/dev/null 2>&1; then termux-info 2>/dev/null | head -n 22; else echo "Optional termux-info command is not installed."; fi
  echo
  echo "Review Android permissions: Settings → Apps → Termux → Permissions."
  echo "Grant only the access you need. Android restricts what Termux can inspect."
}

network() {
  section
  echo "NETWORK GUARD"
  printf 'Internet: '
  if curl -fsSI --connect-timeout 3 --max-time 5 https://example.com >/dev/null 2>&1; then echo "reachable"; else echo "unavailable"; fi
  printf 'Public IP: '
  curl -fsS --connect-timeout 3 --max-time 7 https://api.ipify.org 2>/dev/null || printf 'lookup unavailable'
  printf '\n\nDNS configuration:\n'
  cat "$PREFIX/etc/resolv.conf" 2>/dev/null || cat /etc/resolv.conf 2>/dev/null || echo "Not available"
  if command -v ip >/dev/null 2>&1; then printf '\nNetwork interfaces:\n'; ip -brief address 2>/dev/null || ip address 2>/dev/null | head -n 24; fi
}

apps() {
  section
  echo "APP INSPECTOR"
  if command -v pm >/dev/null 2>&1; then
    pm list packages 2>/dev/null | head -n 60 || echo "Package listing was restricted by Android."
  else
    echo "Android package manager is not exposed in this Termux session."
  fi
  echo
  echo "This view is limited by Android permissions; it is not a full device audit."
}

system_watch() {
  section
  echo "SYSTEM WATCH"
  echo "Storage:"
  df -h "$HOME" 2>/dev/null | head -n 3 || true
  echo
  echo "Memory:"
  if command -v free >/dev/null 2>&1; then free -h 2>/dev/null || true; else grep -E 'MemTotal|MemAvailable' /proc/meminfo 2>/dev/null || true; fi
  echo
  echo "Uptime:"
  uptime 2>/dev/null || cat /proc/uptime 2>/dev/null || true
  echo
  echo "Visible processes:"
  ps -A 2>/dev/null | head -n 16 || true
}

make_report() {
  local out
  out="$REPORTS/system-report_$(date +%Y%m%d_%H%M%S).txt"
  {
    echo "OVERSECURITY SYSTEM REPORT"
    echo "Version: $VERSION"
    echo "Date: $(date)"
    echo "Device environment: $(uname -a 2>/dev/null || echo unavailable)"
    echo
    echo "[STORAGE]"
    df -h "$HOME" 2>/dev/null || true
    echo
    echo "[MEMORY]"
    free -h 2>/dev/null || grep -E 'MemTotal|MemAvailable' /proc/meminfo 2>/dev/null || true
    echo
    echo "[NETWORK]"
    curl -fsS --connect-timeout 3 --max-time 7 https://api.ipify.org 2>/dev/null || echo "Public IP lookup unavailable"
    echo
    echo "This report contains local diagnostic information. Review it before sharing."
  } > "$out"
  printf 'Report saved: %s\n' "$out"
}

vpn() {
  section
  echo "OVERVPN // WIREGUARD SETUP"
  echo "OverSecurity does not provide VPN servers or subscriptions."
  echo "A real server and valid configuration are required to change your public IP."
  mkdir -p "$ROOT/vpn"
  cat > "$ROOT/vpn/wireguard-template.conf" <<'CONF'
# Replace placeholders using details from your trusted VPN provider/server.
# Never share your PrivateKey.
[Interface]
PrivateKey = YOUR_PRIVATE_KEY
Address = YOUR_ASSIGNED_TUNNEL_IP
DNS = YOUR_VPN_DNS

[Peer]
PublicKey = SERVER_PUBLIC_KEY
Endpoint = VPN_SERVER_HOST_OR_IP:51820
AllowedIPs = 0.0.0.0/0, ::/0
PersistentKeepalive = 25
CONF
  printf '\nTemplate created: %s/vpn/wireguard-template.conf\n' "$ROOT"
  echo "Import a completed configuration into the official WireGuard Android app."
  echo "The placeholder template itself is NOT a working VPN."
}

while true; do
  clear 2>/dev/null || true
  printf '%b' "$GREEN"
  cat <<'ART'
   ____                 _____                      _
  / __ \               / ____|                    | |
 | |  | |_   _____ _ __| (___   ___  ___ _   _ _ __| |_ _   _
 | |  | \ \ / / _ \ '__|\___ \ / _ \/ __| | | | '__| __| | | |
 | |__| |\ V /  __/ |  ____) |  __/ (__| |_| | |  | |_| |_| |
  \____/  \_/ \___|_| |_____/ \___|\___|\__,_|_|   \__|\__,_|
ART
  printf '%b' "$RESET"
  printf '             SENTINEL EDITION  •  v%s\n' "$VERSION"
  line
  check_update
  printf '\n%b[1]%b Threat Scanner       %b[2]%b Privacy Center\n' "$GREEN" "$RESET" "$GREEN" "$RESET"
  printf '%b[3]%b Network Guard        %b[4]%b App Inspector\n' "$GREEN" "$RESET" "$GREEN" "$RESET"
  printf '%b[5]%b System Watch         %b[6]%b Security Reports\n' "$GREEN" "$RESET" "$GREEN" "$RESET"
  printf '%b[7]%b OverVPN              %b[U]%b Update now\n' "$GREEN" "$RESET" "$GREEN" "$RESET"
  printf '%b[0]%b Exit\n' "$GREEN" "$RESET"
  line
  read -r -p "OVERSECURITY > " choice || exit 0
  case "$choice" in
    1) section; scanner; pause ;;
    2) privacy; pause ;;
    3) network; pause ;;
    4) apps; pause ;;
    5) system_watch; pause ;;
    6) section; make_report; pause ;;
    7) vpn; pause ;;
    [uU]) "$ROOT/update.sh"; pause ;;
    0) echo "Stay secure."; exit 0 ;;
    *) echo "Invalid selection."; sleep 1 ;;
  esac
done
