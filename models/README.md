# 📦 Models Directory

This directory is reserved for **machine learning models** used by the application.  
It’s intentionally empty so developers can bring their own models, train new ones, or download pre‑trained weights as needed.

## What belongs here

You can store any model artifacts your project needs, including:

- **PyTorch `.pt` or `.pth` files**  
- **TensorFlow SavedModels** (`saved_model.pb`, variables folder)  
- **ONNX models** (`.onnx`)  
- **Tokenizer files** (e.g., Hugging Face `tokenizer.json`)  
- **Model configs** (`config.json`, `params.yaml`)  
- **Checkpoints** from training runs  
- **Exported weights** from fine‑tuning or transfer learning  

If the application expects a default model, place it here and update the path in your API code.

## How the API uses this folder

The FastAPI app looks for a model at:

```bash
/models/model.pt
```

If the file exists, the API loads it at startup.  
If it doesn’t, the API still runs — it simply returns a friendly error or a dummy prediction depending on your configuration.

This makes development smoother and avoids crashes when no model is present.

## Recommended structure

You can organize this folder however you like, but here’s a common pattern:

```bash
models/
├── model.pt                # PyTorch model (optional)
├── tokenizer.json          # Tokenizer (optional)
├── config.json             # Model config (optional)
└── README.md               # This file
```

For TensorFlow:

```bash
models/
└── my_tf_model/
    ├── saved_model.pb
    └── variables/
```

For Hugging Face:

```bash
models/
└── my_hf_model/
    ├── config.json
    ├── tokenizer.json
    ├── model.safetensors
    └── special_tokens_map.json
```

## Tips for developers

- **Large models should not be committed to Git.**  
  Add them to `.gitignore` or use Git LFS if needed.

- **Document your model.**  
  If you add a model, include a short note about:
  - where it came from  
  - how it was trained  
  - expected input/output format  

- **Use consistent naming.**  
  `model.pt` is the default expected by the API, but you can change it.

## Need a model?

If you’re just getting started, you can:

- Train a small model in the `notebooks/` directory  
- Export it to this folder  
- Or download a pre‑trained model from Hugging Face or PyTorch Hub  

The API will pick it up automatically once it’s placed here.
