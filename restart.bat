@echo off
echo Stopping all Node.js processes...
taskkill /f /im node.exe 2>nul

echo Waiting for processes to stop...
timeout /t 3 /nobreak >nul

echo Starting backend server...
start "Backend Server" cmd /k "npm run server"

echo Waiting for backend to start...
timeout /t 5 /nobreak >nul

echo Starting frontend...
start "Frontend" cmd /k "npm start"

echo Both servers should now be running!
echo Backend: http://localhost:5001
echo Frontend: http://localhost:3000
pause
