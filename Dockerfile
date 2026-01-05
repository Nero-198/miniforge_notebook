FROM condaforge/miniforge3:25.11.0-0

SHELL ["/bin/bash", "-lc"]

# Base OS tools for convenience.
RUN apt-get update && apt-get install -y \
    tree \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# Install CPU-only scientific stack.
RUN mamba install -y -c conda-forge \
    python=3.11 \
    ipython \
    ipykernel \
    numpy \
    scipy \
    pyfftw \
    scikit-learn \
    pytorch \
    jax \
    jaxlib \
    && mamba clean -afy

# CuPy requires CUDA; install only when building a CUDA image.
# RUN mamba install -y -c conda-forge cupy && mamba clean -afy
