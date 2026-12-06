#!/bin/bash
# SkillSync-AI — Local Hosting Script

echo "🛑 Clearing existing Dev ports..."
lsof -i :5173 -t | xargs kill -9 2>/dev/null || true
lsof -i :8000 -t | xargs kill -9 2>/dev/null || true

echo "🚀 Starting Python Backend on port 8000..."
cd "$(dirname "$0")/backend"
if [ -d "venv" ]; then
    source venv/bin/activate
fi
uvicorn main:app --reload --port 8000 &
BACKEND_PID=$!

echo "💻 Starting React Frontend on port 5173..."
cd "../frontend"
npm run dev -- --port 5173 &
FRONTEND_PID=$!

echo "✨ SkillSync-AI is booting up!"
echo "-----------------------------------"
echo "Frontend: http://localhost:5173"
echo "Backend:  http://localhost:8000 (API Health: http://localhost:8000/)"
echo "-----------------------------------"
echo "Use Ctrl+C here to stop all services."

trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null || true" EXIT
wait
