#!/bin/bash
# =============================================================================
# setup.sh — Save (AncientPY) Challenge
# Builds and starts the Docker container for the PyJail challenge.
# Dependencies (python:3.8.5-slim-buster, flask, gunicorn, requests)
# are pre-installed in the VM snapshot via pre_install_dependencies.sh.
# =============================================================================

set -e

cd "$(dirname "$0")"

echo "[+] Creating ctf-net Docker network (if not exists)..."
docker network create ctf-net 2>/dev/null || true

echo "[+] Fixing gunicorn bind address to 0.0.0.0..."
sed -i 's/127.0.0.1:5000/0.0.0.0:5000/' run.sh

echo "[+] Removing existing container (if any)..."
docker rm -f ancientpy 2>/dev/null || true

echo "[+] Building Docker image..."
docker build -t ancientpy:latest .

echo "[+] Launching container on port 8002..."
docker run -d \
    --name ancientpy \
    --memory=512m \
    --cpus=1 \
    --network ctf-net \
    -p 8002:5000 \
    ancientpy:latest

echo "[+] AncientPY deployed on port 8002 \u2705"
