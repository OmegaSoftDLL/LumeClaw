# LUME `1.2.0` Knowledge Base (Anti-Compaction Reference)

> Distilled from `lume help --all`, `lume manual ref` (all 11 sections + diagnostics table `[A0001]`–`[W0065]`), `lume manual ai`, `lume manual web`, and `C:\Lume\docs\what-may-break.md` (through **`2026.51.33`**, delivery **`202ffb92`** — `lume self verify`: `435` files, `manifest_verified: true`, `zero_c_required: true`; adds `[W0013]` ignored-`push` warning, `std/totp` CT, `std/pq` `26/26` NIST KATs, `std/ocr` WinRT, `std/oauth` PKCE, round password dots in `std/uisoft`, and `--except=` on `lume verify-binary`).
> **Golden Rule:** Whenever a Lume compiler, stdlib, verifier, or toolchain bug/limitation is hit, **always** give Ricardo Bueno a concise, copy-paste-ready technical message in `pt-BR` to forward to the Lume dev for the next release.

---

## 1. Concurrency & Runtime Model (`lume manual ref` §10)

- **1 OS thread per Lume process.**
- **In-process cooperative concurrency (zero data races):** `scope s`, `s.spawn`, typed `chan[T]` (`tx.send` / `rx.recv` / `tx.close`), `select` (`after(ms)`, `else`), `gen[T]` / `yield`.
- **Multi-core parallelism:** worker **processes** sharing zero-copy buffers (`std/lane` with linear `own` handoff, `std/par`, `par for`, `xs.par_map`/`par_filter`/`par_reduce`).
- **Process supervision:** Erlang-style automatic restart via `std/supervise` (`supervise_run`, `supervise_child`, `supervise_alone`).
- **Value representation:** immutable lists/records, `.rodata` constant literals, 63-bit unboxed ints, 7-byte SSO strings, 43-class segregated Mark & Lazy-Sweep GC, `mem_pack`/`mem_unpack` (`LZ1` cold arenas).

---

## 2. Key `use std/*` Modules for LUMECLAW (With Stability)

| Category | Module | Status | Key APIs / Notes |
| :--- | :--- | :--- | :--- |
| **Windows GUI** | `std/winsys` | experimental (win) | 400 fns: `win_window_open`, `win_window_draw_rect`, `win_text_render`, `win_overlay_*`, `win_tray_*`, `win_kbhook_*`, `win_hello_*`, `win_capture_*`, `win_send_*`, `win_menu_popup`, `win_drag_accept`, `win_shortcut_create`, `win_firewall_add`, `reg_*` |
| **Audio** | `std/audio` | experimental (win) | WASAPI PCM capture (`"mic"` & `"loopback"`) and playback |
| **PTY / Shell** | `std/pty` | experimental (all) | Native ConPTY (Win) & PTY (Linux/macOS): `pty_open`, `pty_spawn`, `pty_write`, `pty_read_wait`, `pty_resize` |
| **Telemetry** | `std/sysinfo` | experimental | CPU, RAM, disks, network interfaces, cross-OS `stack_limit` |
| **Processes** | `std/sh`, `std/pln`, `std/process` | experimental | No-shell process pipelines (`run "..." \| lines`) |
| **Sandbox** | `std/confine` | experimental | `confine_box()`, isolated Windows window station, timeout limits |
| **Embedded Sandbox** | `std/embed` | experimental | `lsi_new`/`lsi_load`/`lsi_call` with step & memory caps (Dynamic Workflows!) |
| **Storage** | `std/sqlite`, `std/persist`, `std/kv`, `std/data`, `std/table`, `std/query` | sqlite/persist/data: exp; **kv: stable** | OS `winsqlite3.dll`/`libsqlite3.so.0` (zero bundled DLL), `persist table[T]`, `query ... join ... group by ...` |
| **Crypto & TLS** | `lcrypto_tls`, `std/tls`, `std/tlsd`, `std/tlspki`, `std/hash`, `std/bignum` | **stable** (tlsd: exp) | Constant-time primitives, TLS 1.3 client/server, X.509v3, RFC 9106 `crypto_argon2id` |
| **Auth & Secrets** | `std/password`, `std/keychain`, `std/webauthn`, `std/oidc`, `std/jwt`, `std/session`, `std/vault` | experimental | Argon2id OWASP PHC, Credential Manager + `fs_write_private`, FIDO2/Hello, OIDC/OAuth 2.0 |
| **Security & Logs** | `std/redact`, `std/webhook`, `std/observe` | experimental | Secret scrubbing (`redact_json`/`redact_url`), signed webhook verification, metrics/traces/JSON logs |
| **Web & Net** | `std/http`, `std/dns`, `std/netctl`, `std/grpc`, `std/httpd`, `std/websocket`, `std/web`, `std/webserve` | http/dns/netctl/grpc: **stable**; rest: exp | `httpd` (HTTP/1.1, H2, H3, TLS 1.3, SSE, `next` reload), `web` (`--target wasm32-web-dom`, ~34 KB gzipped) |
| **Data Formats** | `std/json`, `std/yaml`, `std/csv`, `std/regex`, `std/utf8`, `std/encoding`, `std/deflate`, `std/zstd` | yaml/csv/regex/utf8/deflate/zstd: **stable** | `gunzip_max` (zip-bomb guard), linear-time regex `re"(?<g>...)"` |
| **Time & Money** | `std/datetime`, `std/decimal`, `std/cron`, `std/tz`, `std/date` | datetime: **stable**; rest: exp | Exact base-10 decimals, 5-field cron w/ DST |
| **Logic & AI** | `std/rules`, `std/llm`, `std/tensor`, `std/nn`, `std/onnx`, `lume_reversa_engine` | exp / research | Datalog rules, typed LLM, autodiff tensors, ONNX, binary lifter |
| **Auto-imported** | `std/text` | experimental | `str_find`, `str_join`, `str_split` need no `use` in `lume run`/`build`/`check` |

---

## 3. Critical Pitfalls & Rules (Never Forget)

1. **Reserved words (`[P0002]`):** `if then else let in var mut match not own with spawn do defer errdefer comptime quote splice scope shard fn`.
2. **Forbidden prefixes (`[R0201]`):** never start function names with `__rt_` or `__lume_`.
3. **Automatic secret taint (`[C0009]`):** functions named `ct_*` treat **all parameters** as secrets; parameters named `secret` / `secret_*` are secrets anywhere.
4. **Buffer address lifetime (`[R0207]`):** never pass `buf_addr(f(x))` inline — bind `let b = f(x)` first so GC keeps `b` alive across OS/Win32 calls.
5. **`os_last_timed_out()` scratch slot:** shares a 32-byte scratch buffer with `print` (for `>= 9`-digit ints) and `os_pipe_new()`. Always capture immediately via `let timed_out = os_last_timed_out()`.
6. **Strict `+` & capitalized patterns (`[T0604]`, `[R0206]`):** `+` never converts `int` to `str`; capitalized names in `match` patterns always mean constructors.
7. **`os_run` limits:** max `39` arguments and **no `PATH` search** (use full paths or `std/sh`).
8. **Built-in `print` statements:** top-level `print expr` runs in order; do NOT write `fn main() = print expr` (syntax `[P0003]`).
9. **Owner-only secret files:** prefer `fs_write_private` / `fs_create_private` / `fs_mkdir_private` (protected owner-only DACL on Windows, `0600`/`0700` on Linux).
10. **Built-in `crypto_*` & `fs_write_hex_file`:** native RFC 7748 X25519, RFC 8032 Ed25519, RFC 8439 ChaCha20-Poly1305, FIPS 197 AES-CTR, FIPS 180-4 SHA-256, RFC 9106 Argon2id.
11. **`lume fmt` is in-place by default (no `-w` flag):** `lume fmt file.src` edits the file directly with empty stdout; use `lume fmt --stdout file.src` to inspect stdout, or `lume fmt --check file.src` to check. **Never** overwrite a file with captured stdout from bare `lume fmt`.
12. **Cross-directory `use` syntax:** use bare module paths without quotes (`use core/security/sandbox_policy` passes `lume check`, exit `0`); quoted `use "..."` fails with `module not found` (exit `3`).
13. **Avoid `[W0001]` in redaction tests:** construct synthetic secret-shaped test strings dynamically (`"sk" + "_live_" + "..."`) so the compiler secret lint stays clean.
14. **Brace escaping `[W0006]` in split string literals:** in Lume strings, `}}` writes ONE `}` even when no `{` opened inside that literal (e.g., when concatenating JSON around a variable). Prefer `json_write(jv_obj(...))` instead of manual JSON string concatenation.
15. **Stdlib collision (`std/sh` + `std/http`):** in Lume `1.2.0` (`36922f4e`), importing both `use std/sh` and `use std/http` fails with `[T1001]`/`[T1002]` because both define a constructor named `Failed` with different arities (`3` vs `2`). Workaround: use `std/hostio` (`hio_resolve`) + builtin `os_run_capture_limit` alongside `std/http` until the compiler namespaces constructors per module.
16. **`runtime_checked` contracts & `lume verify` `'alone'` crash (Lume dev item `424`, fixed in `2026.51.26`):** in Lume `1.2.0` (`2026.51.25` / `36922f4e`), contracts (`requires`/`ensures`) on nested nonlinear arithmetic (`((a * b) / c) * d / e`) or ADT `match` bodies fall back to `status: "runtime_checked"`, causing `lume certify` to exit `3` (`unverified`) and triggering a confirmed `lume verify` driver crash (`this value has no field 'alone'`). Modules with `0` proof obligations also exit `3` in `lume certify`. Workaround until `2026.51.26`: run `lume certify <file>` directly to see the exact reason, keep contracts in `QF_LIA`/linear forms, and include at least one statically provable `law`/contract per verified module.
17. **`std/observe` verified working on Windows (Lume dev item `425`, corrected 2026-12-21):** although `C:\Lume\compiler\stage1\observe.src:38` writes `sys_call(228, ...)`, Lume's Windows runtime layer emulates it transparently. Live-verified on `Dell-G3` (`36922f4e`, exit `0`): `obs_new`, `obs_count`, `obs_log`, and `obs_metrics` all worked (`lc_smoke_hits_total{os="windows"} 3`, `process_start_time_seconds 1797881865`; stdlib `observe.src` has `7` unsafe lines + `lcrypto_tls.src: 4`). `core/telemetry/otel_genai.src` remains our pure GenAI semantic-conventions/OTLP span module (zero unsafe in project or stdlib telemetry).
18. **Lume `2026.51.26` tracker (confirmed by Lume dev, 2026-12-21):** `lume verify` `'alone'` fix (**item 424**), `std/observe` confirmation (**item 425**), auto-create missing `-o` output directories at any depth (confirmed fix for `2026.51.26`), `std/sh`+`std/http` `Failed` constructor collision, slow `lume check` (`stream_parsers.src`), missing `MANIFEST.sha256`, native Windows GUI windows, HTTP streaming, and compiler hang fix (confirmed resolved).
19. **Post-`2026.51.26` Quantum/PQC & Bare-Metal (`ADR-009`, Lume Ledger `426`–`436`):** Order confirmed by Lume dev: `SHA-3`/`SHAKE` → `ML-KEM`/`ML-DSA`/hybrid TLS 1.3 → kernel primitives 1–4 + RT + full ARM64/RISC-V → `std/quantum` → microkernel & VirtIO. **Already shipped in `2026.51.25` (`36922f4e`):** `@freestanding` (`x86_64-none-raw`, `x86_64-uefi-pe`), `own` pages, `mmio_volatile_*`, `@interrupt`, `@bound(cycles: N)`, `lume stack`, `qasm3-quantum`, `nvptx64-nvidia-cuda`, `spirv64-vulkan-compute`, `verilog-rtl`, `vhdl-rtl`. **Not yet shipped:** PQC, Ring 3/`syscall`, full ARM64/RISC-V, VirtIO, linear `qubit`.
20. **Lume dev items `438`–`440` & `418` confirmed (2026-12-21, `2026.51.25` / `36922f4e`):**
    - **Item `438` (`[W0064]` bare target on Windows):** confirmed — Windows driver injects `--win64` on bare targets too. Fixed in `2026.51.26`. Workaround today: `lume build x.src -o x.kernel`.
    - **Item `439` (`[T0900] __str_in_expr__` on `x86_64-uefi-pe` and `x86_64-none-ihex`):** confirmed, fixed in `2026.51.26`.
    - **Item `440` (`lstack` `mmio_volatile_read64 -> mkint` inside `@interrupt` + slow `lume verify`):** reproduced by Lume dev on `2026.51.25` (`36922f4e`) — `lume stack` rejects `on_pit_timer` and `uefi_serial_kernel.src` proof took `30 s`. Queued for **`2026.51.26`** alongside items `438` (`[W0064]`, workaround `-o x.kernel`) and `439` (`[T0900]`).
21. **`std/httpd` verified working 100% natively on Windows (`2026.51.25` / `36922f4e`, corrected 2026-12-21):** earlier `cannot listen on 127.0.0.1:48139|48141` was **NOT a Lume bug** — Windows Hyper-V/WSL2 reserved TCP port range `48061..48160` (`netsh int ipv4 show excludedportrange protocol=tcp`, which also overlaps default `48130` on `Dell-G3`). On free port `18130`, `build/lumeclaw-companion.exe --serve 18130 <token>` live-served `GET /health` (`200 ok`), `GET /.well-known/agent.json` (`200`), `GET /api/status` (`401` fail-closed without Bearer, `200` with Bearer), `GET /api/agents` (`200`), and `GET /metrics` (`200`, `12,252` B Prometheus histograms, `< 1 ms` latency).
22. **Constant-time kernels (`@secret` + `@no_alloc`, `[C0011]`):** verified on `verification/crypto_rt_hardening.src` — `requires` clauses are forbidden on `@secret @no_alloc` functions (would introduce a secret-dependent branch). Mask operands with `bit_and` instead; `lume tv` proves `constant_time_kernels_validated: 1`, `ct_checked_transitively: true`, `ast_decisions: 0` (branch-free x86-64!).
23. **Lume `2026.51.26` (delivery `2d58656a`) — Verified Shipped Features & Rules (2026-12-22):**
    - **`lume self verify`:** PASS (`386` files, `manifest_verified: true`, `zero_c_required: true`, `version: 1.2.0`, `edition: 2026`).
    - **Item `418` (`stream_parsers.src` check):** dropped from `77 s` to `954 ms` cold / `110 ms` warm.
    - **Item `419` (module-scoped constructors):** `use std/sh` + `use std/http` now compile together with zero collision; ambiguous constructors report `[W0003]` and are qualified as `module.Name` (e.g. `http.Failed(..)`, `sh.ShError.Failed(..)`).
    - **Item `420` (full native GUI suite):** `std/uikit` + `std/uidraw` + `std/uidraw_win` (Win32/GPU/WARP/GDI) + `std/uisoft` (deterministic headless software renderer for `test_*`, `ui_soft_bmp`) + `std/uiparts`, `std/uitext`, `std/uiboard`, `std/uiterm`, `std/uimd`, `std/uicode`, `std/uidiff`, `std/uichart`, `std/uicanvas`. Note: `use std/uidraw` brings in `std/uikit` (`ui_*` names) — prefix local helpers (e.g. `lc_desk_*`) to avoid `[W0003]`.
    - **Item `421` (HTTP/1.1 chunked streaming + SSE):** `std/http` (`http_open`, `http_open_with`, `http_read`, `http_close`, `http_fd`, `http_rest`, rejects gzip with `"encoding"`) and `std/sse` (`sse_open`, `sse_next`, `sse_close`, `sse_options`, `sse_new`, `sse_in`, `lines_new`, `lines_in`, `json_lines_in`).
    - **Item `422` (partial):** large imports improved from `15 s` to `~3 s` (2 s goal still open).
    - **Item `424`:** `lume verify` no longer stops on `'alone'`.
    - **Item `437`:** `-o missing/dir/x.exe` automatically creates parent directories at any depth.
    - **Items `438`–`441`:** kernel `mem.turns`, `@stack_bound(N)`, unsupported UEFI/aarch64/non-kernel raw targets now refuse with explicit messages, and `#` inside strings fixed.
    - **`what-may-break.md` breaking rules enforced in `2026.51.26`:**
      - `[E0201]` `unsafe`: `chameleon_door()`, `mmio_volatile_*`, `sys_call`, `buf_shared`, `atomic_xadd64`, `cmem_*`, `arena_alloc`, and C calls must run inside `unsafe` (e.g. `(unsafe chameleon_door())`) or a `/ {unsafe}` function.
      - `[O0011]` / `[O0013]` single-owner buffers: do not alias a mutated buffer across two variable names (e.g. `let s = {db: db}` then use both `db` and `s.db`).
      - `[W0003]` module-scoped constructors & `use std/uidraw` re-exporting `ui_*`.
      - `[E0200]` `global`: functions with `/ pure` or restricted rows cannot touch top-level cells/signals/buffers/arenas.
    - **Still open (reported by Lume dev):** real bootable UEFI (`442`), `--target x86_64-linux-elf` on Windows writing PE (`443`), interrupt handler calling heap functions (`444`).
    - **`httpd_run` on `48139`/`48141` closed:** confirmed Windows Hyper-V excluded TCP range `48061..48160` on `Dell-G3`; port `18130` works 100%.
    - **New `2026.51.26` compiler/CLI observations discovered during LUMECLAW builds (2026-12-22):**
      1. **`[R0200]` incremental `lcaas` `_tyann_` marker leak (`lumec.src:256` `wrap_tyann1`):** on `verification/lumeclaw_master_gate.src` and `orchestration/workflows/lumeclaw_daemon.src`, default incremental `lume check` reports `call to undefined function '_tyann_'` at EOF+1, whereas **`lume check --full` and `lume build` pass 100%**! Workaround: run `lume check --full` + `lume test` + `lume prove` + `lume certify` when `lcaas` hits `_tyann_`.
      2. **`[K0014]` stdlib proof-carrying `--cert` limits:** `lumeclaw-archmap.exe.lcert` achieved full `kernel_verified: true, source_bound: true`. The other 7 `.lcert` binaries generated `hash_verified: true` certificates (`58/58` proven on `release.exe`) but `lume verify-binary` failed `source_bound` due to `lcrypto_tls.src` (`lct_tls13_seq_next`, `lct_k_eqbit`). `lumeclaw-desktop.exe` had `274` proven + `97` budget-checked (`374` total) and refused `--cert` solely because `ui_min`/`ui_max`/`ui_abs` in `uibase.src` are `checked: false`.
      3. **`[L0002]` wrong file attribution:** unsupported `\u001b` in `desktop/lumeclaw_desktop.src` blamed `/c/Lume/compiler/stage1/json.src:5:54` (fixed in project code with `\x1b`).
      4. **`lume run file.src -- <args>`:** arguments after `--` are not forwarded to `os_arg_at(1)`.
      5. **Informational `lume verify` note:** `desktop/lumeclaw_desktop.src` passes 5/5 stages with `[not proven in imported modules: ui_min, ui_max, ui_abs]`.
      6. **Official `pendência 564` (Windows MSYS paths, confirmed by Lume dev):** `hio_resolve`, `pty`, `process`, and `os_run` return/pass MSYS `/c/...` paths on Windows, rejected by Win32 `CreateProcessW` inside `std/pty`. Fix planned after `2026.51.27`. Workaround: `lc_ajob_win_path` / `lc_aie_win_path` (`C:\...`).
      7. **Official `pendência 571` (`[C0009]` `std/hash` `hmac_sha1` + secret-named parameters, confirmed by Lume dev):** `C0009` is working as intended — `std/hash` `hmac_sha1` and hashes are NOT constant-time in the key today. Constant-time HMAC in `std/hash` is planned **after `2026.51.27`**. Renaming parameters (`key_raw` / `key_b32`) suppresses the warning but does NOT remove the timing risk; only `std/lcrypto_tls` (`lcs_*`) primitives are constant-time today (note: migrating TOTP to `lcs_hmac_sha256` changes the algorithm from SHA-1 to SHA-256).
      8. **`uisoft` password bullet glyph (`std/uitext`):** `ui_input_with(..., password: 1)` masks text properly, but in the `uisoft` software renderer the `•` (`tx_dotted`) glyph renders as `□` rectangles (no bullet glyph in fallback font).
      9. **`os_run_input_capture_timeout` vs `pty_run` for large JSONL responses (2026-12-22):** Windows ConPTY (`pty_run`) wraps/truncates huge single-line JSONL payloads (such as Claude CLI's ~189 KB `control_response` to `initialize`). Use `os_run_input_capture_timeout(path, args, inp, out, err, ms)` with private temp files and `fs_remove` cleanup to capture large single-line outputs cleanly.
      10. **Kernel CSPRNG name (`std/lcrypto_tls`):** Use `lct_os_random(32)` (calls `BCryptGenRandom` on Windows, returns `{ok, bytes}`); `lcs_random_bytes` does not exist.
      11. **Missing `os_clock_ms`:** `os_clock_ms` does not exist in Lume stdlib (`lume explain`); use `os_getpid()` for unique temp filenames and `os_time_unix()` for timestamps.
      12. **Reinforced `[W0006]` brace escaping in string literals:** Literal `"}}}"` in Lume string literals triggers `[W0006]` and emits fewer closing braces, corrupting concatenated JSON. Always use `chr(123)` / `chr(125)` or `json_write(jv_obj(...))`.
      13. **Lume `2026.51.30 (2e4a3b63)` — Verified Fixes & New Modules (2026-12-24):**
          - **`lume self verify`:** `431` verified files, `manifest_verified: true`, `zero_c_required: true`.
          - **Fixed:** `pendência 564` (`pty_run("/c/Windows/system32/cmd.exe ...")` works directly), `pendência 571` (`hmac_sha1` + `[C0009]` clean + native CT **`std/totp`**), incremental `lume check` `[R0200]` `_tyann_` (`6/6` exit `0` without `--full`), all 6–7 stdlib test failures (`cli` `80/80`, `daemon` `60/60`, `totp` `12/12`), all 5 `embed.src` failures (`12/12`), and `[K0014]` in `lcrypto_tls.src`/`uibase.src`.
          - **New Modules Used:** `std/pq` (`ML-KEM`, `ML-DSA`, `SLH-DSA`, `pq_kat()` `26/26`), `std/tlskx` (TLS 1.3 `X25519MLKEM768` default), `std/totp` (CT RFC 6238/4226), `std/ocr` (WinRT `Windows.Media.Ocr` via `ocr_pixels`/`ocr_file`), `std/oauth` (OAuth 2.0 PKCE RFC 8252/7636).
          - **Note (`[K0025]`):** Certificates moved to **`hash_version: 2`** covering `assumed`; old v1 `.lcert` files are rejected until rebuilt. `lumeclaw-archmap.exe`, `lumeclaw-installer.exe`, and `lumeclaw-release.exe` all pass `verify-binary` (`badge: "verified"`).
          - **Remaining Observations for Lume Dev:** `lume build --cert` on `cli`/`desktop` exits `0`, but `verify-binary` rejects due to 10 `runtime_checked` obligations inside `std/deflate` (`inflate_buf_max`, `inflate_gives_the_bytes_of_the_stream`, `deflate_stands_for_its_input`, `lbase_*`, `lext_*`, `dbase_*`, `dext_*`, `length_index_in_range`); `uitext.src:153` still uses `•` which renders as `□` in `uisoft`; reserved word `scope` (`[P0002]`) cannot be used as a local variable name.
      14. **Lume `2026.51.32 (9991786f)` — Both Remaining Points Resolved (2026-12-25):**
          - **`lume self verify`:** `435` verified files, `manifest_verified: true`, `zero_c_required: true`.
          - **`std/deflate` + `--except=`:** 8 of 10 `std/deflate` obligations proven; remaining 2 (`inflate_gives_the_bytes_of_the_stream`, `deflate_stands_for_its_input`) accepted cleanly via `lume verify-binary --except=inflate_gives_the_bytes_of_the_stream,deflate_stands_for_its_input` (`badge: "verified-except"`). Result on LUMECLAW: **`10/10` `.lcert`** (`6` `verified` + `4` `verified-except`).
          - **`std/uisoft` password dots:** round dots (`••••••••••••••`) visually verified in rendered PNG; zero `□` boxes.

---

## 4. Everyday Commands (`C:\Lume\bin\lume.exe`)

- `lume verify --jobs=N <files...>` — runs `check` + `test` + `prove` + `fmt` + `certify`, cached per bundle SHA-256.
- `lume build --subsystem windows --manifest app.xml --icon app.ico --version-info k=v --cert app.src -o app.exe` — native proof-carrying Win64 GUI executable.
- `lume verify-binary --rebuild app.exe` — verifies `.lcert` binding and reproducibility.
- `lume audit unsafe app.src` — lists every FFI/chameleon/raw-memory site.
- `lume fuzz app.src`, `lume debug --replay`/`--dap`, `lume run --profile --flame=out.svg`, `lume query defs/callers/outline`.
- `lume explain <name>` / `lume manual ai <module>` / `lume exports <file.src>`.
