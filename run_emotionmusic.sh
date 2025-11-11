#!/bin/bash
# Run script for Emotion Music Recommendation System (Linux/Mac)

echo "Starting Emotion Music Recommendation System..."

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "Error: Virtual environment not found in ./venv"
    echo "Please run ./setup_venv.sh first to set up the environment."
    exit 1
fi

# Activate virtual environment
source venv/bin/activate

# Run the application
echo "Running emotionmusic.py..."
python emotionmusic.py

