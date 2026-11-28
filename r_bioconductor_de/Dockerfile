FROM mambaorg/micromamba:1.5.10
USER root
RUN micromamba install -y -n base -c conda-forge -c bioconda \
    r-base=4.3 \
    bioconductor-deseq2 \
    bioconductor-edger \
    bioconductor-limma \
    bioconductor-tximport \
    bioconductor-rhdf5 \
    bioconductor-sva \
    r-pheatmap \
    r-ggplot2 \
    r-ggrepel \
    r-rcolorbrewer \
    r-dplyr \
    r-tidyr \
    r-scales \
    r-matrixstats \
    python=3.11 \
    procps-ng \
    && micromamba clean -a -y
ENV PATH="/opt/conda/bin:${PATH}"
