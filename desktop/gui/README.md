# `desktop/gui/` — 100% Pure Lume Native GUI Engine & 32 Views

## Responsibility
Implements the entire LUMECLAW visual workspace natively on Lume's `std.gui`, `std.gfx`, and conservation-proven `@ui-layout`: theme, dirty-rect renderer, core widgets, streaming Markdown/code, interactive vector DAG canvases (War Room, Archmap, mgraph), Kanban, visual diff, PTY terminal grid, `LumeDesign Studio`, native `A2UI` renderer, System Tray, Quick-Ask, Command Palette, Lock, and Panic HUD.

## OmegaClaw `v7.1.0` Reference Files
- `src/pages/*.tsx` (`32` pages — see `docs/01-OMEGACLAW-REFERENCE-INVENTORY.md`)
- `src/components/common/{Sidebar,CommandPalette,QuickAskView,AppErrorBoundary,PageErrorBoundary}.tsx`
- `src/components/chat/MachineTelemetryBar.tsx`

## Planned Pure-Lume Modules
- `theme.src` — Sovereign dark violet palette (`#09090B` / `#1C1630` / `#6D28D9` -> `#C4B5FD`), spacing & font metrics
- `layout.src` — `@ui-layout` flexbox/split solver (`ui_split_conservation_law`)
- `renderer.src` & `input.src` — Dirty-rect framebuffer compositor, glyph atlas, hit-testing, shortcuts (`Ctrl+K`, `Ctrl+Shift+Space`, `Ctrl+L`, `Alt+M`, `Ctrl+Shift+Esc`, `F1`, `Ctrl+/`)
- `widgets.src`, `markdown.src`, `canvas.src`, `diff_view.src`, `terminal_ui.src`, `a2ui.src`
- `views/` — All 32 views across `Operação`, `Inteligência`, `Ferramentas`, `Sistema` + `Hoje`, `Auth`, `Help` + recovery boundary

## Lume Contracts & OS-Bridge Boundaries
- Layout geometry conservation proven by `lume prove` (`ui_split_conservation_law`).
- Immutable state snapshots prevent feedback-loop crashes (zero `#185`-style blank screens).
- All user-facing strings use proper Brazilian Portuguese (`pt-BR`) diacritics.

## Implemented Pure-Lume GUI Models (`2026-12-21`, `0` unsafe)
- `layout_engine.src` (`13bf5d0`) — split conservation math, DPI scaling, 4 semantic sidebar groups, 12 `Ctrl+K` palette commands.
- `app_state.src` (`13bf5d0`) — 10-view FSM, 6-option onboarding, lock/panic guards, Quick-Ask, crash-proof recovery.
- `theme_tokens.src` (`97f7297`) — Sovereign dark violet palette, WCAG AA contrast proofs, spacing scale, DTCG JSON export.
- `markdown_blocks.src` (`97f7297`) — streaming block classifier, clamped heading levels `1..6`, XSS-safe HTML escape.
- `diff_and_terminal_grid.src` (`97f7297`) — diff line classifier, hunk delta math, bounded ConPTY cell/scrollback grid.
- `a2ui_surface.src` (`97f7297`) — declarative `ui://` allowlist (`10` tags), dangerous-tag block, depth/node budget proofs.

## Verification Gates
- `lume prove` on layout conservation, `lume test` hit-testing & keyboard dispatch, cold-start smoke test (`lume build --subsystem windows`).
