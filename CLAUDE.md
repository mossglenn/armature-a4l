# armature-a4l

The A4L bridge: it joins a learning design kept in an Armature hub to A4L, the Architecture for AI-Augmented Learning of Georgia Tech's National AI Institute for Adult Learning and Online Education (AI-ALOE), as Goel and Thajchayapong (2026) describe it; not 1EdTech's Access 4 Learning, which shares the abbreviation. The design at a commit goes out as a *manifest* that A4L's analyses join on the identifiers A4L already holds; A4L's aggregate results come back as metrics and findings at the commit the cohort met. It reaches the hub through `@armature/client`, as a client like any other tool. `README.md` says what it is for readers.

## Where this repo's instructions live

- **Shared rules** for every Armature repo: imported at the end of this section, from `armature-practice` (private).
- **Rules for a repo that uses a hub:** imported after them, `armature-practice/claude/modules/hub-client.md`.
- **Issues:** the `github-issues` skill, linked into `.claude/skills/` by `armature-practice/scripts/link-skill.sh`.
- **State and log:** `.claude/SESSION.md` and `.claude/history/`, one file per session (its `README.md`; `.claude/HISTORY.md` is the archive before 2026-12-23), kept as the shared rules' Sessions section says; the close is `armature-practice/claude/update-session.md`.
- **Tooling facts** about this Mac, `git`, `gh`, auto mode and Claude Code: `armature-practice/claude/tooling.md`, read before scripting `git`, `gh` or shell work.
- **If `~/Dev/armature-practice` is missing** on this machine, the imports and the close load nothing and say nothing: say so before any work.
- **This repo's own facts:** the rest of this file. Where it disagrees with the shared rules, this file wins here and the disagreement goes to Amos.

@~/Dev/armature-practice/claude/practice.md
@~/Dev/armature-practice/claude/modules/hub-client.md

## The repo

- `mossglenn/armature-a4l` on GitHub, public, MIT, created 2026-11-22, cloned at `~/Dev/armature-a4l`.
- The bridge's design lives here: `docs/plan.md` is the design and what building decided, moved from Armature's `docs/a4l-bridge-plan.md` on 2026-12-17 (GitHub issue #6), which Armature cuts to a stub with the asks of the hub. §1 the constraints, which hold throughout (data proposes, people decide; Caliper events never turned into records, or the reverse), §4 what is recorded where, §5 the manifest and the stamp, §6 matching runtime identifiers to records, §7 `pull` and `compare`, §8 what A4L receives, §11 privacy, §12 identity and credentials (the bridge writes as the person running it), §13 testing, §14 a pointer to the asks of the hub, kept as Armature's issues, §16 the milestones, each with its *Built* note, and the demo, §17 the questions, each decided (a new one is numbered on from 15), §18 the choices made in building, open to overrule, §19 the sources. Read §1 and the sections a milestone touches before building it.
- Code, tests and records cite `docs/plan.md`'s sections by number: never renumber them. Its banner maps the four sections it held before the move (§1 to §4), which Armature's `HISTORY.md` and the note's banner still cite.
- Read at the start: nothing else.

## Repository map

- `src/manifest.ts`: the manifest's columns, its row type and the CSV writer, with its reasons in the header comment. `src/index.ts`: the package's exports.
- `test/manifest.test.ts`: the manifest's tests, which need no hub.
- `docs/plan.md`: the design and what building decided (The repo, above). `docs/a4l-team-note.md`: the note to the A4L team that opened M0, kept as sent.
- `.github/`: `workflows/ci.yml` (CI) and the issue templates, copies of `armature-practice/templates/`. `SECURITY.md`: the same.
- `.claude/`: `SESSION.md`, `history/` (the log) and `HISTORY.md` (its archive), `settings.json` (the `SessionStart` hook that runs `scripts/session-start.sh`), and the skill's link (Where this repo's instructions live).
- `orca.yaml`, `scripts/worktree-setup.sh`, `scripts/session-start.sh`: an Orca worktree's setup (the install only; no build, ports, database or archive step, and the script's header says why) and the session's start check, a wrapper over `armature-practice/scripts/session-preflight.sh`; each has a `--self-test`, run in CI's `check`. The facts behind them are `armature-practice/claude/tooling.md` § Orca.

## Build and test

- pnpm 10.28.0 (`corepack enable` gives it); Node 22 or later (22 in CI); TypeScript 5.9.3 with NodeNext, so relative imports end in `.js`; Vitest 4.0.8. No linter or formatter is configured: never run Prettier or any other over the files.
- `pnpm install`; `pnpm run typecheck`; `pnpm test`. There is no build: the package exports its source, and nothing generated is committed, so there is no drift check.
- The pin: `@armature/client` and `@armature/types` at Armature `b41f89e` (client revision 2026-11-21). It moves when a milestone needs a newer route. There is no `HUB_REVISION`: no code calls the hub yet.
- Real-hub tests: none yet. M2's `contract` job brings this repo's own database and port, chosen then; never `armature`, `armature_icicle`, Lint's `armature_lint` (port 3198, its workspace hub 3197) or MCP's `armature_mcp_contract` (3199).

## CI

`.github/workflows/ci.yml`, the only workflow, its jobs described in its header: `check` (typecheck, the tests, the two scripts' `--self-test`). The `contract` job comes with `pull` (M2). Its runs on `main`: `gh run list --workflow ci.yml --branch main`.

## Branches and commits

- Branches: `m<n>/<topic>` for a milestone, `docs/<topic>` for documents and instructions.
- Commit scopes: none so far; `feat`, `fix`, `test`, `docs`, `chore` and `ci` are written without one. `docs` takes one scope only, `docs(.claude)`, the session close's commit.

## Documents that follow a change

- `README.md`: its status line when a milestone builds something; Developing when a command changes.
- `docs/plan.md`: §16 a milestone's *Built* note, §17 a decision, §18 a building choice, or a dated note where the design describes it.
- `.github/workflows/ci.yml`'s header when a job changes.
- Nothing in Armature: it keeps a line on what the bridge is and a link, and no status, plan or milestone of it (Armature's PR #312). What the bridge needs of the hub goes to Armature as an issue there (`docs/plan.md` §14).

## Sessions

Nothing added.

## What not to do

- **No learner data, ever:** no event, raw or pseudonymized, no learner identifier, no table with a learner column, and no metric for a group under 10, or under A4L's threshold where stricter (`docs/plan.md` §11; §17 question 9). Nothing per author (ADR-0021), and no metric whose group is one instructor's section unless the cohort is that section by design and the dataset says so (§11).
- **The manifest holds no person, no rationale and no finding, and is never stored in the graph:** it is regenerated from a commit whenever it is wanted (`src/manifest.ts`'s header; the plan's §8; ADR-0056).
- **No A4L credentials in the first version, and never a query of A4L's warehouse:** results come back as tables someone exports from A4L, or through an API if M0 finds one; a later version reading A4L keeps the person's access in the operating system's keychain, never in the graph, a manifest or a stamp (the plan's §12; §17 question 6).
- **Never call A4L's AI tools "agents":** *agent* is a chosen term in `@armature/vocabulary`; they are *AI learning tools* (`docs/plan.md` §17, question 8).
- **Never describe the bridge as Georgia Tech's, AI-ALOE's or 1EdTech's,** or as endorsed by them (`README.md`).
- **Never edit `docs/a4l-team-note.md`'s text:** it is kept as sent; only its banner is annotated. It is public by Amos's choice, made before `practice.md` kept outreach out of public repos, and stays as an exception to that rule.
- **The A4L team's words never enter this repo or its issues,** which are public. What their replies settle about A4L goes into `docs/plan.md` §16, M0, as facts about A4L, and only with their agreement (decided 2026-12-17 at this repo's migration step, `armature-practice`'s `migration/armature-a4l.md`, C1).
