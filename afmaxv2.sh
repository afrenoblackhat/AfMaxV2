#!/data/data/com.termux/files/usr/bin/bash
# AfMaxV2 - Termux Cybersecurity & System Toolkit
# Developer: Afreno
# Use only on devices, systems, and networks you own or are authorized to test.

set -u

RED='\033[1;31m'
DIM_RED='\033[0;31m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RESET='\033[0m'

TOOLS=(
  "Nmap|nmap|nmap|Network port and service scanner"
  "SQLmap|sqlmap|sqlmap|SQL injection testing tool; authorized targets only"
  "Metasploit|metasploit|msfconsole|Penetration-testing framework"
  "Whois|whois|whois|Domain registration lookup"
  "DNS utilities|dnsutils|dig|DNS lookup tools"
  "cURL|curl|curl|HTTP client"
  "Wget|wget|wget|File downloader"
  "Git|git|git|Version control"
  "Python|python|python|Python interpreter"
  "Ruby|ruby|ruby|Ruby interpreter"
  "Go|golang|go|Go compiler and runtime"
  "Clang|clang|clang|C/C++ compiler"
  "OpenSSH|openssh|ssh|Secure remote shell client"
  "Netcat|netcat-openbsd|nc|Network connection utility"
  "Traceroute|traceroute|traceroute|Network route tracing"
  "Tcpdump|tcpdump|tcpdump|Packet capture utility; permissions vary"
  "JQ|jq|jq|JSON processor"
  "File|file|file|File type identification"
  "Binutils|binutils|objdump|Binary inspection utilities"
  "Coreutils|coreutils|ls|Basic Unix utilities"
  "Grep|grep|grep|Text searching"
  "Sed|sed|sed|Stream text editor"
  "Gawk|gawk|gawk|Text processing"
  "Findutils|findutils|find|File searching"
  "Procps|procps|top|Process monitoring"
  "HTop|htop|htop|Interactive process monitor"
  "Vim|vim|vim|Terminal text editor"
  "Nano|nano|nano|Beginner-friendly text editor"
  "Tmux|tmux|tmux|Terminal multiplexer"
  "Less|less|less|Terminal file viewer"
  "Tree|tree|tree|Directory tree viewer"
  "Unzip|unzip|unzip|ZIP extractor"
  "Zip|zip|zip|ZIP archive creator"
  "Tar|tar|tar|Archive utility"
  "Gzip|gzip|gzip|Compression utility"
  "XZ utils|xz-utils|xz|Compression utility"
  "OpenSSL|openssl-tool|openssl|Cryptographic command-line utility"
  "Make|make|make|Build automation"
  "CMake|cmake|cmake|Build system"
  "Pkg-config|pkg-config|pkg-config|Build configuration helper"
  "Node.js|nodejs|node|JavaScript runtime"
  "PHP|php|php|PHP interpreter"
  "Perl|perl|perl|Perl interpreter"
  "SQLite|sqlite|sqlite3|SQLite database CLI"
  "Termux:API|termux-api|termux-battery-status|Android device API bridge; companion app required"
  "Termux tools|termux-tools|termux-info|Termux helper commands"
  "Ncurses utils|ncurses-utils|clear|Terminal utilities"
  "IPRoute2|iproute2|ip|Network interface and route tools"
  "Lsof|lsof|lsof|Open-file inspection"
  "Rsync|rsync|rsync|File synchronization"
  "Rust|rust|rustc|Rust compiler"
  "Termux services|termux-services|sv|Service supervision utilities"
)

TOTAL=${#TOOLS[@]}

banner() {
  clear
  echo -e "${RED}"
  cat <<'BANNER'
     █████╗ ███████╗███╗   ███╗ █████╗ ██╗  ██╗
    ██╔══██╗██╔════╝████╗ ████║██╔══██╗╚██╗██╔╝
    ███████║█████╗  ██╔████╔██║███████║ ╚███╔╝
    ██╔══██║██╔══╝  ██║╚██╔╝██║██╔══██║ ██╔██╗
    ██║  ██║███████╗██║ ╚═╝ ██║██║  ██║██╔╝ ██╗
    ╚═╝  ╚═╝╚══════╝╚═╝     ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝
BANNER
  echo -e "${WHITE}              AFMAXV2 ULTIMATE${RESET}"
  echo -e "${RED}           TERMUX RED EDITION${RESET}"
  echo -e "${GRAY}       Developer: AFRENO | ${TOTAL} entries${RESET}"
  echo -e "${RED}================================================${RESET}"
  echo -e "${YELLOW} Use only with explicit permission. Learn safely.${RESET}"
  echo
}

pause() {
  echo
  read -r -p "Press Enter to return to menu..." _
}

command_installed() {
  command -v "$1" >/dev/null 2>&1
}

package_for() {
  case "$1" in
    metasploit)
      pkg install -y unstable-repo >/dev/null 2>&1 || true
      echo "metasploit"
      ;;
    *)
      echo "$1"
      ;;
  esac
}

install_one() {
  local name="$1" package="$2" cmd="$3"
  local actual_package
  actual_package="$(package_for "$package")"
  echo -e "${RED}[INSTALL]${WHITE} $name ${GRAY}($actual_package)${RESET}"
  if pkg install -y "$actual_package"; then
    if command_installed "$cmd"; then
      echo -e "${GREEN}[OK] $name is ready.${RESET}"
    else
      echo -e "${YELLOW}[CHECK] Package installed, but '$cmd' was not found in PATH.${RESET}"
    fi
  else
    echo -e "${YELLOW}[SKIP] $name could not be installed from your current Termux repositories.${RESET}"
  fi
}

install_all() {
  banner
  echo -e "${WHITE}Updating package lists...${RESET}"
  pkg update -y || {
    echo -e "${YELLOW}Repository update failed. Check your internet/repositories.${RESET}"
    pause
    return
  }
  echo
  local item name package cmd description
  local count=0
  for item in "${TOOLS[@]}"; do
    IFS='|' read -r name package cmd description <<< "$item"
    install_one "$name" "$package" "$cmd"
    count=$((count + 1))
    echo -e "${GRAY}Progress: ${count}/${TOTAL}${RESET}"
    echo
  done
  echo -e "${GREEN}Installer finished. Some packages may be unavailable on certain devices/repos.${RESET}"
  pause
}

show_status() {
  banner
  echo -e "${WHITE}TOOL STATUS${RESET}"
  local item name package cmd description i=1 installed=0 missing=0
  for item in "${TOOLS[@]}"; do
    IFS='|' read -r name package cmd description <<< "$item"
    printf "%02d. %-18s " "$i" "$name"
    if command_installed "$cmd"; then
      echo -e "${GREEN}[INSTALLED]${RESET}"
      installed=$((installed + 1))
    else
      echo -e "${DIM_RED}[NOT FOUND]${RESET}"
      missing=$((missing + 1))
    fi
    i=$((i + 1))
  done
  echo
  echo -e "${GREEN}Available: $installed${RESET}  ${DIM_RED}Missing: $missing${RESET}"
  pause
}

run_tool() {
  banner
  echo -e "${WHITE}SELECT A TOOL${RESET}"
  local item name package cmd description i=1
  for item in "${TOOLS[@]}"; do
    IFS='|' read -r name package cmd description <<< "$item"
    printf "${RED}%02d${RESET}. %-20s %s\n" "$i" "$name" "$description"
    i=$((i + 1))
  done
  echo
  read -r -p "Tool number (1-${TOTAL}, 0 to cancel): " choice
  [[ "$choice" == "0" ]] && return
  if ! [[ "$choice" =~ ^[0-9]+$ ]] || (( choice < 1 || choice > TOTAL )); then
    echo -e "${YELLOW}Invalid selection.${RESET}"
    pause
    return
  fi

  item="${TOOLS[$((choice - 1))]}"
  IFS='|' read -r name package cmd description <<< "$item"

  if ! command_installed "$cmd"; then
    echo -e "${YELLOW}$name is not installed.${RESET}"
    read -r -p "Try installing it now? [y/N]: " answer
    if [[ "$answer" =~ ^[Yy]$ ]]; then
      install_one "$name" "$package" "$cmd"
    fi
    pause
    return
  fi

  echo
  echo -e "${GREEN}$name is ready.${RESET}"
  echo -e "${GRAY}$description${RESET}"
  echo -e "${YELLOW}Enter command arguments. Leave empty to start the command without arguments.${RESET}"
  echo -e "${GRAY}Example for Nmap: 127.0.0.1  (only scan systems you own/are allowed to test)${RESET}"
  read -r -p "Arguments: " raw_args
  if [[ -z "$raw_args" ]]; then
    "$cmd"
  else
    local -a args
    read -r -a args <<< "$raw_args"
    "$cmd" "${args[@]}"
  fi
  pause
}

show_help() {
  banner
  cat <<'HELP'
QUICK START
1) Choose [1] to install the listed packages.
2) Choose [2] to check which commands are available.
3) Choose [3] to launch a tool and enter its arguments.
4) Choose [4] to update Termux packages.

SAFE EXAMPLES
Nmap:       nmap 127.0.0.1
Whois:      whois example.com
DNS lookup: dig example.com
HTTP test:  curl -I https://example.com
SQLite:     sqlite3 --version
Python:     python --version

NOTES
- This project is a launcher/installer, not an exploit collection.
- Package availability depends on your Termux repository and Android device.
- Metasploit may require the Termux unstable repository and substantial storage.
- Termux:API also requires installing the companion Termux:API Android app.
- Some commands/features may require extra permissions or may not work without root.
- Never test networks, accounts, or websites without explicit authorization.
HELP
  pause
}

main_menu() {
  while true; do
    banner
    echo -e "${WHITE}[01]${RED} Install all packages (${TOTAL})"
    echo -e "${WHITE}[02]${RED} Check installation status"
    echo -e "${WHITE}[03]${RED} Run a tool"
    echo -e "${WHITE}[04]${RED} Update Termux"
    echo -e "${WHITE}[05]${RED} Help & usage examples"
    echo -e "${WHITE}[06]${RED} Exit"
    echo -e "${RED}================================================${RESET}"
    read -r -p "AFMAXV2 > " choice
    case "$choice" in
      1) install_all ;;
      2) show_status ;;
      3) run_tool ;;
      4) pkg update -y && pkg upgrade -y; pause ;;
      5) show_help ;;
      6) echo -e "${RED}AFMAXV2 closed. Stay ethical.${RESET}"; exit 0 ;;
      *) echo -e "${YELLOW}Invalid menu option.${RESET}"; sleep 1 ;;
    esac
  done
}

if ! command -v pkg >/dev/null 2>&1; then
  echo "This script must be run inside Termux."
  exit 1
fi

main_menu
