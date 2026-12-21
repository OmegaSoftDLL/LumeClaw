# `desktop/os-bridge/` — Minimal `[I0003]` OS Kernel Syscall Bridge

## Responsibility
Isolates every platform-specific OS kernel API call behind a minimal, auditable, fail-closed `[I0003]` boundary so the rest of **LUMECLAW** stays 100% pure, portable Lume.

## OmegaClaw `v7.1.0` Reference Files
- Replaces OS-facing internals of `electron/main/desktop-shell.ts`, `desktop-automation.ts`, `device-unlock.ts`, `terminal-pty.ts`, `local-ocr.ts`, `local-tts.ts`, `machine-telemetry.ts`, `voice-engine.ts`

## Planned Pure-Lume Modules
- `win32/` — Wraps Lume `1.2.0` `use std/winsys` (400 Win32 functions: windowing, draw/rect, overlay, tray, global kbhook, Windows Hello, DXGI/GDI capture, input, drag-drop, shortcuts, firewall, registry), `use std/pty` (ConPTY), `use std/audio` (WASAPI mic/loopback), `use std/keychain`, and `use std/confine`
- `posix/` — Linux X11/Wayland, PTY, clipboard, Secret Service keyring, `/dev/urandom`, POSIX sockets
- `darwin/` — macOS Cocoa window/tray, Keychain, PTY, CSPRNG, BSD sockets

## Lume Contracts & OS-Bridge Boundaries
- Every foreign handle/buffer enters tagged `unverified[T]` inside `/ {ffi}`.
- Strict `[I0003]` guards verify non-null handles, `[0..max_cap]` byte lengths, UTF-8 validity, and exit codes before promoting to `verified[T]`.
- Zero Electron, zero WebView2, zero Node, zero third-party DLLs.

## Verification Gates
- `lume prove` on `[I0003]` boundary guards, single-instance lock test, ConPTY roundtrip, hotkey registration/unregister cleanup, and DPAPI roundtrip.
