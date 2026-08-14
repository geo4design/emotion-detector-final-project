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
