# coolify-bun-test

Minimal Bun + Tailwind CSS v4 app for testing self-hosted Coolify deployment.

- `server.ts` — Bun HTTP server, serves `public/`, exposes `/health`
- `src/input.css` — Tailwind v4 entry, compiled to `public/styles.css`
- `Dockerfile` — `oven/bun` image, builds CSS, runs the server on `PORT` (default 3000)

## Local

```bash
bun install
bun run build      # compile Tailwind -> public/styles.css
bun run start      # http://localhost:3000
```

## Deploy (Coolify)

Containerized via Dockerfile. Coolify builds the image and exposes port 3000.
