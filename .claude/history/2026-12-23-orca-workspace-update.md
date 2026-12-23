## 2026-12-23, evening (the Orca worktree setup and start check; PR #8, armature-practice PR #54)

**Where things stood at the close.** **Before M1, 2026-12-23; `main` at `8cf9ac3`.** The design is in this repo since PR #7: `docs/plan.md` is the design and what building decided, moved from Armature's `docs/a4l-bridge-plan.md` (§17 question 14), which Armature cuts to a stub (its GitHub issue #313). Of the design only the manifest's columns and CSV writer are built (`src/manifest.ts`; `docs/plan.md` §16, M1). The note to the A4L team that opens M0 was sent 2026-11-30 (PR #1), and M0 waits on their reply. `@armature/client` and `@armature/types` are pinned at Armature `b41f89e`. The repo is on the shared practice since PR #2, and since PR #8 a fresh Orca worktree gets its install from `orca.yaml` and a session its start check from `.claude/settings.json`.

### Done

- **PR #8** (rebase, `9136f11` to `8cf9ac3`; CI's `check` green, both self-tests read in its log on Ubuntu): this repo's part of armature-practice GitHub issue #31, in armature-lint's shape less its build. `orca.yaml` (`wait-for-setup`, the setup line anchored on `ORCA_WORKTREE_PATH`, `issueCommand`, the `agent` and `shell` tabs); `scripts/worktree-setup.sh`, `pnpm install --frozen-lockfile` only, refusing the primary checkout, a subdirectory, another repository's worktree and a missing `pnpm`; `scripts/session-start.sh` and `.claude/settings.json`, the wrapper over armature-practice's `scripts/session-preflight.sh` with the globs `m[0-9]*/?*` and `docs/?*` and `node_modules` as the one need; both `--self-test`s in `check`; `ci.yml`'s header, `CLAUDE.md` (the map, CI) and README's Developing.
- **The fresh-workspace run** (`orca worktree create --setup run` from `main` at `8cf9ac3`, after Amos set Command source to "orca.yaml only"): the runner, `.git/worktrees/setup-check/orca/setup-runner.sh`, held the committed line; a `Setup` tab ran it (install 817 ms); the `agent` and `shell` tabs came from `orca.yaml`, `shell` in the checkout; the start check reported nothing missing; `tsc`, the 4 tests and both self-tests passed, the tree clean. `orca worktree rm --run-hooks` removed it (`branchDeleteOutcome: skipped`) and `git branch -d` from the primary checkout deleted `mossglenn/setup-check`.
- **armature-practice GitHub issue #31:** a4l's box ticked with the run's comment; armature-practice's box ticked with a comment that it needs no setup (its `.gitignore` holds only `.DS_Store`, no install, build or CI; its scripts use bash, Python's standard library and `gh`, reading only outside the repo); the issue closed as completed.
- **armature-practice PR #54** (rebase, `bc318a6`), from a worktree of its own, removed once pushed: two facts in `claude/tooling.md` § Orca (Facts, below). The sweep for the retired wording ("merged or never moved") over the eight repos' Markdown found only that file, with `branchDeleteOutcome` as the control.

### Session notes

- Amos asked for this repo's part of GitHub issue #31. The worktree the session started in had no `node_modules`, which was the issue's gap itself, and setup's first real run was there.
- Each self-test was seen to fail on a broken copy in the scratchpad: the primary checkout let through, and the `docs/?*` glob dropped.
- A search of armature-practice's issues for setup problems found none open: GitHub issues #39 and #25 had closed into PRs #40, #43 and #51, and the faults the repos found went to PRs #50 and #53. Two facts reported in #31's comments had no home; PR #54 gave them one. Its overlap: PR #52 merges beside it; PR #45 already conflicts with `main`, on its own.
- The log moved to `.claude/history/` at this close (Amos's choice, option (a)); `CLAUDE.md`'s two lines naming `HISTORY.md` follow in a pull request of their own.

### Facts from 2026-12-23 worth keeping

- **Setting Command source to "orca.yaml only" does not show in `hookSettings`:** armature-a4l's read `mode: auto`, empty `scripts` and `start-immediately` after as before, as Quiver's and armature-ledger's did. Now in `tooling.md` § Orca (armature-practice PR #54).
- **`git branch -d` compares a branch with no upstream against `HEAD`:** a throwaway branch at `main`'s tip was refused from this worktree, still on the pre-rebase `docs/orca-worktree-setup`, and deleted from the primary checkout. Now in `tooling.md` § Orca (PR #54); whether a branch Orca makes has an upstream was not checked.
- **This Mac's Orca still has `branchPrefix: git-username`:** the test workspace's branch came as `mossglenn/setup-check`. `tooling.md` § Orca already says to set it to none; Amos's to change.
- **`gh pr merge --rebase --delete-branch` from the worktree holding the branch** deletes the remote branch and skips the local one; zsh's statuses are `$pipestatus`, not `$PIPESTATUS`, so a bash-style status read prints nothing. Both are in armature-practice PR #52, open.

### Decisions taken

- **Setup is the install alone:** no build (the package exports its source), no port, hub, `.worktreeinclude` or archive hook, and nothing destructive for an allowlist to guard; whether a worktree needs a hub is M2's (GitHub issue #4). In `scripts/worktree-setup.sh`'s header and `CLAUDE.md`'s map.
- **armature-practice needs no setup** unless one of its checks comes to read a gitignored file: the comment on its GitHub issue #31.
- **The log is one file per session from this close:** `.claude/history/README.md`, and the banner on `.claude/HISTORY.md`.
