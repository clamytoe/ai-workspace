# -----------------------------
# Python Project Makefile
# -----------------------------

PYTHON := python
PIP := pip
RUN := docker compose exec ai-workspace

.DEFAULT_GOAL := help

help:
	@echo ""
	@echo "Available commands:"
	@echo "  make help           Show this help message"
	@echo "  make format         Format code with Black"
	@echo "  make lint           Lint code with Ruff"
	@echo "  make typecheck      Run Mypy type checking"
	@echo "  make test           Run tests with Pytest"
	@echo "  make gpu-test       Run GPU verification script"
	@echo "  make torch-info     Show PyTorch information"
	@echo "  make jupyter        Open JupyterLab inside the container"
	@echo "  make tensorboard    Launch TensorBoard"
	@echo "  make api            Run FastAPI server"
	@echo "  make debug          Open a bash shell inside the container"
	@echo "  make reset          Reset the development environment"
	@echo ""

format:
	black .

lint:
	ruff check . --fix

typecheck:
	mypy .

test:
	pytest -q

gpu-test:
	$(RUN) python /workspace/scripts/gpu_test.py

torch-info:
	$(RUN) python -c "import torch; print('Torch:', torch.__version__); print('CUDA:', torch.cuda.is_available()); print('Build:', torch.version.cuda)"

jupyter:
	$(RUN) jupyter lab

tensorboard:
	$(RUN) tensorboard --logdir=/workspace/notebooks/logs --host=0.0.0.0 --port=6006

api:
	$(RUN) uvicorn api.main:app --host 0.0.0.0 --port=8000 --reload

debug:
	$(RUN) bash

reset:
	@echo "Resetting the development environment..."
	docker compose down -v
	docker system prune -af
	docker compose up --build

.PHONY: api jupyter tensorboard gpu-test torch-info debug reset
