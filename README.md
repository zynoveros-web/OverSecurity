<div align="center">

# 🛡️ OverSecurity

### YOUR DEVICE. YOUR DEFENSE.

**A Termux-first security & privacy toolkit for Android.**

<br>

![OverSecurity](https://img.shields.io/badge/OverSecurity-SENTINEL-00e676?style=for-the-badge&logo=android&logoColor=black)
![Platform](https://img.shields.io/badge/Platform-Termux-101010?style=for-the-badge&logo=termux&logoColor=00e676)
![Shell](https://img.shields.io/badge/Built%20with-Bash-101010?style=for-the-badge&logo=gnubash&logoColor=00e676)
![License](https://img.shields.io/badge/License-MIT-101010?style=for-the-badge&logo=opensourceinitiative&logoColor=00e676)

[**Install**](#-quick-install) · [**Features**](#-sentinel-modules) · [**Updates**](#-updating) · [**Safety**](#-security--honest-limitations) · [**Report a bug**](https://github.com/zynoveros-web/OverSecurity/issues)

</div>

---

## ◈ The Sentinel experience

OverSecurity brings practical device checks, privacy guidance, and network visibility into one clean black-and-neon-green Termux interface. It is designed to be lightweight, understandable, and honest about Android's security boundaries.

```text
   ██████╗ ██╗   ██╗███████╗██████╗
  ██╔═══██╗██║   ██║██╔════╝██╔══██╗
  ██║   ██║██║   ██║█████╗  ██████╔╝
  ██║   ██║╚██╗ ██╔╝██╔══╝  ██╔══██╗
  ╚██████╔╝ ╚████╔╝ ███████╗██║  ██║
   ╚═════╝   ╚═══╝  ╚══════╝╚═╝  ╚═╝
          O V E R S E C U R I T Y
             S E N T I N E L
```

## ◈ Sentinel modules

| Module | What it does |
|:--|:--|
| **Threat Scanner** | Inventories accessible files, calculates SHA-256 hashes, and highlights file types for manual review. |
| **Privacy Center** | Shows Termux permission information and guides you to Android privacy settings. |
| **Network Guard** | Checks connectivity, DNS, routes, and your current public IP. |
| **App Inspector** | Inspects APK files you provide and lists installed packages where Android permits. |
| **System Watch** | Displays storage, memory, uptime, and visible processes. |
| **Security Reports** | Creates timestamped local diagnostic reports. |
| **OverVPN** | Helps prepare a WireGuard configuration and explains how to connect using a real VPN provider or your own server. |

## ◈ Quick install

> **Requires:** Android + the Termux app. Do not run these commands in Windows CMD, PowerShell, or a normal Linux terminal.

**Fresh install — copy this entire line into Termux:**

```bash
pkg update -y && pkg install -y curl git && curl -fsSL https://raw.githubusercontent.com/zynoveros-web/OverSecurity/main/install.sh | bash
```

When it finishes, close and reopen Termux, then run:

```bash
oversecurity
```

The installer detects an existing checkout, installs the launcher in Termux's executable path, and keeps the project files in your home directory.

### If installation fails

- **`pkg: command not found`** — you are not inside the Termux app.
- **GitHub / network error** — check your connection, then retry the install command.
- **Permission denied** — run the installer through the command above; it does not require root.
- **Command not found after install** — close and reopen Termux, then try `oversecurity`.
- **Old or broken checkout** — rename or remove `~/OverSecurity`, then rerun the fresh-install command. This removes only the project checkout if you choose to delete it; back up any reports or VPN files you want to keep.

## ◈ Updating

OverSecurity checks the repository's `VERSION` file when it starts and can notify you when a newer version is published.

```bash
oversecurity-update
```

You can also update from inside the project directory:

```bash
./update.sh
```

The updater uses Git's fast-forward-only pull so it will not silently create a merge commit.

## ◈ Design principles

- **Green-on-black identity** — readable terminal output with a focused Sentinel look.
- **Local-first** — reports are written on your device.
- **No fake security claims** — checks explain what they can and cannot verify.
- **User-controlled changes** — no silent deletion, hidden persistence, or unauthorized access.
- **Maintainable updates** — version file and a simple Git-based updater.

## ◈ Security & honest limitations

OverSecurity is a lightweight helper toolkit, **not** a certified antivirus, EDR, firewall, or VPN service.

- A file extension or hash inventory is not a malware verdict.
- It cannot guarantee detection or removal of every virus.
- Android limits what a normal Termux session can inspect; root-only data remains inaccessible without appropriate privileges.
- OverVPN does not include VPN servers, subscriptions, or a magic IP changer. A valid WireGuard configuration and an actual VPN endpoint are required.
- Never paste or publish your WireGuard private key, passwords, or other secrets.

Use the toolkit only on devices, files, and networks you own or have explicit permission to assess.

## ◈ Project structure

```text
OverSecurity/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   └── workflows/
├── install.sh
├── update.sh
├── oversecurity.sh
├── VERSION
├── SECURITY.md
├── CONTRIBUTING.md
└── README.md
```

## ◈ Contributing

Ideas, bug reports, and improvements are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. Please include reproducible steps and never attach private keys, tokens, or personal data.

## ◈ License

Released under the [MIT License](LICENSE) if the repository includes that license file. See the repository's license file for the authoritative terms.

<div align="center">

**OVERSECURITY // SENTINEL EDITION**

<sub>Stay aware. Stay protected. Stay in control.</sub>

</div>
