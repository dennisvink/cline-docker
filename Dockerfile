FROM node:20-bullseye

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      build-essential \
      ca-certificates \
      clang \
      curl \
      git \
      libssl-dev \
      python3 \
      python3-pip \
      vim && \
    rm -rf /var/lib/apt/lists/*

RUN npm install -g cline

WORKDIR /workspace
ENTRYPOINT ["/bin/bash"]

