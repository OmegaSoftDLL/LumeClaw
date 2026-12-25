# LUMECLAW audit for Antigravity (AGY)

Date: 2026-12-22
Auditor: independent read of the working tree (not the implementing agent)
Audience: AGY, short for Antigravity, the agent building this tree
Product: LUMECLAW. AGY is not the product. The `agy` string in source is the OmegaClaw provider name for this same agent.
Reference product to copy behavior from: OmegaClaw `v7.1.0` at `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main`
Spec already in this repo: `docs/01-OMEGACLAW-REFERENCE-INVENTORY.md`, `docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md`
Language of LUMECLAW: 100% Lume. Toolchain: `C:\Lume`, delivery `2d58656a` (2026.51.26). Do not edit `C:\Lume`.

Verdade atual: seção 8, lida em 2026-12-22 sobre o commit `fd70bbe` mais a árvore suja de descoberta de modelos. As seções 1 a 6 descrevem a árvore de `1607a53`. Não reabra aqueles P0 a partir do texto antigo.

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

## 8. Diferença contra o OmegaClaw em `fd70bbe` (2026-12-22)

Leitura desta seção: código do OmegaClaw v7.1.0 em `55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main` e o fonte do LUMECLAW. O commit `fd70bbe` (`fix(audit-8760130)`, 2026-12-22 18:26 -0300) está limpo no que ele próprio alterou. Por cima dele há seis arquivos ainda não commitados: `core/lumeclaw_cli.src`, `runtime/providers/ai_live_exec.src`, `runtime/providers/model_discovery.src` e três gates que só trocam a contagem de comandos de 42 para 43. Não rodei `lume check`, não cliquei a janela e não medi o hash dos `.exe`. Um cabeçalho de módulo não conta como a função da tela.

`docs/10` continua com uma matriz antiga (Tasks, Graph e Permissions marcados como ausentes). Essa matriz não descreve este HEAD. O inventário de `docs/01` (32 páginas, 36 IPC, 644+ handlers, 30 pastas MCP, 14 módulos `electron/main/v7`) é a lista de contrato. A paridade abaixo é o que o código faz.

### 8.1 O que o commit `fd70bbe` já fechou no fonte

- Export CSS e a auditoria de contraste usam os mesmos hex (`#1C1630`, `#6D28D9`) em `desktop/gui/theme_tokens.src`. O cadeado de design recusa `design-export`.
- Padrão vazio de gatilho devolve 0 em `lc_dmn_pat_match`. `folder_watch` e `git_commit` disparam na mudança de assinatura, não enquanto o arquivo continua existindo.
- Envio imediato do chat redige o texto. A fila guarda o texto cru e, na saída, torna a checar kill switch, teto e taint antes de redigir e enviar.
- O filtro de shell também recusa `%` e `^`. Worktree cujo caminho tem espaço passa por `Set-Location -LiteralPath` com aspas simples.
- `wr-run-waves` recusa a topologia quando o número de nós de agente passa de `swarm_max_workers`.
- `dreaming_interval_min` no daemon copia os últimos 400 caracteres da memória semântica para `procedural_candidates`.

### 8.2 Inversões: a tela diz que fez, o efeito é outro

1. Compactar a conversa apaga o trecho recente. `lc_pdb_rewind_session` (`desktop/gui/desk_db_persist.src`) executa `DELETE ... rowid NOT IN (SELECT rowid ... ORDER BY rowid ASC LIMIT N)`. Ficam as N mensagens mais antigas. O envio em `lumeclaw_desktop.src` chama isso quando a contagem passa de `compact_max_msgs` e escreve "compactado p/ N msgs". O OmegaClaw, em `electron/main/chat-compaction-inplace.ts`, monta um resumo rolante (`buildChatCompactionSeed`) e conserva o fim da conversa até o teto de tokens. O botão "chat-rewind" usa a mesma SQL e o rótulo "mantidos N turnos" descreve esse corte; o rótulo "compactado" descreve o outro produto.

2. Cron que falha dispara de novo em todo tick. `lc_dmn_eval_due_task` grava `last_run_at` só quando `lc_aie_chat_exec` volta `ok`. Na falha grava `updated_at` e o status `failed` na meta. O próximo tick ainda vê `last_run_sec` anterior a `next_unix` e chama o modelo outra vez. Cron inválido também não carimba `last_run_at`; só regrava a meta, sem modelo.

3. O prompt do Kimi vai na linha de comando. `lc_aie_chat_stream_exec` monta `kimi -m <modelo> -p "<prompt inteiro>" --output-format stream-json`. O OmegaClaw fala com o Kimi por sessão ACP (`electron/main/kimi-acp/`, `kimi-sdk/session.ts`), com o texto no stdin da sessão, não no argv.

4. O botão Night Shift varre diretório. `act == "night-shift"` e `act == "repo-scan"` chamam o mesmo `--repo-scan`. `night_shift_live_context.src` só decide se a CPU permite e concatena três strings num JSON. O OmegaClaw, em `electron/main/v7/night-shift-engine.ts` `runNightShiftNow`, percorre os workspaces e produz um briefing com quatro tarefas: `todo-scan`, `repo-audit` (confiança do diretório e `git status --porcelain`), `worktree-drafts` (worktrees ainda não mesclados) e `memory-consolidate` (falhas do Flight Recorder escritas em `night-shift-memory-digest.md` e no vault). `startNightShiftScheduler` arma o horário. Nada disso roda no clique do LUMECLAW.

5. A corrida de worktree anuncia um vencedor e apaga as árvores. O CLI corre o candidato 1 e depois o candidato 2, filtra `& | ; < > \` $ % ^` e quebras, e devolve o tag que saiu 0 primeiro. O OmegaClaw, em `v7/worktree-race-engine.ts`, cria até 4 worktrees em série, executa os candidatos em paralelo, roda o comando de verificação dentro da árvore, mede o diff e pontua. `adoptRaceWinner` faz o merge do worktree vencedor (`mergeSubagentWorktree`) e descarta os outros. Recusa uma segunda adoção.

6. Checkpoint de chat grava a string `HEAD`. O insert em `chat-checkpoint` usa `git_ref = 'HEAD'` fixo. Não cria commit, não guarda o SHA e o rewind não restaura a árvore git.

7. Custo é uma tabela fixa. `lc_dth_estimate_cost_micro` multiplica tokens por micro-USD hardcoded (Anthropic/Grok 3000/15000 por mil, Gemini/agy 1250/5000, OpenAI/Codex 250/1000, o resto 500/1500). Ollama e LM Studio ficam em 0. Sem `usage_reported`, o custo fica 0. O OmegaClaw tem `electron/main/pricing.ts` e o ledger do turno com o uso que o provedor devolveu.

### 8.3 Motores do OmegaClaw que o LUMECLAW ainda aproxima com um prompt ou uma linha

Chat e orquestradores. O desktop dispara `lumeclaw-cli --ai-stream`. Agy, Codex e Grok saem por PTY em JSONL. Gemini faz um POST e um `emit`. Ollama e o compatível OpenAI passam por NDJSON/SSE. Agy recebe `--input-format stream-json --output-format stream-json --add-dir --sandbox --mode`, e `--model`/`--effort` só quando o modelo é explícito; `--conversation` entra quando há id. Não há `--dangerously-skip-permissions`. Não há o driver ACP de `electron/main/agy-acp/` (no OmegaClaw o ACP é o caminho primário e o stream-json é o fallback). Não há sidecar Cursor (`cursor-sdk/`, `cursor-sidecar/`), nem `omega-sdk/`, nem o executor Claude. Continuar sem chamar `claude.exe` está certo. Quando o modelo está em `auto`/`default`, o caminho HTTP chama `lc_aie_discover_one_rec` antes de abrir o stream.

Gatilhos. O OmegaClaw (`event-triggers.ts`) tem cooldown, e a ação muda o produto: `autopilot_goal` chama `planAutopilotGoal` e `executeAutopilotPlan`; `recipe` chama `runWorkflowRecipe` e conta as etapas; `kanban_card` cria card no quadro escolhido; `omnichannel_keyword` escuta o barramento `omnichannel-inbound` do gateway ao vivo; `meeting_finalized` escuta o evento da reunião. No LUMECLAW, `log_pattern` consulta `audit_log` (fora `heartbeat-tick` e `loop-tick`) e, só se o padrão contém o texto `.log`, compara uma assinatura de um nível `nome:tamanho`. Não lê o conteúdo do arquivo. `meeting_finalized` e `omnichannel_keyword` leem linhas SQLite. `autopilot_goal` chama `lc_aie_chat_exec` dentro do processo do daemon e guarda 400 caracteres em `activity_log`. `recipe` enfileira e, no mesmo tick, `lc_dmn_drain_wf_go` manda os primeiros 1200 caracteres de `raw_source` para o mesmo chat bloqueante. `notify` insere `activity_log`.

Pipeline. O registry do OmegaClaw (`pipeline-engine/registry.ts`) escolhe fases reais para `security`, `feature`, `architecture-review`, `development-v2`, `bug` e o pipeline de desenvolvimento, com agente, artefato e wipe de sprint por fase (`src/types/pipeline`). O desktop do LUMECLAW tem os kinds `dev-v2`, `security`, `refactor`, `migration`, `research`, `incident`. `pipe-create` insere `harness_projects`. `pipe-advance` insere `harness_rounds` com status `advanced`. `pipe-run-phase` manda um prompt de até 800 caracteres de contexto para `--ai-stream`.

Workflow. O OmegaClaw tem `electron/main/dynamic-workflows/` (47 arquivos) e o MCP `omegaclaw-dynamic-workflows`, com execução de receita por etapas. `wf-run` no LUMECLAW grava `dynamic_workflow_runs` em `running` e manda um prompt com no máximo 1200 caracteres da receita.

War Room. `computeTopologicalWaves` no OmegaClaw rejeita ciclo e auto-ciclo e devolve ondas. `executeWarRoomTopology` roda cada onda com `Promise.all`. Nó `prompt` repassa o texto. Nó `gate` exige o critério na saída anterior e, se um upstream falhou, o nó seguinte fica `skipped`. Há nós `repo` e despacho remoto com recibo. No LUMECLAW, depois do teto de workers, `lc_dth_wr_advance` avança um nó por vez, em processo separado, carregando os 1200 caracteres anteriores. `swarm_max_workers` é um teto de recusa, não um pool.

Kanban. Os dois têm vários quadros. O OmegaClaw (`kanban-engine.ts`) ainda faz `deliverCard`, `attachFile` e `resolveAttachment` com ator e arquivo. O LUMECLAW lista anexos como texto (`cm_atts_text`). Card criado por gatilho continua no quadro `main`, coluna `backlog`.

Conhecimento e memória. `hybridKnowledgeSearch` no OmegaClaw (`knowledge-engine.ts`) gera embedding por OpenAI, Gemini, Ollama ou o vetor local e consulta `sqlite-vec` por cosseno, com fallback estrutural. A busca da tela do LUMECLAW é `LIKE` em `knowledge_chunks.text` e `semantic_memories.content` (`desk_state_init.src`). `runtime/local-ai/embeddings.src` é um hash de 16 baldes (`lume-local-hash-v1`). O desktop não chama `lc_emb_similarity`.

ArchMap. O OmegaClaw parseia o fonte com tree-sitter WASM (`archmap/core/languages/configs/`, por exemplo `tree-sitter-go.wasm`, `tree-sitter-java.wasm`, `tree-sitter-c_sharp.wasm`, `tree-sitter-dart.wasm`, plugin `tree-sitter-plugin.ts`). `lc_dgb_build_arch` monta o grafo a partir do JSON do scan de arquivos.

Sonho, Darwin e calibração. `runTurnDreaming` no OmegaClaw é um turno de modelo sobre os turns recentes, com relatório salvo. O daemon do LUMECLAW copia 400 caracteres. `runEvolutionCycle` muta o prompt do assistente, avalia e promove ou faz rollback. `dg-eval-promote` roda a suíte `builtin-security-5` e troca o status da linha `procedural_candidates` de `pending` para `promoted`. `darwin_godel.src` só compara dois percentuais. `cal-approve` lê a proposta e grava `compact_max_msgs` `25` ou `40`. O OmegaClaw (`auto-calibration.ts`) calcula um snapshot de calibração da frota e aplica o ajuste aprovado sobre o score.

### 8.4 Superfícies que o OmegaClaw executa e o LUMECLAW ainda não hospeda

Browser e WebMCP. `visual-browser-agent.ts` abre um `WebContents`, navega, tira snapshot, executa passos e roda um goal visual. `webmcp-bridge.ts` injeta script na página aberta, lê `window.__omegaclawWebMcpTools` e executa adaptadores com `click`, `fill` e `extract` no DOM, inclusive setter de React. `protocols/mcp/webmcp.src` valida nome, URL (SSRF) e contagem de passos entre 1 e 50. `browser-fetch` faz um GET saneado e corta em 400 caracteres sem tags. Não há viewport.

Voz e reunião. `voice-engine.ts` transcreve buffer ou arquivo (com tentativa de Whisper local) e `generateSpeech` chama ElevenLabs TTS com a chave do vault. A reunião (`meeting-recorder.ts`) transcreve base64, extrai insights, grava a ata markdown e publica em alvos. O LUMECLAW transcreve um caminho de arquivo via `--audio-transcribe` (OpenAI `whisper-1` ou Groq `whisper-large-v3-turbo`). Não há microfone. `whisper-small` e `piper-pt-br` em `models_manager.src` são fichas de catálogo. `modular_packs.src` só autoriza o id e a URL do pacote. Salvar reunião insere `meeting_notes`. Publicar escreve um markdown, um card e um recorte de 120 caracteres na memória.

Canais. `startOmnichannelWebhookServer` e `handleInboundOmnichannelMessage` recebem a mensagem e emitem o barramento que o gatilho escuta. Telegram tem bridge e MCP próprios. No LUMECLAW os toggles de Telegram, Discord, Slack e WhatsApp são settings. Não há poller.

Ambient e malha. `captureAmbientFrameNow` lê a janela da frente, aplica escudo de privacidade, faz OCR e grava o frame com hash, dedupe e retenção. O clique do LUMECLAW roda PowerShell e fica com os 5 primeiros `MainWindowTitle`. `dispatchMeshInference` escolhe um peer Tailscale com Ollama ou Exo e envia o completion para o IP validado. O clique do LUMECLAW roda `tailscale status --json`. `tailscale_mesh.src` valida URL e sela um recibo; não despacha inferência.

Design. `electron/main/open-design/` tem 24 módulos: installer, webview, runner pnpm, lock, snapshot, validator, prompt e sessão. O LUMECLAW exporta variáveis CSS e um JSON dos tokens, audita seis pares de cor e o cadeado é um inteiro que bloqueia o export.

Frota e licença. `fleet-updater.ts` baixa `manifest.json` e `manifest.sig`, verifica Ed25519 e procura o `.blockmap`, aceitando HTTP 200 ou 206 num `Range: bytes=0-1`, e então baixa o delta. `assertLicenseExecutionAllowed` é chamado em `a2a-protocol.ts`, `e2ee-sync.ts` e `mcp-apps-service.ts`. Nesta leitura eu não vi essa chamada no envio do chat. `licensing.src` verifica uma assinatura Ed25519 de teste. Não há servidor de update.

MCP externo. O OmegaClaw sobe processo MCP (`mcp-manager.ts`, `mcp-spawn.ts`, `mcp-invoke.ts`) para as 29 pastas de `mcp-servers/` mais `_shared`: Google Calendar, Drive, Gmail, Sheets, YouTube, Shopify, ElevenLabs, Excalidraw, gateway, remote-bridge, jev-files, kanban, pipeline, swarm, telegram, skills, preview, repo-graph, knowledge, memory-search, graph-search, local-agents, local-llm, nano-banana. O teste de MCP no desktop do LUMECLAW continua in-process, com ferramenta escolhida pelo nome do servidor. `integrations_hub.src` guarda URL default e um predicado `lc_ihub_connector_safe`. Isso não chama a API.

Memória de grafo na thread da janela. `mem-save` chama `lc_dgb_build_mem_graph` no clique. Abrir a página Graph com banco `:memory:` também constrói o grafo no mesmo passo. Com arquivo, o rebuild vai para `--mem-graph-json` em background.

Eval. A suíte embutida continua nos cinco kinds `policy_deny`, `policy_allow`, `taint_detect`, `ssrf_block`, `redact_secret`. O OmegaClaw (`eval-lab.ts`, `harness-evaluator.ts`, `darwin-godel-engine.ts` `gradeAssertion`) avalia asserções sobre a saída e a latência do modelo.

Descoberta de modelos, ainda suja. O botão "Atualizar Modelos" já pede `--discover-models`. Esse braço do CLI só existe na árvore não commitada. `lc_aie_discover_one_rec` lê `~\.codex\models_cache.json` ou `config.toml`, roda `agy models` (teto 10 s) e `grok models` (teto 8 s), lê `~\.kimi\config.toml`, e para o resto faz GET com SSRF (LAN só em Ollama e LM Studio). Não chama `claude.exe`. O JSON casa com `lc_dth_merge_models_map`, que grava `discovered_models_map`. A varredura `all` é sequencial, no mesmo processo, sobre 16 provedores. `lc_disc_save_cache` e o TTL de 1800 s existem e esse caminho não os usa. Commitar os seis arquivos fecha o botão. Não substitui o catálogo com disponibilidade por orquestrador do OmegaClaw (`provider-model-discovery.ts`, `orchestrator-selection-matrix.ts`).

### 8.5 O que não precisa ser refeito

Tema unificado, padrão vazio de gatilho, borda de pasta e de git, redação do envio e da fila, filtro `%`/`^`, LiteralPath quando o worktree tem espaço, teto do war room, e o sonho que copia memória. Schema ADR-004, sem PQC, sem `claude.exe`, sem Electron, sem Node dentro do produto. As seções 1 a 6 deste arquivo ficam como histórico.

### 8.6 Ordem que aproxima o produto, sem copiar TypeScript

1. Corrigir o compacto para resumir o passado e conservar o fim. Carimbar `last_run_at` também na falha do cron, senão o daemon repete o modelo. Tirar o prompt do argv do Kimi.
2. Fazer o botão Night Shift executar as quatro tarefas de `runNightShiftNow` num processo, e a corrida adotar o worktree vencedor com merge.
3. Trocar o prompt único de pipeline, workflow, receita de gatilho e autopilot pelas fases, etapas e plano. War room em ondas, com gate de verdade.
4. Ligar a busca de conhecimento a embedding de provedor, com o hash de 16 baldes só como fallback offline. ArchMap por parse de linguagem, no limite do que a Lume consegue sem WASM do tree-sitter.
5. Browser, voz, canais, ambient, malha, Open Design e frota: ou o processo faz o verbo (viewport, microfone, webhook, OCR, dispatch, sidecar, blockmap) ou o botão fica desligado com a frase do que falta. Não pintar o rótulo do OmegaClaw em cima de um GET de 400 caracteres, de cinco títulos de janela ou de `tailscale status`.
6. Commitar `--discover-models` junto com o parser que o desktop já tem. Rebuild dos binários e o hash só depois disso. Esta seção não mediu os `.exe`.
