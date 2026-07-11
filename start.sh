#!/bin/bash
set -e

echo "🚀 Starting x1Board..."
echo ""

# Check Node.js version
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "❌ Node.js 18+ required. Current: $(node -v)"
    exit 1
fi

echo "✅ Node.js $(node -v)"
echo ""

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
    echo ""
fi

# Start dev servers
echo "🎨 Starting client at http://localhost:5173"
echo "🔌 Starting server at http://localhost:3001"
echo ""
echo "Press Ctrl+C to stop"
echo ""

npm run dev
