#!/usr/bin/env bash
# Script to manage Google Chrome on Ubuntu/Debian
# Docs / References:
#   AskUbuntu: How do I install Google Chrome on Ubuntu 24.04? :contentReference[oaicite:0]{index=0}
#   LinuxCapable: Install Google Chrome on Debian/Ubuntu :contentReference[oaicite:1]{index=1}
#   CherryServers: Install Chrome Ubuntu tutorial :contentReference[oaicite:2]{index=2}
#   LinuxCapable (again) for repo approach :contentReference[oaicite:3]{index=3}
#   Tecmint: repo + deb methods :contentReference[oaicite:4]{index=4}
#
# Supports: install (default), update, uninstall

set -e

show_help() {
    cat <<EOF
Usage: $0 [COMMAND]

Commands:
  install     Add Google Chrome repository & install Chrome (default)
  update      Update Chrome via apt
  uninstall   Remove Chrome and repository

Examples:
  $0
  $0 install
  $0 update
  $0 uninstall

Docs / references in script header.
EOF
}

install_chrome() {
    echo "[INFO] Installing Google Chrome (stable)..."

    # Install dependencies for repository access
    sudo apt-get update
    sudo apt-get install -y ca-certificates curl gnupg apt-transport-https

    # Add Google’s GPG key
    # Using dearmor to store as .gpg file
    curl -fsSL https://dl.google.com/linux/linux_signing_key.pub | \
      sudo gpg --dearmor -o /usr/share/keyrings/google-chrome.gpg

    # Add the repository entry
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/google-chrome.gpg] \
https://dl.google.com/linux/chrome/deb/ stable main" | \
      sudo tee /etc/apt/sources.list.d/google-chrome.list

    # Update package lists and install Chrome
    sudo apt-get update
    sudo apt-get install -y google-chrome-stable

    echo "[INFO] Google Chrome installation done."
}

update_chrome() {
    echo "[INFO] Updating Google Chrome..."
    sudo apt-get update
    sudo apt-get install --only-upgrade -y google-chrome-stable
    echo "[INFO] Google Chrome updated."
}

uninstall_chrome() {
    echo "[INFO] Uninstalling Google Chrome..."
    sudo apt-get remove --purge -y google-chrome-stable
    sudo rm -f /etc/apt/sources.list.d/google-chrome.list
    sudo rm -f /usr/share/keyrings/google-chrome.gpg
    sudo apt-get update
    echo "[INFO] Google Chrome removed."
}

# Default command
CMD=${1:-install}

case "$CMD" in
    install)
        install_chrome
        ;;
    update)
        update_chrome
        ;;
    uninstall)
        uninstall_chrome
        ;;
    help|-h|--help)
        show_help
        ;;
    *)
        echo "Unknown command: $CMD"
        show_help
        exit 1
        ;;
esac
