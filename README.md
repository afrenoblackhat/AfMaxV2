<p align="center">
  <img src="afmaxv2-banner-sangar.png" width="100%">
</p>
# AfMaxV2 — Termux Red Edition

**AfMaxV2** is a menu-driven Termux installer and launcher for 50 command-line packages and utilities. It includes network diagnostics, development tools, system utilities, and selected cybersecurity tools.

> Developer: **Afreno**  
> Platform: **Termux / Android**  
> Theme: **Red Edition**

## Features

- One-menu installer for 50 package entries.
- Checks whether each command is available in `$PATH`.
- Launches installed commands from a numbered menu.
- Updates Termux packages.
- Includes beginner-friendly usage examples.
- Continues after individual package installation failures.

## Requirements

- Android with Termux installed from a trusted source.
- Internet connection.
- Free storage space (Metasploit can require substantial storage).
- Some tools may need additional permissions, companion apps, or root access.

## Install


```bash
pkg update -y
pkg install git -y
git clone https://github.com/YOUR-GITHUB-USERNAME/AfMaxV2.git
cd AfMaxV2
chmod +x afmaxv2.sh
./afmaxv2.sh
```

If you downloaded the ZIP from GitHub instead, extract it, enter the folder, then run:

```bash
chmod +x afmaxv2.sh
./afmaxv2.sh
```

## Menu guide

| Menu | Function |
|---|---|
| `1` | Install all 50 package entries |
| `2` | Check installed/missing commands |
| `3` | Select and run a command |
| `4` | Update Termux packages |
| `5` | Read help and usage examples |
| `6` | Exit |

## Safe usage examples

Run these from the AfMaxV2 menu by selecting the matching tool and entering the arguments:

```bash
# Scan the loopback interface on your own phone
nmap 127.0.0.1

# Look up public registration information
whois example.com

# Query public DNS records
dig example.com

# Request only HTTP response headers
curl -I https://example.com

# Check interpreter versions
python --version
node --version
```

Only scan or test systems, websites, accounts, and networks that you own or have explicit permission to assess.

## Important compatibility notes

- The script attempts to install packages from the repositories configured in your Termux installation. Availability can vary by repository, architecture, and Android version.
- Metasploit is attempted through the Termux unstable repository and may take time or fail on some devices.
- Termux:API needs both the `termux-api` package and the separate Termux:API Android companion app.
- A command can install successfully but still require permissions or extra setup.
- This is an installer/launcher, not a guarantee that every listed tool will work on every phone.
- Some listed entries are general Linux/development utilities rather than penetration-testing tools.

## Troubleshooting

**`pkg` cannot find a package**  
Run `pkg update` and check that your Termux repositories are current. If a package is unavailable, skip it; the status menu will show whether its command is available.

**`command not found`**  
Return to the menu, choose status, and install the missing package if it is available.

**Metasploit installation fails**  
Update Termux, ensure the unstable repository is available, check free storage, and consult the official Termux package documentation. Do not run random install scripts from unknown sources.

## Project structure

```text
AfMaxV2/
├── afmaxv2.sh
├── README.md
├── LICENSE
└── .gitignore
```

## Disclaimer

AfMaxV2 is provided for learning, system administration, and authorized security testing only. The user is responsible for complying with applicable laws and obtaining permission before testing any target. The project authors are not responsible for misuse or damage.

## License

MIT — see [LICENSE](LICENSE).


