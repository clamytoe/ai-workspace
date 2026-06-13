import os

import torch
from fastapi import FastAPI
from api.inference_torch import TorchModel

app = FastAPI()

MODEL_PATH = "/models/model.pt"
model = None

if os.path.exists(MODEL_PATH):
    model = TorchModel(MODEL_PATH)
else:
    print(f"⚠️ No model found at {MODEL_PATH}. Starting API without a model.")


@app.get("/health")
def health():
    return {"status": "ok", "model_loaded": model is not None}


@app.post("/load-model")
def load_model(path: str):
    global model
    model = TorchModel(path)
    return {"status": "model loaded", "path": path}


@app.get("/gpu")
def gpu_status():
    return {
        "torch_cuda_available": torch.cuda.is_available(),
        "torch_cuda_version": torch.version.cuda,
        "device_count": torch.cuda.device_count(),
        "device_name": (
            torch.cuda.get_device_name(0) if torch.cuda.is_available() else None
        ),
    }


@app.post("/predict")
def predict(payload: dict):
    if model is None:
        return {"error": "Model not loaded. Upload or train a model first."}
    return {"prediction": model.predict(payload["input"])}
