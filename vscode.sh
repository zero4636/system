#!/usr/bin/env bash
# Script to manage Visual Studio Code installation on Ubuntu/Debian
# Official docs: https://code.visualstudio.com/docs/setup/linux
#
# Commands: install (default), update, uninstall
#
# Usage:
#   ./vscode.sh [install|update|uninstall] [--help]
#
# Examples:
#   ./vscode.sh             # install vscode (default)
#   ./vscode.sh update      # update vscode
#   ./vscode.sh uninstall   # remove vscode
#   ./vscode.sh --help      # show help

set -e

show_help() {
    echo "Usage: $0 [COMMAND]"
    echo
    echo "Commands:"
    echo "  install     Install VS Code (default if no command given)"
    echo "  update      Update VS Code"
    echo "  uninstall   Remove VS Code and its repository"
    echo "  --help      Show this help message"
    echo
    echo "Examples:"
    echo "  $0             Install VS Code"
    echo "  $0 update      Update VS Code"
    echo "  $0 uninstall   Uninstall VS Code"
    echo
    echo "Docs: https://code.visualstudio.com/docs/setup/linux"
}

install_vscode() {
    echo "[INFO] Installing Visual Studio Code..."

    # Import Microsoft GPG key
    wget -qO- https://packages.microsoft.com/keys/microsoft.asc | \
        gpg --dearmor | sudo tee /usr/share/keyrings/microsoft.gpg > /dev/null

    # Add VS Code repository
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/microsoft.gpg] \
https://packages.microsoft.com/repos/code stable main" | \
        sudo tee /etc/apt/sources.list.d/vscode.list

    # Install package
    sudo apt-get update
    sudo apt-get install -y code

    echo "[INFO] Visual Studio Code installed successfully!"
}

update_vscode() {
    echo "[INFO] Updating Visual Studio Code..."
    sudo apt-get update
    sudo apt-get install -y code
    echo "[INFO] Visual Studio Code updated successfully!"
}

uninstall_vscode() {
    echo "[INFO] Uninstalling Visual Studio Code..."
    sudo apt-get remove --purge -y code
    sudo rm -f /etc/apt/sources.list.d/vscode.list
    sudo rm -f /usr/share/keyrings/microsoft.gpg
    sudo apt-get update
    echo "[INFO] Visual Studio Code has been removed!"
}

# Default command
COMMAND="install"

for arg in "$@"; do
    case "$arg" in
        install|update|uninstall)
            COMMAND=$arg
            ;;
        --help)
            show_help
            exit 0
            ;;
        *)
            echo "Unknown option: $arg"
            show_help
            exit 1
            ;;
    esac
done

case "$COMMAND" in
    install)
        install_vscode
        ;;
    update)
        update_vscode
        ;;
    uninstall)
        uninstall_vscode
        ;;
    *)
        show_help
        ;;
esac
