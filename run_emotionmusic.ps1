# Run script for Emotion Music Recommendation System
# This script activates the virtual environment and runs the application

Write-Host "Starting Emotion Music Recommendation System..." -ForegroundColor Green

# Activate virtual environment
if (Test-Path "C:\emotion_env\Scripts\Activate.ps1") {
    & C:\emotion_env\Scripts\Activate.ps1
} else {
    Write-Host "Error: Virtual environment not found at C:\emotion_env" -ForegroundColor Red
    Write-Host "Please run setup_venv.ps1 first to set up the environment." -ForegroundColor Yellow
    exit 1
}

# Get the directory where this script is located
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptDir

# Run the application
Write-Host "Running emotionmusic.py..." -ForegroundColor Green
python emotionmusic.py

