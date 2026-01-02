#!/bin/bash

echo "🚀 Starting Smoothies Application..."

# Start backend in background
echo "📡 Starting Backend Server..."
cd /home/kirek/code/PKK-Project/backend/Smoothies-Golang-backend1.2
nohup go run cmd/main.go > backend.log 2>&1 &
BACKEND_PID=$!
echo "✅ Backend started with PID: $BACKEND_PID"

# Wait for backend to start
sleep 3

# Start frontend
echo "🎨 Starting Frontend Server..."
cd /home/kirek/code/PKK-Project/frontend
npm start &
FRONTEND_PID=$!
echo "✅ Frontend started with PID: $FRONTEND_PID"

echo ""
echo "🎉 Application is starting up!"
echo "📡 Backend: http://localhost:8081"
echo "🎨 Frontend: http://localhost:3000"
echo ""
echo "Press Ctrl+C to stop both servers"

# Function to cleanup on exit
cleanup() {
    echo ""
    echo "🛑 Stopping servers..."
    kill $BACKEND_PID 2>/dev/null
    kill $FRONTEND_PID 2>/dev/null
    echo "✅ Servers stopped"
    exit 0
}

# Set trap to cleanup on script exit
trap cleanup SIGINT SIGTERM

# Wait for frontend process
wait $FRONTEND_PID
