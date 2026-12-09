#!/bin/bash
# Installe Docker et Docker Compose (derniere version) sur Debian
set -e

# Supprime l'ancien Docker de Debian s'il est installe
apt remove -y docker.io docker-compose || true

# Ajoute le depot officiel de Docker
apt update
apt install -y ca-certificates curl
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
echo "deb [signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian $(. /etc/os-release && echo $VERSION_CODENAME) stable" > /etc/apt/sources.list.d/docker.list
apt update

# Installe Docker et Docker Compose
apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
ln -sf /usr/libexec/docker/cli-plugins/docker-compose /usr/local/bin/docker-compose

# Verification
docker --version
docker compose version
docker-compose version
