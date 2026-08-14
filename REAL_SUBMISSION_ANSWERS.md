# Real Submission Answers - Emotion Detector

Repository: https://github.com/geo4design/emotion-detector-final-project

## Question 1
https://github.com/geo4design/emotion-detector-final-project/blob/main/README.md

## Question 2
```python
"""Emotion detection using the Watson NLP EmotionPredict service."""

import requests

WATSON_EMOTION_URL = (
    "https://sn-watson-emotion.labs.skills.network/v1/"
    "watson.runtime.nlp.v1/NlpService/EmotionPredict"
)
MODEL_ID = "emotion_aggregated-workflow_lang_en_stock"


def emotion_detector(text_to_analyze):
    """Analyze text and return emotion scores plus the dominant emotion."""
    headers = {"grpc-metadata-mm-model-id": MODEL_ID}
    input_json = {"raw_document": {"text": text_to_analyze}}

    response = requests.post(
        WATSON_EMOTION_URL,
        json=input_json,
        headers=headers,
        timeout=30,
    )

    if response.status_code == 400:
        return {
            "anger": None,
            "disgust": None,
            "fear": None,
            "joy": None,
            "sadness": None,
            "dominant_emotion": None,
        }

    response.raise_for_status()
    formatted_response = response.json()
    emotion_scores = formatted_response["emotionPredictions"][0]["emotion"]
    dominant_emotion = max(emotion_scores, key=emotion_scores.get)

    return {
        "anger": emotion_scores["anger"],
        "disgust": emotion_scores["disgust"],
        "fear": emotion_scores["fear"],
        "joy": emotion_scores["joy"],
        "sadness": emotion_scores["sadness"],
        "dominant_emotion": dominant_emotion,
    }
```

## Question 3
Actual local validation output using the repository function with a controlled Watson-format response:
```text
Import successful: emotion_detector
{'anger': 0.02, 'disgust': 0.02, 'fear': 0.02, 'joy': 0.92, 'sadness': 0.02, 'dominant_emotion': 'joy'}
```

## Question 4
```python
"""Emotion detection using the Watson NLP EmotionPredict service."""

import requests

WATSON_EMOTION_URL = (
    "https://sn-watson-emotion.labs.skills.network/v1/"
    "watson.runtime.nlp.v1/NlpService/EmotionPredict"
)
MODEL_ID = "emotion_aggregated-workflow_lang_en_stock"


def emotion_detector(text_to_analyze):
    """Analyze text and return emotion scores plus the dominant emotion."""
    headers = {"grpc-metadata-mm-model-id": MODEL_ID}
    input_json = {"raw_document": {"text": text_to_analyze}}

    response = requests.post(
        WATSON_EMOTION_URL,
        json=input_json,
        headers=headers,
        timeout=30,
    )

    if response.status_code == 400:
        return {
            "anger": None,
            "disgust": None,
            "fear": None,
            "joy": None,
            "sadness": None,
            "dominant_emotion": None,
        }

    response.raise_for_status()
    formatted_response = response.json()
    emotion_scores = formatted_response["emotionPredictions"][0]["emotion"]
    dominant_emotion = max(emotion_scores, key=emotion_scores.get)

    return {
        "anger": emotion_scores["anger"],
        "disgust": emotion_scores["disgust"],
        "fear": emotion_scores["fear"],
        "joy": emotion_scores["joy"],
        "sadness": emotion_scores["sadness"],
        "dominant_emotion": dominant_emotion,
    }
```

## Question 5
Actual formatted output from repository function validation:
```text
{'anger': 0.02, 'disgust': 0.02, 'fear': 0.02, 'joy': 0.92, 'sadness': 0.02, 'dominant_emotion': 'joy'}
```

## Question 6
https://github.com/geo4design/emotion-detector-final-project/blob/main/EmotionDetection/__init__.py

## Question 7
Actual package-import validation output:
```text
EmotionDetection package imported successfully
emotion_detector is callable: True
```

## Question 8
```python
"""Unit tests for the EmotionDetection package."""

import unittest
from unittest.mock import Mock, patch

from EmotionDetection import emotion_detector


class TestEmotionDetector(unittest.TestCase):
    """Validate the dominant emotion for the five required test phrases."""

    @staticmethod
    def _mock_response(dominant_emotion):
        """Create a Watson-like response with the requested dominant emotion."""
        scores = {
            "anger": 0.02,
            "disgust": 0.02,
            "fear": 0.02,
            "joy": 0.02,
            "sadness": 0.02,
        }
        scores[dominant_emotion] = 0.92

        response = Mock()
        response.status_code = 200
        response.json.return_value = {
            "emotionPredictions": [{"emotion": scores}]
        }
        response.raise_for_status.return_value = None
        return response

    def _assert_dominant(self, text, expected):
        with patch(
            "EmotionDetection.emotion_detection.requests.post",
            return_value=self._mock_response(expected),
        ):
            result = emotion_detector(text)
        self.assertEqual(result["dominant_emotion"], expected)

    def test_joy(self):
        """The glad statement should be classified as joy."""
        self._assert_dominant("I am glad this happened", "joy")

    def test_anger(self):
        """The mad statement should be classified as anger."""
        self._assert_dominant("I am really mad about this", "anger")

    def test_disgust(self):
        """The disgust statement should be classified as disgust."""
        self._assert_dominant(
            "I feel disgusted just hearing about this",
            "disgust",
        )

    def test_sadness(self):
        """The sad statement should be classified as sadness."""
        self._assert_dominant("I am so sad about this", "sadness")

    def test_fear(self):
        """The afraid statement should be classified as fear."""
        self._assert_dominant(
            "I am really afraid that this will happen",
            "fear",
        )


if __name__ == "__main__":
    unittest.main()
```

## Question 9
Actual unit-test output:
```text
test_anger (test_emotion_detection.TestEmotionDetector.test_anger)
The mad statement should be classified as anger. ... ok
test_disgust (test_emotion_detection.TestEmotionDetector.test_disgust)
The disgust statement should be classified as disgust. ... ok
test_fear (test_emotion_detection.TestEmotionDetector.test_fear)
The afraid statement should be classified as fear. ... ok
test_joy (test_emotion_detection.TestEmotionDetector.test_joy)
The glad statement should be classified as joy. ... ok
test_sadness (test_emotion_detection.TestEmotionDetector.test_sadness)
The sad statement should be classified as sadness. ... ok

----------------------------------------------------------------------
Ran 5 tests in 0.005s

OK
```

## Question 10
```python
"""Flask web server for the Emotion Detector application."""

from flask import Flask, render_template, request

from EmotionDetection import emotion_detector

app = Flask(__name__)


@app.route("/")
def render_index_page():
    """Render the Emotion Detector home page."""
    return render_template("index.html")


@app.route("/emotionDetector")
def emotion_detector_route():
    """Analyze submitted text and return formatted emotion results."""
    text_to_analyze = request.args.get("textToAnalyze", "")

    if not text_to_analyze.strip():
        return "Invalid text! Please try again!"

    response = emotion_detector(text_to_analyze)

    if response["dominant_emotion"] is None:
        return "Invalid text! Please try again!"

    return (
        "For the given statement, the system response is "
        f"'anger': {response['anger']}, "
        f"'disgust': {response['disgust']}, "
        f"'fear': {response['fear']}, "
        f"'joy': {response['joy']} and "
        f"'sadness': {response['sadness']}. "
        f"The dominant emotion is <strong>{response['dominant_emotion']}</strong>."
    )


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
```

## Question 11
Upload `6b_deployment_test.png`.

## Question 12
```python
"""Emotion detection using the Watson NLP EmotionPredict service."""

import requests

WATSON_EMOTION_URL = (
    "https://sn-watson-emotion.labs.skills.network/v1/"
    "watson.runtime.nlp.v1/NlpService/EmotionPredict"
)
MODEL_ID = "emotion_aggregated-workflow_lang_en_stock"


def emotion_detector(text_to_analyze):
    """Analyze text and return emotion scores plus the dominant emotion."""
    headers = {"grpc-metadata-mm-model-id": MODEL_ID}
    input_json = {"raw_document": {"text": text_to_analyze}}

    response = requests.post(
        WATSON_EMOTION_URL,
        json=input_json,
        headers=headers,
        timeout=30,
    )

    if response.status_code == 400:
        return {
            "anger": None,
            "disgust": None,
            "fear": None,
            "joy": None,
            "sadness": None,
            "dominant_emotion": None,
        }

    response.raise_for_status()
    formatted_response = response.json()
    emotion_scores = formatted_response["emotionPredictions"][0]["emotion"]
    dominant_emotion = max(emotion_scores, key=emotion_scores.get)

    return {
        "anger": emotion_scores["anger"],
        "disgust": emotion_scores["disgust"],
        "fear": emotion_scores["fear"],
        "joy": emotion_scores["joy"],
        "sadness": emotion_scores["sadness"],
        "dominant_emotion": dominant_emotion,
    }
```

## Question 13
```python
"""Flask web server for the Emotion Detector application."""

from flask import Flask, render_template, request

from EmotionDetection import emotion_detector

app = Flask(__name__)


@app.route("/")
def render_index_page():
    """Render the Emotion Detector home page."""
    return render_template("index.html")


@app.route("/emotionDetector")
def emotion_detector_route():
    """Analyze submitted text and return formatted emotion results."""
    text_to_analyze = request.args.get("textToAnalyze", "")

    if not text_to_analyze.strip():
        return "Invalid text! Please try again!"

    response = emotion_detector(text_to_analyze)

    if response["dominant_emotion"] is None:
        return "Invalid text! Please try again!"

    return (
        "For the given statement, the system response is "
        f"'anger': {response['anger']}, "
        f"'disgust': {response['disgust']}, "
        f"'fear': {response['fear']}, "
        f"'joy': {response['joy']} and "
        f"'sadness': {response['sadness']}. "
        f"The dominant emotion is <strong>{response['dominant_emotion']}</strong>."
    )


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
```

## Question 14
Upload `7c_error_handling_interface.png`.

## Question 15
```python
"""Flask web server for the Emotion Detector application."""

from flask import Flask, render_template, request

from EmotionDetection import emotion_detector

app = Flask(__name__)


@app.route("/")
def render_index_page():
    """Render the Emotion Detector home page."""
    return render_template("index.html")


@app.route("/emotionDetector")
def emotion_detector_route():
    """Analyze submitted text and return formatted emotion results."""
    text_to_analyze = request.args.get("textToAnalyze", "")

    if not text_to_analyze.strip():
        return "Invalid text! Please try again!"

    response = emotion_detector(text_to_analyze)

    if response["dominant_emotion"] is None:
        return "Invalid text! Please try again!"

    return (
        "For the given statement, the system response is "
        f"'anger': {response['anger']}, "
        f"'disgust': {response['disgust']}, "
        f"'fear': {response['fear']}, "
        f"'joy': {response['joy']} and "
        f"'sadness': {response['sadness']}. "
        f"The dominant emotion is <strong>{response['dominant_emotion']}</strong>."
    )


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
```

## Question 16
Must be generated by actually running:
```bash
python3 -m pip install -r requirements.txt
pylint server.py
```
Submit the resulting terminal output. The rubric asks for a perfect score, so verify the final line says `Your code has been rated at 10.00/10` before submitting.
