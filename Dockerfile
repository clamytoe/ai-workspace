############################
# Base image: build stage #
############################
FROM nvidia/cuda:12.4.1-cudnn-runtime-ubuntu22.04 AS base
LABEL maintainer="Martin Uribe"

# System dependencies
RUN apt-get update && apt-get install -y \
    wget git curl build-essential \
    libgtk2.0-dev \
    && rm -rf /var/lib/apt/lists/*

########################################
# CLEAN PREFIX: ensure /opt/conda is empty
########################################
RUN rm -rf /opt/conda

########################################
# Install micromamba into a CLEAN root #
########################################
ENV MAMBA_ROOT_PREFIX=/opt/conda

RUN curl -Ls https://micro.mamba.pm/api/micromamba/linux-64/latest \
    | tar -xvj -C /usr/local/bin --strip-components=1 bin/micromamba

# Initialize micromamba shell
SHELL ["/bin/bash", "-o", "pipefail", "-c"]
RUN eval "$(micromamba shell hook -s bash)"

# Copy environment file early for caching
COPY environment.yml /tmp/environment.yml

########################################
# Install ALL packages into root env   #
########################################
RUN micromamba install -y -f /tmp/environment.yml && \
    micromamba clean --all --yes

# Install setuptools
RUN /opt/conda/bin/pip install --force-reinstall "setuptools<82"

# Disable banner + auto-yes
RUN micromamba config set always_yes true && \
    micromamba config set show_banner false

###############################
# Runtime image: final stage #
###############################
FROM nvidia/cuda:12.4.1-cudnn-runtime-ubuntu22.04 AS runtime

ENV MAMBA_ROOT_PREFIX=/opt/conda

# Copy micromamba + root environment
COPY --from=base /opt/conda /opt/conda
COPY --from=base /usr/local/bin/micromamba /usr/local/bin/micromamba

# Add root environment to PATH
ENV PATH=/opt/conda/bin:$PATH

# Notebook workspace
RUN mkdir /notebooks
COPY conf/.jupyter /root/.jupyter
COPY conf/jupyterlab-workspace/default-workspace.json /root/.jupyter/lab/workspaces/default-workspace.json

# Expose Jupyter, TensorBoard, FastAPI
EXPOSE 8888 6006 8000
VOLUME /notebooks

########################################
# Launch Jupyter + TensorBoard cleanly #
########################################
CMD ["bash", "-c", "\
    tensorboard --logdir=/workspace/notebooks/logs --host=0.0.0.0 --port=6006 & \
    jupyter lab --ip=0.0.0.0 --no-browser --allow-root --notebook-dir=/workspace/notebooks \
"]
