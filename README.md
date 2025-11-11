# Facial Emotion Recognition + Music Recommendation

A **real-time facial emotion recognizer** built in Python that detects **many emotions** from your webcam and recommends **Spotify playlists based on your mood**. This project was a hands-on journey to reinforce **CNN basics**, handle **imbalanced datasets**, apply **data augmentation**, and work with **real-time computer vision**.

---

## Features

- Detects multiple facial emotions from webcam input
- Recommends corresponding Spotify playlists for detected moods
- Uses a **Convolutional Neural Network (CNN)** trained from scratch
- Applies **data augmentation** to improve model robustness
- Real-time processing with **OpenCV**
- Saves and loads models safely for reproducibility

---

## Tech Stack

- Python 3.7+
- TensorFlow / Keras
- OpenCV
- NumPy, Matplotlib
- Google Colab (for training and model saving)

## Platform Support

- ✅ Windows (tested)
- ✅ Linux (should work with setup scripts)
- ✅ macOS (should work with setup scripts)

---

## Installation

### Prerequisites
- Python 3.7 or higher
- Webcam (for emotion detection)
- Internet connection (for installing dependencies)

### Quick Setup (Recommended)

#### Windows

1. **Navigate to the project directory:**
```powershell
cd EmotionMusicRecomendationSystem-main
```

2. **Run the setup script:**
```powershell
.\setup_venv.ps1
```

**Note:** The setup script creates a virtual environment at `C:\emotion_env` to avoid Windows long path limitations with TensorFlow.

#### Linux/Mac

1. **Navigate to the project directory:**
```bash
cd EmotionMusicRecomendationSystem-main
```

2. **Make the setup script executable:**
```bash
chmod +x setup_venv.sh
```

3. **Run the setup script:**
```bash
./setup_venv.sh
```

This will:
- Create a virtual environment in the project directory
- Install all required dependencies (TensorFlow, OpenCV, NumPy, etc.)
- Set up everything needed to run the project

### Manual Setup (Alternative)

#### Windows

1. Create a virtual environment in a short path (to avoid long path issues):
```powershell
python -m venv C:\emotion_env
```

2. Activate the virtual environment:
```powershell
C:\emotion_env\Scripts\Activate.ps1
```

3. Navigate to the project directory and install dependencies:
```powershell
cd EmotionMusicRecomendationSystem-main
pip install -r requirements.txt
```

#### Linux/Mac

1. Create a virtual environment:
```bash
python3 -m venv venv
```

2. Activate the virtual environment:
```bash
source venv/bin/activate
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

## How to Run

### Easy Method: Use the Run Scripts

#### Windows

**Option 1: Emotion Detection with Music Recommendation (Recommended)**
```powershell
.\run_emotionmusic.ps1
```

**Option 2: Real-time Emotion Detection Only**
```powershell
.\run_fer_webcam.ps1
```

#### Linux/Mac

**Option 1: Emotion Detection with Music Recommendation (Recommended)**
```bash
chmod +x run_emotionmusic.sh
./run_emotionmusic.sh
```

**Option 2: Real-time Emotion Detection Only**
```bash
chmod +x run_fer_webcam.sh
./run_fer_webcam.sh
```

### Manual Method

#### Windows

1. **Activate the virtual environment:**
```powershell
C:\emotion_env\Scripts\Activate.ps1
```

2. **Navigate to the project directory:**
```powershell
cd EmotionMusicRecomendationSystem-main
```

3. **Run the desired script:**
```powershell
python emotionmusic.py
```
or
```powershell
python fer_webcam.py
```

#### Linux/Mac

1. **Activate the virtual environment:**
```bash
source venv/bin/activate
```

2. **Run the desired script:**
```bash
python emotionmusic.py
```
or
```bash
python fer_webcam.py
```

### Application Features

**Option 1: Emotion Detection with Music Recommendation (`emotionmusic.py`)**
- Collects emotion predictions for 8 seconds
- Determines the dominant emotion
- Automatically opens Spotify playlist if emotion is Happy or Sad
- Press 'q' to quit at any time

**Option 2: Real-time Emotion Detection Only (`fer_webcam.py`)**
- Real-time emotion detection
- Shows emotion label on detected faces
- Press 'q' to quit

## Usage Instructions

1. **Make sure your webcam is connected and working**
2. **Run the desired script** (see options above)
3. **Position your face** in front of the webcam
4. **Wait for emotion detection** (8 seconds for music recommendation, continuous for emotion detection only)
5. **Press 'q'** to quit the application

## Model Files

The project includes two pre-trained models:
- `fer_cnn_aug_2.h5` - Used by emotionmusic.py
- `fer_cnn_aug.h5` - Used by fer_webcam.py

Make sure these files are in the same directory as the Python scripts.

## Troubleshooting

### Common Issues

- **Webcam not opening**: Make sure no other application is using your webcam
- **Model loading error**: Ensure the .h5 model files are in the same directory as the scripts
- **Import errors**: Make sure the virtual environment is activated and all dependencies are installed
- **TensorFlow installation errors**: 
  - This is usually caused by Windows long path limitations
  - **Solution**: Use the virtual environment setup (the `setup_venv.ps1` script handles this automatically)
  - The virtual environment is created at `C:\emotion_env` to avoid long path issues
- **Virtual environment not found**: Run `.\setup_venv.ps1` to create it
- **Permission errors when running PowerShell scripts**: 
  - Run PowerShell as Administrator
  - Or set execution policy: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`

### Reinstalling Dependencies

If you need to reinstall dependencies:

1. Activate the virtual environment:
```powershell
C:\emotion_env\Scripts\Activate.ps1
```

2. Reinstall requirements:
```powershell
pip install -r requirements.txt --force-reinstall
```
