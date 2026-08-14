# Emotion Detector Final Project — Submission Guide

This package is organized around all 16 grading questions. The application code uses the Watson NLP EmotionPredict endpoint, packages the detector as `EmotionDetection`, deploys it with Flask, handles blank-input errors, and includes the five required emotion unit-test cases.

## Before answering the assignment

### Step 1 — Extract the package

Extract `emotion_detector_final_submission.zip` and open a terminal in the extracted `emotion_detector_final` folder.

### Step 2 — Create and publish the GitHub repository

Create a **public** GitHub repository named `emotion-detector-final-project`. Do not initialize it with extra files. Then run:

```bash
git init
git add .
git commit -m "Complete Emotion Detector final project"
git branch -M main
git remote add origin https://github.com/YOUR_GITHUB_USERNAME/emotion-detector-final-project.git
git push -u origin main
```

After the push, verify both URLs in a private/incognito browser window:

```text
https://github.com/YOUR_GITHUB_USERNAME/emotion-detector-final-project/blob/main/README.md
https://github.com/YOUR_GITHUB_USERNAME/emotion-detector-final-project/blob/main/EmotionDetection/__init__.py
```

### Step 3 — Run the project in the IBM Skills Network lab

The Watson host is intended to be reachable from the IBM Skills Network environment. In that environment run:

```bash
python3 -m pip install -r requirements.txt
./run_live_evidence.sh
```

This produces the live terminal evidence files for Questions 3, 5, 7, 9, and 16.

### Step 4 — Start Flask and capture the live screenshots

Run:

```bash
python3 server.py
```

Open the application preview or `http://127.0.0.1:5000`.

For **Question 11**, type:

```text
I am glad this happened
```

Click **Analyze emotion**. Capture the page showing the emotion scores and dominant emotion. Save it exactly as:

```text
6b_deployment_test.png
```

For **Question 14**, clear the text box and click **Analyze emotion** with a blank input. Capture the page showing:

```text
Invalid text! Please try again!
```

Save it exactly as:

```text
7c_error_handling_interface.png
```

Two prepared reference PNGs with those names are included in the package. For the strongest submission, replace them with screenshots from your own live Flask run before upload.

---

# Question-by-question answers

## Question 1 — URL — Task 1

Submit your public README URL:

```text
https://github.com/YOUR_GITHUB_USERNAME/emotion-detector-final-project/blob/main/README.md
```

File reference: `README.md`

## Question 2 — TEXT — Task 2 Activity 1

Copy and paste the complete contents of:

```text
submission_answers/2a_emotion_detection.txt
```

This is the code from `EmotionDetection/emotion_detection.py`.

## Question 3 — TEXT — Task 2 Activity 2

After running `./run_live_evidence.sh` in the IBM lab, copy and paste:

```text
submission_answers/2b_application_creation_live.txt
```

A locally validated controlled-response version is also included as `submission_answers/2b_application_creation.txt`, but the live IBM-lab output is preferred.

## Question 4 — TEXT — Task 3 Activity 1

Copy and paste:

```text
submission_answers/3a_output_formatting.txt
```

The returned dictionary has exactly these keys:

```text
anger
disgust
fear
joy
sadness
dominant_emotion
```

## Question 5 — TEXT — Task 3 Activity 2

Copy and paste the live terminal output:

```text
submission_answers/3b_formatted_output_test_live.txt
```

It should display a dictionary with all five emotion scores plus `dominant_emotion`.

## Question 6 — URL — Task 4 Activity 1

Submit:

```text
https://github.com/YOUR_GITHUB_USERNAME/emotion-detector-final-project/blob/main/EmotionDetection/__init__.py
```

## Question 7 — TEXT — Task 4 Activity 2

Copy and paste:

```text
submission_answers/4b_packaging_test_live.txt
```

The first line should confirm that `EmotionDetection` imported successfully.

## Question 8 — TEXT — Task 5 Activity 1

Copy and paste:

```text
submission_answers/5a_unit_testing.txt
```

The tests include the five required expected dominant emotions: joy, anger, disgust, sadness, and fear.

## Question 9 — TEXT — Task 5 Activity 2

Copy and paste:

```text
submission_answers/5b_unit_testing_result_live.txt
```

The final line must show:

```text
OK
```

## Question 10 — TEXT — Task 6 Activity 1

Copy and paste:

```text
submission_answers/6a_server.txt
```

This is the final `server.py` Flask deployment code.

## Question 11 — UPLOAD — Task 6 Activity 2

Upload:

```text
6b_deployment_test.png
```

The image must show a successful analysis and the dominant emotion.

## Question 12 — TEXT — Task 7 Activity 1

Copy and paste:

```text
submission_answers/7a_error_handling_function.txt
```

The critical branch is the `response.status_code == 400` handling, which returns `None` for all five scores and for `dominant_emotion`.

## Question 13 — TEXT — Task 7 Activity 2

Copy and paste:

```text
submission_answers/7b_error_handling_server.txt
```

The server rejects blank input and returns `Invalid text! Please try again!`.

## Question 14 — UPLOAD — Task 7 Activity 3

Upload:

```text
7c_error_handling_interface.png
```

It should visibly show `Invalid text! Please try again!` after a blank submission.

## Question 15 — TEXT — Task 8 Activity 1

Copy and paste:

```text
submission_answers/8a_server_modified.txt
```

This is the cleaned `server.py` used for pylint analysis.

## Question 16 — TEXT — Task 8 Activity 2

In the IBM lab run:

```bash
pylint server.py
```

Or use `./run_live_evidence.sh`, which saves the output automatically. Copy and paste:

```text
submission_answers/8b_static_code_analysis_live.txt
```

Before submission, verify that the final rating is:

```text
Your code has been rated at 10.00/10
```

If it is not 10.00/10, do not submit Question 16 yet. Fix every pylint issue, rerun the command, and submit the new terminal output.

---

# Final pre-submission check

1. GitHub repository is public.
2. README URL opens while logged out.
3. `EmotionDetection/__init__.py` URL opens while logged out.
4. Questions 2, 4, 8, 10, 12, 13, and 15 contain code from the provided answer files.
5. Questions 3, 5, 7, 9, and 16 contain terminal output generated in your lab.
6. Question 11 uploads `6b_deployment_test.png`.
7. Question 14 uploads `7c_error_handling_interface.png`.
8. Pylint result is exactly 10.00/10 before final submission.
9. Do not submit the literal placeholder `YOUR_GITHUB_USERNAME`; replace it with your actual username.
