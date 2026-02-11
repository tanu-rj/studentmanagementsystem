#!/bin/bash

echo "===================================="
echo "Student Management System Startup"
echo "===================================="
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is not installed or not in PATH"
    exit 1
fi

# Create virtual environment if it doesn't exist
if [ ! -d "backend/venv" ]; then
    echo "Creating virtual environment..."
    cd backend
    python3 -m venv venv
    cd ..
fi

# Activate virtual environment
echo "Activating virtual environment..."
source backend/venv/bin/activate

# Install dependencies
echo "Installing dependencies..."
cd backend
pip install -r requirements.txt
cd ..

# Run Flask app
echo ""
echo "===================================="
echo "Starting Flask Backend Server..."
echo "===================================="
echo "Backend will run at: http://localhost:5000"
echo ""
echo "Keep this window open while using the application"
echo ""

cd backend
python app.py

# If it exits, inform user
echo ""
echo "Backend has stopped."
