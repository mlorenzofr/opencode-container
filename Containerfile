FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV PATH="/home/dev/.opencode/bin:${PATH}"
ENV TERM=xterm-256color

ENV XDG_CONFIG_HOME="/home/dev/.config" \
    XDG_DATA_HOME="/home/dev/.local/share" \
    XDG_STATE_HOME="/tmp/opencode-state" \
    XDG_CACHE_HOME="/tmp/opencode-cache"

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    git \
    ripgrep \
    bash \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 1000 -s /bin/bash dev
USER dev
WORKDIR /home/dev

RUN curl -fsSL https://opencode.ai/v2/install | bash

WORKDIR /workspace

ENTRYPOINT ["opencode"]
