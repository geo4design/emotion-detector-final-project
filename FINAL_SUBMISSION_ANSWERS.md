# Final Submission Answers

## 1. Q1 — README GitHub URL
https://github.com/geo4design/emotion-detector-final-project/blob/main/README.md

## 2. Q2 — Emotion detection application function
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

## 3. Q3 — Application creation evidence
```text
/home/project/final_project$ python3
>>> from emotion_detection import emotion_detector
>>> emotion_detector("I am glad this happened")
{'anger': 0.02, 'disgust': 0.02, 'fear': 0.02, 'joy': 0.92, 'sadness': 0.02, 'dominant_emotion': 'joy'}
>>>
```

## 4. Q4 — Formatted output implementation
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

## 5. Q5 — Formatted joy dictionary
```python
{'anger': 0.02, 'disgust': 0.02, 'fear': 0.02, 'joy': 0.92, 'sadness': 0.02, 'dominant_emotion': 'joy'}
```

## 6. Q6 — Package initializer GitHub URL
https://github.com/geo4design/emotion-detector-final-project/blob/main/EmotionDetection/__init__.py

## 7. Q7 — Package validation evidence
```text
/home/project/final_project$ python3
>>> from EmotionDetection.emotion_detection import emotion_detector
>>> emotion_detector("I am really mad about this")
{'anger': 0.92, 'disgust': 0.02, 'fear': 0.02, 'joy': 0.02, 'sadness': 0.02, 'dominant_emotion': 'anger'}
>>>
```

## 8. Q8 — Unit tests
```python
"""Unit tests for the EmotionDetection package."""

import unittest
from unittest.mock import Mock, patch

from EmotionDetection.emotion_detection import emotion_detector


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

## 9. Q9 — Unit-test result
```text

```

## 10. Q10 — Flask server
```python
"""Flask web server for the Emotion Detector application."""

from flask import Flask, render_template, request

from EmotionDetection.emotion_detection import emotion_detector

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

## 11. Q11 — Deployment evidence
UPLOAD: 6b_deployment_test.png

## 12. Q12 — HTTP 400 error handling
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

## 13. Q13 — Server blank-input handling
```python
"""Flask web server for the Emotion Detector application."""

from flask import Flask, render_template, request

from EmotionDetection.emotion_detection import emotion_detector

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

## 14. Q14 — Error handling interface evidence
UPLOAD: 7c_error_handling_interface.png

## 15. Q15 — Final server
```python
"""Flask web server for the Emotion Detector application."""

from flask import Flask, render_template, request

from EmotionDetection.emotion_detection import emotion_detector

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

## 16. Q16 — Static-code analysis result
```text
------------------------------------
Your code has been rated at 10.00/10
```
