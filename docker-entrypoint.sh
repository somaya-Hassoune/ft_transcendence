#!/bin/bash
set -e

echo "🚀 Starting LudoX container..."

cd /app

# Run the Makefile targets: install dependencies, build frontends, and start server
echo "📦 Installing dependencies and building frontends..."
make install build

echo "✅ Build complete! Starting server..."
make start
