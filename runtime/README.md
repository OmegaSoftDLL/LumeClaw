# `runtime/` — Layer 3a: Multi-Runtime Execution, Routing & Local AI

## Responsibility
Orchestrates all 8 orchestrator SDKs, 10 sub-agent runtimes, parallel chat lanes, unified Workspace CWD precedence, Git worktree isolation, non-intrusive checkpoints/rewind, intelligent Auto-Router + exact `money[USD]` Budget Guard, Multi-Model Arena, and 100% local sovereign AI capabilities.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/orchestrator*.ts`, `lanes.ts`, `desktop-lanes.ts`, `message-queue.ts`, `stream-processor.ts`, `turn-settle.ts`
- `electron/main/workspace-service.ts`, `git-worktree.ts`, `chat-checkpoints.ts`, `chat-compaction-*.ts`, `chat-context-usage.ts`
- `electron/main/agent-runtime/*` (`44` files), `agy-sdk/`, `agy-acp/`, `codex-sdk/`, `codex-runtime/`, `cursor-sdk/`, `grok-sdk/`, `grok-acp/`, `kimi-sdk/`, `kimi-acp/`, `claude-compat-sdk/`, `omega-sdk/`
- `electron/main/ai-router.ts`, `arena-service.ts`, `pricing.ts`, `provider-*.ts`
- `electron/main/local-*.ts`, `voice-*.ts`, `cartesia-engine.ts`, `vision-engine.ts`, `image-engine.ts`

## Planned Pure-Lume Modules
- `orchestrator.src` — Turn lifecycle, parallel lanes, idle mid-chat provider switch + bounded context handoff, 35m–40m timeout budgets
- `workspace.src` — CWD precedence (`worktree > repo-graph > active workspace > fallback`), worktree lifecycle, 3-way merge rollback
- `checkpoints.src` — `GIT_INDEX_FILE` snapshots (`both` / `chat-only` / `code-only`), preserved `pre-rewind` backups
- `providers/`, `router/`, `local-ai/` — See child READMEs

## Lume Contracts & OS-Bridge Boundaries
- Streaming events travel over typed bounded linear channels (`[E0305]`).
- Lane/worktree locks obey ascending lock ranks (`[E0306]`).
- Git and external CLIs invoked exclusively via `process.src` (no shell strings).

## Verification Gates
- `lume check`, `lume test` (parallel lane isolation, handoff truncation, checkpoint rewind preserving `.git/index` & `.env`), `lume prove` on budget & precedence rules.
