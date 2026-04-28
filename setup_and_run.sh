#!/bin/bash

echo "=========================================="
echo "Starting Python Web Application Setup"
echo "=========================================="

# Check if virtual environment exists
if [ -f "venv/bin/activate" ]; then
    ACTIVATE_SCRIPT="venv/bin/activate"
    echo "[1/4] Virtual environment already exists. Skipping creation."
elif [ -f "venv/Scripts/activate" ]; then
    ACTIVATE_SCRIPT="venv/Scripts/activate"
    echo "[1/4] Virtual environment already exists. Skipping creation."
else
    echo "[1/4] Creating virtual environment..."
    if command -v python3 &>/dev/null; then
        python3 -m venv venv
    else
        python -m venv venv
    fi
    
    if [ -f "venv/bin/activate" ]; then
        ACTIVATE_SCRIPT="venv/bin/activate"
    elif [ -f "venv/Scripts/activate" ]; then
        ACTIVATE_SCRIPT="venv/Scripts/activate"
    else
        echo "Failed to create virtual environment."
        exit 1
    fi
fi

# Activate the virtual environment
echo "[2/4] Activating the virtual environment..."
source "$ACTIVATE_SCRIPT"

# Install dependencies
echo "[3/4] Installing dependencies from requirements.txt..."
pip install -r requirements.txt

# Open the browser
echo "[4/4] Starting the application..."
echo "The application will be available at http://127.0.0.1:5000/"

if command -v xdg-open &> /dev/null; then
    xdg-open http://127.0.0.1:5000/ &
elif command -v open &> /dev/null; then
    open http://127.0.0.1:5000/ &
elif command -v start &> /dev/null; then
    start http://127.0.0.1:5000/ &
fi

# Run the Flask app
if command -v python3 &>/dev/null; then
    python3 run.py
else
    python run.py
fi
