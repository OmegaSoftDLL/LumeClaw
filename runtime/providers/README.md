# `runtime/providers/` — 8 Orchestrator SDKs & 10 Sub-Agent Runtimes

## Responsibility
Implements pure-Lume streaming API clients and `std.process` CLI drivers for every AI runtime supported by OmegaClaw `v7.1.0`, plus live model discovery/auto-sync and live Codex/AGY quota tracking.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/agent-runtime/*`, `agy-sdk/`, `agy-acp/`, `claude-compat-sdk/`, `codex-sdk/`, `codex-runtime/`, `cursor-sdk/`, `grok-sdk/`, `grok-acp/`, `kimi-sdk/`, `kimi-acp/`, `omega-sdk/`
- `electron/main/provider-availability.ts`, `provider-model-discovery.ts`, `provider-models-catalog.ts`, `provider-usage-limits.ts`, `ollama-client.ts`, `claude-cli-status.ts`

## Planned Pure-Lume Modules
- `claude_http.src` & `claude_cli.src` — Anthropic Messages API (TLS 1.3 SSE), Claude-compat (Z.ai, MiniMax TP), and `claude` CLI stream-json driver
- `codex_driver.src` — OpenAI Codex CLI (`>= 0.162`) `app-server` JSON-RPC driver + live rate-limit push & 25-file `.jsonl` fallback
- `lume_sdk_http.src` — OpenAI-compat, Ollama, LM Studio, NVIDIA NIM (free), DeepSeek, Qwen, MiniMax PAYG, Kimi API, Vertex AI, Custom
- `cli_drivers.src` — `kimi`, `grok`, `cursor`, and `agy` (ACP primary + `stream-json` fallback) drivers
- `model_discovery.src` — 30-minute auto-sync, atomic `provider-models.json` cache, manual sync trigger
- `usage_limits.src` — Normalized quota windows & AGY subscription status

## Lume Contracts & OS-Bridge Boundaries
- All API keys fetched just-in-time from `core/auth/` Vault; never logged or persisted in caches.
- External CLI discovery & invocation strictly via `process.src` with explicit arg lists and timeouts.

## Verification Gates
- `lume test` SSE/JSON-RPC stream parser suites, invalid model/CLI rejection tests, live quota push parsing, and context-window matrix checks.
