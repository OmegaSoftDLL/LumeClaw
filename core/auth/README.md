# `core/auth/` — Auth, TOTP, Vault & ODSI Licensing

## Responsibility
Manages local user authentication (password + optional TOTP), opt-in OS device unlock (`Ctrl+L` + lock on sleep), the masked Secrets Vault (OS keychain + encrypted fallback `~/.lumeclaw/data/.secrets`), and ODSI Dual-Key Ed25519 licensing.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/auth.ts`
- `electron/main/device-unlock.ts`
- `electron/main/secrets-vault.ts`
- `electron/main/vault-registry.ts`
- `electron/main/licensing/{config,crypto,fingerprint,integrity,license-service,token}.ts`
- `electron/main/ipc/licensing.ts`

## Planned Pure-Lume Modules
- `auth_service.src` — Argon2id via **`use std/password`** (RFC 9106 OWASP PHC, constant-time verify), TOTP (RFC 6238), session lock state machine
- `device_unlock.src` — Opt-in Windows Hello (**`win_hello_*`** / **`use std/webauthn`**) & DPAPI/Keychain trust token (`device-unlock.enc`), sleep-lock hook
- `secrets_vault.src` — Vault registry backed by **`use std/keychain`** (Windows Credential Manager) + owner-only encrypted fallback (`fs_write_private`), redaction via **`use std/redact`**
- `licensing.src` — Pinned public keys (`kid 1494178398f756ce` primary, `kid d736ad6bd931802b` legacy, license `kid f57539c84dc7ab0f`), token validation, fingerprint & integrity checks

## Lume Contracts & OS-Bridge Boundaries
- Secret comparisons use constant-time `ct_eq` (`@secret @no_alloc`, `[C0011]`).
- Never stores plaintext keys in DB, logs, or E2EE sync payloads.
- OS keychain/DPAPI calls cross `desktop/os-bridge/` as `unverified[bytes]` validated via `[I0003]`.

## Verification Gates
- `lume prove` & `lume certify --check-source` on token/license validation bounds.
- `lume test` covering tampered signatures, expired tokens, TOTP windows, and vault fallback roundtrip.
- `lume safety-envelope` candidate for license verification decision kernel.
