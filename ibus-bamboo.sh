#!/usr/bin/env bash
# Official docs: https://github.com/BambooEngine/ibus-bamboo
set -e

ACTION=${1:-install}   # default action is "install"

print_help() {
  cat <<EOF
Usage: $0 [command]

Commands:
  install   Install ibus-bamboo (default if no command is given)
  update    Update ibus-bamboo to the latest version
  uninstall Remove ibus-bamboo completely
  help      Show this help message

Examples:
  $0              # Install ibus-bamboo
  $0 install      # Same as above
  $0 update       # Update ibus-bamboo
  $0 uninstall    # Uninstall ibus-bamboo
  $0 help         # Show help
EOF
}

install_bamboo() {
  echo "=== Adding Bamboo Engine PPA ==="
  sudo add-apt-repository -y ppa:bamboo-engine/ibus-bamboo

  echo "=== Updating package lists ==="
  sudo apt-get update -y

  echo "=== Installing ibus and ibus-bamboo ==="
  sudo apt-get install -y ibus ibus-bamboo --install-recommends

  echo "=== Restarting ibus ==="
  ibus restart || true

  echo "=== Setting ibus-bamboo as default input method ==="
  env DCONF_PROFILE=ibus dconf write /desktop/ibus/general/preload-engines "['BambooUs', 'Bamboo']"
  gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('ibus', 'Bamboo')]"

  echo "✅ ibus-bamboo installed successfully."
  echo "👉 Please log out and log back in to apply changes."
}

update_bamboo() {
  echo "=== Updating ibus-bamboo from PPA ==="
  sudo apt-get update -y
  sudo apt-get upgrade -y ibus-bamboo

  echo "=== Restarting ibus ==="
  ibus restart || true

  echo "✅ ibus-bamboo updated successfully."
}

uninstall_bamboo() {
  echo "=== Removing ibus-bamboo ==="
  sudo apt-get purge -y ibus-bamboo
  sudo apt-get autoremove -y

  echo "✅ ibus-bamboo uninstalled successfully."
}

case "$ACTION" in
  install)
    install_bamboo
    ;;
  update)
    update_bamboo
    ;;
  uninstall)
    uninstall_bamboo
    ;;
  help|-h|--help)
    print_help
    ;;
  *)
    echo "❌ Unknown command: $ACTION"
    print_help
    exit 1
    ;;
esac
