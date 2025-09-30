#!/usr/bin/env bash
set -e

# === Step 1: Remove old versions of Docker if installed ===
sudo apt-get remove -y docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc || true

# === Step 2: Update system and install dependencies ===
sudo apt-get update -y
sudo apt-get install -y ca-certificates curl gnupg lsb-release

# === Step 3: Add Docker’s official GPG key ===
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo tee /etc/apt/keyrings/docker.asc > /dev/null
sudo chmod a+r /etc/apt/keyrings/docker.asc

# === Step 4: Set up the Docker repository ===
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo \"${UBUNTU_CODENAME:-$VERSION_CODENAME}\") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# === Step 5: Install Docker Engine, CLI, containerd, and plugins ===
sudo apt-get update -y
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# === Step 6: Enable and start Docker service ===
sudo systemctl enable docker
sudo systemctl start docker

# === Step 7: Verify installation with hello-world container ===
sudo docker run --rm hello-world

# === Step 8: Add current user to docker group (so you can run docker without sudo) ===
sudo groupadd docker || true
sudo usermod -aG docker $USER

echo "✅ Docker installation completed! Please logout and login again to use docker without sudo."

