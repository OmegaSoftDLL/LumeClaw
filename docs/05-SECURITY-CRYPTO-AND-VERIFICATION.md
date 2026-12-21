# 05 — Security, Constant-Time Cryptography & Formal Verification

> LUMECLAW inherits every security hardening lesson from OmegaClaw `v5.5`–`v7.1` **and** elevates them with Lume's compile-time proofs, `[C0011]` constant-time kernels, and binary-level translation validation.

---

## 1. Pure-Lume Constant-Time Cryptography (`core/crypto/`)

All cryptographic routines reuse Lume's verified `lcrypto_tls.src` and `lx509.src` modules:
- **`@secret @no_alloc` (`[C0011]` + `[C0010]`):** Branch-free `cmov` lowering with zero secret-dependent branches, divisions, or table indices — verified both at source level (`lume prove`) and on emitted machine code (`lume tv`, including all transitive `call` targets).
- **Bounded Stack (`lume stack`):** Guaranteed worst-case stack byte bounds (`max 536 B` baseline on `lct_k_*` kernels).
- **Algorithms:** SHA-256 / SHA-512 (FIPS 180-4), HMAC, HKDF, ChaCha20-Poly1305 AEAD (RFC 8439), X25519 ECDH (RFC 7748), Ed25519 signatures (RFC 8032), and authenticated TLS 1.3 (RFC 8446).
- **PKI (`lx509.src`):** Strict DER/PEM Ed25519 X.509v3 certificate chain validator (`BasicConstraints`, `KeyUsage`, validity windows, chain signatures — `6,000/6,000` tampered chains refused in Lume baseline).
- **Entropy Health:** NIST SP 800-90B repetition-count & adaptive-proportion checks (`lume entropy`) before releasing OS CSPRNG bytes for keys, nonces, PKCE verifiers, or Bearer tokens.

---

## 2. Authentication, Vault & ODSI Licensing (`core/auth/`)

- **Local Auth:** Argon2id password hashing via **`use std/password`** (RFC 9106 OWASP PHC, 19 MiB / 2 passes, constant-time verify) + optional TOTP (RFC 6238).
- **Device Unlock (`Ctrl+L`):** Opt-in Windows Hello (**`win_hello_available` / `win_hello_verify_for`** & **`use std/webauthn`**) or OS DPAPI / Keychain via `desktop/os-bridge/`, storing `device-unlock.enc`, plus automatic lock on OS sleep/suspend.
- **Secrets Vault:**
  - All provider API keys (`ANTHROPIC_API_KEY`, `OPENAI_API_KEY`, `HARNESS_*`, `ORCHESTRATOR_*`, Google OAuth tokens, ElevenLabs, Cartesia, Shopify, etc.) live in **`use std/keychain`** (Windows Credential Manager) or owner-only encrypted fallback `~/.lumeclaw/data/.secrets` (`fs_write_private` with owner-only DACL / `0600`).
  - **Zero plaintext secrets** in DB rows, logs, crash dumps, E2EE sync payloads, or exported diagnostics (`use std/redact`).
  - All provider keys are optional at entry (wizard supports Codex OAuth, AGY OAuth, Kimi/Grok CLI, Ollama/LM Studio, or "Decidir depois").
- **ODSI Dual-Key Ed25519 Licensing & Release Trust:**
  - Primary release signing key: `kid 1494178398f756ce` (public key pinned in `core/auth/`).
  - Legacy release signing key: `kid d736ad6bd931802b`.
  - License verification key: `kid f57539c84dc7ab0f` (`https://licencas.omegacli.com.br`).
  - Private keys live strictly outside repositories and are **never** read, logged, or embedded.

---

## 3. Runtime & Network Defense Matrix (`core/security/`)

| Guard | Protection & Fail-Closed Contract |
| :--- | :--- |
| **SSRF Guard** | Two explicit modes: `public-only` and `allow-lan-no-metadata`. Blocks loopback (when disallowed), link-local `169.254.0.0/16` (cloud metadata), CGNAT `100.64.0.0/10` (unless Tailscale-allowed), IPv4-mapped IPv6 (`::ffff:x.x.x.x`), and invalid host formats (`net.src` + `/ pure`). |
| **Path & Filename Guard** | Rejects NUL bytes, Windows UNC device paths (`\\?\`, `\\.\`), `..` traversal escaping workspace/allowed roots, symlink escapes, and Zip-Slip/PAX archive escapes. |
| **Webhook Auth Guard** | **`use std/webhook`** + Ed25519 for Discord, HMAC-SHA256 + replay window for Slack & WhatsApp — **strictly fail-closed `401`** if signature missing, malformed, or secret unconfigured. |
| **Permission Guard** | Risk classification for filesystem writes, shell execution, network requests, destructive git ops, MCP tools, and desktop UIA actions. |
| **Dual-Model Adversarial Guard** | Independent secondary model reviews risky actions asynchronously; optional auto-deny on critical risk confidence `>= 85%`. |
| **Workspace Sandbox Profiles** | `full-local`, `read-only`, `isolated-worktree`, `restricted-network` enforced via **`use std/confine`** (`confine_box()` with isolated Windows window station + OS-enforced limits). |
| **Desktop Automation Panic Hotkey** | Global `Ctrl+Shift+Esc` immediately aborts all UI Automation & input injection loops, logs to `desktop_automation_audit`, and displays native Panic HUD. |
| **Process Spawn Safety** | `std.process` with explicit argument arrays (`Cons`/`Nil`), zero shell string concatenation, allowlisted environment vars (no secret leakage), hard timeouts, and process-tree kill. |
| **Log & Diagnostic Redaction** | Structured JSONL logger redacts API keys, Bearer tokens, cookies, and signatures before write or export. |
| **IPI Taint Tracking Firewall (`core/security/taint_guard.src`)** | Monotonic `DataTrust` lattice (`System -> UserDirect -> WorkspaceCode -> UntrustedExternal`) with deterministic injection phrase scanner; `QF_LIA` gate blocks unapproved write, destructive, or network-egress tools on tainted turns (OWASP Agentic #1). |
| **Datalog Policy-as-Code & JIT Grants (`core/security/policy_engine.src`)** | Stratified negation policy engine powered by `use std/rules` (0 unsafe) evaluating lifecycle hooks (`PreToolUse`, `PostToolUse`, `PreCommit`, `OnSecret`, `OnBudget`) and time-bounded, revocable JIT capability grants. |
| **Proof-Carrying Patches (`verification/patch_certifier.src`)** | Emits Ed25519 `"Verified Patch"` certificates bound to diff SHA-256 only when LSP errors, failed tests, failed proofs, and detected secrets are all `0` and diff size is within policy bounds. |
| **Directory Trust & Risk Markers (`core/security/directory_trust.src`)** | Flags workspace risk markers (`.claude`, `.omegaclaw`, `.lumeclaw`, `.mcp.json`, `mcp.json`, `AGENTS.md`, `CLAUDE.md`, `LUMECLAW.md`, `.cursorrules`) and traversal paths before trusting a directory (`QF_LIA` gate requiring explicit trust). |
| **Dual-Model Adversarial Guard (`core/security/adversarial_guard.src`)** | Evaluates independent secondary-model risk verdicts (`allow`/`warn`/`deny`) with configurable auto-deny threshold (default `>= 85%` critical confidence, `QF_LIA` proven). |
| **Global Kill Switch & Channel Allowlist (`core/security/kill_switch.src`)** | Persistent halt across all runtimes/pipelines/triggers, bypass **OFF** by default, and constant-time admin-ID filtering for Telegram, Discord, WhatsApp, Slack, and Signal. |
| **ODSI `omg1` Suite Licensing & Staged Auto-Update (`core/auth/odsi_suite_license.src`)** | 7-day offline grace, anti-rollback clock check, 4 plans (`teste`, `pro`, `equipe`, `empresa`), staged rollout buckets (`stagingPercentage`), `minVersion`, and busy-no-restart guard. |

---

## 4. Formal Verification & Qualification Matrix (`verification/`)

| Verification Tool | Target Modules in LUMECLAW | Guarantee |
| :--- | :--- | :--- |
| `lume check` | All modules | Hindley-Milner types, ownership (`[O0001..O0030]`), exhaustive `match` (`[T1002]`), `/ pure` (`[E0200]`) |
| `lume test` | All modules (`fn test_*()`) | Deterministic unit tests across core, runtime, intelligence, orchestration, protocols, GUI |
| `lume prove` | `core/{crypto,auth,security,db}`, `runtime/router`, `desktop/gui` layout, `protocols/sync` allowlist | 100% static `QF_LIA` / `QF_NIA` / `QF_BV` proofs (`0` refuted) |
| `lume certify --check-source` | Licensing, crypto, SSRF, Budget Guard, migration, receipt verifier | Independent `lcert` kernel verification bound to source SHA-256 & AST (`[K0005]`, `[K0006]`) |
| `lume tv` & `lume tv-rt` | `core/crypto/` (`[C0010]`), Budget Guard, critical parsers | Symbolic equivalence between source AST & emitted native machine code + runtime helpers |
| `lume stack` | `@no_alloc` crypto, entropy, packet checks, GUI hot-path | Exact worst-case static stack bytes on emitted assembly |
| `lume mcdc` | `core/crypto/`, `core/security/`, `core/auth/` | Zero uncovered Masking MC/DC conditions on native binaries |
| `lume safety-envelope` | License verifier, Budget Guard hard-block, panic-abort kernel | `2oo2D` dual-channel lockstep vs clean-room `RV32IM` Channel B |
| `lume qualify --verify` | Full release dossier | SHA-256 chain & Ed25519 signature verification before tri-machine deploy |
