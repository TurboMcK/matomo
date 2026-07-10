#!/bin/bash
set -e

echo ">>> Git pull..."
git pull

echo ">>> Images ophalen..."
docker compose pull

echo ">>> Docker starten..."
docker compose up -d

echo ">>> Klaar!"
