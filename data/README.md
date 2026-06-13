# 📁 Data Directory

This directory is reserved for **datasets used during development, experimentation, or training**.  
It is intentionally empty so developers can bring their own data without bloating the repository.

Most real datasets are too large to store in Git, so this folder acts as a local workspace for whatever data you need.

## What belongs here

You can place any project‑related data inside this folder, including:

- Raw datasets (CSV, JSON, Parquet, images, audio, etc.)
- Preprocessed or cleaned datasets
- Feature matrices or embeddings
- Downloaded datasets from Hugging Face, Kaggle, or other sources
- Temporary files created during exploration or training

This folder is **not** version‑controlled (except for this README), so feel free to use it as scratch space.

## How this folder is used

Typical workflows that use this directory:

- Jupyter notebooks loading local CSVs or Parquet files  
- FastAPI endpoints reading reference data  
- Training scripts saving intermediate artifacts  
- Preprocessing pipelines writing cleaned datasets  
- Experiments generating embeddings or cached features  

Nothing in this folder is required for the project to run — it’s purely for developer convenience.

## Recommended structure

You can organize your data however you like, but here’s a common pattern:

```bash
data/
├── raw/            # Original, unmodified datasets
├── processed/      # Cleaned or transformed data
├── external/       # Downloads from third‑party sources
├── interim/        # Temporary files, caches, embeddings
└── README.md       # This file
```

This keeps things tidy and makes it easy for others to understand your workflow.

## Important notes for developers

- **Do not commit datasets to Git.**  
  Large files slow down the repo and cause merge conflicts.

- **Use `.gitignore` to keep this folder clean.**  
  The included `.gitignore` prevents accidental commits of large files.

- **Document your data sources.**  
  If your project depends on a specific dataset, mention:
  - where to download it  
  - expected file names  
  - preprocessing steps  

- **Be mindful of sensitive data.**  
  Never store private or proprietary information here.

## Need sample data?

If you want to test the environment, you can drop in:

- A small CSV  
- A few images  
- A tiny Hugging Face dataset  
- A toy dataset from scikit‑learn  

Everything in this folder stays local to your machine.
