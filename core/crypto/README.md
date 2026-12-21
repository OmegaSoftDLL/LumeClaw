# `core/crypto/` — Constant-Time Cryptography, TLS 1.3 & PKI

## Responsibility
Provides 100% pure-Lume, zero-OpenSSL cryptographic primitives, authenticated TLS 1.3 transport, Ed25519 X.509v3 certificate chain verification, and NIST SP 800-90B OS entropy health checking.

## OmegaClaw `v7.1.0` Reference Files
- Replaces Node `crypto` / OpenSSL usage across `e2ee-sync.ts`, `omnichannel-gateway.ts`, `web-companion.ts`, `licensing/crypto.ts`, `v7/flight-receipts.ts`, `mcp-streamable-http.ts`, `npm-auto-updater.ts`

## Planned Pure-Lume Modules
- `ct_primitives.src` — Thin verified re-exports/wrappers over Lume `lcrypto_tls.src` (`SHA-256/512`, `HMAC`, `HKDF`, `ChaCha20-Poly1305`, `X25519`, `Ed25519`)
- `tls_client.src` — Authenticated TLS 1.3 client integration over `net.src`
- `x509_validator.src` — Strict DER/PEM Ed25519 X.509v3 chain validator wrapping `lx509.src`
- `entropy_health.src` — NIST SP 800-90B repetition-count and adaptive-proportion checks before releasing CSPRNG bytes
- `receipt_signer.src` — Verifiable hash-chain & Ed25519 receipt verification helpers

## Lume Contracts & OS-Bridge Boundaries
- All secret-touching kernels MUST carry `@secret @no_alloc` (`[C0011]`) and pass transitive `[C0010]` machine-code CT verification.
- Raw OS CSPRNG bytes enter from `desktop/os-bridge/` as `unverified[bytes]` and cannot be consumed until `entropy_health` succeeds (`[I0003]`).

## Verification Gates
- `lume tv` (`[C0010]`), `lume stack` (bounded frame bytes), `lume x509` tampered-chain vectors, `lume entropy`, and `lume mcdc` (`0` uncovered conditions).
