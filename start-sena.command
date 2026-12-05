#!/bin/bash
set -e
cd "$(dirname "$0")"
if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is not installed. Install Docker Desktop for Mac first."
  read -r -p "Press Return to close..."
  exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo "Docker Desktop is not running. Open Docker Desktop and retry."
  read -r -p "Press Return to close..."
  exit 1
fi
docker compose up --build
