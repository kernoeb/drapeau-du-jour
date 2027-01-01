FROM oven/bun:1.5.0-slim@sha256:87bb0c95059d336a4f0eeb75385e4035a6027e7323ac0d91587c2fa83e44123d AS install
LABEL maintainer="kernoeb <kernoeb@protonmail.com>"

WORKDIR /app

# Cache packages
COPY package.json bun.lock bunfig.toml ./
RUN bun install --frozen-lockfile


##########################################################
FROM install AS check
# The type check of the .vue files needs the real Node: here, `node` is Bun (oven-sh/bun#39747)
COPY --from=node:24.24.0-slim /usr/local/bin/node /usr/local/bin/node
COPY . .
RUN bun run fmt --check && bun run lint && bun run typecheck


##########################################################
FROM install AS build
COPY src/ ./src/
COPY public/ ./public/
COPY server/ ./server/
COPY resources/ ./resources/
COPY index.html vite.config.ts tsconfig.json tsconfig.node.json ./

ENV NODE_ENV=production
RUN bun run build && bun run build:server
# Makes the image fail to build when a check fails
COPY --from=check /app/package.json /tmp/.check-ok


##########################################################
FROM cgr.dev/chainguard/glibc-dynamic:latest@sha256:3371bb1e032be3728ed6c2d511e1304224e1ab491698b9fb931300801fa84e72
LABEL maintainer="kernoeb <kernoeb@protonmail.com>"

WORKDIR /app

COPY --from=ghcr.io/tarampampam/microcheck:1@sha256:c9f79cd408626de7c10f2d487d67339f49adf0ba61dde96ede65343269db1f85 /bin/httpcheck /bin/httpcheck

COPY --from=build /app/server/ddj ./server
COPY --from=build /app/dist/ ./dist/

ENV NODE_ENV=production
ENV PORT=3000

HEALTHCHECK --interval=15s --timeout=5s --retries=5 \
  CMD ["/bin/httpcheck", "http://127.0.0.1:3000/countries"]

EXPOSE 3000
CMD ["./server"]
