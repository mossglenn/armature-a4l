# The A4L bridge: where the work stands

The state file (`practice.md` § Sessions): what a session needs today. The log is `.claude/history/`, one file per session since 2026-12-23; `HISTORY.md` is the archive before it.

## Current Phase

**Before M1, 2026-12-23; `main` at `51f957c`.** The design is in this repo since PR #7: `docs/plan.md` is the design and what building decided, moved from Armature's `docs/a4l-bridge-plan.md` (§17 question 14), which Armature cuts to a stub (its GitHub issue #313). Of the design only the manifest's columns and CSV writer are built (`src/manifest.ts`; `docs/plan.md` §16, M1). The note to the A4L team that opens M0 was sent 2026-11-30 (PR #1), and M0 waits on their reply. `@armature/client` and `@armature/types` are pinned at Armature `b41f89e`. The repo is on the shared practice since PR #2, and since PR #8 a fresh Orca worktree gets its install from `orca.yaml` and a session its start check from `.claude/settings.json`.

## What's Next

1. *Done 2026-12-17 (armature-practice PR #10; comment on its GitHub issue #2).*
2. **M0, when the A4L team replies:** record what holds about A4L in `docs/plan.md` §16, M0, only with their agreement (`CLAUDE.md`, What not to do); adjust the fixtures of `docs/plan.md` §13 to it. If results cannot leave A4L at all, the bridge stops at M1 (`docs/plan.md` §16). The facts to check the replies against are in Armature's `HISTORY.md`, 2026-11-22, night ("Facts … worth keeping").
3. → GitHub issue #3: M1, the core and `manifest`.
4. → GitHub issue #4: M2, `pull`, with the `contract` job.
5. **M3 and M4;** M5 waits for M0's answers and a course willing to share.
6. → GitHub issue #5: a linter in the `check` job.

## Active Decisions

None.

## Blockers

None. M0 waits on the A4L team, not on anything here, and M1 does not wait on M0.

## Notes for Next Session

**First:** M1 (GitHub issue #3). Read `docs/plan.md` §1 and the sections M1 touches (§5, §6, §13, §16) before building it. Its first read of the hub moves the pin: read Armature's `docs/client-changes.md` since revision 2026-11-21 first. A reply from the A4L team, when it arrives, comes before M1.

- A reply from the A4L team comes first when it arrives (Armature's `SESSION.md` Notes say the same until Armature's step).
- **The start check's first real run** is the next session's start (`.claude/settings.json`, PR #8): see that its lines reach the session. Expires after that session.
- **The worktree `orca-workspace-update`** is on `docs/history-folder`, merged in PR #9 (its upstream gone): a session started in it resets onto `main` first and deletes the branch (`practice.md` § Sessions, step 1). Whether to remove it is armature-practice's GitHub issue #46, Amos's. Expires after the next session.
- What the bridge asks of Armature waits there as Armature's GitHub issues #288 (the delivery-stamp ADR, Architecture Decision Record), #316 (an IRI for a record outside the hub), #315 (`ExternalSystem` values) and #287 (a measure beside `LearningMetric.unit`); `docs/plan.md` §14. None is required by M1 or M2.
