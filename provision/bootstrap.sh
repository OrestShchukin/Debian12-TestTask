#!/usr/bin/env bash
set -e

export DEBIAN_FRONTEND=noninteractive

echo "[1/6] Updating system..."
apt-get update
apt-get install -y ca-certificates curl gnupg lsb-release apt-transport-https software-properties-common

echo "[2/6] Removing old Docker packages if they exist..."
apt-get remove -y docker.io docker-doc docker-compose podman-docker containerd runc || true

echo "[3/6] Adding Docker official GPG key..."
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

echo "[4/6] Adding Docker repository..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
  > /etc/apt/sources.list.d/docker.list

echo "[5/6] Installing Docker Engine + Compose plugin..."
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

systemctl enable docker
systemctl start docker

usermod -aG docker vagrant || true

echo "[6/6] Preparing app files..."
mkdir -p /opt/docker-stack
cp /vagrant/provision/docker-compose.yml /opt/docker-stack/docker-compose.yml
mkdir -p /opt/docker-stack/vault
cp /vagrant/provision/vault/config.hcl /opt/docker-stack/vault/config.hcl
cp /vagrant/provision/init-services.sh /opt/docker-stack/init-services.sh
chmod +x /opt/docker-stack/init-services.sh

bash /opt/docker-stack/init-services.sh

echo "Provisioning completed."