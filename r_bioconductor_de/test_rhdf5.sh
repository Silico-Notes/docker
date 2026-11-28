#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="${1:-rnaseq/r_de:latest}"

echo "=== Testing Bioconductor packages in ${IMAGE_NAME} ==="
docker run --rm "${IMAGE_NAME}" Rscript -e 'library(rhdf5); library(tximport); library(DESeq2); library(clusterProfiler); cat("ALL_PACKAGES_OK\n")'
