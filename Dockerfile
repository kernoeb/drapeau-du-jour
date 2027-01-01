FROM oven/bun:1.5.0-slim@sha256:87bb0c95059d336a4f0eeb75385e4035a6027e7323ac0d91587c2fa83e44123d AS build
LABEL maintainer="kernoeb <kernoeb@protonmail.com>"

WORKDIR /app

# Cache packages
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

COPY src/ ./src/
COPY public/ ./public/
COPY server/ ./server/
COPY resources/ ./resources/
COPY index.html vite.config.ts tsconfig.json tsconfig.node.json ./

ENV NODE_ENV=production
RUN bun run build && bun run build:server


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
