import torch


class TorchModel:
    def __init__(self, path: str):
        try:
            self.model = torch.load(path, map_location="cpu")
            self.model.eval()
        except Exception:
            print(f"⚠️ Could not load model at {path}. Using dummy model.")
            self.model = None

    def predict(self, x):
        if self.model is None:
            return "dummy-prediction"
        with torch.no_grad():
            return self.model(x).tolist()
