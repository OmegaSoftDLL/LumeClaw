# Contributing to LUMECLAW

Thank you for contributing to **LUMECLAW** (`OMEGA DEEPTECH SYSTEMS INC`). Please follow these standards strictly so every commit stays auditable, reproducible, and free of regressions.

> [!IMPORTANT]
> - **100% Pure [Lume](https://github.com/OmegaSoftDLL/Lume) Language:** Every line of product code in this repository is written **100% in the Lume programming language** (`.src` / `.lume`). Non-Lume runtime/source files (TypeScript, JavaScript, Python, Node.js, Electron, Chromium/WebView2, React, bundled C DLLs) are **rejected automatically by CI (`hygiene-and-policy`)**.
> - **Open Collaboration, Owner-Only Merges:** Everyone is welcome to fork this repository, open Issues and Discussions, and submit Pull Requests under the **Apache License 2.0**. **Merging into `main` is restricted exclusively to `@OmegaSoftDLL`** (`auto-merge` is disabled, CODEOWNERS review is required, and only `@OmegaSoftDLL` holds write/merge access).

## Branch & Pull Request Workflow

1. Fork this repository (or create a focused branch if authorized, for example: `feat/pqc-key-rotation`, `fix/winrt-ocr-crop`, `docs/roadmap-sync`).
2. Never force-push to or delete `main`.
3. Open a Pull Request targeting `main` using `.github/PULL_REQUEST_TEMPLATE.md`.
4. `main` is protected server-side on GitHub: Pull Requests are required, CI status check **`hygiene-and-policy`** must pass, review by **`@OmegaSoftDLL`** (enforced by `.github/CODEOWNERS`) is mandatory, stale reviews are dismissed on new commits, conversations must be resolved before merging, `auto-merge` is disabled, and force-pushes/deletions are blocked. Approved PRs are merged manually by **`@OmegaSoftDLL`** via **Squash and merge** with automatic branch deletion.

## Commit Conventions

Use **Conventional Commits** in **English**:

- `feat:` new feature or module
- `fix:` bug fix
- `security:` security hardening or vulnerability fix
- `refactor:` internal restructuring without behavior change
- `test:` test or verification gate additions
- `docs:` documentation, tracking, ADR, or memory updates
- `chore:` build, tooling, certification, or maintenance updates

## Non-Negotiable Engineering Rules

1. **100% Pure Lume:** Do not introduce Electron, Chromium, WebView2, React, TypeScript/JavaScript, Node.js, Python, bundled SQLite C DLLs, or OpenSSL.
2. **Pure LF Line Endings (`\n`):** Zero `CRLF` (`\r\n`) bytes in `.src`, `.lume`, `.md`, `.toml`, `.yml`, `.yaml`, and `.sh` files.
3. **Zero Mocks & Zero False Claims:** Never stub production handlers or mark partial/unverified features as complete. Disabled unhosted controls must use `ui_disabled(true)` with an explicit reason.
4. **Zero Secrets:** Never commit API keys, tokens, `.env`, `.key`, `.pem`, or signing keys. Do not pass user prompts or secrets via CLI `argv`.
5. **Language:** Write all code, identifiers, comments, docs, commits, and PR bodies in **English**.

## Local Setup & Git Hooks

Enable the repository's local commit and push protection hooks immediately after cloning:

```sh
git config core.hooksPath .githooks
```

The hooks block forbidden secret filenames, live token prefixes, CRLF line endings, and accidental deletion of `main`.

## Verification Checklist Before Every PR

```powershell
lume self verify
lume check <modified_files.src>
lume test <relevant_tests.src>
lume run verification/lumeclaw_master_gate.src
```

For release binary updates, also rebuild with `--cert` and verify using `lume verify-binary` (or `lume verify-binary --except=inflate_gives_the_bytes_of_the_stream,deflate_stands_for_its_input` for binaries that depend on `std/deflate`).

## License

**LUMECLAW** is licensed under the **[Apache License, Version 2.0](LICENSE)**. In accordance with Clause 5 of the Apache License 2.0, any contribution intentionally submitted for inclusion in this repository is licensed under the same terms, without any additional terms or conditions.
