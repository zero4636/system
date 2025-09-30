#!/usr/bin/env bash
# Script to manage Sublime Text installation on Ubuntu/Debian
# Official docs: https://www.sublimetext.com/docs/linux_repositories.html
#
# Commands: install (default), update, uninstall
# Channels: stable (default), dev
#
# Usage:
#   ./sublime.sh [install|update|uninstall] [--stable|--dev] [--help]
#
# Examples:
#   ./sublime.sh                 # install stable (default)
#   ./sublime.sh install --dev   # install dev version
#   ./sublime.sh update          # update sublime text
#   ./sublime.sh uninstall       # remove sublime text
#   ./sublime.sh --help          # show help

set -e

show_help() {
    echo "Usage: $0 [COMMAND] [OPTION]"
    echo
    echo "Commands:"
    echo "  install     Install Sublime Text (default if no command given)"
    echo "  update      Update Sublime Text"
    echo "  uninstall   Remove Sublime Text and its repository"
    echo
    echo "Options:"
    echo "  --stable    Use Stable channel (default)"
    echo "  --dev       Use Dev channel (only for install)"
    echo "  --help      Show this help message"
    echo
    echo "Examples:"
    echo "  $0                Install Sublime Text Stable (default)"
    echo "  $0 install --dev  Install Sublime Text Dev"
    echo "  $0 update         Update Sublime Text"
    echo "  $0 uninstall      Uninstall Sublime Text"
    echo
    echo "Docs: https://www.sublimetext.com/docs/linux_repositories.html"
}

install_sublime() {
    local channel=$1
    echo "[INFO] Installing Sublime Text ($channel channel)..."

    # Import GPG key
    wget -qO - https://download.sublimetext.com/sublimehq-pub.gpg | \
        sudo gpg --dearmor -o /usr/share/keyrings/sublimehq-archive.gpg

    # Add repository
    echo "deb [signed-by=/usr/share/keyrings/sublimehq-archive.gpg] \
https://download.sublimetext.com/ apt/$channel/" | \
        sudo tee /etc/apt/sources.list.d/sublime-text.list

    # Install package
    sudo apt-get update
    sudo apt-get install -y sublime-text

    echo "[INFO] Sublime Text ($channel) installed successfully!"
}

update_sublime() {
    echo "[INFO] Updating Sublime Text..."
    sudo apt-get update
    sudo apt-get install -y sublime-text
    echo "[INFO] Sublime Text updated successfully!"
}

uninstall_sublime() {
    echo "[INFO] Uninstalling Sublime Text..."
    sudo apt-get remove --purge -y sublime-text
    sudo rm -f /etc/apt/sources.list.d/sublime-text.list
    sudo rm -f /usr/share/keyrings/sublimehq-archive.gpg
    sudo apt-get update
    echo "[INFO] Sublime Text has been removed!"
}

# Default values
COMMAND="install"
CHANNEL="stable"

# Parse arguments
for arg in "$@"; do
    case "$arg" in
        install|update|uninstall)
            COMMAND=$arg
            ;;
        --stable)
            CHANNEL="stable"
            ;;
        --dev)
            CHANNEL="dev"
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

# Execute command
case "$COMMAND" in
    install)
        install_sublime "$CHANNEL"
        ;;
    update)
        update_sublime
        ;;
    uninstall)
        uninstall_sublime
        ;;
    *)
        show_help
        ;;
esac
