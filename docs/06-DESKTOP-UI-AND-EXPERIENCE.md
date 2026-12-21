# 06 — 100% Pure Lume Desktop GUI & Experience

> **Zero Electron. Zero Chromium. Zero WebView2. Zero React/Tailwind/JS.**
> **LUMECLAW** renders every window, panel, canvas, terminal, dialog, and tray surface natively via Lume (`lume build --subsystem windows`, `use std/winsys`, `std/gui`, `std/gfx`, and conservation-proven `@ui-layout`), backed by the minimal `[I0003]` `desktop/os-bridge/` layer.

---

## 1. Native GUI Architecture

```text
  desktop/gui/
    ├── theme.src        # Sovereign dark violet palette, spacing, typography metrics
    ├── layout.src       # @ui-layout flexbox/split-pane solver (ui_split_conservation_law)
    ├── renderer.src     # Dirty-rect framebuffer compositor + glyph atlas + vector primitives
    ├── input.src        # Hit-testing, focus ring, keyboard shortcuts, scroll, drag-and-drop
    ├── widgets.src      # Core widgets: Button, Input, TextArea, Tabs, List, Table, Modal, Toast
    ├── markdown.src     # Streaming Markdown + syntax-highlighted code block renderer
    ├── canvas.src       # Pan/zoom vector node-graph & DAG canvas (War Room, Archmap, mgraph)
    ├── diff_view.src    # Unified & side-by-side visual diff + hunk accept/revert
    ├── terminal_ui.src  # Native PTY cell-grid renderer (up to 8 tabs, ANSI/UTF-8)
    ├── a2ui.src         # Native renderer for A2UI & sandboxed ui:// MCP App projections
    └── views/           # All 32 workspace views + Auth + Quick-Ask + Command Palette + Panic HUD
```

- **Windows Build Target (Lume `1.2.0`):** `lume build --subsystem windows --manifest <file.xml> --icon <file.ico> --version-info <k=v,...>` (PE32+ Subsystem 2, zero console flash, native `icon.ico`, DPI-aware font rendering via `win_dpi_aware()` / `win_text_render()`).
- **Shipped `use std/winsys` Primitives (400 functions):** `win_window_open`, `win_window_draw` / `win_window_draw_rect`, `win_window_events`, `win_window_live_move`, `win_controls_init` / `win_control_create`, `win_overlay_open` / `draw_premultiplied` (Quick-Ask / Panic HUD), `win_tray_add` / `update` / `remove` / `balloon`, `win_menu_popup`, `win_kbhook_install` (global hotkeys), `win_hello_available` / `verify_for` (Windows Hello unlock!), `win_capture_open` / `frame_into` (Screen-Aware Voice / Ambient DVR), `win_send_key` / `text` / `mouse_*` (Desktop Automation), `win_drag_accept` / `drop_path`, `win_shortcut_create`, `win_firewall_add`, `reg_*`, and `std/pty` (ConPTY/PTY).
- **Cross-Platform Targets:** Linux (`X11` / `Wayland` via `os-bridge`, reusing `gui.src`) and macOS (`cocoa` / `Keychain` via `os-bridge`).
- **Frame Budget & Dirty Regions:** Only invalidated regions re-rasterize (`win_window_draw_rect`); idle CPU target `~0%`; cold-start target `< 500 ms` to interactive shell while background MCP/model-sync/CodeGraph tasks run asynchronously.

---

## 2. Complete 32-Page Route & Sidebar Map

Mirroring OmegaClaw `v7.1.0` verbatim across 4 semantic sidebar groups + `Hoje`:

| Group | View Name (UI `pt-BR`) | OmegaClaw Reference | Key Native Widgets |
| :--- | :--- | :--- | :--- |
| **Header** | `Buscar... Ctrl+K` | `CommandPalette.tsx` | Modal fuzzy search across pages, actions, lanes, workspaces, skills, agents |
| **Header** | Workspace Switcher | `WorkspaceSwitcher.tsx` | Active project selector synced across Chat, Today, Pipeline, Kanban, Repos, Knowledge |
| **Top** | `Hoje` | `TodayPage.tsx` | Connected AIs, today's `money[USD]` spend, Pipelines, Kanban, Scheduler, 7-check Health + Auto-Heal |
| **Operação** | `Chat` | `ChatPage.tsx` | Parallel lanes, streaming Markdown/code, composer + model/effort picker, telemetry strip, voice (`Alt+M`), Worktree bar, Diff/Checkpoints drawers, Terminal dock (8 tabs) |
| **Operação** | `Arena 2x–4x` | `ArenaPage.tsx` | 2–4 parallel streaming columns, latency/tokens/cost table, winner vote, Continue in Chat |
| **Operação** | `Kanban` | `KanbanPage.tsx` | Per-repo columns, card editor, attachments, event timeline, drag/move |
| **Operação** | `Pipelines` | `PipelinePage.tsx` | 6-pipeline wizard, phase progress, Design Lock badge, reports, guided empty state |
| **Operação** | `Workflows` | `DynamicWorkflowPage.tsx` | Cockpit (`Stream`/`Execution`/`Cost`/`Outputs`/`Timeline`), gates, YAML/JSON Recipes panel |
| **Operação** | `Tarefas` | `TasksPage.tsx` | Active/historical background task list & logs |
| **Operação** | `Agenda` | `SchedulerPage.tsx` | Cron tasks, `+ Nova Tarefa` form, run history |
| **Operação** | `War Room` | `WarRoomPage.tsx` | Spatial multi-agent DAG canvas, wave execution glow, remote Ed25519 receipt badge |
| **Operação** | `Sistema Cognitivo` | `CognitiveOsPage.tsx` | 6 tabs incl. `Frota & Calibração` (Auto-Calibration, Night Shift, Darwin Gödel, Racing, Live Context, Ambient DVR) |
| **Inteligência** | `Memória` | `MemoryPage.tsx` | `SOUL`/`RULES`/`USER`/`MEMORY` editor, L0/L1/L2 tiers, temporal history, Dreaming quarantine |
| **Inteligência** | `Grafo` | `GraphPage.tsx` | Interactive `mgraph` node/edge canvas, note inspector, ingest |
| **Inteligência** | `Conhecimento` | `KnowledgePage.tsx` | 4-mode upload, scope selector, Chunk Inspector, `±1` citations, benchmark chart |
| **Inteligência** | `Repositórios` | `RepositoriesPage.tsx` | Registered repos, Repo-Graph/CodeGraph indexing & query console |
| **Inteligência** | `Archmap` | `ArchmapPage.tsx` | Multi-language interactive architecture map, Louvain communities, tours, estimate |
| **Inteligência** | `Reuniões` | `MeetingsPage.tsx` | Local recording controls, transcript, summary, action items |
| **Inteligência** | `Flight Recorder` | `FlightRecorderPage.tsx` | Span timeline tree, side-by-side compare, time-travel fork |
| **Inteligência** | `Eval Lab` | `EvalLabPage.tsx` | Suites, assertions, comparative runs, router evidence feed |
| **Ferramentas** | `Sub-Agentes` | `SubAgentsPage.tsx` | CRUD, runtime badges (incl. `cursor`/`agy`), Sync with Orchestrator (dry-run preview) |
| **Ferramentas** | `Skills` | `SkillsPage.tsx` | Installed & procedural skills, editor, 1-Click Catalog modal |
| **Ferramentas** | `MCP Servers` | `MCPServersPage.tsx` | Scope badges, REA/Ghidra card, OAuth 2.1 PKCE 1-click button, `ui://` launcher, 1-Click Catalog |
| **Ferramentas** | `Design` | `DesignPage.tsx` | Locked design gallery, tokens preview & exports |
| **Ferramentas** | `LumeDesign Studio` | `OpenDesignStudioPage.tsx` | Native vector studio canvas, Desktop/Tablet/Mobile viewport switcher, token/SVG/code export |
| **Ferramentas** | `Browser Agent` | `BrowserAgentPage.tsx` | Sandboxed HTTP/DOM fetch & projected `@ui-layout` preview, step controls, autonomous loop |
| **Ferramentas** | `Federação A2A` | `A2aFederationPage.tsx` | Peers, Agent Cards, Tailscale Mesh, `allowRemoteTools` toggle, verifiable receipts |
| **Sistema** | `Codeburn` | `UsagePage.tsx` | Native usage/cost charts, 7d/30d reports, retry UX, zero red-banner flicker |
| **Sistema** | `Vault` | `VaultPage.tsx` | Masked secret editor, per-provider connection tests (Anthropic optional!) |
| **Sistema** | `Permissões` | `PermissionsPage.tsx` | Permission rules, Adversarial Guard threshold, Workspace Sandbox profiles |
| **Sistema** | `Logs` | `LogsPage.tsx` | Filterable JSONL ring buffer viewer, severity badges, redacted export |
| **Sistema** | `Configurações` | `SettingsPage.tsx` | Orchestrator SDKs, Auto-Router & Budget Guard, Dreaming, E2EE Sync, Omnichannel, Web Companion, Voice, Licensing, Diagnostics, Updates |

---

## 3. Auxiliary Native Surfaces & Global Shortcuts

| Surface / Action | Shortcut / Trigger | Behavior |
| :--- | :--- | :--- |
| **System Tray** | Always on | Show/hide, Quick-Ask, `Ajuda`, Lock, Quit cleanly (`0` stray processes) |
| **Command Palette** | `Ctrl+K` | Global fuzzy launcher with PT-BR accented matching |
| **Global Quick-Ask** | `Ctrl+Shift+Space` | Frameless always-on-top compact prompt + clipboard preview |
| **Manual / Sleep Lock** | `Ctrl+L` or OS suspend | Immediately locks UI; DPAPI/Keychain opt-in or password+TOTP unlock |
| **Voice Dictation** | `Alt+M` | Starts/stops inline composer dictation |
| **Desktop Panic Abort** | `Ctrl+Shift+Esc` | Immediately stops UI Automation & shows native Panic HUD |
| **Native `Ajuda` Menu** | Top bar / `F1` / `Ctrl+/` | Built-in manual (`en` / `pt-BR`), Diagnostics export, Health, Logs, Codeburn, About |
| **Auth / Onboarding** | First boot | Password (+ optional TOTP) -> 5-option SDK Wizard (Codex default, "Decidir depois") -> optional chat interview |

---

## 4. UI Reliability Invariants (Lessons Learned from OmegaClaw)

1. **Zero Feedback-Loop Crashes:** Immutable snapshot state (no freshly-allocated fallback lists inside selector callbacks — preventing the pure-Lume equivalent of OmegaClaw's React `#185` black-screen bug).
2. **Recovery Boundary:** Top-level and per-view error handling displays a clean dark recovery panel (`Voltar ao Início` / `Recarregar View` / `Copiar Diagnóstico`) — never a blank window.
3. **Non-Blocking Cold Start:** Heavy MCP discovery, archive thawing, and model syncing run strictly on background worker actors.
4. **Correct PT-BR Diacritics:** All user-facing strings use proper Brazilian Portuguese accents (`Operação`, `Inteligência`, `Configurações`, `Permissões`, `Memória`, `Reuniões`, `Diagnóstico`, `Frota & Calibração`).
5. **Visual Identity:** Sovereign dark violet theme adapted from OmegaClaw Logo v3 (`#09090B` / `#1C1630` surfaces, `#6D28D9` -> `#C4B5FD` primary accents, crisp `#E4E4E7` / `#A1A1AA` text, high-contrast status greens/ambers/reds). Official LUMECLAW emblem (combining Lume's geometric precision with dual-claw violet identity) to be finalized in `desktop/gui/` assets phase.

---

## 5. Next-Gen Desktop Capabilities (Post-Update Runtime/UI Wave)

- **Decoupled Daemon + GUI (`lumeclaw daemon`):** Closing the native window never terminates background pipelines, cron schedules, or webhook handlers; the desktop shell reconnects seamlessly to the local or Tailscale Mesh daemon.
- **Local OTel GenAI Waterfall / Flamegraph:** Renders `core/telemetry/otel_genai.src` spans directly inside `Flight Recorder` with TTFT, tokens/s, cache-hit `%`, and per-MCP latency — zero Docker/Langfuse required.
- **UIA-First Computer Use:** Queries the native Windows UI Automation tree via `desktop/os-bridge/` before falling back to screenshots (10x faster, 20x lower token cost).
- **Opt-In Local Screen & Audio Memory (Screenpipe-Style):** Encrypted local WinRT OCR + audio indexing with configurable retention and instant `Ctrl+Shift+Esc` Panic Wipe of recent minutes (default OFF).
