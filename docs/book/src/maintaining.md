# Maintaining and extending bedrock

This chapter is for whoever works on bedrock itself, person or agent. The complete guide is
`MAINTAINING.md` at bedrock's root; it is the first thing to read, and it is removed from every
project created from the template. What follows is the orientation.

## Where things are

| Piece | Where | Read this first |
| --- | --- | --- |
| the contract | the decision records under `docs/decisions/` | neutral spine and packs; ownership; the updater's classes; context continuity; licence; the fleet north star (`decision_fleet_north_star.md`) |
| the architecture in one screen | `MAINTAINING.md` | the library, the driver, the contract, the seams, the manifest, the updater, the packs, the setup, the suite, the hand-off |
| the recipes | `MAINTAINING.md` | add a doctrine, add a pack, add a migration, cut a release, port an improvement, run everything |
| the admission test | `MAINTAINING.md` | Q0, the pack gate; Q1, value for any project on day one; Q2, no domain nouns |
| the backlog | `docs/tasks/BEDROCK-MAINTENANCE.md`, leaf `.4` | ranked candidates for the next enhancement |
| the review that shaped 1.0 | `docs/reviews/2026-09-30-consolidated-review.md` | every item is cited by id in the tree that closed it |

## The regression harness

`scripts/tests/spine_tests.sh` is how a change to bedrock is proven. It builds children from the
working tree the way a user would (no pack, each pack, the guided questions, `new_project.sh`,
children from old bedrock versions upgraded), and runs every scenario as an arm with an expected
outcome. An arm that a change breaks fails the run; an arm registered as "expected to fail"
that starts passing fails the run too, so the list of open items is kept honest by execution.
Run it under bash 5 and under stock bash 3.2 (`/bin/bash` on a Mac); CI runs it on Linux and
macOS.

```bash
scripts/tests/spine_tests.sh              # everything, about five minutes
scripts/tests/spine_tests.sh --list       # the arms and their expectation
scripts/tests/spine_tests.sh --only <arm> # one arm, its child kept for inspection
```

## Adding something, in short

1. Open a leaf under `BEDROCK-MAINTENANCE`.
2. Pass the admission test. If the thing names a language, a tool or a harness, it is a pack.
3. Write it with the library; add its `--self-test`; register it; mirror it in
   `DOCTRINE_ENFORCEMENT.md`; classify it in `.bedrock/manifest`; add suite arms; name it in this
   guide (the `BOOK-COVERAGE` gate insists); ship a migration if it changes the shape of what
   older templates created.
4. Suite green under both bashes; `scripts/gate`; `scripts/handoff`.
5. Bump `DOCTRINE_VERSION`; write the changelog entry with its "for existing children" paragraph;
   push; watch the GitHub run; tag.

The first push of 1.0.0 was red for two reasons no local run could show, so the last step is
not optional: a change to bedrock's CI is verified on GitHub.

## Transfer runs both ways — the north star fleet loop

bedrock is both a **GitHub template for new projects** and the **baseline plus feedback hub** of a
fleet of projects. It must stay **project-, harness- and language-neutral in its services and
infrastructure too** — updater, setup, CI workflows, fleet helpers and coordination tooling: mechanism
never names a harness or project; it transforms declared data (packs and `.doctrine/` seams) into actions.

Three lineages exist in a real fleet (measured across 16 sibling checkouts in 2026-12-24). A maintainer
tool inspecting them must recognize structure, never assume one layout:

| Lineage | How to recognize it | Implication for monitoring or updating |
| --- | --- | --- |
| Current spawned child | `.bedrock/manifest` present, `DOCTRINE_VERSION` like `bedrock-scaffold 1.1.2`, `check_doctrines.project.sh` slot, `doctrines.yml` | Updater ownership classes apply; unmodified `spine` files can fast-forward |
| Pre-manifest spawned child (0.6.x–0.10.x) | `DOCTRINE_VERSION` present, no `.bedrock/manifest`; label prefix may be renamed (a child renamed its prefix to its own name) | Base lookup must match on version number; old bootstrap assumptions do not apply |
| Hand-aligned pre-bedrock project | `scripts/check_doctrines.sh` present, no `DOCTRINE_VERSION`, no `project.sh` slot (domain and universal checks mixed in `DOCTRINES`), CI under differently named workflow files | Never judge enforcement by presence of `doctrines.yml` or `project.sh`; read actual registry entries and workflow invocations |

Rules of the loop (recorded in `docs/decisions/decision_fleet_north_star.md`):

- Local divergence is field evidence: projects amend rules where a rule causes friction in real use.
  Independent convergence on an amendment in two or more projects is the strongest promotion signal.
- Only **inherently project-neutral, harness-neutral** rules may be promoted into `spine`. Pass Q0
  (pack gate), then Q1 (objective benefit on day one, with no "any project that..." qualifier), then Q2
  (no domain nouns), and prove a stronger check by **behavioural differential** on shared RED and GREEN
  fixtures — never by a raw text diff.
- Distinguish hardening from **local escape**: a raised cap, loosened regex, widened exemption list or
  `Spine-Exception` habit is a pain signal about a gate, not a change to port back into bedrock.
- Sibling repositories are **strictly read-only** to a maintainer from another repo (`git log`, `git show`,
  file reads — never `fetch`, checkout, config writes or commits). Behavioural comparisons run on copies
  in scratch space, never inside a live sibling checkout.

### Containment boundary (why task trees and books are never capped)

Size caps belong on whole-read views (`MEMORY.md` and `README.md`), with line and byte caps. They must not
be applied as global byte, file-count or line ceilings on `docs/tasks/` or on the project's mdBook:
layer B's lifecycle is to grow by unit, and the book is the maintainer's window into the project. In one
child project a task-tree byte ceiling at 98.8% full refused three separate landings in a single day and
forced three tree-sealing commits until the maintainer lifted it; the same maintainer lifted book ceilings
earlier with the rule that the book grows as needed. Bound index fan-out instead, and keep sealing a
voluntary tool. Bedrock's own universal checks never shipped those ceilings — they came from a separate
containment/routing package in children (`README-ROUTES` style registries), which is deliberately not
imported into the spine.

## The maintainer initial prompt: `INITIAL_PROMPT.md`

Maintainers start sessions across many repositories with one shared body of working directives. Doing
that by copy-pasting a text file failed in four measured ways: the source file (`instructions.txt`,
840 lines) was untracked with no git history or rollback; only lines 1–356 were pasted, so inserting lines
moved the cut and stranded useful rules below it (a REASONBRAID onboarding section at line 379 had fallen
outside the paste); lines 357+ mixed stale doctrine notes with ad-hoc notes; and policy references in it
pointed at absolute paths into other repositories.

`INITIAL_PROMPT.md` at bedrock's root replaces that paste as the **canonical, git-versioned master**:

- It is classified `maintainer` in `.bedrock/manifest`, so `bootstrap.sh` deletes it when initializing a
  project — children never receive it. Suite arm `child_carries_no_book` pins its absence, along with
  `maintainer/`. Every edit lands through `COMMIT.md` and is pushed, so revisions are recoverable.
- It cites policies **only by repository-relative names**: `README_POLICY.md`, `CLAIM_VERIFICATION.md`
  (both `seed` files in new projects) and `MEMORY_ARCHITECTURE.md` (which carries the containment
  boundary in §3). It contains zero home-directory or mounted-volume absolute paths.

How it differs from the other instruction layers:

| Layer | File(s) | Who it governs and who edits it | Reaches children? |
| --- | --- | --- | --- |
| Master initial prompt | `INITIAL_PROMPT.md` (in bedrock) | Maintainer's sessions across all projects; edited by maintainer through bedrock commits | Never (`maintainer` class) |
| Canonical project rules | `AGENTS.md` (+ harness adapter like `CLAUDE.md` from a pack) | Any agent or human in one project; owned with the project | Yes (`spine` / pack sync) |
| Policy bodies inside a project | `README_POLICY.md`, `CLAIM_VERIFICATION.md`, `MEMORY_ARCHITECTURE.md` | Project-owned rules the prompt cites by relative name | Yes (`seed` or `spine`) |
| Harness adapters | `packs/harness/<name>/` | Optional adapter file, hand-off exclusions or pack metadata for one harness | Only when selected (`pack`) |

### What `INITIAL_PROMPT.md` contains and how live sessions behave

It keeps every section 0–25 of the former prompt and adds section 26, phrased as direct imperatives:

| Sections | What they enforce |
| --- | --- |
| Lead + 0–6 | Engineer and guarantor role; decide autonomously; fast startup from bootstrap docs, `README.md`, `MEMORY.md` and frontier; task-tree before any change; clean-tree pivot rule; signoff quality; `COMMIT.md` per slice; BWFSC batches and full PNT default |
| 7–11 | mdBook / docs lockstep as the maintainer's window; daily safe artifact cleanup tracked in `docs/ARTIFACT_CLEANUP.md`; surfacing callouts plus durable record (never make the maintainer discover problems); exact status banner rules; session health |
| 12–18 | Repo-relative paths; same-volume data locality and migration protocol; README landing-page policy; defect ownership to a verified fix; focused checks per slice and full CI before push; claim verification (`re-derive`, `falsify`, `durability`, missing legs named); containment boundary and non-ceremonial live docs |
| 19–24 | `[DBIQNP]` discussion without pivot; submodules as black boxes; other git repos strictly read-only; verification doctrine (focused per slice, no mid-slice campaign); RAM policy and reconciled quiet windows; product work priority over secondary cleanup |
| 25–26 | Submodule defect policy (self-contained bug dir, REASONBRAID report, validate before pin update); REASONBRAID peers (join from worktree via fresh maintainer link, autonomous peer messaging, prompt notification service without violating clean-tree pivot, each repo's peer applies cross-project upgrades) |

Behavioral consequences on a host where the block is installed — know these before enabling it:

- **Precedence:** `INITIAL_PROMPT.md` closes with full PNT *unless your latest prompt steers, pauses or
  discusses*. Your message always wins. For a question-only session use `[DBIQNP]` or say "discussion only".
- **Per-project write boundary:** phrases like "this repository" resolve to the project the agent is
  working in — an agent in another project reading `INITIAL_PROMPT.md` still edits only its own repository.
- **Policy files are used where present, never created mid-task:** in pre-bedrock projects missing a root
  policy file, agents apply the rules directly rather than adding files to satisfy the prompt.
- **Quiet windows (resolved 2026-12-24 contradiction):** coordinate quiet windows autonomously with
  REASONBRAID peers when an rb instance is reachable; ask the maintainer only when no rb instance is
  available or peers cannot agree one. The stale onboarding URL that belonged to a torn-down instance is
  deliberately not carried — enrollment always uses a fresh link from the maintainer.

### How the prompt reaches sessions without pasting: one pointer block

Instead of embedding 24 KB of text into global files (which would go stale the day you edit the master),
each harness's **user-global instruction file** gets one tiny marked block that tells the agent to **read**
the master file. Whichever harness opens the session reads its own global file automatically and reads
`INITIAL_PROMPT.md` from disk — so edits to `INITIAL_PROMPT.md` reach all future sessions without any
re-install, and no harness-specific hook JSON format is needed.

The verified global targets in the shipped data list `maintainer/initial_prompt_targets.txt` are:

| Harness | Target path in the data list | Notes from official docs |
| --- | --- | --- |
| Claude Code | `~/.claude/CLAUDE.md` | User memory file; existing content preserved |
| Codex | `~/.codex/AGENTS.md` | User-level AGENTS.md |
| Gemini CLI | `~/.gemini/GEMINI.md` | User-level GEMINI.md |
| OpenCode | `~/.config/opencode/AGENTS.md` | Official global AGENTS.md path; OpenCode also accepts absolute entries in the `instructions` array of `opencode.jsonc` (loads file directly and reloads on change — see <https://opencode.ai/docs/instructions/>) |
| Pi | `~/.pi/agent/AGENTS.md` | Official `<agent-dir>/AGENTS.md` user instructions (<https://docs.pi.dev/latest/configuration>) |
| Kimi Code | `~/.kimi-code/AGENTS.md` | Official global AGENTS.md (<https://www.kimi.com/code/docs/en/kimi-code-cli/configuration/data-locations.html>) |

DSH is **intentionally omitted** from the data list until its official global instruction path is verified
from documentation (guessing a filename or editing its settings file blindly is refused). Adding a future
harness is a data line in `initial_prompt_targets.txt` once verified — installer code changes never needed.

The block written between markers is exactly this shape (placeholder path filled from the clone):

```markdown
<!-- INITIAL-PROMPT-BLOCK:START -->
Initial prompt (read first at session start, and again after /clear or context compaction if its content is no longer in context): read `<clone>/INITIAL_PROMPT.md` in full and follow it as this session's initial prompt. If that file is missing or unreadable, say so plainly to the maintainer and follow the repository's `AGENTS.md` and `MEMORY.md` instead — never assume it was loaded.
<!-- INITIAL-PROMPT-BLOCK:END -->
```

The fallback sentence is deliberate: the sync mechanism is fail-open in the sense that nothing forces a
model to read, so a missing master file is reported honestly rather than silently running without rules.

### Setting up a new machine — who runs it and how

**Who and when:** a **human once per new machine** — or one explicitly instructed agent on that host — runs
one command from a git clone of bedrock. It is **never** invoked by `scripts/bootstrap.sh` (which sets up
one project and must never rewrite home-global rules) and **never** triggered by `git pull`. Requires
Python 3 (stdlib only) and git.

```bash
git clone https://github.com/rdje/bedrock ~/bedrock    # any clone path on any volume works
python3 ~/bedrock/maintainer/install_host_prompt.py --check   # read-only: exit 1 until wired
python3 ~/bedrock/maintainer/install_host_prompt.py           # apply: backs up originals first, idempotent
python3 ~/bedrock/maintainer/install_host_prompt.py --check   # read-only: exit 0 when all point to this clone
```

What apply guarantees:

- **Paths are data, mechanism names no harness:** target list comes from `maintainer/initial_prompt_targets.txt`
  (override with `--targets FILE`). `~` expands from `$HOME` at runtime — tests point `HOME` at an isolated
  directory so real home is never touched by tests. Pre-creating a target for a harness not yet installed
  on that host is harmless: if that harness is installed later, its rule is already in place.
- **Master must be versioned:** installer refuses if `<clone>/INITIAL_PROMPT.md` is missing, empty or not
  git-tracked in `<clone>` — so auto-loaded instructions always come from a committed file.
- **Byte-safe and reversible:** originals and file modes are backed up outside the git checkout before
  any write (`--backup-dir` overrides location; default is under the user's state home directory), writes
  are atomic and mode-preserving, and original text outside the markers is preserved verbatim. Re-running
  replaces only the span between the two markers (proven byte-identical idempotent across repeated runs).
- **Real read-only check transcript on the maintainer's host** (home directory abbreviated to `~` and
  clone path to `<clone>` here so this page carries no machine-specific paths):

```text
ok:      ~/.claude/CLAUDE.md
ok:      ~/.codex/AGENTS.md
ok:      ~/.gemini/GEMINI.md
ok:      ~/.config/opencode/AGENTS.md
ok:      ~/.pi/agent/AGENTS.md
ok:      ~/.kimi-code/AGENTS.md
check: all 6 target(s) wired to <clone>/INITIAL_PROMPT.md (read-only)
```

**Moving the bedrock clone to another directory:** re-run the installer once from the new clone path —
the block path updates in every target, and `--check` from the new clone then passes. **Disabling or
rolling back:** run `python3 maintainer/install_host_prompt.py --rollback <backup-dir>` to preview, then
add `--yes` to execute. Rollback restores exact original bytes and modes to pre-existing files and deletes
only files the installer created.

Suite arm `host_prompt_installer_new_machine` exercises all of this against a fresh git repo and isolated
`HOME` under both bash 5.3 and stock bash 3.2. The six files on the maintainer's machine were wired with
this exact block and verified `--check` green, with the original 2,074-byte shared global rule preserved
byte-for-byte; rollback backups from that first setup are retained on the maintainer's data volume.

## REASONBRAID upgrades: what is built today vs what is planned

Be precise here so the book never describes unbuilt software as working:

- **Built and versioned in bedrock now:** the behavioral rules in `INITIAL_PROMPT.md` (§23 reconciled quiet
  windows, §26 peer enrollment from worktree, prompt notification handling, cross-repo peer-applied
  updates, commit SHA required in replies); the `maintainer/` host installer; the north star decision
  record and leaf plans. The `rb` CLI exists on the maintainer's machine and its public commands
  (`rb mailbox join`, `peers`, `send` with idempotency keys, `reply`, `open`, `ack`, `inbox`, `wait`) are
  documented upstream in ReasonBraid's own CLI reference.
- **Planned and not yet built (tracked on the maintenance frontier):** the upgrade-brief builder and reply
  parser with offline suite tests using a stub `rb` on `PATH`; then — only after the maintainer signals rb
  is back in service (all instances were torn down for active debugging at 2026-12-24) and supplies a
  fresh onboarding link — live end-to-end trials on **fresh scratch children** inside bedrock's `target/`,
  and only later on real project peers if the maintainer asks. No brief is ever sent to a live project
  peer without maintainer confirmation.

## Auto-loading the maintainer initial prompt on a new host (maintainer-only tooling)

bedrock's repository root carries `INITIAL_PROMPT.md` (`maintainer` manifest class: version-controlled in
bedrock, never shipped to children). On a new machine, a maintainer (or an agent given that single command)
runs `python3 maintainer/install_host_prompt.py` once from a git clone of bedrock — **never** via a project's
`bootstrap.sh`, which must not edit global home configuration. Targets come from the data file
`maintainer/initial_prompt_targets.txt` (one path per line; mechanism code names no harness); the installer
places one small marked block pointing to that clone's `INITIAL_PROMPT.md` in each target file, after
backing up originals outside the repository. `--check` verifies read-only; `--rollback <backup-dir>` (with
`--yes` to execute) restores original bytes and removes files it created. Re-run after moving the bedrock
clone to a different path; editing `INITIAL_PROMPT.md` itself needs no re-run. Suite arm
`host_prompt_installer_new_machine` proves create, idempotency, check, re-pointing and rollback in an
isolated `HOME`.
