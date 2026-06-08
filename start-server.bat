@echo off
echo ====================================
echo Simulation Monitor Server
echo ====================================
echo.

REM Check if build directory exists
if not exist "build\" (
    echo Error: Build directory not found!
    echo Please run: npm run build
    pause
    exit /b 1
)

REM Default server address
set SERVER_ADDRESS=localhost:3000

REM Check if user provided custom address
if not "%1"=="" (
    set SERVER_ADDRESS=%1
)

echo Starting server on %SERVER_ADDRESS%...
echo.
echo Access the application at: http://%SERVER_ADDRESS%
echo Press Ctrl+C to stop the server
echo.

go run server.go %SERVER_ADDRESS%

pause
