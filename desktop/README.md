# `desktop/` — Layer 1: 100% Native Lume Desktop Shell & GUI

## Responsibility
Delivers the complete **LUMECLAW** desktop application with **zero Electron, zero Chromium/WebView2, zero React, and zero JS/CSS bundles**, combining a pure-Lume native widget/canvas engine (`gui/`) with a minimal fail-closed OS syscall bridge (`os-bridge/`).

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/index.ts`, `desktop-shell.ts`, `desktop-automation.ts`, `terminal-pty.ts`, `codeburn-pty.ts`, `machine-telemetry.ts`
- `src/pages/*` (`32` pages), `src/components/*` (`25` domains), `src/stores/*` (`22` stores)

## Planned Pure-Lume Modules
- `gui/` — Theme, `@ui-layout` solver, framebuffer compositor, widgets, Markdown/code, DAG canvas, diff viewer, PTY grid, A2UI renderer, and all 32 views + Quick-Ask + Command Palette + Panic HUD
- `os-bridge/` — Minimal `[I0003]` OS kernel syscall wrappers (Win32 first, then POSIX/Linux & Darwin)

## Lume Contracts & OS-Bridge Boundaries
- Built with `lume build --subsystem windows` (`use std/winsys`, PE32+ Subsystem 2), Linux ELF64, and macOS Mach-O 64.
- `os-bridge/` is the **sole** directory permitted to invoke host OS APIs under `/ {ffi}` + `[I0003]`.

## Verification Gates
- `@ui-layout` `ui_split_conservation_law` proof, clean non-blocking cold-start (`< 500 ms`), zero-error GUI smoke test, clean `0`-process quit.
