# api/inference_tf.py
import tensorflow as tf


class TFModel:
    def __init__(self, model_path):
        self.model = tf.keras.models.load_model(model_path)

    def predict(self, x):
        return self.model.predict(x).tolist()
