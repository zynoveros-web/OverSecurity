# OverSecurity — Sentinel Edition

<p align="center">
  <strong>YOUR DEVICE. YOUR DEFENSE.</strong><br>
  <em>Android security • Privacy • Network visibility</em>
</p>

**OverSecurity** is a Termux-first Android security toolkit with a black-and-neon-green interface.

## Modules
- **Threat Scanner** — inventory accessible files, calculate SHA-256 hashes, and flag file types for manual review. Not a certified antivirus engine.
- **Privacy Center** — Termux permission status and Android privacy-setting guidance.
- **Network Guard** — connectivity, DNS, routes, and public IP checks.
- **App Inspector** — inspect APK files you provide and list packages when Android tools permit.
- **System Watch** — storage, memory, uptime, and visible processes.
- **Security Reports** — timestamped local reports.
- **OverVPN** — WireGuard setup template and guide. A real VPN server and valid configuration are required to change your public IP.

## Install (Termux)
```bash
pkg update -y && pkg install -y git
git clone https://github.com/zynoveros-web/OverSecurity.git
cd OverSecurity
chmod +x install.sh update.sh oversecurity.sh
./install.sh
```
Launch with `oversecurity`.

## Update
OverSecurity checks its GitHub VERSION file on launch and notifies you when an update is available. Run:
```bash
oversecurity-update
```
Or run `./update.sh` inside the project directory.

## OverVPN facts
OverSecurity does not provide VPN servers or subscriptions. Obtain a valid WireGuard configuration from a provider you trust or your own server, import it into the official WireGuard Android app, and approve Android's VPN prompt. Then compare your public IP in Network Guard. A template alone is not a working VPN. Never share your private key.

## Limitations and safe use
Use only on devices, files, and networks you own or are authorized to assess. Android restricts what ordinary Termux sessions can inspect. File-extension flags are review hints, not malware verdicts. No tool can guarantee detection or removal of every virus.

## License
MIT
