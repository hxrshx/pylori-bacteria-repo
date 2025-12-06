#!/bin/bash

# Get conda environment paths
CONDA_PREFIX=$(conda info --base)
CONDA_ENV=$CONDA_PREFIX/envs/base

# Set library path to include conda openslide
export LD_LIBRARY_PATH=$CONDA_ENV/lib:$LD_LIBRARY_PATH

# Run QuPath with proper library path
exec QuPath/bin/QuPath "$@"
