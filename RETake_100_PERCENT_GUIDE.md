# 100% Retake Guide

Only Questions 1, 3, 7, 8, 10 and 16 failed in the previous attempt. Keep the answers/screenshots that already earned full credit unchanged.

## Before retaking

Push this corrected repository over the existing GitHub repository. The corrections are:

1. README now explicitly says `# Final Project` and `The name of this project is Final Project.`
2. Root-level `emotion_detection.py` allows the exact Task 2 import `from emotion_detection import emotion_detector`.
3. `test_emotion_detection.py` now uses the exact required import `from EmotionDetection.emotion_detection import emotion_detector`.
4. `server.py` now uses the exact required import `from EmotionDetection.emotion_detection import emotion_detector`.

## Live evidence required in IBM Skills Network

### Q3

```text
cd /home/project/final_project
python3
>>> from emotion_detection import emotion_detector
>>> emotion_detector("I am glad this happened")
```

Paste the real Python shell session including `/home/project/final_project`, the `>>>` prompts, the exact import, and the Watson dictionary.

### Q7

```text
cd /home/project/final_project
python3
>>> from EmotionDetection.emotion_detection import emotion_detector
>>> emotion_detector("I am really mad about this")
```

Paste the real session. The dictionary must contain `'dominant_emotion': 'anger'`.

### Q16

```text
cd /home/project/final_project
pylint server.py
```

Paste the complete real output and confirm the final rating is `10.00/10` before submitting.
