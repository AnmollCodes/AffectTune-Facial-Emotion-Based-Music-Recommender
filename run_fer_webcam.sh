#!/bin/bash
# Run script for FER Webcam (Emotion Detection Only) - Linux/Mac

echo "Starting FER Webcam (Emotion Detection)..."

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "Error: Virtual environment not found in ./venv"
    echo "Please run ./setup_venv.sh first to set up the environment."
    exit 1
fi

# Activate virtual environment
source venv/bin/activate

# Run the application
echo "Running fer_webcam.py..."
python fer_webcam.py

