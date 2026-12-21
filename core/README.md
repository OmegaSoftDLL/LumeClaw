# `core/` — Layer 6: Verified Core, Security & Persistence

## Responsibility
Provides the foundational, formally verified runtime services shared across every layer of **LUMECLAW**: constant-time cryptography, authentication/Vault/ODSI licensing, network/filesystem/execution security guards, and pure-Lume ACID persistence (`v178` schema parity).

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/auth.ts`, `device-unlock.ts`, `secrets-vault.ts`, `vault-registry.ts`, `licensing/*`
- `electron/main/ssrf-guard.ts`, `permission-guard.ts`, `adversarial-guard.ts`, `workspace-sandbox.ts`
- `electron/main/db.ts`, `db/*`, `db-migrations/*` (`127` files), `v6-db.ts`, `wave2-db.ts`..`wave5-db.ts`, `v7/atomic-json.ts`

## Planned Pure-Lume Modules
- `auth/` — Local auth, TOTP, DPAPI/Keychain unlock, Vault, ODSI Dual-Key Ed25519 licensing
- `crypto/` — `@secret @no_alloc` `[C0011]` constant-time kernels, TLS 1.3, X.509v3, entropy health
- `security/` — SSRF, path/UNC/NUL, webhook auth, permission, adversarial & sandbox guards
- `db/` — Pure-Lume `db.src` B+Tree/MVCC/WAL, FTS, SIMD vectors, atomic JSON, `omegaclaw.db` importer

## Lume Contracts & OS-Bridge Boundaries
- Pure-Lume core logic tagged `/ pure` (`[E0200]`) wherever I/O is unnecessary.
- Crypto kernels tagged `@secret @no_alloc` (`[C0011]`).
- OS keychain/DPAPI and CSPRNG byte reads isolated strictly in `desktop/os-bridge/` behind `[I0003]` contracts.

## Verification Gates
- `lume prove`, `lume certify --check-source`, `lume tv` (`[C0010]`), `lume stack`, `lume mcdc`, `lume safety-envelope` (critical kernels).
