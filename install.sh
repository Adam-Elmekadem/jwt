#!/bin/bash

# 🚀 Installation Script for JWT Auth System

echo "============================================"
echo "   JWT Authentication System Setup"
echo "============================================"
echo ""

# Check Node.js version
echo "📍 Checking Node.js installation..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install Node.js 18+ from https://nodejs.org"
    exit 1
fi

NODE_VERSION=$(node -v)
echo "✅ Found $NODE_VERSION"

# Check npm version
echo ""
echo "📍 Checking npm installation..."
if ! command -v npm &> /dev/null; then
    echo "❌ npm not found. Please install npm"
    exit 1
fi

NPM_VERSION=$(npm -v)
echo "✅ Found npm $NPM_VERSION"

# Install dependencies
echo ""
echo "📍 Installing backend dependencies..."
cd server
npm install
if [ $? -ne 0 ]; then
    echo "❌ Failed to install server dependencies"
    exit 1
fi
cd ..
echo "✅ Backend dependencies installed"

echo ""
echo "📍 Installing frontend dependencies..."
cd client
npm install
if [ $? -ne 0 ]; then
    echo "❌ Failed to install client dependencies"
    exit 1
fi
cd ..
echo "✅ Frontend dependencies installed"

echo ""
echo "============================================"
echo "        ✅ Setup Complete!"
echo "============================================"
echo ""
echo "Next steps:"
echo "1. Run 'npm run dev' to start both servers"
echo "   OR"
echo "2. Run 'npm run server:dev' in Terminal 1"
echo "3. Run 'npm run client:dev' in Terminal 2"
echo ""
echo "Demo credentials:"
echo "  Email: user@example.com"
echo "  Password: password123"
echo ""
echo "Happy coding! 🎉"
