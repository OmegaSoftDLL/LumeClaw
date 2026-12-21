# 09 — Latest Lume Toolchain Readiness Checklist (Day-1 Runbook)

> Executed on **2026-12-21** against **`C:\Lume\bin\lume.exe`** (`lume 1.2.0 (edition 2026)`, `C:\Lume\DELIVERY.txt = 36922f4e`). Do **not** touch `53 - LUME` (outdated).

---

## 1. Environment & Toolchain Verification Probes (Verified on `Dell-G3`)

```powershell
# Verified 2026-12-21 (note: User PATH already contains C:\Lume\bin)
lume --version           # -> lume 1.2.0 (edition 2026)
Get-Content C:\Lume\DELIVERY.txt  # -> 36922f4e
lume targets             # -> 37 target triples (incl. x86_64-windows-pe, x86_64-windows-gui, wasm32-web-dom, ...)
lume --help              # -> 15 stable, 62 experimental, 55 research commands
```

- [x] `C:\Lume\bin\lume.exe` verified: `lume 1.2.0 (edition 2026)`, delivery `36922f4e`.
- [x] User `PATH` contains `C:\Lume\bin` (open a fresh terminal or prepend `C:\Lume\bin` in existing shells).
- [x] `lume self verify` note: returns `MANIFEST.sha256 not found` in delivery `36922f4e`; use `C:\Lume\VERSION.sha256` & `C:\Lume\DELIVERY.txt` for provenance.
- [x] Native Windows `.exe` toolchain present: `lume`, `lumec`, `lasm`, `lcaas`, `lcert`, `ltv`, `lmcdc`, `lstack`, `lcrypto_tls`, `lx509`, `lmod`, `ltest`, `lfmt`, `llab`, `lquery`, `lwasm`, `larm64`, `lriscv`, `ltarget`, `lsafety_envelope`, `lqualify`.

---

## 2. Delta Audit Verified in Lume `1.2.0` (`C:\Lume`, Delivery `36922f4e`)

- [x] **Package CLI (`lume pkg`):** Available (`init`, `check`, `manifest`, `lock`, `verify`, `tree`, `publish`, `install`, `add`, `resolve`, `keygen`, `pubkey`).
- [x] **Surface Syntax & Ergonomics:** `for x in xs`, `chan[T]`, `gen[T]`, `u8..usize`/`f32`/`f64`, `decimal`, `re".."`, `b".."`, multiline `"""`, auto-imported `std/text`, `fn main()` entry point.
- [x] **Native Windows GUI:** `std/winsys` (400 functions: windowing, draw/rect, text render, overlay, tray, popup menu, global kbhook, Windows Hello, screen capture, input injection, drag-drop, shortcuts, firewall, registry) + `lume build --subsystem windows --manifest --icon --version-info`.
- [x] **Networking, Auth & Security:** `std/http`, `std/httpd`, `std/tls`, `std/websocket`, `std/grpc`, `std/webhook`, `std/oidc`, `std/session`, `std/password`, `std/keychain`, `std/vault`, `std/redact`, `lcrypto_tls`, `lx509`.
- [x] **Storage & Persistence:** `std/sqlite` (OS `System32\winsqlite3.dll`, zero bundled DLL), `std/persist` (`persist table[T]`), `std/kv`, `std/data`, `std/table`, `std/query`.
- [x] **Processes, PTY & Concurrency:** `std/process`, `std/pty` (ConPTY/PTY), `std/supervise`, `std/lane`, `std/sysinfo`, `std/audio`.
- [x] **Unified Quality Gate:** `lume verify` (`check` + `test` + `prove` + `fmt`), `lume audit unsafe`, `lume fuzz`, `--cert` / `--cert-thin`.
- [x] **Phase 0 Spike Verified (2026-12-21):** `lume.toml` (`lume pkg manifest .` exit `0`) + `core/lumeclaw_boot.src` passed `lume verify` (`check`, `test` `3/3`, `prove` `6/6`, `fmt`, `certify` `6/6` `Lume Verified ✓`), `lume run`, `lume build` console, and `lume build --subsystem windows` (`165,376` B PE64 GUI).

---

## 3. Repository Hygiene & Gate Bootstrap (Phase 0)

Only **after** the user gives the green light to start coding:

1. [x] `.gitattributes` enforcing pure **`LF (\n)`** line endings on `*.src`, `*.lume`, `*.md`, `*.expected`, `*.sh`, `*.toml`, `*.yml`, `*.yaml`, `*.json`, `*.xml`.
2. [x] `lume.toml` manifest (`lume pkg manifest .` exit `0`).
3. [ ] Create native hygiene & verification harness under `verification/` (LF checker, zero-mock scanner, banned-runtime scanner, IPC exhaustiveness checker, manifest SHA-256 checker).
4. [ ] Build and run the **minimal native LUMECLAW Shell Spike** (`lume build --subsystem windows`, `use std/winsys`, dark violet `#09090B` window, sidebar split via `@ui-layout`, Tray icon via `win_tray_add`, `Ctrl+Shift+Space` Quick-Ask overlay via `win_overlay_open` + `win_kbhook_install`) and confirm clean `0`-process exit.
5. [ ] Proceed into **Phase 1** of [../ROADMAP.md](../ROADMAP.md) (`core/crypto/`, `core/security/`, `core/auth/`, `core/db/`) once Ricardo confirms the Lume dev finished checking `C:\Lume`.

---

## 4. Reference Checklist Before First Release

- [ ] Zero third-party runtimes (`Electron`, `Node`, `Python`, `WebView2`, `SQLite DLL`, `OpenSSL`).
- [ ] Zero mocks/stubs/placeholders in production source.
- [ ] `lume prove` & `lume certify --check-source` green on security/crypto/budget/migration modules.
- [ ] `lume tv` `[C0010]` & `lume stack` green on all `@secret @no_alloc` crypto kernels.
- [ ] `lume mcdc` & `lume qualify --verify` PASS on critical assurance modules.
- [ ] Ed25519 release signature verified (`kid 1494178398f756ce`).
- [ ] Tri-machine smoke test verified on `Dell-G3`, `NOTACER`, and `950NBK` (`0` errors, `0` stray processes).
