# `memory/` — Project & AI Engineering Memory

This directory holds **persistent engineering memory for the AI agent(s) building LUMECLAW** inside the repository (distinct from **LUMECLAW's own runtime user/agent memory templates** in [`../agents/memories/`](../agents/memories/)).

## Files in This Folder

| File | Purpose |
| :--- | :--- |
| [AGENT_MEMORY.md](AGENT_MEMORY.md) | Active handoff state, verified toolchain paths, off-limits folders, Phase 0 results, and Phase 1 entry points |
| [LUME_1_2_0_KNOWLEDGE.md](LUME_1_2_0_KNOWLEDGE.md) | Anti-compaction reference learned from `lume help --all`, `lume manual ref`, `lume manual ai`, `lume manual web`, and `what-may-break.md` (`2026.51.25`) |
| [DECISIONS.md](DECISIONS.md) | Architecture Decision Records (`ADR-001` through `ADR-006`) |
| [SESSIONS.md](SESSIONS.md) | Chronological session and milestone log |

## Maintenance Rules

1. Keep all files in **English** with pure **`LF (\n)`** line endings.
2. Never record API keys, tokens, passwords, or private signing keys here.
3. Update `AGENT_MEMORY.md` and `SESSIONS.md` at the end of every phase or significant milestone.
4. Keep root [`../MEMORY.md`](../MEMORY.md) synchronized as the short top-level summary pointer.
