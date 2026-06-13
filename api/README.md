# API Directory

This folder contains the FastAPI application code for the project. It includes:

- main.py — the application entrypoint
- inference modules for PyTorch and TensorFlow
- utility functions and services
- routers (if added later)

The API is designed to load models from the /models directory. If no model is
present, the API will still start and return a friendly error or dummy output.

Developers can extend this directory with additional routers, services, or
business logic as needed.
