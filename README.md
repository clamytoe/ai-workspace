# 🧠 AI Workspace  

> *A GPU‑Accelerated, Batteries‑Included Development Platform for Modern AI & Data Science*

![Python version][python-version]
![Latest version][latest-version]
[![GitHub issues][issues-image]][issues-url]
[![GitHub forks][fork-image]][fork-url]
[![GitHub Stars][stars-image]][stars-url]
[![License][license-image]][license-url]

<!-- ![Quickstart](docs/quickstart.gif) -->

A fully containerized, GPU‑accelerated development environment engineered for **AI research**, **ML prototyping**, **data science**, and **Python application development**.  
Designed for **reliability**, **reproducibility**, and **developer happiness**.

This project started as a simple Cookiecutter template — and evolved into a **production‑ready ML platform** with a curated toolchain, optimized GPU stack, and a clean, opinionated workflow.

If you want a workspace that “just works,” this is it.

## 🚀 Why This Workspace Exists

Modern AI development is messy:

- conflicting CUDA versions  
- fragile Python environments  
- slow dependency solves  
- inconsistent tooling  
- notebooks scattered everywhere  
- model files clogging Git  
- APIs hacked together as an afterthought  

This workspace solves all of that.

You get a **single, unified environment** that handles:

- GPU‑accelerated training  
- model serving  
- data exploration  
- documentation  
- reproducible builds  
- clean project structure  
- modern Python tooling  
- and a developer experience that feels *premium*  

All inside Docker.  
All powered by micromamba.  
All with one command.

## ✨ Highlights

## ⚡ GPU‑Accelerated AI Stack

- **PyTorch** with CUDA 12.4  
- **TensorFlow GPU** via `tensorflow[and-cuda]`  
- CUDA‑optimized Docker base image  
- Automatic GPU detection utilities  
- TensorBoard preconfigured and auto‑launching  

## 📊 Data Science & ML Ecosystem

- NumPy, Pandas, Polars, SciPy, scikit‑learn  
- Statsmodels, Seaborn, Matplotlib  
- Hugging Face Transformers + Datasets  
- NLTK for classical NLP  
- OpenCV + imutils for computer vision  
- Dask for parallel workloads  

## 🧪 JupyterLab Experience

- Auto‑opens in your browser  
- Dark theme enabled  
- Preconfigured workspace layout  
- Starter notebooks included  
- TensorBoard integrated  

## 🌐 FastAPI Backend

- Hot‑reload development  
- GPU‑aware inference endpoints  
- `/health` and `/gpu` diagnostics  
- Optional model loading (no crashes if missing)  
- Clean project structure for routers/services  

## 🛠️ Developer Experience

- VS Code devcontainer support  
- Makefile with intuitive commands  
- Pre‑commit hooks (Ruff, Black, Mypy, Pytest)  
- Rich logging, dotenv support, orjson for speed  
- BeautifulSoup + Requests for scraping  
- Sphinx for documentation  

## 📁 Clean, Professional Project Structure

Every major directory includes:

- a **README** explaining its purpose  
- a **.gitignore** preventing accidental commits  
- a structure that scales with real projects  

This repo feels like a real product — because it is.

## 📦 Project Structure

```bash
ai-workspace/
├── .devcontainer/            # VS Code container configuration
├── .vscode/                  # Editor settings & recommended extensions
├── .pre-commit-config.yaml   # Linting, formatting, type-checking hooks
├── api/                      # FastAPI application
├── conf/                     # Tooling + Jupyter configuration
├── data/                     # Local datasets (gitignored)
├── docs/                     # Documentation, GIFs, diagrams, Sphinx
├── models/                   # Model artifacts (gitignored)
├── notebooks/                # Jupyter notebooks
├── scripts/                  # Utility scripts
├── Dockerfile                # GPU-enabled micromamba image
├── docker-compose.yml        # Orchestration
├── environment.yml           # Single source of truth for dependencies
├── Makefile                  # Developer workflow automation
└── README.md
```

## 🛠️ Setup

### 1. Clone the repository

```bash
git clone git@github.com:clamytoe/ai-workspace.git
cd ai-workspace
```

### 2. Build and start the environment

```bash
docker compose up --build
```

### 3. Open in VS Code

- VS Code detects the `.devcontainer` folder  
- Choose **“Reopen in Container”**  
- JupyterLab auto‑opens  

### 4. Verify GPU support

```bash
make gpu-test
```

## 🧪 Development Workflow

### Lint, format, type‑check, test

```bash
make lint
make format
make typecheck
make test
```

### Run JupyterLab

```bash
make jupyter
```

### Run TensorBoard

```bash
make tensorboard
```

### Run FastAPI

```bash
make api
```

Access it at:

```bash
http://localhost:8000
```

## 📊 Automatic Service

When the container starts, both **JupyterLab** and **TensorBoard** launch. 
JupyterLab and TensorBoard launch automatically.
You do not need to run `make jupyter` or `make tensorboard` unless you want to restart them manually.

These services start as part of the container’s `CMD` and remain active for the lifetime of the container.

### JupyterLab  

JupyterLab runs at:

```bash
http://localhost:8888
```

JupyterLab serves notebooks from:

```bash
/workspace/notebooks
```

This directory is mounted from the host via Docker Compose and contains all project notebooks.

### TensorBoard  

TensorBoard runs at:

```bash
http://localhost:6006
```

Logs stored in:

```bash
/workspace/notebooks/logs
```

## 🧬 Conda Environment

All dependencies are defined in:

```bash
environment.yml
```

This file is the **single source of truth** for:

- Python version  
- CUDA‑enabled PyTorch  
- TensorFlow GPU  
- Data science stack  
- NLP + CV libraries  
- Dev tools  
- JupyterLab  
- FastAPI backend  

### Root Environment Design

This project uses a *single root Conda environment* inside the container rather than a named environment. This is intentional:

- Containers already provide isolation
- Micromamba installs cleanly into a fresh prefix
- No activation scripts are required
- All tools (Jupyter, TensorBoard, FastAPI) share the same Python

The environment is installed into:

```bash
/opt/conda
```

and is available automatically on container startup.

### Setuptools Version Pin

TensorBoard requires `pkg_resources`, which was removed from setuptools starting in version 82. To maintain compatibility, the container explicitly installs:

```bash
setuptools < 82
```

via pip after the micromamba environment is created.

This ensures TensorBoard and other tools relying on pkg_resources continue to function.

## 🛡️ Requirements

- NVIDIA GPU  
- NVIDIA drivers supporting CUDA 13.x+  
- Docker + Docker Compose  
- VS Code (optional but recommended)  

## 🎯 Summary

This workspace gives you:

- A reproducible GPU‑accelerated AI environment  
- A modern Python toolchain  
- A clean developer experience  
- A ready‑to‑use FastAPI backend  
- A polished JupyterLab interface  
- A professional project structure  
- A single `environment.yml` to rule them all  

It’s everything you need to build, train, test, and serve AI models —  
**without fighting your environment ever again.**

## License

Distributed under the terms of the [MIT](https://opensource.org/licenses/MIT) license.

## Issues

If you encounter any problems, please [file an issue](https://github.com/clamytoe/ai-workspace/issues).

## Changelog

- **v0.1.0** — Initial commit.
- **v0.2.0** — Added CUDA‑enabled Docker base image and initial Dockerfile.
- **v0.3.0** — Introduced Conda environment with core data‑science stack.
- **v0.4.0** — Added GPU‑accelerated PyTorch (CUDA 12.4) and TensorFlow GPU.
- **v0.5.0** — Implemented Docker Compose for simplified orchestration.
- **v0.6.0** — Added VS Code devcontainer support with auto‑open JupyterLab.
- **v0.7.0** — Integrated Ruff, Black, Mypy, Pytest, and pre‑commit hooks.
- **v0.8.0** — Added JupyterLab workspace layout and starter notebook.
- **v0.9.0** — Added TensorBoard auto‑launch and GPU test utilities.
- **v0.10.0** — Introduced FastAPI backend with Uvicorn for model serving.
- **v0.11.0** — Cleaned up Dockerfile, removed legacy scripts, unified environment.yml.
- **v0.12.0** — Added Makefile automation for API, Jupyter, TensorBoard, and GPU tests.
- **v0.13.0** — Finalized documentation and project structure for public release.
- **v0.14.0** — Replaced Miniconda with Micromamba for dramatically faster environment solves.
- **v0.15.0** — Added multi-stage Docker build to reduce final image size and improve caching.
- **v0.16.0** — Implemented optimized channel configuration (conda-forge, pytorch, nvidia) and removed defaults.
- **v0.17.0** — Added FastAPI hot‑reload support and Makefile target for API development workflow.
- **v0.18.0** — Introduced model-serving templates for PyTorch and TensorFlow GPU inference.
- **v0.19.0** — Added JupyterLab + TensorBoard runtime integration to the micromamba-based image.
- **v0.20.0** — Improved Docker caching strategy for environment.yml and CUDA layers.
- **v0.21.0** — Finalized micromamba-powered GPU workspace with production-ready runtime image.
- **v0.22.0** — Added optional model-loading logic to FastAPI with graceful fallback when no model is present.
- **v0.23.0** — Introduced `/health` and `/gpu` diagnostic endpoints for API observability and GPU introspection.
- **v0.24.0** — Added Hugging Face `transformers` and `datasets` support to the environment for modern NLP workflows.
- **v0.25.0** — Added Polars for high‑performance DataFrame operations and BeautifulSoup + Requests for web scraping utilities.
- **v0.26.0** — Added Sphinx and sphinx‑autobuild for documentation generation and developer onboarding.
- **v0.27.0** — Added pypdf and other lightweight utilities (tqdm, python‑dotenv, orjson) to enhance developer experience.
- **v0.28.0** — Created structured READMEs for `models/`, `data/`, `notebooks/`, `scripts/`, `api/`, and `conf/` directories.
- **v0.29.0** — Added robust `.gitignore` files for `models/`, `data/`, `notebooks/`, `scripts/`, and `conf/` to prevent accidental commits of large or sensitive files.
- **v0.30.0** — Finalized repository structure as a polished, production‑ready ML starter workspace with clear conventions, documentation, and extensibility.
- **v0.31.0** — Environment stabilization & notebook path fixes.

[python-version]:https://img.shields.io/badge/python-3.11-brightgreen.svg
[latest-version]:https://img.shields.io/badge/version-0.31.0-blue.svg
[issues-image]:https://img.shields.io/github/issues/clamytoe/ai-workspace.svg
[issues-url]:https://github.com/clamytoe/ai-workspace/issues
[fork-image]:https://img.shields.io/github/forks/clamytoe/ai-workspace.svg
[fork-url]:https://github.com/clamytoe/ai-workspace/network
[stars-image]:https://img.shields.io/github/stars/clamytoe/ai-workspace.svg
[stars-url]:https://github.com/clamytoe/ai-workspace/stargazers
[license-image]:https://img.shields.io/github/license/clamytoe/ai-workspace.svg
[license-url]:https://github.com/clamytoe/ai-workspace/blob/master/LICENSE
