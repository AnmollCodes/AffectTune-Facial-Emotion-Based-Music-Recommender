# Quick Start Guide

## 🚀 Fastest Way to Run the Project

### Step 1: Setup (One-time only)
```powershell
cd EmotionMusicRecomendationSystem-main
.\setup_venv.ps1
```

### Step 2: Run the Application

**For Music Recommendation:**
```powershell
.\run_emotionmusic.ps1
```

**For Emotion Detection Only:**
```powershell
.\run_fer_webcam.ps1
```

## 📝 What Happens

1. The setup script creates a virtual environment at `C:\emotion_env` (to avoid Windows long path issues)
2. Installs all dependencies (TensorFlow, OpenCV, etc.)
3. The run scripts activate the environment and start the application

## 🎯 Usage

1. Make sure your webcam is connected
2. Run one of the scripts above
3. Position your face in front of the webcam
4. For `emotionmusic.py`: Wait 8 seconds, then a Spotify playlist will open if you're Happy or Sad
5. Press 'q' to quit at any time

## ⚠️ Troubleshooting

**If you get a permission error when running PowerShell scripts:**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**If the virtual environment is missing:**
```powershell
.\setup_venv.ps1
```

That's it! Enjoy your emotion-based music recommendations! 🎵

