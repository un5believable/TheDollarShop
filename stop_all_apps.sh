#!/bin/bash

echo "Stopping RazorUI container..."
docker stop razorui 2>/dev/null || echo "razorui not running"

echo "Stopping TropicalFoxApp container..."
docker stop tropicalfoxapp 2>/dev/null || echo "tropicalfoxapp not running"
