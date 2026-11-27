#!/bin/bash
# Installatiescript EasyDevOps voor ITM (Ubuntu)
# Installeert .NET SDK 8 en Git, cloned de repo en start de frontend.
set -e

REPO_URL="https://github.com/Stoin3/Saxion-EasyDevOps.git"
MAP="$HOME/Saxion-EasyDevOps"

echo "[1/4] .NET SDK 8 installeren"
sudo apt-get update
sudo apt-get install -y dotnet-sdk-8.0

echo "[2/4] Git installeren"
sudo apt-get install -y git

echo "[3/4] Repository clonen"
if [ -d "$MAP" ]; then
  git -C "$MAP" pull
else
  git clone "$REPO_URL" "$MAP"
fi

echo "[4/4] EasyDevOps frontend starten"
cd "$MAP/frontend/EasyDevOps"
dotnet run
