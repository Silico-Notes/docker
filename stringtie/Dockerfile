FROM mambaorg/micromamba:1.5.10
USER root
RUN micromamba install -y -n base -c conda-forge -c bioconda \
    stringtie \
    python=3.11 \
    procps-ng \
    && micromamba clean -a -y
ENV PATH="/opt/conda/bin:${PATH}"
