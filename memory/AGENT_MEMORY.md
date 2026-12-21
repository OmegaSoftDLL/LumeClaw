# AGENT_MEMORY — LUMECLAW Engineering Handoff

> **Last Updated:** 2026-12-21
> **Phase Marker:** `PHASE_0_COMPLETE_HOLDING_FOR_LUME_DEV_CHECK`
> **Official Name:** **LUMECLAW** (`LUMECLAW` / `LumeClaw` / `lumeclaw`)
> **Owner:** Ricardo Bueno / **OMEGA DEEPTECH SYSTEMS INC (ODSI / OmegaLabs)**

---

## 1. Environment & Authoritative Paths

| Resource | Path / Value | Policy |
| :--- | :--- | :--- |
| **LUMECLAW Repo** | `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\59 - LUMECLAW` | Active workspace |
| **Lume `1.2.0` Toolchain** | `C:\Lume\bin\lume.exe` (`C:\Lume\DELIVERY.txt = 36922f4e`, User `PATH = C:\Lume\bin`) | **Authoritative** — note `lume self verify` reports `MANIFEST.sha256 not found` in delivery `36922f4e`; use `C:\Lume\VERSION.sha256` |
| **OmegaClaw `v7.1.0` Reference** | `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main` | **Read-only** functional parity baseline |
| **Outdated Lume Folder** | `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\53 - LUME` | **OFF-LIMITS — NEVER touch, read, or use** |
| **Legacy `1.1.0` Installs** | `C:\Users\ricar\.lume` / WSL `/root/.lume` | Superseded on Windows by `C:\Lume` (`1.2.0`) |

---

## 2. Verified Phase 0 Baseline (2026-12-21)

- `lume --version` → `lume 1.2.0 (edition 2026)`
- `lume pkg manifest .` → `{"name":"lumeclaw","version":"0.1.0","edition":"2026","capabilities":"io"}` (exit `0`)
- `lume verify core/lumeclaw_boot.src` → **`1 passed, 0 failed`** (`check 0.114 s`, `test 0.555 s` `3/3`, `prove 0.074 s` `6/6`, `fmt 0.143 s`, `certify 0.113 s` `Lume Verified ✓` `6/6`)
- `lume run core/lumeclaw_boot.src` → `{"app":"LUMECLAW","version":"0.1.0","phase":0,"schema_target":178,"lume_edition":"2026","platform":"windows","status":"ok"}`
- `lume build core/lumeclaw_boot.src -o build/lumeclaw-boot.exe` → exit `0`
- `lume build --subsystem windows core/lumeclaw_boot.src -o build/lumeclaw-gui-smoke.exe` → **`165,376` B (`~161.5 KB`)**, exit `0`

---

## 3. Non-Negotiable Rules

1. **Language:** Talk to Ricardo Bueno in **Portuguese (`pt-BR`)**; write code, comments, docs, and commits in **English**.
2. **100% Pure Lume:** Zero Electron, Chromium/WebView2, React, TS/JS, Node.js, Python, bundled SQLite DLL, or OpenSSL.
3. **Pure LF (`\n`) everywhere** (`.gitattributes` enforced).
4. **Never call external `claude.exe` / `ask_claude.py`.**
5. **Never `git commit` or `git push`** without explicit user authorization.
6. **Zero secrets or signing keys** in files, logs, or memory.
7. **Zero mocks/stubs/placeholders** in production source.

---

## 4. Current Hold & Next Step

- **Holding Phase 1:** Do NOT start writing Phase 1 `.src` modules until Ricardo Bueno confirms that the Lume dev finished checking the `C:\Lume` installation on `Dell-G3`.
- **Phase 1 Entry Point (when cleared):**
  1. Re-verify `lume --version`, `C:\Lume\DELIVERY.txt`, and `lume verify core/lumeclaw_boot.src`.
  2. Implement `core/crypto/` (`lcrypto_tls`, `lx509`, entropy health), `core/security/` (`ssrf_guard`, `path_guard`, `webhook_guard` via `std/webhook`, `redactor` via `std/redact`, `sandbox_policy` via `std/confine`), `core/auth/` (`std/password` Argon2id, `std/keychain`, `win_hello_*`/`std/webauthn`, ODSI Ed25519 licensing), and `core/db/` (`std/sqlite`, `std/persist`, `std/kv`, `std/data`, atomic JSON, read-only `omegaclaw.db` importer).
