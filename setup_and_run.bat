@echo off
echo ==========================================
echo Starting Python Web Application Setup
echo ==========================================

:: Check if virtual environment exists
if not exist "venv\Scripts\activate.bat" (
    echo [1/4] Creating virtual environment...
    python -m venv venv
) else (
    echo [1/4] Virtual environment already exists. Skipping creation.
)

:: Activate the virtual environment
echo [2/4] Activating the virtual environment...
call venv\Scripts\activate.bat

:: Install dependencies
echo [3/4] Installing dependencies from requirements.txt...
pip install -r requirements.txt

:: Open the browser (give the server a moment to start via ping sleep)
echo [4/4] Starting the application...
echo The application will be available at http://127.0.0.1:5000/
start http://127.0.0.1:5000/

:: Run the Flask app
python run.py

pause
