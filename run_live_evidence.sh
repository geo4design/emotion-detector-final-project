#!/usr/bin/env bash
set -euo pipefail

mkdir -p submission_answers

printf '\nCurrent directory (grader expects /home/project/final_project for Q3):\n'
pwd

printf '\n[1/6] Installing requirements...\n'
python3 -m pip install -r requirements.txt

printf '\n[2/6] Task 2 — exact root-level import + live Watson result...\n'
{
  printf '%s$ python3\n' "$(pwd)"
  printf '>>> from emotion_detection import emotion_detector\n'
  printf '>>> emotion_detector("I am so happy I am doing this.")\n'
  python3 - <<'PY'
from emotion_detection import emotion_detector
print(emotion_detector("I am so happy I am doing this."))
PY
  printf '>>>\n'
} | tee submission_answers/2b_application_creation_live.txt

printf '\n[3/6] Task 3 — formatted output...\n'
python3 - <<'PY' | tee submission_answers/3b_formatted_output_test_live.txt
from EmotionDetection.emotion_detection import emotion_detector
print(emotion_detector("I am so happy I am doing this."))
PY

printf '\n[4/6] Task 4 — exact package import + anger result...\n'
{
  printf '%s$ python3\n' "$(pwd)"
  printf '>>> from EmotionDetection.emotion_detection import emotion_detector\n'
  printf '>>> emotion_detector("I hate working long hours.")\n'
  python3 - <<'PY'
from EmotionDetection.emotion_detection import emotion_detector
print(emotion_detector("I hate working long hours."))
PY
  printf '>>>\n'
} | tee submission_answers/4b_packaging_test_live.txt

printf '\n[5/6] Running unit tests...\n'
python3 -m unittest test_emotion_detection.py -v 2>&1 \
  | tee submission_answers/5b_unit_testing_result_live.txt

printf '\n[6/6] Running pylint...\n'
pylint server.py 2>&1 | tee submission_answers/8b_static_code_analysis_live.txt

printf '\nCHECK BEFORE SUBMITTING:\n'
printf 'Q3 file must show the exact root import and the expected project path.\n'
printf 'Q7 file must show the exact package import and dominant_emotion anger.\n'
printf 'Q16 file must end with a Pylint rating of 10.00/10.\n'
