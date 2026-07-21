FROM oven/bun:1-alpine AS deps
WORKDIR /app
COPY bun.lockb ./
COPY package.json ./
RUN bun install --frozen-lockfile --production

FROM oven/bun:1-alpine AS runner
ENV NODE_ENV=production
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
EXPOSE 8080
USER bun
CMD ["bun", "run", "index.ts"]