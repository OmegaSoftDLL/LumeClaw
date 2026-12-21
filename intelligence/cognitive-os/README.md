# `intelligence/cognitive-os/` — v6 & v7 Sovereign Cognitive OS Engines

## Responsibility
Implements all v6.0 and v7.1 autonomous cognitive superpowers: Autopilot, Event Triggers, Visual Flight Recorder & Time-Travel Fork, Procedural Memory, Eval Lab, War-Room DAG Canvas runner, Darwin Gödel Self-Evolution, Night Shift, Speculative Worktree Racing, Live Workspace Context, Ambient Recall DVR, Modular Packs, and Closed-Loop Auto-Calibration.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/autopilot.ts`, `event-triggers.ts`, `flight-recorder.ts`, `procedural-memory.ts`, `eval-lab.ts`
- `electron/main/v7/{ambient-recall,auto-calibration,darwin-godel-engine,live-workspace-context,modular-runtime-manager,night-shift-engine,war-room-engine,worktree-race-engine}.ts`

## Planned Pure-Lume Modules
- `autopilot.src`, `event_triggers.src`, `flight_recorder.src`, `procedural_memory.src`, `eval_lab.src`
- `war_room.src` — DAG validation (cycle rejection), topological wave execution, remote `mesh/tool-exec` receipt check
- `darwin_godel.src` — Prompt/agent/skill mutation strategies, Eval Lab delta scoring, promotion & 1-click rollback
- `night_shift.src` — Sleep-time scheduled briefings & repo/memory findings
- `worktree_race.src` — Best-of-N parallel isolated worktrees, scoring, adopt winner / discard
- `live_context.src` — Assembles Night Shift + Git/Repo + opt-in Ambient DVR briefing
- `ambient_recall.src` — Opt-in (default OFF) 100% local screen/OCR recall DVR with search & wipe
- `auto_calibration.src` — Closed-loop health monitor (`lastHealth` persisted), 1-click approve/dismiss proposals
- `modular_packs.src` — Optional SHA-256 verified runtime pack registry
- `rlvr_collector.src` — Opt-in (default OFF) RLVR mathematical oracle (`check`/`test`/`prove`/`certify`/`0` unsafe) + redacted `dataset-rlvr.jsonl` emitter

## Lume Contracts & OS-Bridge Boundaries
- War Room DAG topological sort proves acyclicity before execution.
- Ambient Recall DVR defaults to OFF and never leaves the local machine.
- Screen capture hooks route strictly through `desktop/os-bridge/`.

## Verification Gates
- `lume test` cycle rejection, rollback safety, Best-of-N cleanup, eval assertions, receipt tampering rejection, and opt-in privacy defaults.
