# The A4L bridge: the log

> **The archive, from 2026-12-23.** The entries below, through 2026-12-17, stay here, and every citation of "HISTORY.md, <date>" still finds its entry. Each later session's entry is a file of its own in `.claude/history/` (its `README.md` says how they are named and read), so that sessions running in parallel, each in its own Orca worktree, never close into the same lines of one file (armature-practice's `update-session.md`, step 3). Nothing is added below this banner.

One entry per session, newest first, never trimmed (`practice.md` § Sessions). Read only when `SESSION.md` points here, or when no decision record or document says why something is as it is.

## 2026-12-17, night (the design taken in from Armature; PR #7, armature-practice PR #23)

**Where things stood at the close.** **Before M1, 2026-12-17, night; `main` at `79e0915`.** The design is in this repo since PR #7: `docs/plan.md` is the design and what building decided, moved from Armature's `docs/a4l-bridge-plan.md` (§17 question 14), which Armature cuts to a stub (its GitHub issue #313). Of the design only the manifest's columns and CSV writer are built (`src/manifest.ts`; `docs/plan.md` §16, M1). The note to the A4L team that opens M0 was sent 2026-11-30 (PR #1), and M0 waits on their reply. `@armature/client` and `@armature/types` are pinned at Armature `b41f89e`. The repo is on the shared practice since PR #2.

### Done

- **GitHub issue #6, the design taken in.** PR #7 (rebase, `4d34256` and `79e0915`; CI's `check` green on the pull request): `docs/plan.md` is Armature's `docs/a4l-bridge-plan.md` verbatim, with a "Moved here" banner and a map from this file's earlier §1 to §4 (§1 → §16, §2 → §17, §3 → §18, §4 → §19); §14 a dated pointer to Armature's GitHub issues #288, #316, #315 and #287; §16 M0's *Asked* and M1's *Built* notes; §17 question 14; §18 the earlier building choices with a *Later change* note; §19 the sources. `CLAUDE.md`, the README and `src/manifest.ts`'s header point at this repo's plan; the rule to write status into Armature's plan is gone. GitHub issue #6 closed by hand with a comment.
- **armature-practice PR #23** (rebase, `17a8e69`), from a worktree: `claude/modules/hub-client.md`'s last boundary bullet says a tool's design lives in its own repo, Armature keeping a stub with its asks as issues (Armature's PR #312), with the old rule kept until a repo has taken its design in (Lint, Ledger).

### Session notes

- GitHub issue #6 was filed from Armature after the last close (with Armature's PR #312 and GitHub issue #313), so it came before the hand-off's M1.
- armature-mcp's move of 2026-11-21 was the model: its `docs/plan.md` is its design, with a banner naming whose paths are whose.
- The layout question turned on citations: Armature's `HISTORY.md` cites this file's earlier §2 and §3, and the note's banner its §1's M0, so a single file needed a map. The design was copied with `cp` and edited in place; a diff against Armature's copy showed only the intended changes.

### Facts from 2026-12-17 worth keeping

- §14's asks of the hub are Armature's GitHub issues #288 (delivery-stamp ADR), #316 (IRI), #315 (`ExternalSystem`) and #287 (measure); `docs/plan.md` §14.
- A pull request closes an issue only with the bare `Closes #n` (`armature-practice`'s `issues.md`, step 3), an exception to writing "GitHub issue #n": PR #7's "Closes GitHub issue #6" did not close it.

### Decisions taken

- **Where the design lives:** one `docs/plan.md` in armature-mcp's shape, with a map (Amos, against the recommendation of a separate `docs/design.md`); `docs/plan.md` §17 question 14.
- **The shared rule changed from this session** rather than left or filed (Amos, as recommended); armature-practice PR #23.

### Moved from SESSION.md

- The note that Armature's `SESSION.md` item 52 held this repo's state: expired, since item 52 now points to GitHub issue #6 and Armature's GitHub issue #313; `armature-practice` GitHub issue #2, which held the fixes for Armature's step, is closed.
- The note on asks of Armature, from Armature's `SESSION.md` items 11 and 15 to Armature's GitHub issues.

## 2026-12-17, evening (the migration's in-use check; armature-practice PR #10)

**Where things stood at the close.** **Before M1, 2026-12-17; `main` at `213cb4d`.** The design is accepted (2026-11-22; Armature's `docs/a4l-bridge-plan.md`), and of it only the manifest's columns and CSV writer are built (`src/manifest.ts`; `docs/plan.md` §1). The note to the A4L team that opens M0 was sent 2026-11-30 (PR #1), and M0 waits on their reply. `@armature/client` and `@armature/types` are pinned at Armature `b41f89e`. This repo is on the shared practice since PR #2, and its step of the migration is done: the in-use check passed, and `armature-practice` PR #10 marked it checked.

### Done

- **The migration's in-use check passed:** both import flags were `true` before the session started; `practice.md` and `modules/hub-client.md` loaded with no approval dialog; `check-sync.sh armature-a4l` reports `ok`.
- **`armature-practice` PR #10** (rebase, `3a68f6f`): row G18 of `migration/armature-a4l.md` marked checked.
- **A dated comment on `armature-practice` GitHub issue #2:** this repo's step done, naming PR #2 here and `armature-practice` PRs #9 and #10, with what Armature's step should fix (the table's X5 and X12). The issue's first box (Ledger, Lint, MCP, A4L) ticked.

### Session notes

- The check was read from this session itself: the imported rules were present in its instructions, and the flags confirmed in `~/.claude.json`.
- The comment follows MCP's form, citing its table's rows (X5 and X12, as MCP's cited X3 and X9).

### Moved from SESSION.md

- What's Next 1, the in-use check, with the four fixes for Armature's step; those fixes now live in `armature-practice` GitHub issue #2's comment of 2026-12-17.

## 2026-12-17 (the bridge moved onto the shared practice; PR #2 here, armature-practice PR #9)

**Where things stood at the close.** **Before M1, 2026-12-17; `main` at `10347ec`.** The design is accepted (2026-11-22; Armature's `docs/a4l-bridge-plan.md`), and of it only the manifest's columns and CSV writer are built (`src/manifest.ts`; `docs/plan.md` §1). The note to the A4L team that opens M0 was sent 2026-11-30 (PR #1), and M0 waits on their reply. `@armature/client` and `@armature/types` are pinned at Armature `b41f89e`. This repo is on the shared practice since PR #2, and `check-sync.sh armature-a4l` reports `ok`; the migration's in-use check is left (What's Next 1).

### Done

- **This repo's step of the migration** (`armature-practice` GitHub issue #2, `claude/migration.md` §6 included). PR #2 (rebase, `5a443c5` to `10347ec`): `CLAUDE.md` in the shape of `templates/CLAUDE.md`, importing `practice.md` and `hub-client.md`; `.claude/SESSION.md` and this file; `docs/plan.md`'s status line and §1, retitled "The milestones", what waits moved to `SESSION.md`; the README's pointer; a dated note under the note's banner (C1); the issue templates and `SECURITY.md`; `.gitignore` gains `.planning/` and `.DS_Store`. CI passed on the pull request and on `main`.
- **`armature-practice` PR #9** (`d4a60a6`): the statement table, `migration/armature-a4l.md`, 64 rows, checked forward and backward, with Amos's decisions.
- **On GitHub:** the label `waiting`; private vulnerability reporting on; two boxes on `armature-practice` GitHub issue #5 (whether `practice.md` names C1's exception; the PDF and web-fetch facts for `tooling.md`). `check-sync.sh armature-a4l` reports `ok`.
- **Issues filed:** GitHub issue #3 (M1), #4 (M2, blocked by #3), #5 (a linter in `check`).
- **The import flags** for this checkout set `true` in `~/.claude.json` (D9).

### Session notes

- The table was shown before anything else was written; Amos accepted every recommendation.
- One new conflict (C1): the note sent to the A4L team is outreach in a public repository, which `practice.md` keeps out. It stays as an exception; the team's replies stay out, and what they settle goes in only with their agreement.
- The backward reader found nothing major lost. Its nine findings, each spot-checked, are in the table: four corrections to `CLAUDE.md` (the design's sections, the instructor's exception, the credentials' "first version", the demo-coverage dot rule), two GitHub issue #5 boxes, and Armature's wrong citations for Armature's step (row X12).
- No M0 issue: an issue about waiting on the A4L team's reply would be outreach in a public repo's issues (the `github-issues` skill's Never), so M0 stays in `SESSION.md` What's Next 2. D3 narrowed so, in the close's summary.

### Facts from 2026-12-17 worth keeping

- `~/.claude.json` was backed up to `~/.claude.json.bak-a4l-2026-12-17` before the flags were set.
- Armature's design plan is out of date in places this repo depends on: §12's "Node 20 or later" (this repo requires 22), and §14 cited for "Before M0" and M0's acceptance, which are §16 (the table's X5 and X12; `SESSION.md` What's Next 1).

### Decisions taken

- **C1 and D1 to D12, all as recommended** (Amos, 2026-12-17). Home: `armature-practice`'s `migration/armature-a4l.md`, "For Amos: decided 2026-12-17"; C1 also in `CLAUDE.md`'s What not to do and the note's dated note.
- **D3 narrowed at the close:** M1, M2 and the linter filed as issues; M0 not, for the reason above.

## Before this file

Every session on this bridge until 2026-12-17 ran from Armature, and its log is Armature's `.claude/HISTORY.md`:

- **2026-11-22, night:** the design planned and accepted (Armature's `docs/a4l-bridge-plan.md`, its PRs #204 and #205), its thirteen questions decided on a decision page, and this repository created with the manifest's columns. Its "Facts … worth keeping" are M0's starting material.
- **2026-11-30 to 12-01:** the note to the A4L team reviewed in three rounds and sent by Amos (PR #1 here; Armature's PR #213).
