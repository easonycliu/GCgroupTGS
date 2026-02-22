ARG BASE_IMAGE=nvidia/cuda:12.9.1-cudnn-devel-ubuntu22.04
FROM ${BASE_IMAGE}

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake patchelf \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /hijack
CMD ["bash", "build.sh"]
