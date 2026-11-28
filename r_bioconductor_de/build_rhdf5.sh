#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="${DOCKER_IMAGE:-rnaseq/r_de:latest}"

echo "=== Building bioconductor-rhdf5 layer into ${IMAGE_NAME} ==="
docker build -t "${IMAGE_NAME}" - << 'EOF'
ARG BASE_IMAGE=rnaseq/r_de:latest
FROM ${BASE_IMAGE}
USER root
RUN micromamba install -y -n base -c conda-forge -c bioconda bioconductor-rhdf5 && micromamba clean -a -y
EOF

echo "=== Verifying rhdf5 and tximport inside ${IMAGE_NAME} ==="
docker run --rm "${IMAGE_NAME}" Rscript -e "library(rhdf5); library(tximport); cat('RHDF5_AND_TXIMPORT_READY\n')"
