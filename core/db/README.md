# `core/db/` — Pure-Lume Persistence Engine (`v178` Schema Parity)

## Responsibility
Implements 100% pure-Lume ACID persistence covering all 112+ canonical OmegaClaw `v178` tables across 12 logical domains, plus native inverted full-text search, SIMD vector indexing, crash-safe atomic JSON stores, cold `LZ1` archive compaction, and a read-only SQLite v3 `omegaclaw.db` binary page importer.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/db.ts`, `db-init-error.ts`, `db-migration-safety.ts`
- `electron/main/db/{db-accessor,sessions-repo,settings-repo,task-executions-repo}.ts`
- `electron/main/db-migrations/*.ts` (`127` migrations up to `v178-mcp-description.ts`)
- `electron/main/v6-db.ts`, `wave2-db.ts`, `wave3-db.ts`, `wave4-db.ts`, `wave5-db.ts`
- `electron/main/v7/atomic-json.ts`
- `electron/main/sqlite-vec-runtime.ts`

## Planned Pure-Lume Modules
- `wal_engine.src` — B+Tree, MVCC snapshot isolation, atomic WAL commit/rollback over Lume `db.src` / `table.src`
- `schema_v178.src` — Typed records & table definitions for all 12 domains + monotonic `schema_version` migrations with pre-migration backup
- `repos/` — `sessions_repo.src`, `settings_repo.src`, `tasks_repo.src`, `agents_repo.src`, `mcp_repo.src`, `memory_repo.src`, `knowledge_repo.src`, `ledger_repo.src`, `cognitive_repo.src`
- `fts_index.src` — Native inverted index with UTF-8/PT-BR folding, BM25 ranking & safe query sanitizer
- `vector_index.src` — Native SIMD cosine/L2 vector index (`tensor.src` + AVX2/AVX-512)
- `atomic_json.src` — Write-temp -> `fs_write_sync` -> atomic rename state cache writer
- `omegaclaw_importer.src` — Pure-Lume read-only SQLite v3 B-tree importer (`fs_read_byte`, zero C DLL)

## Lume Contracts & OS-Bridge Boundaries
- `schema_apply` carries `requires target >= cur` and `ensures result == target`.
- `ScopeFilter` ADT mandatory on all RAG/memory queries (compile-time scope isolation).
- Financial columns use exact `decimal(12, 6)` / `money[USD]`.
- Zero C DLLs; only `fs.src` / `os-bridge` durable fsync/rename calls.

## Verification Gates
- `lume prove` on migration monotonicity & ledger conservation laws.
- `lume test` crash-recovery WAL replay, MVCC rollback, FTS sanitization, and read-only import of fixture DBs.
