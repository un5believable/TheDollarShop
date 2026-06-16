#!/bin/bash

# Get the Windows IP address of the WSL host
WSL_HOST=$(hostname -I | awk '{print $1}')

echo "🛠️  Building and running RazorUI on port 8080..."
docker build -t razorui ./RazorUI && \
docker run --rm -p 8080:8080  --name razorui razorui &

sleep 5

echo "🛠️  Building and running TropicalFoxApp on port 8081..."
docker build -t tropicalfoxapp ./TropicalFoxApp && \
docker run --rm -p 8081:8081 --name tropicalfoxapp tropicalfoxapp &

sleep 5

# Open both apps in the default Windows browser
echo "🌐 Opening browsers..."
powershell.exe start "http://$WSL_HOST:8080"
powershell.exe start "http://$WSL_HOST:8081"

echo ""
echo "✅ Applications started:"
echo "👉 RazorUI:         http://$WSL_HOST:8080"
echo "👉 TropicalFoxApp:  http://$WSL_HOST:8081"
