# `agents/memories/` — Runtime Memory Files & Templates

Defines the persistent Markdown memory files that **LUMECLAW** materializes into `~/.lumeclaw/` on first boot and updates safely across turns and Dreaming cycles.

## Runtime Files (`~/.lumeclaw/`)

| File | Template Here | Purpose |
| :--- | :--- | :--- |
| `SOUL.md` | [SOUL.template.md](SOUL.template.md) | Assistant identity, tone, language preference, and principles |
| `RULES.md` | [RULES.template.md](RULES.template.md) | Non-negotiable fail-closed operational & security rules |
| `USER.md` | Generated on onboarding | User profile, active projects, preferences, and working style |
| `MEMORY.md` | Generated & Dreaming-maintained | Working memory (`L1` capped at 50 lines; `L2` indexed long-term) |
| `BOOTSTRAP.md` | [BOOTSTRAP.template.md](BOOTSTRAP.template.md) | First-session onboarding interview (runs after Auth + SDK choice) |
| `LUMECLAW.md` | Auto-consolidated | Runtime-generated consolidated context injected into turns |

## Memory Architecture Guarantees

- **Letta `L0`/`L1`/`L2` Tiers:** `L0` active turn context, `L1` compact core memory (50-line guard), `L2` searchable semantic store (`semantic_memories` + FTS + SIMD vectors).
- **Graphiti Temporal Validity:** Entries track `valid_until` and `superseded_by` instead of silently deleting history.
- **Mem0 Atomic Deduplication:** Prevents contradictory/duplicate fact accumulation.
- **Dreaming:** Fail-safe Gate Dreaming on Clear/Compaction (risky candidates quarantined) + opt-in Turn-Based Dreaming (`10..500` turns, default `20`, `REMOVE`/`UPDATE` only).
- **Obsidian Sync:** Bidirectional sync preserving `[[wikilinks]]`, `obsidian://` URIs, quoted YAML frontmatter, pure LF, and loop-free file watching.
- **E2EE Sync Allowlist:** Memory Markdown files may sync across trusted PCs with `.conflict-<ts>.md` merge safety; secrets/Vault/licensing files never sync.
