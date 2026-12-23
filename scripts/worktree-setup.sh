#!/bin/bash
# worktree-setup.sh
# Prepares a fresh Orca worktree of the A4L bridge: installs the dependencies, so that the
# type-check and the tests run in it (CLAUDE.md, Build and test). Called by orca.yaml's
# scripts.setup (orca.dev/docs/model/orca-yaml); a repository file rather than an inline command,
# so that it can be read, reviewed and self-tested like the rest (armature-practice GitHub issue
# #31). Taken from armature-lint's scripts/worktree-setup.sh, less its build.
#
# A new worktree holds only what git tracks (armature-practice's tooling.md, § Orca), and here that
# leaves out one thing a check reads: node_modules/ (.gitignore). There is no build, since the
# package exports its source, so no dist/ either. Nothing else is gitignored that a check reads:
# no env file, no secret, no CodeGraph index. So there is no .worktreeinclude, nothing per
# worktree to name, no port to choose, and no archive step: setup makes nothing outside the
# worktree, and it destroys nothing, so no command here needs an allowlist to guard it.
#
# What it does not give a worktree: a hub. No code calls one yet (CLAUDE.md, Build and test).
# M2's contract job brings this repo's own database and port, and whether a worktree then needs
# a hub of its own, or shares one as armature-lint's do, is decided with it (GitHub issue #4).
#
# It refuses the primary checkout, ~/Dev/armature-a4l: setup is for Orca's worktrees, and in the
# primary checkout a person chooses when to install, from main. Run there by hand, the command
# below is the same.
#
# Usage:
#   bash scripts/worktree-setup.sh              # prepare this worktree: install
#   bash scripts/worktree-setup.sh --self-test  # every case against temporary repositories and a
#                                               # stand-in pnpm; installs nothing
#
# Environment variables:
#   ORCA_WORKTREE_PATH  - the worktree to prepare (Orca sets it for setup; defaults to this
#                         file's own checkout)

set -euo pipefail

# What kind of checkout a directory is: "worktree" for a linked git worktree, which every Orca
# workspace is; "primary" for the repository's main checkout; "none" for anything else.
checkout_kind() {
  local dir=${1-} git_dir common_dir
  git_dir=$(git -C "$dir" rev-parse --path-format=absolute --git-dir 2>/dev/null) || { echo none; return 0; }
  common_dir=$(git -C "$dir" rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || { echo none; return 0; }
  if [ "$git_dir" = "$common_dir" ]; then echo primary; else echo worktree; fi
}

# Install in one worktree, after the guards. Returns non-zero, with the reason on standard error,
# when it refuses or the install fails, so that Orca shows the setup as failed and the
# session-start check finds what is missing.
prepare() {
  local dir=${1-}
  case "$(checkout_kind "$dir")" in
    worktree) ;;
    primary)
      echo "worktree-setup.sh: $dir is the primary checkout, not an Orca worktree; refusing. There, run pnpm install by hand." >&2
      return 1 ;;
    *)
      echo "worktree-setup.sh: $dir is not a git checkout; refusing." >&2
      return 1 ;;
  esac
  # The worktree's own root, and this repository's: a path that is a subdirectory, or another
  # repository's worktree, would install the wrong tree.
  if [ "$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null)" != "$(cd "$dir" && pwd -P)" ] ||
     ! grep -q '"name": "@armature/a4l"' "$dir/package.json" 2>/dev/null; then
    echo "worktree-setup.sh: $dir is not the root of an armature-a4l worktree; refusing." >&2
    return 1
  fi
  # pnpm comes with Node through nvm on this Mac (~/.nvm), so a setup started without the login
  # shell's PATH finds neither; say so rather than fail on "command not found".
  if ! command -v pnpm >/dev/null 2>&1; then
    echo "worktree-setup.sh: no pnpm on PATH (it is installed beside Node, under ~/.nvm on this Mac); run this script again from a terminal where pnpm --version answers." >&2
    return 1
  fi
  echo "worktree-setup.sh: installing in $dir"
  (cd "$dir" && pnpm install --frozen-lockfile)
}

self_test_fails=0
check() {
  local label=$1 got=$2 expected=$3
  if [ "$got" = "$expected" ]; then
    printf '  ok    %-40s %s\n' "$label" "$got"
  else
    printf '  FAIL  %-40s %s, expected %s\n' "$label" "$got" "$expected"
    self_test_fails=$((self_test_fails + 1))
  fi
}

# Runs prepare in a subshell with the given PATH and reports "ok" or "refused", and what the
# stand-in pnpm was asked to do, joined by commas.
attempt() {
  local path=$1 dir=$2 status
  : > "$log"
  if (PATH=$path prepare "$dir") >/dev/null 2>&1; then status=ok; else status=refused; fi
  echo "$status:$(paste -sd, - < "$log")"
}

self_test() {
  local tmp main wt other fake bare
  echo "worktree-setup.sh --self-test"
  tmp=$(mktemp -d)
  main="$tmp/Dev/armature-a4l"
  wt="$tmp/orca/workspaces/armature-a4l/oyster"
  other="$tmp/Dev/other"
  fake="$tmp/bin"
  bare="$tmp/bare"
  log="$tmp/pnpm.log"
  mkdir -p "$main" "$other" "$fake" "$bare"

  git -C "$main" init -q -b main
  printf '{\n  "name": "@armature/a4l"\n}\n' > "$main/package.json"
  mkdir -p "$main/src"
  : > "$main/src/index.ts"
  git -C "$main" add package.json src/index.ts
  git -C "$main" -c user.name=t -c user.email=t@t commit -q -m init
  git -C "$main" worktree add -q -b mossglenn/oyster "$wt"
  # Another Armature package, whose name differs from the bridge's only in its last word.
  git -C "$other" init -q -b main
  printf '{\n  "name": "@armature/lint"\n}\n' > "$other/package.json"
  git -C "$other" add package.json
  git -C "$other" -c user.name=t -c user.email=t@t commit -q -m init
  git -C "$other" worktree add -q -b x "$tmp/orca/workspaces/other/x"
  main=$(cd "$main" && pwd -P); wt=$(cd "$wt" && pwd -P)

  # The stand-in pnpm records each call; FAIL_ON names a subcommand it fails.
  cat > "$fake/pnpm" <<EOF
#!/bin/bash
echo "\$*" >> "$log"
[ "\$1" != "\${FAIL_ON-}" ]
EOF
  chmod +x "$fake/pnpm"
  # A PATH with git and grep but no pnpm, to see the refusal that names it.
  ln -s "$(command -v git)" "$bare/git"
  ln -s "$(command -v grep)" "$bare/grep"

  echo "  what kind of checkout"
  check "the primary checkout" "$(checkout_kind "$main")" primary
  check "an Orca worktree" "$(checkout_kind "$wt")" worktree
  check "not a checkout" "$(checkout_kind "$tmp")" none

  echo "  the guards: nothing is installed"
  check "the primary checkout refused" "$(attempt "$fake:$PATH" "$main")" "refused:"
  check "a subdirectory refused" "$(attempt "$fake:$PATH" "$wt/src")" "refused:"
  check "another repository's worktree refused" "$(attempt "$fake:$PATH" "$tmp/orca/workspaces/other/x")" "refused:"
  check "no directory at all refused" "$(attempt "$fake:$PATH" "$tmp/missing")" "refused:"
  check "no pnpm on PATH refused" "$(attempt "$bare" "$wt")" "refused:"

  echo "  a fresh worktree"
  check "install, from the lockfile" "$(attempt "$fake:$PATH" "$wt")" "ok:install --frozen-lockfile"
  check "a failed install fails setup" "$(FAIL_ON=install attempt "$fake:$PATH" "$wt")" "refused:install --frozen-lockfile"

  git -C "$main" worktree remove --force "$wt" 2>/dev/null || true
  rm -rf "$tmp"
  if [ "$self_test_fails" -ne 0 ]; then
    echo "FAIL  $self_test_fails case(s) wrong"
    exit 1
  fi
  echo "PASS  every case"
}

if [ "${1-}" = "--self-test" ]; then
  self_test
  exit 0
fi
if [ -n "${1-}" ]; then
  echo "worktree-setup.sh: unknown argument $1 (see the usage at the top of this file)" >&2
  exit 2
fi

prepare "${ORCA_WORKTREE_PATH:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
