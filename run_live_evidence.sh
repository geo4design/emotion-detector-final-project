#!/usr/bin/env bash
set -euo pipefail

mkdir -p submission_answers

printf '\n[1/6] Installing requirements...\n'
python3 -m pip install -r requirements.txt

printf '\n[2/6] Capturing Task 2 live Watson output...\n'
python3 - <<'PY' | tee submission_answers/2b_application_creation_live.txt
from EmotionDetection.emotion_detection import emotion_detector
print("Import successful: emotion_detector")
print(emotion_detector("I am so happy I am doing this."))
PY

printf '\n[3/6] Capturing Task 3 formatted output...\n'
python3 - <<'PY' | tee submission_answers/3b_formatted_output_test_live.txt
from EmotionDetection import emotion_detector
print(emotion_detector("I am so happy I am doing this."))
PY

printf '\n[4/6] Capturing Task 4 package validation...\n'
python3 - <<'PY' | tee submission_answers/4b_packaging_test_live.txt
from EmotionDetection import emotion_detector
print("EmotionDetection package imported successfully")
print(emotion_detector("I am really mad about this"))
PY

printf '\n[5/6] Running unit tests...\n'
python3 -m unittest test_emotion_detection.py -v 2>&1 \
  | tee submission_answers/5b_unit_testing_result_live.txt

printf '\n[6/6] Running pylint...\n'
pylint server.py | tee submission_answers/8b_static_code_analysis_live.txt

printf '\nEvidence files generated. Next run: python3 server.py\n'
printf 'Then capture the two browser screenshots described in SUBMISSION_GUIDE.md.\n'
