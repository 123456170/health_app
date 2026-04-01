#!/bin/bash

echo "======================================"
echo "Healthcare App - Setup Script"
echo "======================================"
echo ""
echo "Step 1: Installing Backend Dependencies..."
cd server
npm install
cd ..
echo ""
echo "Step 2: Installing Frontend Dependencies..."
cd client
npm install
cd ..
echo ""
echo "======================================"
echo "Setup Complete!"
echo "======================================"
echo ""
echo "To run the application:"
echo ""
echo "Terminal 1 - Backend:"
echo "  cd server"
echo "  npm start"
echo ""
echo "Terminal 2 - Frontend:"
echo "  cd client"
echo "  npm start"
echo ""
echo "Backend will run on: http://localhost:5000"
echo "Frontend will run on: http://localhost:3000"
echo ""
