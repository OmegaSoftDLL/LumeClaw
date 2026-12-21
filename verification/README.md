# `verification/` — Formal Proof Harnesses, Hygiene & Qualification

## Responsibility
Centralizes **LUMECLAW**'s equivalent of OmegaClaw's `release:gate` (`10/10`) elevated to full Lume formal assurance: LF/hygiene/zero-mock/banned-runtime gates, `lume prove`, `lume certify --check-source`, `lume tv`/`tv-rt`, `lume stack`, `lume mcdc`, `lume safety-envelope`, and signed `lume qualify` dossiers.

## OmegaClaw `v7.1.0` Reference Files
- `scripts/release-gate.js`, `scripts/test-all.mjs`, `scripts/audit-bundle-size.mjs`
- `electron/main/__tests__/*`, `e2e/electron-smoke.spec.ts`

## Planned Pure-Lume Modules
- `hygiene_gate.src` — Enforces pure `LF (\n)`, bans `.js`/`.ts`/`.py`/`.c` leaks & third-party runtimes, detects mocks/stubs/placeholders in production code
- `ipc_parity_gate.src` — Confirms exhaustive handling across all 36 command domains & zero untyped fire-and-forget channels
- `proof_suite.src` — Orchestrates `lume prove` & `lume certify --check-source` on security, crypto, budget, migration & layout invariants
- `binary_assurance.src` — Runs `lume tv` (`[C0010]`), `lume tv-rt`, `lume stack`, `lume mcdc`, and `lume safety-envelope`
- `e2e_smoke.src` — Automated headless/GUI cold-start boot, `0`-error log assertion & clean exit verification
- `qualify_dossier.src` — Emits & verifies signed `TOR` / `TQP` / `RTM` / `QUALIFICATION_DOSSIER` via `lume qualify --verify`

## Lume Contracts & OS-Bridge Boundaries
- Verification harness is 100% pure Lume (`Lume gera Lume`).
- Never calls external `claude.exe` / `ask_claude.py`.

## Verification Gates
- Single-command release gate exits `0` only when every hygiene, unit, formal proof, binary assurance, and signature check passes.
