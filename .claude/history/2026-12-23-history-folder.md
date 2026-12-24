## 2026-12-23, night (CLAUDE.md pointed at the log's folder; PR #9)

**Where things stood at the close.** **Before M1, 2026-12-23; `main` at `51f957c`.** The design is in this repo since PR #7: `docs/plan.md` is the design and what building decided, moved from Armature's `docs/a4l-bridge-plan.md` (§17 question 14), which Armature cuts to a stub (its GitHub issue #313). Of the design only the manifest's columns and CSV writer are built (`src/manifest.ts`; `docs/plan.md` §16, M1). The note to the A4L team that opens M0 was sent 2026-11-30 (PR #1), and M0 waits on their reply. `@armature/client` and `@armature/types` are pinned at Armature `b41f89e`. The repo is on the shared practice since PR #2, and since PR #8 a fresh Orca worktree gets its install from `orca.yaml` and a session its start check from `.claude/settings.json`.

### Done

- **PR #9** (rebase, `dc3c95f` to `51f957c`; CI's `check` green on the pull request and on `main`'s push): `CLAUDE.md`'s "State and log" and its map's `.claude/` line name `.claude/history/` as the log and `.claude/HISTORY.md` as its archive before 2026-12-23.
- The local `docs/orca-worktree-setup` deleted with `-D`, after `git cherry` showed its four commits on `main` and its tree matched `8cf9ac3`.

### Session notes

- A follow-up in the same conversation as `2026-12-23-orca-workspace-update.md`. That close's commit may hold only `SESSION.md` and the history file, so `CLAUDE.md`'s two lines went through a pull request of their own.
- That close's note named this worktree's branch as `docs/orca-worktree-setup`; the branch was deleted after it and the worktree moved to `docs/history-folder`. This close corrects the note in `SESSION.md`.

### Facts from 2026-12-23 worth keeping

- **`gh pr merge --rebase --delete-branch` run from a worktree on the pull request's branch,** while the primary checkout holds `main`, exits 0 and deletes the remote branch only: the local branch stays, its upstream `[gone]`, and the local `main` does not move (`8cf9ac3` after PR #9 merged). Seen for PR #8 and PR #9. armature-practice's `tooling.md` § `gh` says only that run from the branch it "also fast-forwards the local `main`"; no home there yet.

### Decisions taken

- None.
