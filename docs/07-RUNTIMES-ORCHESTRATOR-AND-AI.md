# 07 — Runtimes, Orchestrator, Router & Local Sovereign AI

> Full parity with OmegaClaw `v7.1.0` multi-runtime orchestration, implemented 100% in pure Lume (`net.src` + `lcrypto_tls.src` + `process.src` + `decimal.src` + `tensor.src` + `lume_llm_core.src`).

---

## 1. All 8 Orchestrator SDKs & 10 Sub-Agent Runtimes (`runtime/providers/`)

| Orchestrator SDK | Sub-Agent Runtime ID(s) | Transport in Pure Lume | Auth Source |
| :--- | :--- | :--- | :--- |
| **Claude Native API** | `cloud` | Native HTTP/TLS 1.3 SSE (`api.anthropic.com`) | `ANTHROPIC_API_KEY` (Vault) or `claude` CLI OAuth (`std.process` stream-json) |
| **Claude-Compat** | `zai`, `minimax-tp` | Native HTTP/TLS 1.3 SSE w/ endpoint override | `ORCHESTRATOR_ZAI_API_KEY`, `ORCHESTRATOR_MINIMAX_API_KEY` |
| **Codex** | `codex` | `std.process` driver (`codex app-server` JSON-RPC) | `~/.codex/auth.json` OAuth (CLI `>= 0.162` checked) |
| **Lume-SDK** (`omega-sdk`) | `local`, `external` | Native HTTP/TLS 1.3 OpenAI-compat / Ollama / LM Studio / Vertex AI | Local URL (no key), `HARNESS_*` keys (OpenRouter, OpenAI, NVIDIA NIM free, DeepSeek, Qwen, MiniMax PAYG, Kimi API, Custom), Vertex key |
| **Kimi** | `kimi` | `std.process` driver (`kimi` CLI) | Subscription OAuth via Kimi CLI |
| **Grok** | `grok` | `std.process` driver (`grok` CLI) | Subscription OAuth via xAI Grok CLI |
| **Cursor** | `cursor` | `std.process` driver (user-installed Cursor CLI/agent, no Node sidecar bundled) | Subscription OAuth via Cursor |
| **AGY** | `agy` | `std.process` driver (`agy` ACP primary, `stream-json` fallback) | Google account OAuth via AGY CLI |

> **Key Advantage:** Eliminates the bundled Node 22 Cursor sidecar, `@anthropic-ai/claude-agent-sdk` binary bloat, and `@openai/codex` npm dependency from the installer while retaining full compatibility with user-installed CLIs and direct TLS 1.3 API endpoints.

---

## 2. Orchestration Semantics & Reliability

- **Parallel Chat Lanes:** At least 2 concurrent conversations, each with independent message queue, thread state, orchestrator selection (provider + model + effort), Clear, and attached pipeline/worktree.
- **Idle Mid-Chat Provider Switching + Bounded Context Handoff:** Model picker unlocks when `lane.state == Idle`. Switching providers mid-conversation clears provider-specific session IDs and injects a bounded handoff summary of prior turns.
- **Timeout Budgets (from OmegaClaw `v6.0.2`):** 35–40 minute configurable budgets for long-running sub-agent / reviewer / MCP tool executions, with watchdog progress heartbeats.
- **Workspace CWD Precedence:** `worktree > repo-graph > active workspace > fallback` enforced uniformly across all 8 orchestrator SDKs and 10 sub-agent runtimes.
- **Git Worktree Isolation & Visual Diff:** Per-lane isolated worktrees under `~/.lumeclaw/worktrees/`, pure-Lume unified diff parser, hunk/file revert & single-file accept, and atomic 3-way merge with conflict snapshot rollback.
- **Non-Intrusive Chat Checkpoints & Rewind:** `GIT_INDEX_FILE` snapshots preserving `.git/index`, `git stash`, and gitignored `.env`/`node_modules`; automatic `auto` snapshot before submit; 3 rewind modes (`both` / `chat-only` / `code-only`); preserved `pre-rewind` safety backups across consecutive rewinds.
- **Live Model Discovery & Quota Push:** Background refresh every 30 minutes + manual `"Sincronizar modelos"` button, persisted atomically to `provider-models.json`. Live Codex rate-limit push (`usage:provider-limits-updated`) plus multi-file `.jsonl` fallback and AGY subscription status card.
- **Live Machine Telemetry Strip:** CPU, RAM, active tasks, running MCP count, and lane latency pushed at low overhead to the Chat view.

---

## 3. Auto-Router, Budget Guard & Multi-Model Arena (`runtime/router/`)

- **Task Classifier (`/ pure`):** Categorizes prompts (`coding`, `reasoning`, `fast-qa`, `long-context`, `vision`, `tool-heavy`, `review`).
- **5 Routing Strategies:** `smart-balanced`, `cost-first`, `quality-first`, `speed-local-first`, `manual` (honoring explicit user override).
- **Ordered Transient Failover:** On network/429/5xx transient failure **before any content chunk is emitted**, seamlessly advances to the next candidate in the ordered fallback chain and logs to `router_events`.
- **Exact `money[USD]` Budget Guard (`decimal.src` + `QF_LIA`):**
  - Daily and monthly USD caps stored with exact decimal precision (`decimal(12, 6)`).
  - Actions on threshold: `warn`, `downgrade-free` (routes to NVIDIA NIM / Ollama / local), or `block` (hard refusal proven by `lume prove`).
  - Live route simulator inside Settings.
- **Multi-Model Arena (`2x–4x`):** Parallel streaming across 2–4 selected targets, latency/tokens/cost comparison, winner voting, Copy, Continue in Chat, abort, and persisted `arena_runs` history.

---

## 4. 100% Local Sovereign AI (`runtime/local-ai/`)

- **Native Local Embeddings:** `lume-local-hash-v1` (deterministic offline fallback) + Ollama / local server embeddings (`768d`/`1536d`), stored in `vectors.idx`.
- **Zero-Cohere Local Reranker:** Pure-Lume BM25 + lexical overlap + embedding cosine hybrid reranker (zero external Cohere key needed).
- **Optional `lume_llm_core.src` Integration:** Exposes Lume's verified 1-bit Bonsai / 1.58-bit ternary BitNet MAC, Liquid `LFM3` $O(1)$ recurrence, and `Colibri` MoE SSD guard primitives for ultra-light sovereign edge inference as the toolchain matures.
- **SHA-256 Verified Local Model Manager:** On-demand download, hash check, activation, and removal of Whisper, Piper voices, and Ollama model manifests (persisted in `local_models_registry`).
- **Local OCR:** Windows WinRT OCR (`pt-BR`, `en-US`, `it-IT`) via `desktop/os-bridge/` + scanned PDF image extraction.
- **Voice Engine & Hands-Free Companion (`Alt+M`):**
  - STT: Local Whisper HTTP endpoint (`voice_stt_base_url`, zero OpenAI key required) or OpenAI Whisper (`OPENAI_API_KEY`).
  - TTS: Windows SAPI (`Maria`/`Zira` via `os-bridge`), local Piper, or optional ElevenLabs/Cartesia.
  - Hands-free loop: RMS/ZCR VAD, barge-in interruption, foreground window title + clipboard + opt-in screen OCR context injection.

---

## 5. Closed-Loop Auto-Calibration

Connects four subsystems into a self-improving loop (persisted `lastHealth` + 1-click approve/dismiss in `Sistema Cognitivo -> Frota & Calibração`):
1. **Flight Recorder** captures real latency, token cost, retries, and tool success rates.
2. **Eval Lab** scores candidate configurations against declarative assertion suites (`contains`, `not_contains`, `regex`, `json_valid`, `max_latency_ms`).
3. **Darwin Gödel Engine** proposes prompt/agent/skill mutations (`yagni-ponytail`, `strict-verification`, `tool-efficiency`, `reasoning-depth`) with baseline delta scoring and 1-click rollback.
4. **Auto-Router** promotes evidence-backed target weights only after explicit user approval or configured policy.

---

## 6. Sovereign Edge Extensions (`runtime/local-ai/`, `runtime/router/`)

1. **Pure-Lume GGUF Binary Inspector + Optional Chameleon GPU Bridge (`gguf_inspector.src`):**
   - Parses GGUF `v2`/`v3` 24-byte binary headers (`"GGUF"` magic, LE `u32` version, LE `u64` tensor & KV counts) in 100% pure Lume without external tools or Ollama.
   - Estimates required runtime RAM with `QF_LIA` lower-bound proof (`estimated_mb >= file_size_mb`, adding KV-cache and runtime overhead) before activation.
   - Optional future GPU bridge loads user-installed `llama.dll` / `onnxruntime.dll` (CUDA/Vulkan/DirectML) directly via `lchameleon`.
2. **Hardware-Aware Auto-Router (`hardware_fit.src`):**
   - Reads live host RAM & P/E CPU cores via **`use std/sysinfo`** (`mem_info()`, `cpu_cores()`).
   - Routes model execution with proven OS headroom reservation: **`PlaceLocal`** (`$0`) → **`PlaceTailscaleMesh`** (when `allowRemoteTools` is ON and a trusted peer fits, sealed with Ed25519 flight receipt) → **`PlaceCloudFallback`** (gated by Budget Guard).
3. **Opt-In Zero-Copy Local Fine-Tuning Bridge (`dlpack_finetune_spec.src`):**
   - Zero Python required for normal LUMECLAW operation. When a user explicitly enables local LoRA/QLoRA training against a curated RLVR dataset, validates dataset path isolation (`path_guard`), LoRA rank (`4..128`), and epoch bounds (`1..20`) for zero-copy **`std/cpython` (`python_dlpack`)** handoff.

---

## 7. Prefix-Cache Context Compiler & Local OTel GenAI Telemetry

1. **Prefix-Cache-Aware Context Compiler (`runtime/router/context_compiler.src`):**
   - Enforces strict cache-friendly ordering (`TierImmutableSystem < TierStableTools < TierSemiStableRepo < TierDynamicHistory`) with SHA-256 stable-prefix hashing.
   - Proves context-window fit (`QF_LIA`), computes exact integer `cache_hit_pct` and micro-USD savings, triggers anchor compaction (`lumeclaw-anchor-v1`) preserving decisions, touched files, and pending tests.
2. **Local OpenTelemetry GenAI Telemetry (`core/telemetry/otel_genai.src`):**
   - Portable zero-unsafe W3C `traceparent` + OTLP `resourceSpans` JSON exporter following OpenTelemetry GenAI Semantic Conventions (`chat`, `execute_tool`, `rag.search`, `mcp.call`, `build.verify`) with automatic error secret redaction and skew-clamped durations.
3. **Drive Mode Anti-Runaway, Tool Output Pager & System Doctor:**
   - **Drive Engine (`runtime/providers/drive_engine.src`):** Enforces lane lock ownership, concurrency semaphore bounds, pause flag, and anti-runaway budgets (`tokenBudget`, `maxTurnsPerDrive`, `maxTurnsPerPhase`).
   - **Tool Output Pager (`runtime/providers/tool_output_pager.src`):** Spills outputs `> 48 KB` with strict 36-char UUID safety validation, 24h expiry, and `16 KB` head / `8 KB` tail previews.
   - **System Health & Ops (`core/telemetry/system_health.src`):** 7-check health invariant (`db`, `vault`, `mcp`, `license`, `fts`, `disk`, `logs`), redacted System Doctor report, 5-option SDK onboarding validator (`codex`, `claude-compat`, `local`, `claude`, `decide-later`), ask-question timeout clamp (`10..600 s`), and `<= 50`-char fallback title generator.
4. **9th Runtime — Omega CLI (ODSI 2-in-1) & Doctor/Decisions:**
   - **Omega CLI Runtime (`runtime/providers/omega_cli_runtime.src`):** ACP/stream-json command builder, `--meta` bounded verification loop, BRL centavos task cost cap, fail-closed permission flag, and meta-harness runtime picker.
   - **Doctor, Decisions, Pairing & Multi-Tenant (`core/telemetry/doctor_and_decisions.src`):** Stable `LC-DOC-001..008` diagnostics with remediation hints, redacted Decision Ledger, expiring constant-time device pairing, and `QF_LIA` multi-tenant isolation.
