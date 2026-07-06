const port = Number(process.env.PORT ?? 3000);

const server = Bun.serve({
  port,
  fetch(_req) {
    return new Response(`bun-no-pkgjson (Bun.serve, package.json YOK) — listening on ${port}\n`);
  },
});

console.log(`bun-no-pkgjson listening on ${server.port}`);
