# `protocols/sync/` — E2EE Multi-PC Sync

## Responsibility
Synchronizes allowed workspaces, memory Markdown files, skills, and non-sensitive settings across trusted machines (`Dell-G3` <-> `NOTACER` <-> `950NBK`) using pure-Lume end-to-end encryption, QR pairing, `.lumesync` portable archives, and conflict-safe `.conflict-<ts>.md` merges.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/e2ee-sync.ts`
- `electron/main/ipc/wave4.ts`

## Planned Pure-Lume Modules
- `sync_allowlist.src` — `/ pure` strict allowlist ADT (licensing, machine fingerprint, auth & Vault secrets **cannot** be represented)
- `sync_crypto.src` — Pure-Lume `X25519` / HKDF + `ChaCha20-Poly1305` AEAD + `SHA-256` payload framing (`core/crypto/`)
- `sync_server.src` — Peer HTTP/TLS push/pull server (default port `48120`) + QR pairing payload
- `sync_merge.src` — Conflict-safe Markdown merge creating `.conflict-<ts>.md` on concurrent edits
- `sync_archive.src` — Portable `.lumesync` export/import (guarded against Zip-Slip by `path_guard.src`)

## Lume Contracts & OS-Bridge Boundaries
- Compile-time exclusion of auth/licensing/Vault types from `SyncPayload` ADT.
- Ciphertext integrity checked before touching any local file.

## Verification Gates
- `lume prove` allowlist non-leak invariant & `lume test` E2EE roundtrip, tampered ciphertext rejection, and concurrent edit conflict merge.
