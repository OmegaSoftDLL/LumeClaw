# `intelligence/code-intel/` — Repo-Graph, Archmap & Reversa/Ghidra

## Responsibility
Provides structural code and binary intelligence entirely in pure Lume: incremental Repo-Graph/CodeGraph indexing, 15-language Archmap dependency/layer/Louvain community analysis with interactive tours, and native ELF/PE/Mach-O/WASM binary analysis via Lume's `lume_reversa_engine.src` (plus optional external Ghidra CLI).

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/repo-graph/*` (`10` files)
- `electron/main/archmap/*` (15-language tree-sitter WASM grammars, Louvain, tours)
- `electron/main/rea-runtime.ts`, `rea-runtime-extract.ts`, `rea-native/*`, `rea-skill.ts`

## Planned Pure-Lume Modules
- `repo_graph.src` — Incremental file/symbol/call graph, staleness tracker, turn-usage accounting, timeout/cancel recovery
- `archmap_parsers/` — Pure-Lume structural symbol/import extractors for 15 languages (TS/JS, Python, Rust, Go, Java, C#, C++, PHP, Ruby, Kotlin, Scala, Dart, Swift, Lume, Shell/YAML)
- `archmap_engine.src` — Graph normalization, layer detector, Louvain community detection, tour generator, estimate mode
- `reversa_engine.src` — Built-in wrapper over Lume `lume_reversa_engine.src` (ELF/PE/Mach-O/WASM -> `LumeMIR`, zero external deps)
- `ghidra_bridge.src` — Optional external Ghidra CLI integration with non-blocking async prevalidation & risk checks

## Lume Contracts & OS-Bridge Boundaries
- Pure graph normalization & Louvain algorithms tagged `/ pure`.
- External Ghidra/archive extraction guarded by `path_guard.src` (Zip-Slip/PAX protection) and `process.src` timeouts.

## Verification Gates
- `lume test` extractor fixtures per language, Louvain determinism, repo staleness detection, and async prevalidation non-blocking checks.
