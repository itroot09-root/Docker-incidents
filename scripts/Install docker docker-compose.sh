#!/usr/bin/env bash
set -euo pipefail

echo "==> Updating package index and installing prerequisites..."
sudo apt-get update -y
sudo apt-get install -y ca-certificates curl gnupg

echo "==> Setting up Docker's official GPG key..."
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo "==> Adding Docker APT repository..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "==> Installing Docker Engine, CLI, Containerd, and Docker Compose plugin..."
sudo apt-get update -y
sudo apt-get install -y \
  docker-ce \
  docker-ce-cli \
  containerd.io \
  docker-buildx-plugin \
  docker-compose-plugin

echo "==> Enabling and starting Docker service..."
sudo systemctl enable --now docker

echo "==> Adding current user ($USER) to the 'docker' group..."
sudo usermod -aG docker "$USER"

echo "==> Verifying installation..."
docker --version
docker compose version

echo "--------------------------------------------------------"
echo "Installation complete!"
echo "NOTE: Run 'newgrp docker' or re-login to run Docker without 'sudo'."
echo "--------------------------------------------------------"