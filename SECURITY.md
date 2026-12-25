# Security Policy

**LUMECLAW** is a security-critical Sovereign Personal AI Operating System built by **OMEGA DEEPTECH SYSTEMS INC (ODSI)**. We take security vulnerabilities, secret handling, and formal assurance seriously.

## Supported Versions

| Version | Supported | Notes |
| :--- | :--- | :--- |
| `1.0.x` | Yes | Current release line (`Lume 2026.51.33 (202ffb92)`, `10/10` `.lcert` `hash_version: 2`) |
| `< 1.0.0` | No | Pre-release milestones |

## Security Architecture

- **Constant-Time & Post-Quantum Cryptography:** Uses Lume `[C0011]` constant-time kernels (`std/lcrypto_tls`), native constant-time `std/totp` (RFC 6238), and `std/pq` (`ML-KEM-768`, hybrid `Ed25519 + ML-DSA-65`, `SLH-DSA`, TLS 1.3 `X25519MLKEM768`).
- **Authentication & Secret Storage:** Master password hashed with Argon2id (`std/password`) with persistent lockout; secrets, API keys, and device signing seeds are stored exclusively in the OS Keychain (`std/keychain`) and never written to CLI arguments, logs, or git.
- **Defense-in-Depth Guards:** SSRF guard (`AllowLanNoMetadata` / `PublicOnly`), path-traversal guard, stratified Datalog policy engine (`std/rules`), IPI taint-tracking firewall, secret redactor, and global persistent Kill Switch.
- **Proof-Carrying Binaries:** All 10 shipped PE64 binaries include `hash_version: 2` `.lcert` certificates (`6/10` `verified`, `4/10` `verified-except` for the two `std/deflate` round-trip obligations).

## Reporting a Vulnerability

**Do NOT open a public issue or commit exploit code/secrets to this repository.**

1. Open a **GitHub Private Security Advisory** in `OmegaSoftDLL/LumeClaw` (**Security → Advisories → Report a vulnerability**), or contact `@OmegaSoftDLL` / ODSI directly through a private channel.
2. Include:
   - Affected binary, module, or commit SHA
   - Clear reproduction steps or minimal proof-of-concept
   - Impact assessment and any suggested remediation
3. We aim to acknowledge reports within **48 hours** and coordinate a verified patch and release advisory before any disclosure.

## Secret Hygiene Rule

Never commit `.env`, `.key`, `.pem`, `.pfx`, `.p12`, `credentials*`, `release-signing*`, API tokens, or real user data. GitHub **Secret Scanning** and **Push Protection** are enabled on this public repository alongside the local hooks in `.githooks/` (`git config core.hooksPath .githooks`) to block accidental secret commits.
