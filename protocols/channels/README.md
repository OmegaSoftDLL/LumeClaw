# `protocols/channels/` — Omnichannel Gateway, Web Companion 2.0 & Meetings

## Responsibility
Bridges external messaging channels (Telegram, Discord, Slack, WhatsApp) with fail-closed webhook authentication, serves the remote **Web Companion 2.0** pure-Lume HTTP+SSE control surface, provides the local Meeting Recorder, and powers the projected Visual Browser Agent.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/omnichannel-gateway.ts`, `telegram-bridge.ts`, `channels-db.ts`
- `electron/main/web-companion.ts`
- `electron/main/meeting-recorder.ts`
- `electron/main/visual-browser-agent.ts`

## Planned Pure-Lume Modules
- `omnichannel.src` — Telegram polling/push + webhook server (`48125`) via **`use std/webhook`** for Discord (Ed25519), Slack (HMAC + replay), WhatsApp (HMAC + token) — **fail-closed `401`**
- `web_companion.src` — 100% Pure Lume stack: **`use std/httpd`** (HTTP/1.1, HTTP/2, HTTP/3, TLS 1.3, SSE, seamless `next` reload) + **`use std/websocket`** + browser client via **`use std/web` (`--target wasm32-web-dom`, ~34 KB gzipped)**, 256-bit constant-time Bearer token, QR pairing, `/api/{status,sessions,chat,events,approvals,gates,diff,voice}`
- `meeting_recorder.src` — Local **`use std/audio`** WASAPI (`"mic"` + `"loopback"`) capture -> STT -> transcript/summary/action items (`meeting_notes`) -> Event Trigger emission
- `browser_agent.src` — Safe HTTP/TLS fetch (`http:`/`https:` only + SSRF guard) -> HTML-to-DOM/text -> native `@ui-layout` projection & autonomous step loop

## Lume Contracts & OS-Bridge Boundaries
- Webhooks strictly return `401` on missing/invalid signatures or unconfigured secrets.
- Bearer token check uses constant-time `ct_eq` (`@secret @no_alloc`).
- Browser Agent blocks non-`http(s)` schemes and SSRF targets; zero untrusted JS execution.

## Verification Gates
- `lume test` webhook `401` matrix, Bearer timing-safe check, IP rate limiter, SSRF scheme blocking, and meeting trigger emission.
