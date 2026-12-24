# North star: bedrock as the neutral baseline and feedback hub of a project fleet

- **Type:** `decision`
- **Date:** `2026-12-24`
- **Status:** `active`
- **Owner / source:** the maintainer (director steering 2026-12-24, recorded verbatim themes below)

## The fact / decision

bedrock is a **GitHub template and living baseline** for a fleet of repositories on one host, not a
one-shot starter. Its goal is one shared set of doctrines, policies and rules — and a shared, mechanical
way of enforcing them — that are beneficial to *every* project. Projects fall into three lineages:

1. pre-bedrock repositories manually brought onto the baseline (they may carry `CHANGES.md` instead of
   `CHANGELOG.md`, no `DOCTRINE_VERSION`, no `.bedrock/manifest`, universal and domain checks together in
   `check_doctrines.sh`, and CI spread across differently named workflows);
2. bedrock-spawned children created before the manifest existed (`0.6.x`–`0.10.x`, `DOCTRINE_VERSION`
   present, no `.bedrock/manifest`);
3. current bedrock-spawned children (`.bedrock/manifest` + `DOCTRINE_VERSION`).

Local divergence is **field evidence, not noise**: projects amend policies when a rule causes friction in
real use. Monitoring both what rules say and **how they are enforced**, across all three lineages, feeds
general improvements back into bedrock. Only doctrines, policies and rules that are **inherently
project-neutral and project-agnostic** (pass Q0 pack gate, Q1 objective value, Q2 neutralizable) may be
promoted into bedrock's `spine` class. Bedrock itself **lives by the same rules it ships**.

## Why

- Measured 2026-12-24 across the 16 sibling repositories beside bedrock: 2 carry `.bedrock/manifest`, 4
  carry `DOCTRINE_VERSION` without a manifest (one, `reasonbraid`, renamed the version label prefix to
  `reasonbraid-scaffold 0.6.1`), 7 run a spine-style `check_doctrines.sh` with no `DOCTRINE_VERSION` and
  no `check_doctrines.project.sh` slot, and 2 have no spine driver. By `git ls-files` (corrected 2026-12-24
  after an earlier miscount listed `specforge` as lacking `CHANGES.md`; it tracks `CHANGES.md`): **7** repos
  track `CHANGES.md` (`linkedspec`, `nexsim`, `pgen`, `pnr`, `rgx`, `rtlsyn`, `specforge`), **7** track
  `CHANGELOG.md`, and **2** (`anvil`, `fsmgen`) have neither — exactly the two that retired and deleted theirs.
  `LIVE_STATUS.md` is tracked in 7 repos and deleted in 0 (the other 9 never tracked it). Status *journals*
  that WERE deleted: `LIVE_ACHIEVEMENT_STATUS.md` in `pgen` (`dac7c25f6`, 2026-07-31) and `fsmgen` (`d0c0e1830`,
  decision `0048`, 2026-08-01) and `ROADMAP_STATUS.md` in `fsmgen` (`3084d8c7b`, decision `0049`). None has a
  plural `doctrines/` or `.doctrines/` directory.
  `doctrine/` (un-dotted) holds containment registries in `fsmgen`, `linkedspec`, `specforge` and
  `semulith`, distinct from bedrock's data-only `.doctrine/` seam directory.
- **Containment ceilings on canonical stores caused real harm.** The size caps on mdBooks and task trees
  that the maintainer had removed were not bedrock's universal gates: they came from the `README-ROUTES` /
  `LIVE-SNAPSHOTS` containment package in children such as `archogen` and `semulith`. `archogen` recorded
  two director rulings lifting them: `decision_book-unbounded` (2026-10-18, *the book is the only
  user-facing surface so no limit on its size*) and `decision_task-trees-unbounded` (2026-12-02, when
  `docs/tasks/` at 809,504 of 819,200 bytes refused three landings in one day and forced three sealing
  commits; the caps had been 20 files, 3,000 lines / 327,680 B per file, 819,200 B total).
- **BEDROCK → project updates are distrusted for concrete, measured reasons.** File overwrites in
  `apply_spine` are guarded, but base lookup by full version-label string fails on renamed prefixes (on a
  scratch clone of `reasonbraid`, `base unresolved`, `0` fast-forwards and `29` sidecars), migrations edit
  project files outside the never-overwrite rule and without rollback on failure, `.bedrock-incoming/`
  backups are gitignored, `MEMORY.md` has a boilerplate-rewrite fallback, the upgrade leaf is marked `done`
  before sidecars are reviewed, and the gate runs with `before` `.doctrine/` configuration.

## How to apply

- **Containment lifecycle boundary:** cap only bounded whole-read views (`MEMORY.md`, `README.md`). Never
  put global byte, file-count or line ceilings on `docs/tasks/` (layer B grows by unit) or on `docs/book/`
  (the maintainer's window into a project). A diff/readability line-width ceiling is a different kind of
  bound and is allowed. Sealing/compaction is a voluntary tool, never a condition for landing a commit.
  Do not import `README-ROUTES` or `LIVE-SNAPSHOTS` collection ceilings into the spine. From the
  containment family, only mechanisms that pass Q1/Q2 (such as deriving a guard's overflow hints from the
  guard's real output) may be considered.
- **Updater guarantee contract to build toward:** run migrations and sync in an isolated trial copy on
  the repository's own volume before touching the real checkout; on any failure leave the real checkout
  byte-identical and clean. Match base commits by version number, never label prefix. Verify before →
  after hashes so no locally modified or project-owned file changes except accepted merges; migrations
  declare their write scope and never delete or rewrite a seam file referenced by non-spine scripts.
  Judge with the AFTER `.doctrine/` configuration active, run the project's declared `check` verb where
  present, and keep sidecar review open in a non-`done` leaf rather than pre-declaring `done`.
- **Fleet monitoring and porting:** a fleet monitor is maintainer-only (`maintainer` manifest class),
  never a child `spine` check (a child has no sibling fleet — fails Q1). It reads sibling repositories
  strictly read-only (no fetch, checkout, commit or config write) and runs behavioural comparisons only on
  scratch copies. It compares verdicts on shared fixtures (the behavioural differential, `.4` item 10),
  never raw file diffs, and distinguishes hardening from local escapes (cap raises, `Spine-Exception`
  rates). Nothing auto-ports: promotion is a reviewed leaf with its own suite arm.
- **Self-application:** bedrock runs the same enforcer per commit as its children (verified: 0
  `Spine-Exception` trailers and 0 `.doctrine/config` cap increases since the 1.0.0 contract epoch). Gaps
  measured on 2026-12-24 are owned in `.4.4.2`: placeholder `LIVE_STATUS.md`, `DEV_NOTES.md` silence and
  `LESSON-PROMOTION` passing at zero lessons, and CI's hand-kept five-script `--self-test` list.
- **Upgrade propagation through ReasonBraid (rb) peers (maintainer steering 2026-12-24):** instead of
  bedrock (or its agent) writing into sibling repositories — forbidden by cross-repo write boundaries —
  bedrock's peer agent sends a pinned, structured **upgrade brief** over a running rb instance to each
  project's **own peer agent**, and **that peer applies doctrine/policy/rule changes inside its own
  repository** under its own gates, `COMMIT.md` and tests. Each peer knows its local policy amendments and
  their reasons, so peer-applied upgrades adapt or push back intelligently rather than clobbering local
  doctrine fixes. Protocol invariants: (a) brief pins bedrock tag and full commit SHA, expected `from`
  version and migration scopes — never floating `HEAD`; (b) a peer applies **only at a handoff-ready point**
  (clean tree, current leaf committed — an incoming rb message never causes a mid-leaf pivot); (c) replies
  go via `rb mailbox reply` with a structured outcome (`applied` / `partial` / `refused` / `blocked`),
  before→after versions, commit SHA, sidecar dispositions and measured doctrine-friction reports (no
  `applied` without a commit SHA and gate result); (d) transport uses only rb's **documented public CLI**
  (`rb mailbox join`, `peers`, `send` with idempotency keys, `reply`, `open`/`ack`, `inbox`/`wait` and the
  harness wake adapters — never rb source internals or REST paths); (e) each role's `.reasonbraid-cli/`
  state stays inside that worktree and ignored; (f) rb is **not** running today (all instances torn down,
  rb in active debug at 2026-12-24; `http://127.0.0.1:4310/` returned `http_code=000`). The maintainer will
  signal when rb is ready for service and **provide a fresh onboarding link** at enrollment time — never
  hardcode a stale `tenant_id` link. First end-to-end trials run against fresh scratch children we create
  inside bedrock's `target/`, never against live sibling repositories unless the maintainer asks.
- **Session instructions (refined by maintainer ruling 2026-12-24):** the first-prompt text itself holds
  **no project-specific or absolute paths to doctrines, policies or rules** — it names policy `.md` files
  by repository-relative names only, which works because bedrock **ships those reference files inside
  every new project**: `README_POLICY.md` and `CLAIM_VERIFICATION.md` (`seed` class, project-owned;
  `CLAIM_VERIFICATION.md` added in 1.1.4 and required by `MEMORY-ARCH`) and `MEMORY_ARCHITECTURE.md` (carries
  the containment lifecycle boundary in §3, so no external containment file is referenced). Universal
  project rules also belong in `AGENTS.md` / `COMMIT.md` (or adapter files pointing at `AGENTS.md` via
  harness packs); machine-specific facts (RAM size of one Mac, REASONBRAID behavioral coordination
  rules) stay out of template `AGENTS.md`. Where a master prompt file lives **outside** projects (so the
  maintainer can edit one file between sessions without touching 16 repositories), delivery must be
  **harness-neutral**: sessions on this host run under Codex, Claude, DSH, Pi, OpenCode or Kimi
  interchangeably (maintainer correction 2026-12-24 — never design for whichever harness happens to host
  the current session). The mechanism is **one identical short instruction block in every harness's
  user-global instruction file** (auto-loaded at every session start by that harness): *"At session start
  (and after `/clear` or compaction if these rules are no longer in context), Read `<path to the one
  master prompt>` and follow it."* Delivery infrastructure must itself **know no harness names**:
  a **generic text-block syncer** takes a caller-supplied data file listing target instruction-file
  paths and keeps that identical block in each, preserving existing content — adding a harness is a
  data line, never a code edit. (On this machine
  `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md` and `~/.gemini/GEMINI.md` already exist, byte-identical,
  holding the 2026-11-18 generated-artifacts rule). Global-file paths for Pi, DSH and OpenCode (and their
  `AGENTS.md` behaviour) must be **verified from each harness's current official documentation** before
  any file is written — never guessed. Per-harness `SessionStart` hooks are only optional per-harness
  adapters under `packs/harness/` (Q0 pack gate), never the primary mechanism. Writing to `instructions.txt`
  or any `~/.` global file is outside bedrock and done only with the maintainer's explicit go-ahead and
  backups.
