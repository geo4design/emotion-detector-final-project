# Replacement answers for the six failed questions

Do not change Q2, Q4, Q5, Q6, Q9, Q11, Q12, Q13, Q14 or Q15; those already received full credit.

## Q1 — URL
https://github.com/geo4design/emotion-detector-final-project/blob/main/README.md

Only submit after Pi pushes the corrected README containing `# Final Project` and `The name of this project is Final Project.`

## Q3 — LIVE terminal output
Run this in the IBM Skills Network project root `/home/project/final_project`:

```text
cd /home/project/final_project
python3
>>> from emotion_detection import emotion_detector
>>> emotion_detector("I am so happy I am doing this.")
```

Copy the complete real terminal session. It must visibly include `/home/project/final_project`, the exact import, and the returned Watson dictionary.

## Q7 — LIVE package validation output
Run:

```text
cd /home/project/final_project
python3
>>> from EmotionDetection.emotion_detection import emotion_detector
>>> emotion_detector("I hate working long hours.")
```

Copy the complete real session. It must visibly include the exact import and a returned dictionary whose `dominant_emotion` is `anger`.

## Q8 — corrected test_emotion_detection.py
Paste the corrected repository file. The required import is:

```python
from EmotionDetection.emotion_detection import emotion_detector
```

## Q10 — corrected server.py
Paste the corrected repository file. The required import is:

```python
from EmotionDetection.emotion_detection import emotion_detector
```

## Q16 — LIVE Pylint terminal output
Run:

```text
cd /home/project/final_project
pylint server.py
```

Paste the complete real output. The final rating must say `10.00/10`.
