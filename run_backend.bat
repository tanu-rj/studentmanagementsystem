@echo off
echo ====================================
echo Student Management System Startup
echo ====================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo Error: Python is not installed or not in PATH
    pause
    exit /b 1
)

REM Create virtual environment if it doesn't exist
if not exist "backend\venv" (
    echo Creating virtual environment...
    cd backend
    python -m venv venv
    cd ..
)

REM Activate virtual environment
echo Activating virtual environment...
call backend\venv\Scripts\activate.bat

REM Install dependencies
echo Installing dependencies...
cd backend
pip install -r requirements.txt
cd ..

REM Run Flask app
echo.
echo ====================================
echo Starting Flask Backend Server...
echo ====================================
echo Backend will run at: http://localhost:5000
echo.
echo Keep this window open while using the application
echo.
cd backend
python app.py

REM If it exits, inform user
echo.
echo Backend has stopped.
pause
