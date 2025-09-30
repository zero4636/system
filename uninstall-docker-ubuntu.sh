#!/usr/bin/env bash
set -e

# === Step 1: Stop Docker service ===
echo "Stopping Docker service..."
sudo systemctl stop docker || true

# === Step 2: Remove Docker packages ===
echo "Removing Docker packages..."
sudo apt-get purge -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin docker-ce-rootless-extras || true

# === Step 3: Remove Docker repository and GPG key ===
echo "Removing Docker repository and keys..."
sudo rm -f /etc/apt/sources.list.d/docker.list
sudo rm -f /etc/apt/keyrings/docker.asc

# === Step 4: Remove Docker data directories (images, containers, volumes, configs) ===
echo "Removing Docker data..."
sudo rm -rf /var/lib/docker
sudo rm -rf /var/lib/containerd

# === Step 5: Clean up unused dependencies ===
echo "Cleaning up..."
sudo apt-get autoremove -y
sudo apt-get autoclean -y

echo "✅ Docker uninstalled successfully."

