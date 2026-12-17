# The A4L bridge: where the work stands

The state file (`practice.md` § Sessions): what a session needs today. The log is `HISTORY.md`.

## Current Phase

**Before M1, 2026-12-17; `main` at `213cb4d`.** The design is accepted (2026-11-22; Armature's `docs/a4l-bridge-plan.md`), and of it only the manifest's columns and CSV writer are built (`src/manifest.ts`; `docs/plan.md` §1). The note to the A4L team that opens M0 was sent 2026-11-30 (PR #1), and M0 waits on their reply. `@armature/client` and `@armature/types` are pinned at Armature `b41f89e`. This repo is on the shared practice since PR #2, and its step of the migration is done: the in-use check passed, and `armature-practice` PR #10 marked it checked.

## What's Next

1. *Done 2026-12-17 (armature-practice PR #10; comment on its GitHub issue #2).*
2. **M0, when the A4L team replies:** record what holds about A4L in `docs/plan.md` §1, M0, only with their agreement (`CLAUDE.md`, What not to do); adjust the fixtures of the design's §13 to it. If results cannot leave A4L at all, the bridge stops at M1 (`docs/plan.md` §1). The facts to check the replies against are in Armature's `HISTORY.md`, 2026-11-22, night ("Facts … worth keeping").
3. → GitHub issue #3: M1, the core and `manifest`.
4. → GitHub issue #4: M2, `pull`, with the `contract` job.
5. **M3 and M4;** M5 waits for M0's answers and a course willing to share.
6. → GitHub issue #5: a linter in the `check` job.

## Active Decisions

None.

## Blockers

None. M0 waits on the A4L team, not on anything here, and M1 does not wait on M0.

## Notes for Next Session

**First:** M1 (GitHub issue #3). Its first read of the hub moves the pin: read Armature's `docs/client-changes.md` since revision 2026-11-21 first. A reply from the A4L team, when it arrives, comes before M1.

- A reply from the A4L team comes first when it arrives (Armature's `SESSION.md` Notes say the same until Armature's step).
- Armature's `SESSION.md` item 52 still holds this repo's state; it becomes a pointer to this file at Armature's step of the migration. What that step should fix here is in `armature-practice` GitHub issue #2's comment of 2026-12-17.
- What the bridge asks of Armature waits there: the design's §14, with Armature's `SESSION.md` items 11 (a `measure` enum) and 15 (the delivery-stamp ADR, Architecture Decision Record). None is required by M1 or M2.
