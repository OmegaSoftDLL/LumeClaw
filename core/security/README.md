# `core/security/` — Runtime, Network & Execution Security Guards

## Responsibility
Centralizes all fail-closed defensive guards: SSRF filtering, path traversal/UNC/NUL protection, webhook signature validation, action risk classification, Permission Guard, Dual-Model Adversarial Guard, Workspace Sandbox Profiles, and log redaction.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/ssrf-guard.ts`
- `electron/main/asset-protocol-security.ts`
- `electron/main/permission-guard.ts`
- `electron/main/adversarial-guard.ts`
- `electron/main/workspace-sandbox.ts`
- `electron/main/directory-trust.ts`
- `electron/main/mcp-risk-patterns.ts`
- `electron/main/rea-tool-risk.ts`
- `electron/main/logger.ts` (redaction)

## Planned Pure-Lume Modules
- `ssrf_guard.src` — `public-only` & `allow-lan-no-metadata` modes (IPv4, IPv6-mapped, CGNAT, link-local, metadata blocking)
- `path_guard.src` — Rejects NUL, Windows UNC device paths, `..` escapes, symlink escapes, Zip-Slip/PAX escapes
- `webhook_guard.src` — **`use std/webhook`** + fail-closed `401` verification for Discord (Ed25519), Slack (HMAC + replay), WhatsApp (HMAC + token)
- `permission_guard.src` — Risk classifier, approval workflow, audit logging
- `adversarial_guard.src` — Secondary model reviewer hook & configurable critical auto-deny (`>= 85%`)
- `sandbox_policy.src` — `full-local`, `read-only`, `isolated-worktree`, `restricted-network` enforced via **`use std/confine`** (`confine_box()` with isolated Windows window station)
- `redactor.src` — **`use std/redact`** secret/Bearer/JWT/PEM/cookie/signature scrubbing for JSONL logs and diagnostic bundles

## Lume Contracts & OS-Bridge Boundaries
- Classifiers (`ssrf_guard`, `path_guard`, `webhook_guard`, `redactor`) are `/ pure` (`[E0200]`) with exhaustive `match`.
- Constant-time HMAC/token comparisons delegate to `core/crypto/`.

## Verification Gates
- `lume prove` on IP/CIDR range math & path prefix bounds.
- `lume test` adversarial matrices (SSRF bypasses, traversal strings, replayed/missing webhook signatures).
- `lume mcdc` (`0` uncovered conditions on guard decision logic).
