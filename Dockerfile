# syntax=docker/dockerfile:1
FROM mcr.microsoft.com/devcontainers/typescript-node:24-trixie

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /usr/local/bin/
COPY --from=oven/bun:1 /usr/local/bin/bun /usr/local/bin/bun

RUN ln -sf /usr/local/bin/bun /usr/local/bin/bunx \
    && chmod 0755 /usr/local/bin/uv /usr/local/bin/uvx /usr/local/bin/bun

RUN su node -c "npm install -g @earendil-works/pi-coding-agent" \
    && npm cache clean --force
