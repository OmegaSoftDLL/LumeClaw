# `agents/` — LUMECLAW Agent Roster & Runtime Memory Templates

This directory organizes **LUMECLAW's own agents and runtime memory templates** (materialized into `~/.lumeclaw/` on first boot and reconciled `INSERT-ONLY` on upgrades so user customizations always survive).

For the AI engineer's project handoff memory, see [`../memory/`](../memory/).

## Layout

| Path | Purpose |
| :--- | :--- |
| [roster/README.md](roster/README.md) | Complete seed agent roster mirroring OmegaClaw `v7.1.0` (10 runtimes, tool/MCP allowlists, Sync with Orchestrator) |
| [memories/README.md](memories/README.md) | Specification for `~/.lumeclaw/{SOUL,RULES,USER,MEMORY,BOOTSTRAP,LUMECLAW}.md`, Letta L0/L1/L2, Graphiti, Mem0, Dreaming & Obsidian sync |
| [memories/SOUL.template.md](memories/SOUL.template.md) | Default sovereign identity template |
| [memories/RULES.template.md](memories/RULES.template.md) | Default fail-closed safety & operational rules template |
| [memories/BOOTSTRAP.template.md](memories/BOOTSTRAP.template.md) | Default first-run onboarding interview template |

## Core Agent Guarantees

1. **10 Sub-Agent Runtimes:** `cloud`, `codex`, `grok`, `cursor`, `agy`, `zai`, `minimax-tp`, `kimi`, `external`, `local`.
2. **Implicit Inheritance:** A `cloud` sub-agent configured with `model = "default"` inherits the active orchestrator model at runtime.
3. **Sync with Orchestrator (Dry-Run First):** Rewrites runtime/model/config across all or filtered agents while preserving per-agent `tools`, `mcp_servers`, and `skills`.
4. **Scoped Allowlists:** Each agent explicitly lists allowed MCP servers and knowledge/memory scopes (`Global`, `Workspace`, `Agent`).
5. **INSERT-ONLY Seeding (`orchestration/agents_catalog.src`):** All **107 canonical seed agents** across 17 groups (plus 16 curated 1-click catalog items and 18 built-in skills in [`../skills/`](../skills/)) are registered with proven `INSERT-ONLY` reconciliation and lock-aware sync (dry-run only when a project is locked). Existing user-modified agents are never overwritten by version upgrades.
