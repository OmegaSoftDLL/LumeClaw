# `intelligence/knowledge/` — Local RAG Knowledge Base

## Responsibility
Implements 100% local Retrieval-Augmented Generation with AST/Code & Markdown structural chunking, 4-mode ingestion (File, Folder `.gitignore`, URL, Text), strict Global/Workspace/Agent scope isolation, Chunk Inspector, clickable `±1` citation expansion, and retrieval benchmarking.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/knowledge-engine.ts`
- `electron/main/knowledge-state.ts`
- `electron/main/knowledge-benchmark.ts`
- `electron/main/knowledge-ipc-bridge.ts`
- `mcp-servers/knowledge-base/`

## Planned Pure-Lume Modules
- `chunker.src` — `/ pure` structural AST/Code, Markdown heading, and contextual retrieval chunkers
- `ingest.src` — 4-mode ingestion pipeline (File, Folder honoring `.gitignore`, URL guarded by SSRF, raw Text) + document extractors (plain/MD/CSV/HTML-to-text)
- `retriever.src` — Hybrid FTS (`fts.idx`) + SIMD vector (`vectors.idx`) + local reranker (`runtime/local-ai/reranker.src`) + `±1` adjacent chunk expansion
- `benchmark.src` — Recall/precision/% scoring & `winner_strategy` reporting

## Lume Contracts & OS-Bridge Boundaries
- Every retrieval call requires an explicit `ScopeFilter` ADT (`Global` / `Workspace(id)` / `Agent(id)`) — zero cross-scope leakage.
- URL ingestion strictly passes through `core/security/ssrf_guard.src`.

## Verification Gates
- `lume test` cross-scope isolation, `.gitignore` filtering, chunk overlap bounds, citation `±1` accuracy, and SSRF refusal on URL upload.
