# syntax=docker/dockerfile:1
# Node 26 LTS (Lithium) con el parche de seguridad del 9 de diciembre de 2026.
FROM node:26.15.0-alpine3.24 AS base

# pnpm como binario autónomo, descargado de GitHub y verificado con SHA-256.
# npm no se usa: se elimina de la imagen junto con npx.
ARG PNPM_VERSION=12.29.0
ARG TARGETARCH
RUN set -eux; \
    case "$TARGETARCH" in \
      amd64) arch=x64;   sum=c996895e2487dc6946336576d188f24ac2ed315759f109bea0ef529deeac3b06 ;; \
      arm64) arch=arm64; sum=0743d9881b6fb531ed44c0c92fde9a064e77c0227d9762794e5efe4a5b7bad01 ;; \
      *) echo "Arquitectura no soportada: $TARGETARCH" >&2; exit 1 ;; \
    esac; \
    wget -qO /tmp/pnpm.tgz "https://github.com/pnpm/pnpm/releases/download/v${PNPM_VERSION}/pnpm-linux-${arch}-musl.tar.gz"; \
    echo "${sum}  /tmp/pnpm.tgz" | sha256sum -c -; \
    mkdir -p /opt/pnpm; \
    tar -xzf /tmp/pnpm.tgz -C /opt/pnpm; \
    ln -s /opt/pnpm/pnpm /usr/local/bin/pnpm; \
    rm /tmp/pnpm.tgz; \
    rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx; \
    pnpm --version

ENV CI=true
WORKDIR /app
RUN chown node:node /app
USER node

# --- Dependencias y servidor de desarrollo ---
FROM base AS dev

COPY --chown=node:node package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile

COPY --chown=node:node . .

EXPOSE 5173
CMD ["pnpm", "dev"]
