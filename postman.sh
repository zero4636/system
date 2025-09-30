#!/usr/bin/env bash
# Script to manage Postman on Ubuntu (install, update, remove)
# Docs: https://learning.postman.com/docs/getting-started/installation/installation-and-updates/

set -e

POSTMAN_URL="https://dl.pstmn.io/download/latest/linux64"
INSTALL_DIR="/opt/Postman"
BIN_PATH="/usr/bin/postman"
DESKTOP_FILE="/usr/share/applications/postman.desktop"

show_help() {
  cat <<EOF
Usage: $0 COMMAND

Commands:
  install    Install Postman (manual .tar.gz method)
  update     Update Postman to latest version
  remove     Remove Postman
  help       Show this help message
EOF
}

install_postman() {
  echo "[INFO] Installing Postman..."

  # Download tar.gz
  TMP_FILE=$(mktemp)
  echo "[INFO] Downloading Postman package..."
  curl -L "$POSTMAN_URL" -o "$TMP_FILE"

  # Remove old install if exists
  sudo rm -rf "$INSTALL_DIR"

  # Extract to /opt (tar tự tạo thư mục Postman)
  echo "[INFO] Extracting to /opt ..."
  sudo tar -xzf "$TMP_FILE" -C /opt

  # Create symlink
  sudo ln -sf "$INSTALL_DIR/Postman" "$BIN_PATH"

  # Create desktop entry
  cat <<EOD | sudo tee "$DESKTOP_FILE" >/dev/null
[Desktop Entry]
Encoding=UTF-8
Name=Postman
Exec=$BIN_PATH
Icon=$INSTALL_DIR/app/resources/app/assets/icon.png
Terminal=false
Type=Application
Categories=Development;
EOD

  rm -f "$TMP_FILE"
  echo "[INFO] Postman installed successfully."
}

update_postman() {
  echo "[INFO] Updating Postman..."
  install_postman
  echo "[INFO] Postman updated to latest version."
}

remove_postman() {
  echo "[INFO] Removing Postman..."
  sudo rm -rf "$INSTALL_DIR"
  sudo rm -f "$BIN_PATH"
  sudo rm -f "$DESKTOP_FILE"
  echo "[INFO] Postman removed."
}

# Main
CMD=${1:-install}

case "$CMD" in
  install)
    install_postman
    ;;
  update)
    update_postman
    ;;
  remove)
    remove_postman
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
