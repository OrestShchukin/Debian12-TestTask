#!/usr/bin/env bash
set -e

cd /opt/docker-stack

docker compose up -d

echo "Waiting for Vault to start..."
sleep 10

if ! docker exec vault vault status >/tmp/vault-status 2>/dev/null; then
  echo "Vault is not ready yet."
else
  if grep -q "Initialized.*false" /tmp/vault-status; then
    echo "Initializing Vault..."
    docker exec vault vault operator init -key-shares=1 -key-threshold=1 > /opt/docker-stack/vault-init.txt

    UNSEAL_KEY=$(grep "Unseal Key 1:" /opt/docker-stack/vault-init.txt | awk '{print $4}')
    ROOT_TOKEN=$(grep "Initial Root Token:" /opt/docker-stack/vault-init.txt | awk '{print $4}')

    docker exec vault vault operator unseal "$UNSEAL_KEY"

    echo "Vault initialized."
    echo "Unseal key and root token saved to /opt/docker-stack/vault-init.txt"
  else
    echo "Vault already initialized."
  fi
fi