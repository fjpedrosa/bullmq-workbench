FROM oven/bun:1.3-alpine

WORKDIR /app

# Dependencias (capa cacheable)
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

# Código de la app
COPY src ./src
COPY tsconfig.json ./

ENV NODE_ENV=production
ENV PORT=3000
EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s \
  CMD wget -qO- http://localhost:3000/healthcheck || exit 1

CMD ["bun", "run", "src/index.ts"]
