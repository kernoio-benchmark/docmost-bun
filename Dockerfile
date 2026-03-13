FROM oven/bun:1.3.10
RUN echo "precedence ::ffff:0:0/96  100" >> /etc/gai.conf

RUN apt-get update \
  && apt-get install -y --no-install-recommends curl bash \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json bun.lock* ./
COPY apps/server/package.json apps/server/
COPY apps/client/package.json apps/client/
COPY packages/editor-ext/package.json packages/editor-ext/
COPY patches/ patches/

RUN bun install

COPY . .
RUN bun run build

RUN mkdir -p /app/data/storage

VOLUME ["/app/data/storage"]
EXPOSE 3000
CMD ["bun", "run", "start"]
