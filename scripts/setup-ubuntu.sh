#!/usr/bin/env bash
# Run on a fresh Ubuntu server: bash scripts/setup-ubuntu.sh
set -e

sudo apt-get update -y
sudo apt-get install -y ca-certificates curl gnupg git

# Node.js 22 (needed only for running without Docker)
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt-get install -y nodejs

# Docker
curl -fsSL https://get.docker.com | sudo sh
sudo usermod -aG docker "$USER"

# Open port 3000 if UFW is active
if sudo ufw status | grep -q "Status: active"; then
  sudo ufw allow 3000/tcp
fi

echo "Done. Log out and back in so the docker group applies."
