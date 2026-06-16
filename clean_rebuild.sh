#!/bin/bash
echo "Stopping running containers..."
docker compose down --volumes --remove-orphans

echo "Cleaning old build cache..."
docker builder prune -af

echo "Rebuilding images from scratch..."
docker compose build --no-cache

echo "Starting containers..."
docker compose up
