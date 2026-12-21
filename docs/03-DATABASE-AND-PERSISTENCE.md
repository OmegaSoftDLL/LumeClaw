# 03 — Pure-Lume Database & Persistence Architecture

> **Goal:** 100% Pure Lume persistence with zero SQLite C DLL (`better-sqlite3`), preserving full schema parity with **OmegaClaw `v178`** (`112+` tables) plus optional read-only import from `~/.omegaclaw/data/omegaclaw.db`.

---

## 1. Storage Engine Stack (Lume `1.2.0` Native — Zero Bundled C DLL)

| Component | File / Engine | Purpose |
| :--- | :--- | :--- |
| **Native OS SQLite (`use std/sqlite`)** | `sqlite_open(chameleon_door(), path)` using Windows' built-in `System32\winsqlite3.dll` (Linux: `libsqlite3.so.0`) | Zero bundled DLL/ABI-130 issues! Compatible with `table[T].in_db(sqlite_source(db), name)` and direct read-only migration of `omegaclaw.db` |
| **Pure-Lume Transactional Store (`use std/persist`, `use std/data`)** | `persist table[T] t at "path" key k` & `db.src` (B+Tree + MVCC + ACID WAL) | Zero-server, formally verified high-assurance ledgers (`ai_spend_ledger`, `flight_receipts`, `audit_log`) |
| **Lightweight Key-Value (`use std/kv`)** | `kv_open`, `kv_get`, `kv_set`, `kv_save` | Local config/state snapshots |
| **Full-Text Search (FTS)** | Native inverted index (`fts.idx`) with UTF-8 normalization, PT-BR diacritic folding, BM25 ranking & safe query sanitization (or OS SQLite FTS5 when backed by `std/sqlite`) | Replaces `knowledge_chunks_fts` and `semantic_memories_fts` |
| **Vector Similarity Store** | Native SIMD vector index (`vectors.idx`) using `std/tensor` + AVX2/AVX-512 intrinsics (cosine & L2 distance, exact/flat + quantized buckets) | Replaces `knowledge_chunks_vec` and `semantic_memories_vec` |
| **Crash-Safe Atomic JSON** | Pure-Lume write-temp -> `fs_write_sync` -> atomic rename (mirroring OmegaClaw `v7/atomic-json.ts`) | Fast state caches (`provider-models.json`, `calibration.json`, War Room & Night Shift snapshots) |
| **Cold Archive Compaction** | Lume `arena.src` / `LZ1` (`mem_pack`/`mem_unpack`) + `std/deflate`/`std/zstd` | Compresses old transcripts, flight spans, and archived logs with 64-bit checksum |
| **Legacy Migration Importer** | Read-only `std/sqlite` importer (plus pure-Lume B-tree reader fallback) | One-way read-only import from `~/.omegaclaw/data/omegaclaw.db` into `~/.lumeclaw/data/` with zero bundled C DLL |

---

## 2. All 112+ OmegaClaw `v178` Tables Mapped to 12 Logical Domains

The reference inventory scanned from `electron/main/db.ts` and `127` migration files in `electron/main/db-migrations/` contains the following canonical tables (legacy `*_new`, `*_v37`, `*_v39`, `*_v48`, `*_v155`, `*_v166`, `*_v175`, `*_v177` migration staging names are collapsed into their canonical v178 tables in LUMECLAW):

| # | Domain | Canonical Tables | Key Lume Types / Guarantees |
| :---: | :--- | :--- | :--- |
| **1** | **Auth, Settings & Audit** | `auth`, `settings`, `audit_log`, `activity_log`, `schema_version`, `codex_windows_prep_consent` | Monotonic `schema_version` (`>= 178`), secret refs only (zero plaintext keys in DB) |
| **2** | **Chat, Sessions & Checkpoints** | `sessions`, `messages`, `chat_session_features`, `chat_checkpoints`, `compaction_log`, `omega_session_summaries`, `session_timeline_turns`, `session_timeline_events`, `enrich_sessions`, `enrich_messages` | Non-intrusive `GIT_INDEX_FILE` checkpoint refs, preserved `'pre-rewind'` backups |
| **3** | **Workspaces & Worktrees** | `workspaces`, `session_active_repository`, `session_worktrees`, `workspace_rules`, `workspace_sandbox_policies`, `local_repositories` | Strict path normalization & sandbox enum validation |
| **4** | **Agents & Sub-Agents** | `agents`, `dreaming_state` | Immutable seed IDs + user overrides preserved (`INSERT-ONLY` reconciliation) |
| **5** | **MCP & Tool Registry** | `mcp_servers` (incl. v178 `description` field), `mcp_tool_registry`, `mcp_app_views` | Never store `app.asar`-style virtual paths; allowlist scoping per agent |
| **6** | **Pipelines & Harness** | `harness_projects`, `harness_rounds`, `harness_sprints`, `pipeline_messages`, `pipeline_phase_metrics`, `security_agent_status`, `bug_analysis_agent_status` | Exact `decimal` cost fields, Design Lock immutability flags |
| **7** | **Dynamic Workflows & Recipes** | `dynamic_workflow_definitions`, `dynamic_workflow_runs`, `dynamic_workflow_nodes`, `dynamic_workflow_node_runs`, `dynamic_workflow_sprints`, `dynamic_workflow_artifacts`, `dynamic_workflow_events`, `dynamic_workflow_gate_decisions`, `dynamic_workflow_journal`, `dynamic_workflow_messages`, `workflow_recipes`, `recipe_runs` | Explicit state-machine ADT transitions (`Pending -> Running -> Paused/Done/Failed`) |
| **8** | **Swarm & Kanban** | `swarm_runs`, `swarm_delivery_outbox`, `swarm_chat_receipts`, `kanban_boards`, `kanban_cards`, `kanban_card_attachments`, `kanban_card_events` | Outbox idempotency keys & verified receipt hashes |
| **9** | **Memory, Knowledge & RAG** | `semantic_memories` (+ FTS & vec), `knowledge_sources`, `knowledge_chunks` (+ FTS & vec), `knowledge_agent_config`, `knowledge_benchmarks`, `ingest_jobs`, `correspondente`, `daily_summaries` | Scope isolation (`Global` / `Workspace` / `Agent`), Graphiti `valid_until`/`superseded_by`, Letta `L0`/`L1`/`L2` |
| **10** | **Router, Arena, Usage & Scheduler** | `ai_spend_ledger`, `router_events`, `router_model_telemetry`, `arena_runs`, `token_usage`, `tasks`, `task_runs`, `task_executions`, `scheduled_tasks` | Exact `money[USD]` ledger entries with `QF_LIA` non-negativity & budget conservation |
| **11** | **Sync, Omnichannel, Meetings, A2A & Browser** | `sync_peers`, `sync_history`, `omnichannel_messages`, `channels`, `browser_agent_sessions`, `meeting_notes`, `a2a_peers`, `a2a_tasks` | Strict sync allowlist (zero auth/license tables synced) |
| **12** | **Code Intel & v6/v7 Cognitive OS** | `archmap_runs`, `repo_graph_runs`, `repo_graph_turn_usage`, `autopilot_runs`, `event_triggers`, `event_trigger_runs`, `flight_runs`, `flight_spans`, `local_models_registry`, `desktop_automation_audit`, `procedural_candidates`, `eval_suites`, `eval_runs`, `eval_results` | Plus v7 atomic stores: `war_room_topologies`, `evolution_mutations`, `night_shift_briefings`, `worktree_races`, `webmcp_adapters`, `ambient_frames`, `mesh_peers`, `flight_receipts`, `calibration_state` |

---

## 3. Formal Data & Migration Invariants (`QF_LIA`)

1. **Monotonic Schema Versioning:** `schema_apply(cur, target)` requires `target >= cur` and ensures `result == target` (`ensures result >= cur`).
2. **Pre-Migration Backup:** Before mutating WAL headers across a version jump, create a SHA-256-verified snapshot `lumeclaw.wal.bak-v<cur>`. Refuse migration if backup write fails.
3. **Atomic Write-Ahead Commit:** Every multi-table mutation (e.g., Kanban card move + event append, rewind + checkpoint backup, spend ledger + router event) executes inside a single `db_begin_tx` / `db_commit_tx` / `db_rollback_tx` MVCC transaction.
4. **FTS Query Sanitization:** Strip/escape special operators before lookup so arbitrary user input never traps or crashes the search engine.
5. **Financial Ledger Conservation:** `ai_spend_ledger` uses exact `decimal(12, 6)` / `money[USD]`. Daily/monthly aggregates satisfy `total >= 0` and match the sum of committed entries.
6. **Zero Cross-Scope Leakage:** Every query against `knowledge_chunks` and `semantic_memories` requires an explicit `ScopeFilter` ADT — omitting scope is a compile-time type error.
7. **Receipt Hash-Chain Integrity:** `flight_receipts` stores `(prev_hash, payload_hash, ed25519_sig, signer_kid)` verified continuously on read and before remote War Room display.

---

## 4. Pure-Lume `omegaclaw.db` Read-Only Importer (Optional Migration)

For users migrating from OmegaClaw `v7.1.0` to LUMECLAW:
- Reads the SQLite 3 B-tree file format header, page size, `sqlite_master` table, and interior/leaf table B-tree pages purely via `fs_read_byte` + `bytes.src` (read-only — **never writes to `~/.omegaclaw/`**).
- Maps all 112 canonical tables into LUMECLAW's `lumeclaw.wal`, rebuilds `fts.idx` and `vectors.idx`, and copies `~/.omegaclaw/{SOUL,RULES,USER,MEMORY,BOOTSTRAP}.md` cleanly.
- Skips any machine-bound DPAPI/license tokens (users re-authenticate/re-verify Vault keys cleanly under LUMECLAW).

---

## 5. Event-Sourced Session Tape (`core/db/session_tape.src`)

To guarantee durable crash recovery and instant `"what if?"` session forks without re-paying prior turns:
- Every turn emits an immutable, SHA-256 hash-chained event (`user-msg`, `assistant-msg`, `tool-call`, `tool-result`, `checkpoint`, `fork-marker`) whose payload is scrubbed by `core/security/redactor.src` before hashing or export.
- Formal `QF_LIA` proofs guarantee valid fork boundaries (`1 <= fork_seq <= total_len`) and deterministic crash-resume steps (`last_committed + 1` or `0` when complete).
- Forks record `(parent_session_id, fork_session_id, fork_seq, model, anchor_hash)` so alternate models/strategies branch cleanly from any historical turn.
