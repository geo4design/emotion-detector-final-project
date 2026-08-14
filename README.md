# Final Project

The name of this project is Final Project.

## Emotion Detector

This final project is an AI-based web application that detects emotions in text using the Watson NLP EmotionPredict service and exposes the result through a Flask web interface.

## Project structure

- `emotion_detection.py` - compatibility module used during the initial application test
- `EmotionDetection/emotion_detection.py` - Watson NLP emotion detection function
- `EmotionDetection/__init__.py` - package initialization
- `server.py` - Flask web deployment
- `test_emotion_detection.py` - required unit tests
- `templates/index.html` - web interface
- `static/style.css` - interface styling

## Setup

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Run the application

```bash
python3 server.py
```

Then open `http://127.0.0.1:5000`.

## Run tests

```bash
python3 -m unittest test_emotion_detection.py -v
```

## Static code analysis

```bash
pylint server.py
```
