# LUMECLAW audit for Antigravity (AGY)

Date: 2026-12-22
Auditor: independent read of the working tree (not the implementing agent)
Audience: AGY, short for Antigravity, the agent building this tree
Product: LUMECLAW. AGY is not the product. The `agy` string in source is the OmegaClaw provider name for this same agent.
Reference product to copy behavior from: OmegaClaw `v7.1.0` at `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main`
Spec already in this repo: `docs/01-OMEGACLAW-REFERENCE-INVENTORY.md`, `docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md`
Language of LUMECLAW: 100% Lume. Toolchain: `C:\Lume`, delivery `2d58656a` (2026.51.26). Do not edit `C:\Lume`.

## 1. What was checked, and what was not

Checked on disk:

- Git HEAD `1607a53` (`docs(audit): full forensic item-by-item spec...`), author Ricardo Bueno, 51 commits, all the same author.
- Dirty working tree after that commit. Four modified files and fifteen untracked paths. 167 `.src` tracked, 181 `.src` on disk.
- Desktop router in `desktop/lumeclaw_desktop.src` (`lc_desk_body`, `lc_desk_handle_action`).
- New modules under `desktop/gui/` and `runtime/providers/ai_live_exec.src`.
- `core/auth/auth_service.src`, `core/auth/secrets_vault.src`, `core/db/schema_v178.src` (37 `CREATE TABLE`).
- Binary timestamps under `build\` and `release\`.

Not done:

- `lume check`, `lume test`, `lume prove`, and a fresh `lume build` were not re-run by the auditor.
- The GUI was not clicked.
- OmegaClaw TypeScript was not re-counted. Page and IPC scope comes from `docs/01` and `docs/10`, which inventory OmegaClaw `v7.1.0` (32 pages, 22 stores, 36 IPC files, 644+ `ipcMain.handle`, 30 MCP directories, schema story of 112 OmegaClaw tables versus 37 LUMECLAW tables).

Treat every "REAL" label below as a source reading. A green `verification/*.src` gate does not prove a page.

## 2. Disk truth (read this before editing)

| Artifact | Fact |
| :--- | :--- |
| Last commit | `1607a53`. The forensic spec is the last committed document. The remediation wave is not committed. |
| Modified | `core/lumeclaw_cli.src`, `desktop/gui/app_state.src`, `desktop/gui/views_ops.src`, `desktop/lumeclaw_desktop.src` |
| Untracked, part of the product | `desktop/gui/async_jobs.src`, `desk_db_ext.src`, `desk_db_persist.src`, `desk_graph_builder.src`, `desk_state_init.src`, `desk_tick_and_helpers.src`, `seed_agents_data.src`, `views_auth_shell.src`, `views_cog_fed.src`, `views_exec_tools.src`, `views_knowledge_mem.src`, `views_vault_perms.src`, `views_work.src`, `runtime/providers/ai_live_exec.src` |
| Junk | `std_process_stdin_probe` (14 bytes, text `stdin-scratch`). Delete it. Do not import it. |
| `build\lumeclaw-desktop.exe` | 6,055,936 bytes, 2026-12-22 13:12. `compile.err` is empty (13:11). No `lumeclaw-desktop.exe.lcert`. |
| `build\lumeclaw-cli.exe` | 2,444,288 bytes, 13:06. Its `.lcert` is from 09:21 and does not cover this binary. |
| `release\LUMECLAW-Setup-1.0.0.exe` | 4,079,318 bytes, 12:30. Built before this wave. Shipping this installer does not ship the wave. |
| Other PE32/PE64 | companion, daemon, mcp, rag, orchestrator, archmap, installer, release: built 09:20–09:29. Only `lumeclaw-archmap.exe` has a same-minute `.lcert`. |
| Live router | `lc_desk_body` calls the `*_real` views. `desktop/gui/views_intel.src` and parts of `views_tools_sys.src` are older twins. The Settings button that fires `discover-clis` (no handler) is in `views_tools_sys.src` line 254. The live Settings page is `lc_view_settings_real` in `views_vault_perms.src`, which fires `discover-clis-async`. Delete or stop compiling the stale twins so the next edit does not revive the dead action. |

`build\` matching the 13:12 sources is a timestamp inference. The installer does not contain this wave. After the fixes below, rebuild every binary, regenerate certificates, rebuild `LUMECLAW-Setup-1.0.0.exe`, and write the new sizes and SHA-256 into `MASTER_TRACKING.md`. Then commit. Do not call the product release-ready while `git status` is dirty.

## 3. What this wave actually changed versus `docs/10`

`docs/10` rates the committed desktop. The working tree moved some of those ratings. Do not delete `docs/10`. Update it only after the behavior below is true in a built exe.

Moved forward (source only):

- Auth gate uses Argon2id (`std/password`, minimum 8 characters, hash stored, `password_verify`). The PIN `1234` screen and the button "Desbloquear Direto" are gone from `views_auth_shell.src`.
- Vault writes the secret through `lc_vault_set` → `keychain_set`. It no longer stores only `sha256:` and drops the value.
- Chat, Arena (three jobs), provider test, vault audit, terminal, and Tailscale status go through `std/pty` and `ui_every("jobs", 60, DeskTick)`.
- Tasks, Graph, Permissions, Mesh, Ambient, and Frota exist as views. They were MISSING in `docs/10`.
- Kanban loads a card into fields (title, column, type, priority, severity, due, commit, problem, accept, body, attachments, events).
- Ollama NDJSON and generic HTTP SSE exist inside `lc_aie_chat_exec`. Codex is a real `codex exec` subprocess.

Still not OmegaClaw parity. Section 5 is the score. Section 6 is the work.

## 4. Defects to fix before any new page

These are wrong in the current wave. A comment that says "ZERO mocks" does not close them.

### P0.1 Chat is not streaming

`lc_dth_poll_all` in `desk_tick_and_helpers.src` appends the assistant markdown only when `r.done == 1`. The terminal path feeds `r.chunk` live. The chat path does not. OmegaClaw `chat.ts` streams deltas and can stop a lane. Required: append sanitized chunks on each poll, keep a Stop control that kills the pty (`chat-stop` already calls `lc_ajob_cancel`), and persist the final message once.

### P0.2 Token and cost figures are invented

On chat completion the code sets `tin = count(reply) / 16`, `tout = count(reply) / 4`, and records cost `0` via `lc_pdb_record_turn_usage`. Usage / Codeburn then charts those integers. Required: parse real usage from the provider JSON or the CLI transcript. If the provider returns no usage, store zeros and show "sem uso informado". Never derive tokens from string length.

### P0.3 Lockout is a label

`auth-login` computes `lc_auth_lockout_secs` and puts it in `auth_err`. The next click calls `lc_auth_verify_password` immediately. `lc_auth_state_after_fail` is unused. Required: persist `auth_failures` and `lockout_until` (monotonic ms). Refuse verify until that time. Call `lc_auth_verify_missing_user` when the hash is empty so the missing-user path stays constant-time.

### P0.4 `perm_bypass` does not gate anything

The toggle writes SQLite setting `perm_bypass` and changes a badge. No tool action reads it. `lc_pol_evaluate` runs only from the Eval Lab buttons (`run-policy`, `eval-run-suite`). Required: every Bash, WebFetch, Agent, and write tool consults the twelve switches and the bypass flag before it runs. Bypass off means the policy result is enforced.

### P0.5 Flight Recorder seal uses a public seed

`flight-seal-ed25519` signs with `lc_crypto_sha256_raw("lumeclaw-flight-seal-v1")`. Anyone with the source forges receipts. `flight-add` inserts `desk-trace-N` / `chat-ok` with status `sealed` and no spans. `flight-export-otlp` writes a four-field JSON file, not OTLP. Required: generate or load an Ed25519 key from the OS keychain, sign the canonical payload, verify on read, store spans, and reject a seal that has no spans. OTLP export is a real OTLP/HTTP payload or it is named "JSON snapshot".

### P0.6 War-room "save" and "run" do not save or run the canvas

`wr-save` inserts `"[]","[]"` and ignores `st.wr_nodes` / `st.wr_edges`. `wr-run-waves` inserts `swarm_runs.status = "completed"` without a Kahn pass and without executing node kinds. `wr-add-node` only creates a colored note. Required: serialize the live canvas, load it back, run a real topological wave, and mark a wave completed only after its nodes finish or fail.

### P0.7 Several handlers still block the Win32 thread

Synchronous inside `lc_desk_handle_action`: `night-shift` / `repo-scan` (`lc_rscan_dir_json`), `git-diff`, `git-revert-one` (`git checkout --`), `git-worktree-list`, `ambient-capture-once` (PowerShell, 3000 ms), `a2a-probe` and `a2a-submit` (HTTP, 2500 ms). Boot in `lc_dsi_init_state` still does hardware probe, env probe, SQLite open, full agent seed, audio probe, ArchMap build, and memory-graph build before `uikit_run`. Required: every one of those moves to `lc_ajob_start` or an equivalent poll. `git checkout --` asks for confirmation and refuses paths outside the workspace (`path_guard`).

### P0.8 LUMECLAW does not launch Antigravity as an orchestrator

The product is LUMECLAW. AGY is you, Antigravity. OmegaClaw treats the `agy` executable as one orchestrator among Codex, Claude, Kimi, and Grok. LUMECLAW does not launch it.

`views_ops.src` chat options: Ollama, LM Studio, OpenAI, Anthropic, OpenRouter, Gemini, DeepSeek, Qwen, Kimi, Grok, Z.ai, MiniMax, Codex. There is no `agy`. `lc_aie_chat_exec` has a process branch only for `codex`. Any other name, including `agy`, uses HTTP. `lc_aie_default_base` falls through to `http://127.0.0.1:11434`. `lc_aie_needs_key("agy")` is 1 and `lc_aie_default_vault_key("agy")` is `""`, so the call fails asking for an empty key name. `registry.src` already says `SdkAgy => TrProcessCli` with empty URL and empty vault key. `live_drivers.src` only runs `agy --version`. `omega_cli_runtime.src` returns the string `"agy"` for research and does not spawn it.

Required inside LUMECLAW, pure Lume, `std/process` or `std/pty`:

- Resolve the Antigravity executable `agy` with `hio_resolve`.
- One chat owns one process (ACP primary, `stream-json` fallback), matching the OmegaClaw orchestrator contract in `docs/07`.
- Do not put secrets on the command line. Read tokens from `lc_vault_get`.
- Stream stdout into the lane. Support stop.
- Surface quota with the existing `lc_quota_parse_agy_status` only after a real status payload is fetched. A unit test JSON is not a subscription card.
- Add `agy` to the LUMECLAW chat picker and to `lc_dth_default_model_for`.

Same process treatment is still missing for Claude Code, Kimi, and Grok inside `lc_aie_chat_exec`. `--provider-test` probes `claude`, `kimi-cli`, and `grok-cli` with `--version` only. Version text is not a chat.

### P0.9 Comments and the in-app manual over-claim

`lumeclaw_desktop.src` header, `views_cog_fed.src` manual string, and several file headers say "29 real pages", "zero mocks", "paridade completa". `lc_ui_page_count() == 29` is a test of a counter, not of parity. Required: delete those sentences. The manual describes only behavior that the binary actually performs.

### P0.10 Duplicate views

Router uses `*_real`. Older functions remain in `views_intel.src` and `views_tools_sys.src` (`lc_view_agents`, `lc_view_skills`, `lc_view_mcp`, `lc_view_scheduler`, and the `discover-clis` button). Required: one implementation per page. The stale file must not export a second Settings.

### P0.11 Prompt temp files

`lc_ajob_write_tmp_prompt` writes `%TEMP%\lc_prompt_<tag>_<pid>.txt`. If `fs_write_private` fails it uses `fs_write_sync`. Required: private write only, shred the file when the job ends, refuse to start the job if private write fails.

### P0.12 Eval Lab "run" is five hardcoded checks

`eval-run-suite` always evaluates `git_force_push` deny/allow, one taint string, one metadata IP, and one redactor string, then stores that score. OmegaClaw runs named suites against model targets with an LLM judge. Required: a suite row holds cases. A run executes those cases. The five security checks can be one built-in suite, not the only run path. `eval-save` must not persist `"{}"` when the user typed a name only.

## 5. Page score after this wave (working tree, not the installer)

Legend matches `docs/10`: REAL, PARTIAL, MOCK, MISSING.
REAL means the OmegaClaw workflow for that page runs end to end. None of the 32 OmegaClaw pages are REAL.

| OmegaClaw v7.1.0 page | LUMECLAW route now | Score | Why it is not REAL |
| :--- | :--- | :--- | :--- |
| `TodayPage` | `hoje` (default) | PARTIAL | Shell KPIs exist. No OmegaClaw today briefing, activity feed, or license/boot footer. |
| `AuthPage` | gate, not a route | PARTIAL | Argon2id setup/login exists. No TOTP, no DPAPI device unlock, no 5-SDK onboarding wizard. Lockout is cosmetic (P0.3). `:memory:` sets `require_auth = 0` for tests; the production path must stay a file DB. |
| `HelpPage` | `help` | PARTIAL | One markdown blob. No accent-insensitive search, no three tabs, no deep-link buttons. The blob claims full parity (P0.9). |
| `ChatPage` | `chat` | PARTIAL | Pty job plus Ollama/HTTP/Codex. No live deltas (P0.1), no Claude/Kimi/Grok/Antigravity process chat (P0.8), no queue, no attachments, no voice, no hunk revert, checkpoint stores `git_ref = 'HEAD'`, one terminal dock instead of 8 PTY tabs. Fake token math (P0.2). |
| `MeetingsPage` | `meetings` | PARTIAL | Text CRUD into SQLite. No WASAPI capture, no file import, no Whisper/Groq/OpenAI transcript, no action-item editor, no one-click publish to `MEMORY.md` / Knowledge / Kanban. |
| `PipelinePage` | `pipeline` | PARTIAL | Page is routed to `lc_view_pipeline_real`. OmegaClaw has 6 pipelines, phase runner, sprint/round streams, 7-auditor security panel, 3-analyst bug panel, document preview, metrics, reset. A row insert is not a pipeline run. Implement the runner or keep the button disabled with an honest empty state. |
| `DynamicWorkflowPage` | `dynamic-workflow` | PARTIAL | Same rule. OmegaClaw has YAML/JSON authoring, validator, sequential and DAG runner, cockpit, gates, abort/resume. A `completed` row is not a run. |
| `KanbanPage` | `kanban` | PARTIAL | Move + card fields exist. Still missing multi-board create/delete, filters, inline rename, Deliver, full attachment bytes, and the OmegaClaw modal depth (`kanban.ts`, 16 handlers). |
| `TasksPage` | `tasks` and a Scheduler tab | PARTIAL | Title/category/priority/due CRUD. No link to scheduler sessions, no transcript review. |
| `SchedulerPage` | `scheduler` | PARTIAL | Cron string and event-trigger rows. No local-time weekday builder, no subagent picker, no pause/resume that the daemon actually honors, no Agenda Kanban, no month calendar, no session transcript with Validar/Rejeitar. `lumeclaw-daemon.exe` is the 09:28 binary. |
| `WarRoomPage` | `war-room` | MOCK | Canvas can add a note. Save and Run ignore the graph (P0.6). Missing 8 node kinds, inspector, Kahn executor, receipts. |
| `CognitiveOsPage` | `cognitive-os` | PARTIAL | Six tabs exist. Race = `git worktree list` only (no candidate worktrees, no verify command, no merge winner). Darwin = INSERT into `procedural_candidates` (no suite, no diff, no promote/rollback). Night Shift = sync directory scan (P0.7), no idle window, no CPU cap, no digest file. Ambient = opt-in + PowerShell window titles, not WinRT OCR, not a timeline. Mesh = `tailscale status --json` job, not inference dispatch or an Ed25519 hash chain. Frota = RAM/spend/kill-switch text, not proposal approve/reject, not modular packs, not fleet updater (HTTP 206 + blockmap + `manifest.sig`). |
| `A2aFederationPage` | `a2a` | PARTIAL | HTTP probe and submit from the GUI. No start/stop of the local server, no exposed-agent picker, no token reveal/rotate, no QR, no peer list delete, no task table beyond a text dump. Companion port remains 18130. |
| `SubAgentsPage` | `agents` | PARTIAL | Seed list is no longer a single count, if `lc_view_agents_real` edits SQLite rows. Still missing the 8-runtime form, Vault test per agent, `SyncAgentsModal` dry-run, and `AcpRegistryPanel` (`where` + JSON-RPC `initialize`, including `agy`). 107 seeds in a table are not the OmegaClaw modal. |
| `SkillsPage` | `skills` | PARTIAL | 18 transplanted `SKILL.md` files. Need create, raw edit with preview, delete, categories, assistant create, one-click catalog. Skills that instruct the agent to use TypeScript, Python, Electron, Playwright, npm, or `claude.exe` stay as text. They are not product runtime. Do not add those runtimes to LUMECLAW. |
| `KnowledgePage` | `knowledge` | PARTIAL | LIKE / chunk text. Missing file, folder (`.gitignore`), URL (SSRF), OCR ingest, seven chunk strategies, FTS5 + vector + RRF + HyDE, chunk inspector, benchmark, per-agent config. |
| `MemoryPage` | `memory` | PARTIAL | More than one text box may exist. OmegaClaw has 8 tabs: Soul, User, Regras, L1 with a 50-line cap, L2 supersede and Mem0 dedup, Resumos, Dreaming, Obsidian (detect vault, five flags, push/pull, watcher). Implement all eight or the missing ones stay visibly absent. |
| `GraphPage` | `graph` | PARTIAL | A view exists and `graph-rebuild` builds nodes from SQLite. Missing the OmegaClaw graph product: typed filters, search, note reader, backlinks, ingest drawer, cost confirm. Do not pretend a static canvas is WebGL. |
| `RepositoriesPage` | `repositories` | PARTIAL | Scan + git diff + ArchMap tab. Missing multi-repo registry, CodeGraph index/update/cancel, savings card, sandbox card (4 profiles). `git checkout --` is unguarded (P0.7). |
| `ArchmapPage` | tab `repo_tab = archmap`, not its own route | PARTIAL | Scan can feed `lc_dgb_build_arch`. Missing ELK layout, Louvain, layer drill-down, fuzzy/semantic search, path finder, file explorer, code viewer, staleness banner. |
| `FlightRecorderPage` | `flight-recorder` | MOCK | P0.5. |
| `EvalLabPage` | `eval-lab` | PARTIAL | Policy and taint forms call real pure functions. Suite execution is P0.12. Missing the empirical auto-router leaderboard and procedural promote-to-skill. |
| `MCPServersPage` | `mcp` | PARTIAL | Catalog and a test button. Missing add/edit/delete/toggle/restart, JSON paste, env vars into the vault, Streamable HTTP, PKCE, SDK server list, REA card. The REA skill text describes a live card; the GUI must grow that card in Lume, or the skill must stop claiming it. Ghidra stays optional and external. |
| `BrowserAgentPage` | `browser` | PARTIAL | SSRF check + GET. Missing profile, back/forward/reload, DOM snapshot, visual goal loop, WebMCP, `ui://` host, Desktop UIA, panic shortcut. |
| `DesignPage` + `OpenDesignStudioPage` | `design` | MOCK | Swatches / static text. Missing the 8-state studio, lock validator, Desktop/Tablet/Mobile viewer, WCAG contrast, DTCG/CSS export. Do not emit React/TSX. LUMECLAW has no React. Export Lume UI or DTCG/CSS only, and say so. |
| `UsagePage` | `usage` | PARTIAL | Charts read SQLite spend that chat poisoned with fake tokens (P0.2). Missing 5 periods × 7 providers from real CLI logs, Optimize, Compare, Codeburn TUI. Remove any leftover `+$0.05` style insert if it is still reachable. |
| `VaultPage` | `vault` | PARTIAL | OS keychain roundtrip is real (`secrets_vault.src` tests). Missing DPAPI file fallback, built-in catalog validation identical to OmegaClaw (`^[A-Z][A-Z0-9_]{1,63}$` versus the current more permissive `lc_vault_key_valid`), per-provider connection test from the form, agent-impact dialog before delete, hygiene banners beyond the CLI JSON audit. |
| `PermissionsPage` | `permissions` | PARTIAL | Switches render. Enforcement is P0.4. |
| `LogsPage` | `logs` | PARTIAL | Last audit rows + a Prometheus snapshot button. Missing live stream, filters, expandable JSON, CSV/JSON export, system ring, pause, open file. |
| `SettingsPage` | `settings` | PARTIAL | OmegaClaw has 6 tabs and the cards listed in `docs/10` Part 5. LUMECLAW still lacks compaction, Jev (3 cards), swarm, vision, router budget guard wired to live calls, adversarial guard wired to live calls, npm updater, E2EE sync server with QR and peers, voice, Google OAuth, sovereign offline OCR/TTS/model downloader, dreaming config, factory reset, license panel, channels (Telegram, Discord, Slack, WhatsApp, Companion QR), diagnostics auto-heal. External provider list must launch Antigravity (`agy`) as a working orchestrator (P0.8), not only show the combo label. The product remains LUMECLAW. |
| Quick-Ask | modal | PARTIAL | In-app modal. No standalone window, no global hotkey, no clipboard attach. |
| Command palette | modal | PARTIAL | Must search workspaces, chats, pipelines, skills, and agents, with keyboard movement. Filtering page titles is not enough. |

Auxiliary OmegaClaw surface that has no LUMECLAW equivalent yet:

- 22 Zustand stores. LUMECLAW uses one big desktop record. That is acceptable if every field those stores own has a home and a persistence path. Do not port Zustand.
- 644+ IPC handlers across 36 files (`docs/01` section 5). Each handler that the pages above need must exist as a Lume function the view calls. A page button with no function is MISSING.
- 30 MCP directories. LUMECLAW's live set is the SQLite/FS servers already built (docs say 18 live). The rest (`google-calendar`, `google-drive`, `google-gmail`, `google-sheets`, `youtube`, `shopify`, `elevenlabs`, `nano-banana`, `excalidraw`, `gateway`, `remote-bridge`, `jev-files`, and the orchestration servers not yet live) are still to be written in Lume under `lumeclaw-*` names. No Node, no `node_modules` inside the product.
- 14 `electron/main/v7` modules. Map them onto the Cognitive OS, War-room, A2A, meetings, and fleet work above. Do not copy TypeScript.
- Tray, global hotkeys, confirm/ask/lane-clear dialogs, license gate, live voice modal.
- PQC and linear-qubit work stay blocked (ADR-009) until Lume grows the primitives. Do not fake them.
- Production signing stays pending. Kids already recorded: Ed25519 `1494178398f756ce` primary, `d736ad6bd931802b` legacy, license `f57539c84dc7ab0f`.
- Tri-machine install proof exists for Dell-G3 only. NOTACER `100.74.196.89` and 950NBK `100.67.85.21` are unverified.

Schema: keep ADR-004 (`winsqlite3`, schema v178, 37 tables, plus `persist` / `kv` / FTS). Do not reopen a pure B+Tree rewrite in this pass. If a page needs a column the 37 tables lack, add a migration and bump the schema with a test. Do not invent a second database file.

## 6. Implementation order

Do P0.1 through P0.12 first, in `desktop/` and `runtime/providers/ai_live_exec.src`, and rebuild `lumeclaw-desktop.exe` and `lumeclaw-cli.exe`. Then, in order:

1. Wave A finish: boot under 400 ms to first frame, click handlers return without waiting on git/HTTP/scan/PowerShell, palette and sidebar session list, lockout enforced.
2. Wave B finish: streaming chat for Ollama, OpenAI-compatible HTTP, Codex, Claude, Kimi, Grok, and Antigravity (`agy`); vault key tests; permissions enforced; settings cards that those orchestrators need. LUMECLAW is the product.
3. Wave C: agents CRUD over all 107 seeds, skills CRUD, kanban boards and card modal, tasks, scheduler that the daemon executes.
4. Wave D: arena parallel stream plus history, usage from real ledger, pipeline runner, workflow runner, MCP manager.
5. Wave E: RAG ingest and hybrid search, eight memory tabs, multi-repo and ArchMap from a real scan, flight recorder with a private key and spans, eval suites.
6. Wave F: cognitive tabs that perform the verbs in section 5, war-room executor, A2A server controls, meetings audio path, browser/UIA limits you can actually support in `std/uikit` (document the ones Lume cannot host), channels.

For each button you touch, the acceptance test is one `fn test_*() = bool` that runs the function without a hardcoded success string. `json_valid(report())` is not enough. UI-thread work stays off the click path. Secrets never appear in argv, logs, or the manual.

After the last wave: rebuild all 10 binaries, `lume` certificates, Inno Setup installer, SHA-256, and only then edit `MASTER_TRACKING.md`, `ROADMAP.md`, `MEMORY.md`, and `docs/10` so they match the binary you just built. Remove stale "Phase 0", "26/26 parity", and "only PQC left" sentences if they are still present. Commit in English. Do not push.

## 7. Rules that stay in force

- Pure Lume. No Electron, Chromium, WebView2, React, TypeScript, JavaScript, Node, Python, bundled `sqlite3.dll`, or OpenSSL in the product.
- Installed manual wins: `lume manual ref` and `lume help --all` on this machine. `docs/02` is intent. Verify names with `lume explain` before using them.
- `unsafe` only where the 2026.51.26 rules require it (address, system, C). Effect rows that touch top-level `cell` / `signal` / `buffer` / `arena` name `global`.
- One OS thread runs Lume. Extra cores are processes (`std/par`, `std/lane`), not extra Lume threads.
- Comments in `.src` are English. UI copy stays Portuguese.
- Namespace: `LUMECLAW`, `~/.lumeclaw`, `lumeclaw-*`.
- Do not mix this tree with `60 - LUMEOS`.
- Do not call `claude.exe` from the product or from a skill you add.
- Design skills that forbid violet are web skills. The product brand in `docs/06` stays the sovereign violet palette.
- A file header is not evidence. If a feature is absent, the button is disabled and the label says what is missing.
