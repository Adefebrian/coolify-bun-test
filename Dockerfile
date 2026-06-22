FROM oven/bun:1 AS base
WORKDIR /app

# Install dependencies (cached unless package.json changes)
COPY package.json bun.lock* ./
RUN bun install

# Copy source and build the Tailwind stylesheet
COPY . .
RUN bun run build

ENV PORT=3000
EXPOSE 3000

CMD ["bun", "run", "server.ts"]
