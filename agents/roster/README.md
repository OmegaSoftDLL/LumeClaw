# `agents/roster/` — LUMECLAW Seed Agent Roster

Blueprint of the built-in seed agent roster mirroring **OmegaClaw `v7.1.0`** (`electron/main/seed-agents/`). Seed definitions are materialized into `~/.lumeclaw/agents/<id>/` and tracked in the `agents` table (`core/db/`).

## Roster Groups

| Group | Seed Agents | Role & Default Permissions |
| :--- | :--- | :--- |
| **Core Chat & Coding** | `orchestrator`, `coder`, `reviewer`, `planner`, `researcher` | Primary conversation, editing, code review, planning, and deep synthesis |
| **Security Pipeline (7 Auditors + Validators)** | `secrets-scanner`, `auth-auditor`, `isolation-inspector`, `duplication-detector`, `logic-analyzer`, `standards-checker`, `owasp-scanner`, `skeptical-validator` | Read-only parallel auditing (max 3 concurrent) + skeptical finding verification |
| **Bug Pipeline (3 Parallel Analyzers)** | `bug-root-cause`, `bug-git-history`, `bug-refuter` | Parallel fault localization, git blame/bisect history, and adversarial refutation |
| **Architecture Review** | `arch-mapper`, `arch-triage`, `arch-diagnoser`, `spec-writer`, `spec-validator`, `spec-enricher` | 11-phase structural review and SPEC synthesis |
| **Design Studio** | `lume-design-studio` | Operates native `LumeDesign Studio` vector engine, WCAG checks & Design Lock |
| **Dynamic Workflows** | `workflow-maestro`, `workflow-narrator`, `sprint-validator` | Conversational workflow authoring, cockpit narration & sprint validation |
| **Swarm Generic Roles** | `swarm-explorer`, `swarm-builder`, `swarm-verifier`, `swarm-synthesizer` | Parallel staged execution with receipts & delivery outbox |
| **Self-Evolution (v7)** | `darwin-godel-evolver`, `night-shift-analyst` | Prompt/skill mutation scoring & sleep-time repo/memory briefings |

## Runtime Badges & UI Parity
- Mirrors `SubAgentsPage.tsx` badges including `cursor` and `agy` alongside `cloud`, `codex`, `grok`, `zai`, `minimax-tp`, `kimi`, `external`, and `local`.
