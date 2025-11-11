import cv2
import numpy as np
from tensorflow.keras.models import load_model
import time
from collections import Counter
import webbrowser
import os

# Load your trained model
model_path = os.path.join(os.path.dirname(__file__), 'fer_cnn_aug_2.h5')
model = load_model(model_path)

# Emotion labels
emotion_labels = ['Angry', 'Disgust', 'Fear', 'Happy', 'Sad', 'Surprise', 'Neutral']

# Spotify links for specific emotions
emotion_to_spotify = {
    'Happy': 'https://open.spotify.com/playlist/3ocnjUecBvvlBK2ROLNmLu',
    'Sad': 'https://open.spotify.com/playlist/4ExB6XhJtLfSjjVVjFogjF'
}

# Haar cascade for face detection
face_cascade = cv2.CascadeClassifier(cv2.data.haarcascades + 'haarcascade_frontalface_default.xml')

# Open webcam
cap = cv2.VideoCapture(0)
if not cap.isOpened():
    print("Error: Could not open webcam.")
    exit()

# Main loop
running = True
try:
    while running:
        start_time = time.time()
        predictions = []

        # Collect predictions for 5 seconds
        while time.time() - start_time < 8:
            ret, frame = cap.read()
            if not ret:
                break
            
            gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
            faces = face_cascade.detectMultiScale(gray, scaleFactor=1.3, minNeighbors=5)
            
            for (x, y, w, h) in faces:
                roi_gray = gray[y:y+h, x:x+w]
                roi_gray = cv2.resize(roi_gray, (48,48))
                roi = roi_gray.astype('float') / 255.0
                roi = np.expand_dims(roi, axis=0)
                roi = np.expand_dims(roi, axis=-1)

                prediction = model.predict(roi)
                emotion_label = emotion_labels[np.argmax(prediction)]
                predictions.append(emotion_label)
                
                # Draw rectangle and label
                cv2.rectangle(frame, (x,y), (x+w, y+h), (255,0,0), 2)
                cv2.putText(frame, emotion_label, (x, y-10), 
                            cv2.FONT_HERSHEY_SIMPLEX, 0.8, (255,0,0), 2)
            
            cv2.imshow("Facial Emotion Recognition", frame)
            
            # Press 'q' to quit immediately
            if cv2.waitKey(1) & 0xFF == ord('q'):
                running = False
                break  # Break inner loop

        # After 5 seconds, determine dominant emotion
        if predictions and running:
            dominant_emotion = Counter(predictions).most_common(1)[0][0]
            print("Dominant emotion:", dominant_emotion)

            if dominant_emotion in emotion_to_spotify:
                webbrowser.open(emotion_to_spotify[dominant_emotion])
                break

except KeyboardInterrupt:
    print("Exiting...")

cap.release()
cv2.destroyAllWindows()
