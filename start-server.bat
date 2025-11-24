@echo off
echo ========================================
echo   SULTHAN FF Billing App - Server
echo ========================================
echo.
echo Starting local web server...
echo.

REM Check if Python is available
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo Python found! Starting server on port 8000...
    echo.
    echo Your app will be available at:
    echo.
    
    REM Get IP address
    for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
        set IP=%%a
        set IP=!IP:~1!
        echo   http://!IP!:8000
    )
    
    echo.
    echo Press Ctrl+C to stop the server
    echo.
    echo ========================================
    echo.
    python -m http.server 8000
) else (
    echo Python not found!
    echo.
    echo Please install Python from https://www.python.org/
    echo Or use one of the other methods in MOBILE_ACCESS_GUIDE.md
    echo.
    pause
)

