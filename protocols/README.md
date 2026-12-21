# `protocols/` — Layers 2 & 5: Bus, MCP, A2A, Sync & Channels

## Responsibility
Implements all internal and external communication protocols 100% in pure Lume: the typed in-process GUI <-> Core command/event bus, MCP (stdio + Streamable HTTP + OAuth 2.1 PKCE + `ui://` + WebMCP), A2A + Tailscale Compute Mesh, E2EE Multi-PC Sync, Omnichannel Gateway, and Web Companion 2.0.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/ipc/*` (`36` files)
- `electron/main/mcp-*.ts`, `seed-mcps.ts`, `v7/webmcp-*.ts`
- `electron/main/a2a-protocol.ts`, `v7/tailscale-mesh.ts`, `v7/flight-receipts.ts`
- `electron/main/e2ee-sync.ts`, `omnichannel-gateway.ts`, `telegram-bridge.ts`, `web-companion.ts`

## Planned Pure-Lume Modules
- `ipc/` — Zero-serialization typed command/event bus (36 domains, 644+ ops)
- `mcp/` — MCP Host/Client, OAuth 2.1 PKCE S256, `ui://` native projection, WebMCP
- `a2a/` — A2A Protocol & Tailscale Compute Mesh (`mesh/tool-exec` + Ed25519 receipts)
- `sync/` — E2EE Multi-PC Sync (X25519 + ChaCha20-Poly1305)
- `channels/` — Omnichannel Gateway (fail-closed `401`) & Web Companion 2.0 HTTP+SSE

## Lume Contracts & OS-Bridge Boundaries
- All HTTP/TLS servers and clients use `net.src` + `core/crypto/` (`lcrypto_tls.src`) and `core/security/ssrf_guard.src`.
- Zero untyped fire-and-forget IPC; zero unauthenticated webhook endpoints.

## Verification Gates
- Exhaustive command dispatch check, protocol fuzz/negative tests, webhook `401` matrix, E2EE allowlist proof.
