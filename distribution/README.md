# `distribution/` — Native Packaging, Ed25519 Signing & Fleet Updater

## Responsibility
Packages **LUMECLAW** as compact native Per-User and All-Users distributions (Windows PE32+ GUI, Linux ELF64, macOS Mach-O 64), manages optional SHA-256 verified modular packs, signs releases with ODSI Ed25519 (`kid 1494178398f756ce`), and drives differential `HTTP Range 206` fleet auto-updates.

## OmegaClaw `v7.1.0` Reference Files
- `electron-builder.yml`, `electron-builder.core.yml`
- `scripts/assinar-release.mjs`, `scripts/build-core-installer.mjs`, `scripts/verificar-lancamento.mjs`, `scripts/audit-bundle-size.mjs`
- `electron/main/v7/fleet-updater.ts`, `electron/main/npm-auto-updater.ts`

## Planned Pure-Lume Modules
- `packager.src` — Builds Per-User & All-Users native release bundles with zero Electron/Node/ABI payloads
- `release_signer.src` — Computes `SHA256SUMS`, block maps, and verifies Ed25519 `manifest.sig` (`kid 1494178398f756ce`; private key strictly external to repo!)
- `fleet_updater.src` — Differential block-range (`HTTP Range 206`) downloader, Ed25519 + SHA-256 pre-apply verification, atomic rollback on failure
- `modular_packs.src` — Optional SHA-256 verified downloads (local AI weights, fonts, optional Ghidra pack)
- `deploy_check.src` — Tri-machine verification checklist runner (`Dell-G3`, `NOTACER`, `950NBK`)

## Lume Contracts & OS-Bridge Boundaries
- Private signing keys live strictly outside git repositories (never read, logged, or bundled).
- Every downloaded update or pack MUST pass Ed25519 signature + SHA-256 checks **before** replacing any executable.

## Verification Gates
- `release_signer --verify`, `fleet_updater` tampered-chunk refusal test, bundle size audit, and tri-machine live boot smoke test (`0` errors, `0` stray processes).
