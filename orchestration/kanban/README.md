# `orchestration/kanban/` — Native Per-Repo Kanban Boards

## Responsibility
Manages one native Kanban board per registered repository with cards, attachments, event timelines, status transitions, and direct agent/orchestrator manipulation through the `lumeclaw-kanban` MCP server.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/kanban-engine.ts`
- `electron/main/kanban-actor.ts`
- `electron/main/ipc/kanban.ts`
- `mcp-servers/omegaclaw-kanban/`

## Planned Pure-Lume Modules
- `kanban_engine.src` — Board/column/card CRUD, safe attachment storage, transactional event append
- `kanban_actor.src` — Agent/orchestrator card claiming, transitions, and comment hooks
- `kanban_validation.src` — `/ pure` column/transition invariants & path/size guards on attachments

## Lume Contracts & OS-Bridge Boundaries
- Card moves and timeline event inserts execute atomically inside one WAL transaction (`core/db/`).
- Attachment paths strictly checked via `core/security/path_guard.src`.

## Verification Gates
- `lume test` transactional move+event atomicity, path traversal rejection on attachments, and zero-arg `_meta` `board_list` binding.
