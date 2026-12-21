# `mcp-servers/` — 30 Built-In Pure-Lume `lumeclaw-*` MCP Servers

## Responsibility
Re-implements all 30 OmegaClaw `v7.1.0` MCP server directories (`29` servers + `_shared`) as **100% pure-Lume** stdio/HTTP servers with zero Node.js, zero npm dependencies, and zero `better-sqlite3` ABI-127 drift.

## OmegaClaw `v7.1.0` Reference Files
- Core orchestration (`10`): `omegaclaw-agents`, `omegaclaw-dynamic-workflows`, `omegaclaw-kanban`, `omegaclaw-pipeline-control`, `omegaclaw-preview`, `omegaclaw-skills`, `omegaclaw-swarm`, `omegaclaw-telegram`, `omegaclaw-toolscript`, `omegaclaw-user-question`
- Memory & local tools (`8`): `memory-search`, `knowledge-base`, `graph-search`, `repo-graph`, `local-agents`, `local-llm`, `jev-files`, `skills`
- External integrations (`11`): `google-calendar`, `google-drive`, `google-gmail`, `google-sheets`, `youtube`, `shopify`, `elevenlabs`, `nano-banana`, `excalidraw`, `gateway`, `remote-bridge`
- Shared (`1`): `_shared`

## Planned Pure-Lume Modules
- `shared/` — Common framed JSON-RPC 2.0 server loop, `(args, extra)` `_meta.lumeclaw` turn-binding helper, error envelopes, Vault env reader
- `lumeclaw-*` — All 10 core orchestration servers compiled directly into native Lume binaries (or in-process MCP endpoints)
- `memory-search/`, `knowledge-base/`, `graph-search/`, `repo-graph/`, `local-agents/`, `local-llm/`, `jev-files/`, `skills/`
- Integration servers (`google-*`, `youtube`, `shopify`, `elevenlabs`, `nano-banana`, `excalidraw`, `gateway`, `remote-bridge`) over pure-Lume `net.src` + `lcrypto_tls.src`

## Lume Contracts & OS-Bridge Boundaries
- **Zero-Arg `_meta` Rule:** Every tool handler explicitly accepts `(args, extra)` so empty `{}` input schemas never drop turn-binding metadata.
- Credentialed integration servers exit/idle quietly when unconfigured (no noisy startup errors).

## Verification Gates
- `lume test` zero-arg `_meta` turn-binding suite across all servers with turn binding, scope isolation on `knowledge-base`, and pure-Lume parallel discovery smoke test (`0` exit-1 failures).
