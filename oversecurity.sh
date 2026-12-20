#!/data/data/com.termux/files/usr/bin/bash
set -u
ROOT="$(cd "$(dirname "$0")" && pwd)"
VERSION="$(cat "$ROOT/VERSION" 2>/dev/null || echo unknown)"
G='\033[1;32m'; D='\033[2;32m'; R='\033[0m'
REPORTS="$ROOT/reports"; mkdir -p "$REPORTS"
line(){ printf "${D}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${R}\n"; }
pause(){ echo; read -r -p "Press Enter..." _; }
check_update(){
  local latest
  latest="$(curl -fsSL --max-time 7 https://raw.githubusercontent.com/zynoveros-web/OverSecurity/main/VERSION 2>/dev/null | head -n1 || true)"
  if [ -n "$latest" ] && [ "$latest" != "$VERSION" ]; then
    printf "${G}[ UPDATE AVAILABLE ]${R} Installed v%s • Latest v%s\nRun: oversecurity-update\n" "$VERSION" "$latest"
  else printf "${D}[ UPDATE CHECK ]${R} No newer version found (or offline).\n"; fi
}
banner(){
 clear 2>/dev/null || true
 printf "${G}"
 cat <<'ART'
   ____                 _____                      _ _
  / __ \               / ____|                    (_) |
 | |  | |_   _____ _ __| (___   ___  ___ _   _ _ __ _| |_ _   _
 | |  | \ \ / / _ \ '__|\___ \ / _ \/ __| | | | '__| | __| | | |
 | |__| |\ V /  __/ |  ____) |  __/ (__| |_| | |  | | |_| |_| |
  \____/  \_/ \___|_| |_____/ \___|\___|\__,_|_|  |_|\__|\__, |
                                                           __/ |
                                                          |___/
ART
 printf "  SENTINEL EDITION • v%s\n  BLACK // NEON GREEN // DEVICE DEFENSE\n" "$VERSION"
 printf "${R}"; line
}
scanner(){
 read -r -p "Folder to scan [~/storage/downloads]: " p
 p="${p:-$HOME/storage/downloads}"; p="${p/#\~/$HOME}"
 [ -d "$p" ] || { echo "Folder not found."; return; }
 out="$REPORTS/scan_$(date +%Y%m%d_%H%M%S).txt"
 echo "OverSecurity file inventory • $(date)" > "$out"
 find "$p" -type f -print0 2>/dev/null | while IFS= read -r -d '' f; do
   case "${f,,}" in *.apk|*.xapk|*.dex|*.jar|*.sh|*.so) echo "REVIEW FILE TYPE: $f" >> "$out";; esac
   sha256sum "$f" 2>/dev/null >> "$out" || true
 done
 echo "Inventory saved to $out"
 echo "Flags are review hints, not malware verdicts. No files were deleted."
}
privacy(){
 echo "PRIVACY CENTER"; line
 command -v termux-info >/dev/null 2>&1 && termux-info | head -n 18 || echo "termux-info unavailable."
 echo
 echo "Android: Settings → Apps → Termux → Permissions."
 echo "Review permissions and disable access you do not need."
 echo "Standard Termux cannot enumerate every other app's permissions."
}
network(){
 echo "NETWORK GUARD"; line
 echo -n "Internet: "; curl -Is --max-time 5 https://example.com >/dev/null 2>&1 && echo "reachable" || echo "unavailable"
 echo -n "Public IP: "; curl -fsSL --max-time 8 https://api.ipify.org 2>/dev/null || echo "lookup failed"; echo
 echo "DNS:"; cat /etc/resolv.conf 2>/dev/null || echo "Unavailable"
 echo "Routes:"; command -v ip >/dev/null 2>&1 && ip route 2>/dev/null | head -n 10 || echo "Route info unavailable"
}
apps(){
 echo "APP INSPECTOR"; line
 if command -v pm >/dev/null 2>&1; then pm list packages 2>/dev/null | head -n 40 || echo "Package listing restricted."
 else echo "Android package manager not exposed to this Termux session."; fi
 echo "APK analysis is limited to files you can access; use trusted signature-analysis tools."
}
system_watch(){
 echo "SYSTEM WATCH"; line
 echo "Storage:"; df -h "$HOME" 2>/dev/null | head -n 3
 echo "Memory:"; free -h 2>/dev/null || grep -E 'MemTotal|MemAvailable' /proc/meminfo 2>/dev/null || true
 echo "Uptime:"; uptime 2>/dev/null || cat /proc/uptime 2>/dev/null || true
 echo "Visible processes:"; ps -A 2>/dev/null | head -n 14 || true
}
report(){
 f="$REPORTS/report_$(date +%Y%m%d_%H%M%S).txt"
 { echo "OVERSECURITY REPORT"; echo "Version: $VERSION"; date; uname -a; echo; df -h "$HOME"; echo; cat /etc/resolv.conf 2>/dev/null; } > "$f"
 echo "Saved: $f"
}
vpn(){
 echo "OVERVPN // IP PROTECTION"; line
 echo "A VPN changes your public IP only after connecting to a real VPN server."
 echo "OverSecurity does not provide VPN servers or subscriptions."
 echo "1) Create WireGuard template  2) Setup instructions  0) Back"
 read -r -p "Choose: " c
 case "$c" in
  1) mkdir -p "$ROOT/vpn"; cat > "$ROOT/vpn/wireguard-template.conf" <<'CONF'
# Replace every placeholder with values from your trusted VPN provider/server.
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
     echo "Template saved in $ROOT/vpn/"; echo "Not a working VPN until all values are valid."; ;;
  2) echo "Install the official WireGuard Android app."; echo "Get a valid .conf from your VPN provider or own server."; echo "Import it, approve Android's VPN prompt, connect, then use Network Guard to check public IP."; ;;
 esac
}
while true; do
 banner; check_update; echo
 printf "${G}[1]${R} Threat Scanner       ${G}[2]${R} Privacy Center\n"
 printf "${G}[3]${R} Network Guard        ${G}[4]${R} App Inspector\n"
 printf "${G}[5]${R} System Watch         ${G}[6]${R} Security Reports\n"
 printf "${G}[7]${R} OverVPN              ${G}[U]${R} Update now\n"
 printf "${G}[0]${R} Exit\n"; line
 read -r -p "OVERSECURITY > " c
 case "$c" in
  1) scanner; pause;; 2) privacy; pause;; 3) network; pause;; 4) apps; pause;;
  5) system_watch; pause;; 6) report; pause;; 7) vpn; pause;;
  [uU]) "$ROOT/update.sh"; pause;; 0) echo "Stay secure."; exit 0;;
  *) echo "Invalid option."; sleep 1;;
 esac
done
