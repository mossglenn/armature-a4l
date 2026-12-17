# The A4L bridge: where the work stands

The state file (`practice.md` § Sessions): what a session needs today. The log is `HISTORY.md`.

## Current Phase

**Before M1, 2026-12-17; `main` at `321a8e0`.** The design is accepted (2026-11-22; Armature's `docs/a4l-bridge-plan.md`), and of it only the manifest's columns and CSV writer are built (`src/manifest.ts`; `docs/plan.md` §1). The note to the A4L team that opens M0 was sent 2026-11-30 (PR #1), and M0 waits on their reply. `@armature/client` and `@armature/types` are pinned at Armature `b41f89e`. This repo moves onto the shared practice with PR #2 (`armature-practice` GitHub issue #2).

## What's Next

1. **The migration's in-use check,** in a new session after PR #2 merges, then a dated comment on `armature-practice` GitHub issue #2 naming the pull requests, with what Armature's step should fix: `docs/a4l-bridge-plan.md` §12 says "Node 20 or later", where this repo requires 22; its status line cites §14 for "Before M0" and says this repo's plan holds where each milestone stands; `HISTORY.md` (2026-11-30 to 12-01) cites §14 for M0's acceptance, which is §16; item 52 says replies are recorded here, which C1 narrows to what they settle, with the A4L team's agreement. Expires when done.
2. **M0, when the A4L team replies:** record what holds about A4L in `docs/plan.md` §1, M0, only with their agreement (`CLAUDE.md`, What not to do); adjust the fixtures of the design's §13 to it. If results cannot leave A4L at all, the bridge stops at M1 (`docs/plan.md` §1). The facts to check the replies against are in Armature's `HISTORY.md`, 2026-11-22, night ("Facts … worth keeping").
3. **M1, the core and `manifest`** (the design's §16): mapping from `ExternalRef`s and confirmed names, the manifest table, the instance profile; accepted when it gives the manifest for the seed course at two commits, with the unmapped report. It needs no reply. Its first read of the hub moves the pin: read Armature's `docs/client-changes.md` since revision 2026-11-21.
4. **M2, `pull`,** with the `contract` job and this repo's own database and port (`CLAUDE.md`, Build and test).
5. **M3 and M4;** M5 waits for M0's answers and a course willing to share.

## Active Decisions

None.

## Blockers

None. M0 waits on the A4L team, not on anything here, and M1 does not wait on M0.

## Notes for Next Session

**First:** the in-use check (What's Next 1).

- A reply from the A4L team comes first when it arrives (Armature's `SESSION.md` Notes say the same until Armature's step).
- Armature's `SESSION.md` item 52 still holds this repo's state; it becomes a pointer to this file at Armature's step of the migration.
- What the bridge asks of Armature waits there: the design's §14, with Armature's `SESSION.md` items 11 (a `measure` enum) and 15 (the delivery-stamp ADR, Architecture Decision Record). None is required by M1 or M2.
