#!/bin/bash

echo "🛑 Stopping all backend processes..."

# Kill all nodemon and node server processes
pkill -9 -f "nodemon" 2>/dev/null
pkill -9 -f "node.*server.js" 2>/dev/null

sleep 2

# Check if port 5001 is free
if lsof -i :5001 | grep -q LISTEN; then
    echo "⚠️  Port 5001 is still in use"
    lsof -i :5001
else
    echo "✅ All processes stopped. Port 5001 is free."
fi



