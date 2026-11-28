FROM mambaorg/micromamba:1.5.8

USER root
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    procps \
    gzip \
    coreutils \
    findutils \
    && rm -rf /var/lib/apt/lists/*

USER $MAMBA_USER
RUN micromamba install -y -n base -c conda-forge -c bioconda \
    hisat2=2.2.1 \
    samtools=1.20 \
    rseqc \
    seqtk \
    ucsc-gtftogenepred \
    ucsc-genepredtobed \
    && micromamba clean --all --yes

ENV PATH="/opt/conda/bin:${PATH}"
