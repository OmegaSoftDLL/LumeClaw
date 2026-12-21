# `protocols/a2a/` — A2A Protocol & Sovereign Tailscale Compute Mesh

## Responsibility
Enables peer-to-peer multi-agent interoperability (A2A Agent Cards & task lifecycle) and cross-PC tool execution (`mesh/tool-exec`) across the user's Tailscale fleet (`Dell-G3`, `NOTACER`, `950NBK`) with Ed25519-signed verifiable flight receipts.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/a2a-protocol.ts`
- `electron/main/v7/tailscale-mesh.ts`
- `electron/main/v7/flight-receipts.ts`
- `electron/main/ipc/wave5.ts`, `ipc/v7.ts`

## Planned Pure-Lume Modules
- `a2a_card.src` — Agent Card schema, capability discovery & Ed25519 identity pinning
- `a2a_tasks.src` — Task state machine (`Submitted -> Working -> InputRequired -> Completed/Failed/Canceled`)
- `tailscale_mesh.src` — Peer discovery, opt-in `allowRemoteTools` gate (default OFF), `mesh/tool-exec` dispatcher
- `flight_receipts.src` — Hash-chain sealing & Ed25519 verification (`prev_hash`, `payload_hash`, `signer_kid`, `signature`)

## Lume Contracts & OS-Bridge Boundaries
- `allowRemoteTools` defaults to OFF (fail-closed).
- All peer signatures & receipts verified through `core/crypto/` (`[C0011]` Ed25519).
- Peer endpoints respect `allow-lan-no-metadata` SSRF policy (never cloud metadata `169.254.169.254`).

## Verification Gates
- `lume test` forged receipt rejection, broken hash-chain rejection, default-OFF remote tool refusal, and A2A state transitions.
