# 02 — TypeScript/Electron/Node to 100% Pure Lume Mapping

> Grounded in the **installed Lume `1.2.0 (edition 2026)` toolchain at `C:\Lume` (delivery `36922f4e`)**. **Do NOT use or touch** the outdated `53 - LUME` folder. See [09-TOOLCHAIN-READINESS-CHECKLIST.md](09-TOOLCHAIN-READINESS-CHECKLIST.md) for verified `1.2.0` probe outputs.

---

## 1. Zero Third-Party Runtime Policy

**LUMECLAW** strictly enforces **"Lume gera Lume"**:
- **Banned:** Electron, Chromium, WebView2, React, HTML/CSS/JS bundles, TypeScript, Node.js, Python, SQLite C DLL, OpenSSL, libcurl, libuv, V8.
- **Permitted ONLY:**
  1. Pure Lume `.src` / `.lume` modules compiled via `lumec` + `lasm` + `ltarget`.
  2. Minimal OS kernel syscall wrappers inside `desktop/os-bridge/` annotated with `/ {ffi}` and fail-closed **`[I0003]` `QF_LIA` boundary contracts** (promoting `unverified[T]` -> `verified[T]`).
  3. External user-installed CLIs (`git`, `codex`, `claude`, `agy`, `kimi`, `grok`, optional `ghidra`) spawned strictly via `std.process` (no shell interpolation, explicit argument lists, timeouts, exit-code decoding).

---

## 2. Core Syntax & Language Invariants (`.src` / `.lume`)

| Rule | Lume `1.2.0 (edition 2026)` Verified Behavior |
| :--- | :--- |
| **Comments** | `#` or `##` (never `//`) |
| **Line Endings** | Pure `LF (\n)` everywhere — never `CRLF (\r\n)` |
| **Checked Arithmetic** | `+`, `-`, `*` trap on signed 64-bit overflow (`exit 3`); use `+%`, `-%`, `*%` for modular wrapping |
| **Boolean Logic** | `and`, `or`, `not` (`not` binds looser than `==`/`<`); chained comparisons like `0 < x < 10` supported |
| **Contracts & Proofs** | `requires`, `ensures`, `invariant`, `law` (implication: `if P then Q else 1 == 1`); `lume verify` runs check + test + prove + fmt |
| **String Interpolation** | `f"...{expr}..."`, `"{x:04x}"`, `"{x:.2}"`, multiline `"""..."""`, raw bytes `b"..."`, regex `re"..."` |
| **Numeric & Data Types** | `int`, `u8`/`u16`/`u32`/`i8`/`i16`/`i32`/`usize`, `f32`/`f64`, `decimal`, `money[CCY]`, range types `int in 0..=150` |
| **Iteration & Concurrency** | `for x in xs` loops, generators `gen[T]` (`yield`), typed channels `chan[T]` (`tx`/`rx`), `std/lane`, `std/supervise` |
| **Module Imports** | `use std/<name>` (`std/text` auto-imported in `lume run`/`build`/`check`; `use std/data` enables `query`/`table[T]`/`persist table`) |
| **Entry Point** | Functions-only files with zero-arg `fn main()` execute `main()` automatically |
| **Unit Tests** | `fn test_<name>() = <bool_expr>` discovered by `lume test` (supports `skip_test` in `std/testing`) |
| **Build & Assurance** | `lume build --subsystem windows --manifest --icon --version-info`, `--cert` / `--cert-thin`, `lume audit unsafe`, `lume fuzz` |

---

## 3. Type & Data Structure Mapping

| OmegaClaw (TypeScript / JS) | **LUMECLAW (100% Pure Lume)** |
| :--- | :--- |
| `interface Foo { a: string; b: number }` | Record `{ a: String, b: Int }` or nominal `type Foo = { a, b }` |
| Discriminated union `type Cmd = { kind: 'a'; ... } \| { kind: 'b'; ... }` | ADT `type Cmd = \| CmdA(...) \| CmdB(...)` with exhaustive `match` (`[T1002]`) |
| `T \| null \| undefined` | `Option[T]` (`None` / `Some(v)`) — zero null dereferences |
| `try { ... } catch (e)` | `Result[T, LumeClawError]` (`Ok(v)` / `Err(e)`) |
| `number` for costs, USD budgets, tokens, pricing | Exact `decimal(p, s)` and `money[USD]` (zero IEEE-754 rounding drift) |
| `number` timestamps & byte sizes | Checked `Int` (`i64`) with `requires` non-negative bounds |
| `Array<T>` | `List[T]` (`Cons`/`Nil`) or `vec.src` indexed sequence |
| `Map<K, V>` / `Record<string, V>` | `map.src` associative map or B+Tree (`db.src`) for large datasets |
| `Promise<T>` / `async` / `await` | Supervised actors (`actor.src`), `async_rt.src`, `lconcurrency.src` |
| `EventEmitter` / `ipcMain.on` | Linear channels (`[E0305]`) with typed event ADTs |
| `JSON.parse` / `JSON.stringify` | `ljson.src` strict parser/emitter (validates UTF-8, escapes, surrogates) |
| `Buffer` / `Uint8Array` | `bytes.src` + `arena.src` (cold `LZ1` compaction when frozen) |
| `crypto` (OpenSSL) | `lcrypto_tls.src` & `lx509.src` (`@secret @no_alloc` `[C0011]`) |
| `better-sqlite3` | `db.src` B+Tree/MVCC/WAL + `table.src` / `persist table[T]` |
| `sqlite-vec` | Pure-Lume SIMD vector index (`tensor.src` + AVX2 VEX / AVX-512 EVEX intrinsics) |
| `child_process.spawn` | `process.src` (`sprc_run_collect`, `sprc_run_input` with timeouts, zero shell) |
| `fs` | `fs.src` (`fs_read_file`, `fs_write_sync`, `fs_path_exists`, `fs_read_byte`) |
| `http` / `https` / `fetch` | `net.src` + `lcrypto_tls.src` (TLS 1.3) + `lume_pingora_proxy_engine.src` patterns |
| React 19 / Tailwind / Canvas | `gui.src`, `gfx.src`, `@ui-layout` (`ui_split_conservation_law`) |
| `keytar` / `safeStorage` | `desktop/os-bridge/` DPAPI/Keychain syscall wrapper + pure-Lume encrypted fallback |

---

## 4. Direct Reuse of Shipped Lume `1.2.0` (`use std/*`) Modules

| Lume `1.2.0` Module (`C:\Lume\compiler\stage1\`) | Reused In LUMECLAW Subsystem |
| :--- | :--- |
| `std/text` (auto-imported), `std/list`, `std/vec`, `std/map`, `std/bytes`, `std/encoding`, `std/regex`, `std/utf8` | Core prelude, strings & collections across all layers |
| `std/json`, `std/yaml`, `std/csv` | Strict parsing/writing for LLM APIs, MCP, A2A, Recipes, and atomic stores |
| `std/sqlite` (OS `winsqlite3.dll` / `libsqlite3.so.0`), `std/persist` (`persist table[T]`), `std/kv`, `std/data`, `std/table`, `std/query` | `core/db/` zero-bundled-DLL SQLite + pure-Lume WAL tables & `omegaclaw.db` migration |
| `std/decimal`, `std/datetime`, `std/tz` | `runtime/router/` exact USD pricing & Budget Guard, `UsagePage` accounting, Scheduler |
| `std/fs`, `std/process`, `std/pty`, `std/sysinfo`, `std/config` | Workspace I/O, CLI/Git drivers, native ConPTY/PTY terminal, telemetry strip, config |
| `std/http`, `std/httpd`, `std/tls`, `std/websocket`, `std/grpc`, `std/webhook`, `std/oidc`, `std/session`, `std/password` | Provider HTTP/TLS 1.3 SSE, MCP Streamable HTTP + OAuth 2.1 PKCE, Web Companion, Omnichannel |
| `std/keychain`, `std/vault`, `std/redact`, `lcrypto_tls`, `lx509`, `std/hash`, `std/webauthn` | `core/auth/`, `core/crypto/` (`[C0011]` kernels, Ed25519, X25519, ChaCha20-Poly1305, TLS 1.3, X.509v3), log redaction |
| `std/deflate`, `std/zstd`, `arena`, `capsule` | Compression, differential updates & cold `LZ1` arena compaction |
| `std/supervise`, `std/lane`, `actor`, `async_rt`, `lconcurrency` | Supervised background workers, parallel chat lanes, Swarm, MCP pool |
| `std/winsys` (400 Win32 fns), `std/ui`, `gui`, `gfx`, `std/audio` | `desktop/gui/` & `desktop/os-bridge/`: native windowing, Tray, hotkeys, overlays, Hello/DPAPI, capture, audio |
| `std/llm`, `llm_router`, `std/tensor`, `std/nn`, `std/onnx`, `lume_llm_core` | `runtime/local-ai/` SIMD embeddings, local reranker, optional 1-bit/ternary/LFM3 & ONNX inference |
| `lume_reversa_engine`, `lume_continuum_nexus_engine`, `lume_pingora_proxy_engine` | `intelligence/code-intel/`, `intelligence/memory/`, `protocols/channels/` |
| `lchameleon`, `lmod`, `lpkg`, `lcaas`, `lcert`, `ltv`, `ltv_rt`, `lsmt`, `lmcdc`, `lstack`, `lsafety_envelope`, `lqualify` | `[I0003]` OS-bridge contracts, packaging, formal proofs, binary assurance & dossier signing |

---

## 5. Effects, Attributes & Memory Model Mapping

- **`/ pure` (`[E0200]`):** Prompt builders, tokenizers, diff parsers, SSRF IP classifiers, pricing calculators, DAG topological sort, routing scorers, memory decay math, and CRDT merge functions.
- **`@no_alloc` + `@bound(N)` (`[E0210]`, `[V0002]`):** Hot-path frame hit-testing, input validation, lock-free telemetry ring updates, packet header checks, and entropy health checks.
- **`@secret @no_alloc` (`[C0011]`, `[C0010]`):** All cryptographic primitives, Vault decryption, TOTP verification, Bearer token comparison, webhook HMAC verification, and Ed25519 license verification.
- **Affine Ownership (`own`, `&T`, `&mut T`, `[O0001..O0030]`):** Single-owner handles for OS windows, PTY descriptors, TCP/TLS sockets, worktree locks, and zero-copy message buffers.
- **Linear Concurrency (`[E0305]`, `[E0306]`):** Every worker message passed through a linear channel transfers ownership cleanly (zero data races); mutexes follow strict ascending global lock ranks (zero deadlocks).
- **4-Tier Atomic Memory Compactor:** Exploits 63-bit inline integers, 7-byte inline UTF-8 strings (great for tool names, IDs, status codes, tokens), `24 B` `Cons` cells, `32 B` shared-shape records, and cold-arena `LZ1` compaction for archived sessions & RAG chunks.

---

## 6. `[I0003]` OS-Bridge Boundary Pattern

Whenever `desktop/os-bridge/` calls a host OS syscall (e.g., Win32 `CryptUnprotectData`, `CreateWindowExW`, ConPTY `CreatePseudoConsole`, WinRT OCR):
1. Return value enters as `unverified[T]` inside `/ {ffi}`.
2. Validate pointer non-null, byte length within `[0..max_cap]`, UTF-8 validity, and error code bounds using `QF_LIA`-checked guards (`[I0003]`).
3. Only after passing all boundary checks is it promoted to `verified[T]` for use by the rest of LUMECLAW.

---

## 7. Critical Lume `1.2.0` Concurrency Model & Pitfalls

Lessons captured directly from `lume manual ref` (sections 6–10) and `C:\Lume\docs\what-may-break.md` (`2026.51.25`):

1. **1-Thread Process Model (`Section 10`):** A Lume process runs on **one OS thread**. Use `scope s` + `s.spawn` + `chan[T]` + `select` for cooperative in-process concurrency without data races. Use `std/lane` (zero-copy shared-buffer linear handoff), `std/par`, `par for`, and `std/supervise` for multi-core CPU parallelism and restart supervision.
2. **Reserved Words (`[P0002]`):** `if then else let in var mut match not own with spawn do defer errdefer comptime quote splice scope shard fn`.
3. **Reserved Prefixes & Secret Naming (`[R0201]`, `[C0009]`):** Never name functions with `__rt_` or `__lume_`. Functions starting with `ct_` treat **all parameters** as secrets (`[C0009]` on branches); parameters named `secret` or `secret_*` are treated as secrets everywhere.
4. **Never Pass `buf_addr(f(x))` Inline (`[R0207]`):** Bind the buffer first (`let b = f(x)`) before taking `buf_addr(b)` so the GC cannot reclaim the temporary buffer during a Win32/OS call.
5. **`os_last_timed_out()` 32-Byte Scratch Slot:** Printing integers of `>= 9` digits or calling `os_pipe_new()` overwrites the runtime scratch slot shared by `os_last_timed_out()` and wait status. Always bind `let timed_out = os_last_timed_out()` **immediately** after `os_run_*_timeout`.
6. **Strict Types & Constructors (`[T0604]`, `[R0206]`):** `+` never converts `int` to `str` (use `str(n)`). Capitalized identifiers in `match` patterns always denote constructors.
7. **`os_run` Limits:** Maximum `39` arguments and **no `PATH` search** (pass full paths or use `use std/sh` / `use std/pln`).
8. **Zero-Cost Diagnostics & Tooling:** `lume verify --jobs=N` caches by bundle SHA-256; `lume build --subsystem windows --cert` builds proof-carrying GUI binaries; `lume audit unsafe` reports every FFI/chameleon/memory-address site.
