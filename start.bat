@echo off
echo Starting x1Board...
echo.

node -v >nul 2>&1
if errorlevel 1 (
    echo Node.js is required but not installed.
    exit /b 1
)

if not exist "node_modules" (
    echo Installing dependencies...
    call npm install
    echo.
)

echo Starting client at http://localhost:5173
echo Starting server at http://localhost:3001
echo.
echo Press Ctrl+C to stop
echo.

call npm run dev
