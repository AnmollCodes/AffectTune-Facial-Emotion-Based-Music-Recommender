#!/bin/bash
# Setup script for Emotion Music Recommendation System (Linux/Mac)
# This script creates a virtual environment and installs all dependencies

echo "Setting up virtual environment..."

# Create virtual environment in project directory
if [ ! -d "venv" ]; then
    python3 -m venv venv
    echo "Virtual environment created in ./venv"
else
    echo "Virtual environment already exists in ./venv"
fi

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Upgrade pip
echo "Upgrading pip..."
python -m pip install --upgrade pip

# Install requirements
echo "Installing dependencies..."
pip install -r requirements.txt

echo ""
echo "Setup complete! To run the project:"
echo "1. Activate the virtual environment: source venv/bin/activate"
echo "2. Run: python emotionmusic.py"
echo ""

