## Summary

<!-- Briefly explain what this PR changes and why. -->

## Type of Change

- [ ] `feat` (new feature or module)
- [ ] `fix` (bug fix)
- [ ] `security` (security or cryptography hardening)
- [ ] `refactor` (internal restructure)
- [ ] `test` (tests or verification gates)
- [ ] `docs` (documentation, ADRs, or tracking)
- [ ] `chore` (build, certification, or maintenance)

## Verification Evidence

<!-- Paste exact commands and pass/fail summaries. Never claim results you did not run. -->

- `lume check`:
- `lume test`:
- `lume verify-binary` (if binaries were rebuilt):

## Checklist

- [ ] 100% Pure Lume (no Electron, Chromium, Node, TS/JS, Python, bundled SQLite DLL, or OpenSSL)
- [ ] Pure LF (`\n`) line endings on all modified files
- [ ] Zero secrets, tokens, private keys, or real user data added
- [ ] No fake mocks/stubs or overstated completion claims
- [ ] Conventional Commit PR title & English description
- [ ] Relevant docs updated (`MASTER_TRACKING.md`, `ROADMAP.md`, `MEMORY.md` if applicable)
