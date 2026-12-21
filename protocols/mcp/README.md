# `protocols/mcp/` — MCP Host/Client, OAuth 2.1 PKCE, `ui://` & WebMCP

## Responsibility
Connects LUMECLAW to built-in (`mcp-servers/`) and external MCP servers via `stdio` and Streamable HTTP, with 1-click OAuth 2.1 PKCE S256, zero-arg `_meta` turn binding, sandboxed native `@ui-layout` projection for `ui://` MCP Apps, and WebMCP adapters.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/mcp-manager.ts`, `mcp-discovery.ts`, `mcp-invoke.ts`, `mcp-spawn.ts`, `mcp-streamable-http.ts`, `mcp-tool-bridge.ts`, `mcp-tool-index.ts`, `mcp-apps-service.ts`, `mcp-invocation-context.ts`, `mcp-path-resolver.ts`
- `electron/main/v7/webmcp-bridge.ts`, `webmcp-script.ts`
- `electron/main/catalog-service.ts`

## Planned Pure-Lume Modules
- `mcp_stdio.src` — Framed JSON-RPC 2.0 over `process.src` with `EPIPE` isolation & parallel discovery pool (5 concurrent)
- `mcp_http.src` — Streamable HTTP + SSE client over `net.src` + `lcrypto_tls.src` + `ssrf_guard.src`
- `oauth_pkce.src` — OAuth 2.1 PKCE `S256` flow (NIST SP 800-90B verifier, loopback callback, Vault refresh)
- `mcp_apps.src` — `resources/list` & `resources/read` for `ui://` URIs, sandboxed projection to native `A2UI` / `@ui-layout`
- `turn_binding.src` — Enforces `(args, extra)` signature preserving `_meta.lumeclaw` even on zero-arg `{}` schemas
- `webmcp.src` — `navigator.modelContext` adapter registry & action-step validator
- `catalog.src` — 1-Click curated Skills & MCP catalog with Vault secret prompts

## Lume Contracts & OS-Bridge Boundaries
- External URLs strictly validated by `core/security/ssrf_guard.src`.
- No arbitrary JS execution for `ui://` resources — declarative allowlisted projection only.

## Verification Gates
- `lume test` zero-arg `_meta` turn-binding guard, OAuth PKCE S256 vectors, `EPIPE` crash recovery, and silent unconfigured credentialed server handling.
