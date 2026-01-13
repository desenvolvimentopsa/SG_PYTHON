# PARTE COMUM A TODAS AS IMAGENS
FROM python:3.12-slim AS parte_comum
ARG INSTALL_GCC

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

RUN apt-get update && apt-get install -y \
    locales vim iputils-ping && \
    locale-gen en_US.UTF-8 && \
    apt-get clean && rm -rf /var/lib/apt/lists/* && \
    pip install unidecode;

RUN if [ "$INSTALL_GCC" = "true" ]; then \
        apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        && apt-get clean && apt-get autoremove \
        && rm -rf /var/lib/apt/lists/*; \
    fi
