@echo off
cls
echo ========================================
echo   NExSyS Simulation Monitor
echo   Real-time Monitoring Dashboard
echo ========================================
echo.

REM Check if Go is installed
where go >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Go is not installed or not in PATH
    echo Please install Go from: https://golang.org/dl/
    echo.
    pause
    exit /b 1
)

REM Check if build directory exists
if not exist "build\" (
    echo [WARNING] Build directory not found!
    echo.
    echo Building production version...
    call npm run build
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Build failed!
        pause
        exit /b 1
    )
    echo.
)

REM Set default server address
set SERVER_ADDRESS=localhost:3000

REM Check if user provided custom address
if not "%1"=="" (
    set SERVER_ADDRESS=%1
    echo [INFO] Using custom address: %SERVER_ADDRESS%
) else (
    echo [INFO] Using default address: %SERVER_ADDRESS%
)

echo.
echo ========================================
echo   Server Configuration
echo ========================================
echo   Address: %SERVER_ADDRESS%
echo   WebSocket: ws://%SERVER_ADDRESS%/ws
echo   Trick Server: 139.169.203.141:17000
echo ========================================
echo.
echo [INFO] Starting server...
echo.
echo ^>^> Open browser to: http://%SERVER_ADDRESS%
echo ^>^> Press Ctrl+C to stop the server
echo.
echo ========================================
echo   Server Logs
echo ========================================
echo.

REM Run the server
go run server.go %SERVER_ADDRESS%

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Server failed to start!
    echo.
    pause
    exit /b 1
)

pause
