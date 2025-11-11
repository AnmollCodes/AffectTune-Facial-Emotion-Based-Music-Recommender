# Setup script for Emotion Music Recommendation System
# This script creates a virtual environment and installs all dependencies

Write-Host "Setting up virtual environment..." -ForegroundColor Green

# Create virtual environment in C:\emotion_env (short path to avoid Windows long path issues)
if (-not (Test-Path "C:\emotion_env")) {
    python -m venv C:\emotion_env
    Write-Host "Virtual environment created at C:\emotion_env" -ForegroundColor Green
} else {
    Write-Host "Virtual environment already exists at C:\emotion_env" -ForegroundColor Yellow
}

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Green
& C:\emotion_env\Scripts\Activate.ps1

# Upgrade pip
Write-Host "Upgrading pip..." -ForegroundColor Green
python -m pip install --upgrade pip

# Install requirements
Write-Host "Installing dependencies..." -ForegroundColor Green
pip install -r requirements.txt

Write-Host "`nSetup complete! To run the project:" -ForegroundColor Green
Write-Host "1. Activate the virtual environment: C:\emotion_env\Scripts\Activate.ps1" -ForegroundColor Cyan
Write-Host "2. Navigate to the project directory" -ForegroundColor Cyan
Write-Host "3. Run: python emotionmusic.py" -ForegroundColor Cyan

