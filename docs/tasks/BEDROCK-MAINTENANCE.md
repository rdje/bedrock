# BEDROCK-MAINTENANCE: keep the discipline spine SOTA, neutral, and self-enforcing

## Metadata

- Tree ID: `BEDROCK-MAINTENANCE`
- Status: `active`
- Roadmap lane: maintain & evolve the spine (this IS bedrock's own roadmap; `ROADMAP.md` is
  the consumer placeholder — see `MAINTAINING.md`)
- Created: `2026-07-24`
- Owner: repo-local workflow

## Goal

Keep bedrock the best-available project-neutral discipline spine: transfer the **general**
improvements that land in PGEN (`../pgen`), keep every spine
file project-agnostic, and keep the whole thing self-enforcing (`make gate` green on a fresh
clone). See `MAINTAINING.md` for provenance, the neutral/specific boundary, and the transfer
process.

## Non-Goals

- Porting PGEN-specific content (grammars, parsers, domain gates) — those stay in PGEN.
- Turning bedrock into a framework/library — it is a *starting structure*, not a dependency.

## Task Tree

- ID: `BEDROCK-MAINTENANCE`
  Status: `active`
  Goal: SOTA neutral self-enforcing spine
  Children: `.1`, `.2`, `.3`, `.4`

- ID: `BEDROCK-MAINTENANCE.1`
  Status: `done`
  Goal: initial extraction of the spine from PGEN (memory arch, task-trees, commit workflow,
  doctrine enforcer + universal checks + project slot, tools-first, derived knowledge map,
  mdBook skeleton, Rust workspace, CI, bootstrap + update_scaffold).
  Acceptance: the enforcer runs green on the fresh clone; manifest valid; hooks work.
  Verification: `scripts/check_doctrines.sh` → all checks ✅; `cargo metadata` valid;
  `commit-msg` hook rejects blank / accepts id-shaped subjects; KM generates deterministically.
  Commit: the genesis commit — bedrock spine extraction (see `git log`)

- ID: `BEDROCK-MAINTENANCE.2`
  Status: `active`
  Goal: the standing PGEN→bedrock transfer loop + the improvement backlog below.
  Acceptance: each transferred improvement is neutralized, landed under its own leaf, added
  to `update_scaffold.sh` NEUTRAL if re-syncable, and `DOCTRINE_VERSION` bumped.
  Verification: `.2.1` done (see below)
  Commit: see `.2.1`

- ID: `BEDROCK-MAINTENANCE.2.1`
  Status: `done`
  Goal: adopt the README Stability Policy **and** close the layer-A size-cap bypass the spine
  was itself shipping. Transferred from the reference deployment by direct maintainer order.

  **Why this is one leaf and not two.** The upstream work adopted a README growth guard and,
  in doing so, measured *why* a growth guard needs two caps. The evidence came from the
  spine's own layer-A check: the reference deployment's `MEMORY.md` sat at **60 lines —
  PASSING, exactly at its line cap — and 138,403 bytes** (2,306 bytes per line; one line of
  18,816 bytes). A file the standard calls a *"bounded resume pointer"* was a 138 KB document
  with a green guard.

  ⛔ **And the defect was HERE, in the spine, not only downstream.** `MEMORY_ARCHITECTURE.md`
  §9's reference check prescribed a LINE-only cap, so **every project adopting bedrock
  inherits a bound that does not bind.** Shipping the README policy while leaving that in
  place would have published the *rule* and kept the *counter-example*.

  Measured in this repository before the change:
  - `scripts/check_memory_architecture.sh:14` — `lines=$(wc -l < MEMORY.md)`, cap **120**, no
    byte bound at all (looser even than the deployment that failed).
  - `MEMORY_ARCHITECTURE.md:129/249/315` — §6 rule, §9 reference script and §9.1 knob list all
    line-only.
  - no README size guard of any kind; `README_POLICY.md` absent.

  **Neutralization** (per MAINTAINING.md step 3): the policy text was already project-neutral
  and is copied verbatim. The guard names no domain noun and no upstream project; its routing
  hint points at this spine's own generic homes (`docs/`, `CHANGELOG.md`, `ROADMAP.md`,
  `docs/decisions/`, `docs/tasks/`). The measured evidence is cited as *"a real project
  running this spine"* — the number is what carries the argument, not whose file it was.

  **Cap choice differs from the upstream deployment ON PURPOSE.** Upstream chose caps fitted
  to its own trimmed files. bedrock is a **template**: its caps ship to a consumer whose README
  is not this one. So the README caps default to the policy's own published example
  (**300 lines / 16384 bytes**), generous enough not to false-fail a new project on day one,
  with the policy telling the consumer to tighten them after their own review-and-trim. Both
  are env-overridable. ⛔ The layer-A cap is *tightened* rather than loosened — 120 → **50
  lines** — because the standard itself says *"≤ ~50 lines"* in §6 and in the pointer template,
  so 120 was more than twice as loose as the rule it policed. Byte cap **7168** ≈ 143 B/line at
  50 lines: the shape of a real pointer file, so the two caps bind on the same document rather
  than one shadowing the other. This repo's own layer A measures 30 lines / 1,654 bytes, so it
  has ample headroom under both.

  Acceptance: the new guard REJECTS an over-cap fixture and PASSES this repo's files; the
  retired layer-A guard PASSES a file the new one rejects (proving the change was necessary,
  not cosmetic); `make gate` green; both new files in the `update_scaffold.sh` NEUTRAL
  allow-list; `DOCTRINE_VERSION` bumped; `CHANGELOG.md` noted.
  Verification: see the Verification Log entry for `.2.1`.
  Commit: see the Commit Log entry for `.2.1`.

  ⭐ **REVERSE-FLOW FINDING — the spine is AHEAD of the reference deployment on one check, and
  the documented flow does not anticipate this direction.** MAINTAINING.md states the flow as
  *"PGEN → (generalize) → bedrock"*. But this repo's layer-C check
  (`scripts/check_memory_architecture.sh:23-29`) already **reconciles every decision record
  against `INDEX.md`**, one record at a time — while the upstream deployment asserts only that
  the index has *more than zero* rows. Upstream measured **135 records / 133 index rows** with
  its doctrine green: two records invisible to their own index. ⇒ the fix upstream needs is
  already implemented here. **Reported back rather than silently duplicated.** ⚠️ Honest bound:
  this check is one-directional — it catches a record with no row, not a row with no record.

- ID: `BEDROCK-MAINTENANCE.2.2`
  Status: `done`
  Goal: port `WAIVER-ROUTING` — the highest-value doctrine that passes the neutrality bar
  unchanged — and write that bar down as an explicit admission test for every future port.

  **Why this one, chosen by measurement rather than taste.** The reference deployment enforces
  **15** doctrines; this spine had **4**. Classifying all 15 by domain-dependence *of the logic*
  (comments stripped, since comments legitimately cite the originating evidence):

  | verdict | doctrines |
  |---|---|
  | ⭐⭐ neutral as-is (0 domain nouns in logic) | `MEMORY-ARCH` ✅here · `KNOWLEDGE-MAP` ✅here · **`WAIVER-ROUTING` ← this leaf** |
  | ⭐ portable with 2–4 edits | `ROUTING-EVIDENCE` (3) · `DESTRUCTIVE-TARGET-GUARD` (4) · `GATE-REACHABILITY` (4) · `README-STABILITY` ✅`.2.1` |
  | ⛔ domain-bound by construction | source-of-truth / self-hosting / oracle-anchor / version-currency / flow-integrity checks, plus `TASK-ACCEPTANCE` (10) and `DESIGN-PRIOR-ART` (7) |

  ⚠️ **The first cut of that instrument was WRONG and was thrown away, not tuned.** Counting
  domain nouns across the whole file scored `README-STABILITY` as domain-bound — a doctrine
  already ported cleanly here — because its *routing-hint prose* names domain homes. Comments
  were being read as logic. Re-measured on non-comment lines only, the ranking matched
  independent judgement. ⚠️ Remaining honest bound: strings and heredocs still count as logic,
  so the number ranks candidates; it does not rule.

  ⛔ **`TASK-ACCEPTANCE` is the single highest-value discipline upstream and is deliberately NOT
  ported**: its evidence-signature families name that project's own tools, so a neutral version
  needs a project-declared token list — a design, not a copy. Recorded in the backlog rather
  than half-ported.

  ⭐⭐ **The port FIXED a defect instead of inheriting one.** The origin's version contains
  `printf '%s\n' "$added" | grep -qE "$RE" || continue`. Under `pipefail`, `grep -q` exits at the
  first match, the producer takes SIGPIPE (141), and 141 becomes the pipeline status — so the
  `|| continue` **skips the file** and an unrouted waiver passes silently. It **fails OPEN**,
  the worst direction. Both sites here are written to a file instead. ⚠️ The threshold is NOT a
  flat 64 KiB: measured **65,606 B → PIPESTATUS=(0 0)** but **131,139 B → (141 0)**, i.e. pipe
  capacity plus the consumer's read-ahead. The first CTRL fixture was built on the flat-64 KiB
  assumption and **failed to reproduce** — the probe caught the over-claim, not review.

  Acceptance: 0 domain nouns in the ported logic AND 0 project references anywhere in the file;
  registered in the driver + mirrored; probes RED/GREEN/CONTROL green; `make gate` green; in the
  `update_scaffold.sh` NEUTRAL allow-list; `DOCTRINE_VERSION` bumped.
  Verification: see the Verification Log entry for `.2.2`.
  Commit: see the Commit Log entry for `.2.2`.

  🔜 **Owed back upstream**: the fail-open fix (that project tracks it, latent, as its own leaf).

- ID: `BEDROCK-MAINTENANCE.2.3`
  Status: `done`
  Goal: put the **applicability** question ahead of the **neutralizability** question in the
  admission test, and re-rank the port backlog by benefit rather than by cost.

  **Maintainer directive, 2026-07-30, verbatim:** *"The thing you need to ask yourself before
  porting to bedrock is, is this PGEN specific or project neutral. Is this thing I want to port
  can benefit any present and any future projects objectively."*

  ⛔ **What `.2.2` got wrong.** It wrote the bar down as a *mechanical* test — count domain nouns
  in the logic, require 0 — and ranked the backlog by how cheap each port would be. That measures
  whether a check **can** be neutralized. The prior question is whether it **should** be: does it
  objectively benefit any present and any future project? A check can score 0 domain nouns and
  still encode a workflow only one project needs — **neutral vocabulary, project-shaped
  substance** — and a noun-count waves it straight through.

  ⭐ **The re-ranking is not cosmetic; it changed a verdict, measured.**
  `DESTRUCTIVE-TARGET-GUARD` was ranked a cheap win at 4 domain sites. Its logic hardcodes a
  `Makefile` path and extracts a `clean:` recipe ⇒ what it actually offers is *"benefits any
  project **that builds with make and has a clean target**"*. That is a **conditional**, so it
  fails Q1 and is now **rejected as-is** — the principle is universal, that implementation is not.
  Conversely `ROUTING-EVIDENCE` measures **0** build-system references and presumes only the
  task-tree system this template ships ⇒ it passes Q1 outright and moves to the top.

  ✅ **Retroactive audit of everything already ported — all four PASS Q1**, each stated with no
  project nouns and each presuming only what bedrock itself ships:
  README stability (a landing page becoming a changelog) · layer-A both caps (a "bounded pointer"
  growing unbounded while green) · layer-C reconcile (a record its own index cannot see) ·
  `WAIVER-ROUTING` (an author's report of a gate's blind spot left inert). Nothing to retract.

  ⚠️ No `DOCTRINE_VERSION` bump: `MAINTAINING.md` and this tree are maintainer-only files, not in
  the `update_scaffold.sh` NEUTRAL allow-list, so no re-syncable spine file changed. Stated rather
  than bumped reflexively.
  Verification: see the Verification Log entry for `.2.3`.
  Commit: see the Commit Log entry for `.2.3`.

- ID: `BEDROCK-MAINTENANCE.2.4`
  Status: `done`
  Goal: port the **universal core** of the acceptance-evidence discipline — the highest-value
  doctrine outstanding — after `.2.3` established that the question is *"does this objectively
  benefit any project?"* rather than *"can the nouns be stripped?"*

  **Maintainer's question, verbatim:** *"is there anything there that can benefit any projects
  after stripping out any [project] specificities? Genuine question. If not, then drop it."*

  **Answered by decomposing it rather than by judgement.** There is a substantial universal core:

  | part | verdict |
  |---|---|
  | the checklist itself — ROOT CAUSE / ADDRESSED / NO REGRESSION present **and ticked** | ⭐ universal, zero project nouns |
  | **box-scoped** evidence — the signature must sit in *that box's own bullet* | ⭐⭐ universal, and it is the **soundness** property |
  | default evidence signatures | ⭐ universal *for this template*: standard Rust/Cargo/clippy/test output (this scaffold ships `Cargo.toml`, `rust-toolchain.toml`, `crates/`) + build-flow forensics available in ANY project (`git log -S`, `shellcheck`, `bash -n`, `make -n`, `ENOSPC`…) |
  | the originating project's ~14 tool tokens | ⛔ must not cross — replaced by a **project-declared seam** |
  | the code-change path globs | ⛔ must not cross — seam, with a Rust-workspace default |

  ⇒ the earlier call (*"needs a design, not a copy"*) was right that it is not a copy, and
  **understated** how much is portable. `.doctrine/code_paths.txt` and
  `.doctrine/evidence_tokens.txt` are the seams; both optional, both defaulted.

  ⭐⭐ **The seam is proven load-bearing, not decorative**: `CTRL-4` shows a leaf evidenced ONLY
  by a project-declared token PASSING, and `CTRL-4b` shows the byte-identical leaf FAILING in a
  repo without the declaration. Neutrality that cannot be demonstrated is a claim.

  ⛔ **A PORTABILITY DEFECT WAS FOUND BY THE PROBES, and it would have been invisible in review.**
  The box extractor used `IGNORECASE=1` — a **gawk extension**. BSD awk (the default on several
  platforms) *silently ignores* it, so `root.?cause` never matched `ROOT CAUSE` and **every leaf
  was reported as having no checklist at all**. Rewritten with POSIX `tolower()`. A template must
  run on whatever `awk` the consumer has; this is exactly the class of bug a spine must not ship.

  ⭐⭐⭐ **THE DOCTRINE BLOCKED ITS OWN COMMIT, TWICE, AND BOTH REFUSALS WERE CORRECT.**
  1. **The port was incomplete and the check said so.** It demanded a checklist shape
     `docs/tasks/TEMPLATE.md` never taught — **0** checklist boxes in the template — so a consumer
     would have hit the same wall on their first code change. Fixed by shipping the checklist in
     the template (which is in the NEUTRAL allow-list, so consumers re-sync it).
  2. **The default signature set was too narrow, measured against a real corpus of one — this
     leaf.** The boxes cited `awk version 20200816`, `probes: 3 pass / 6 fail` and `exit=0`: all
     genuinely tool-emitted, none matched. That is precisely the *"a signature family that does not
     fit the real corpus is a gate that teaches authors to waive it"* failure. Generic result
     shapes (`exit=N`, `rc=N`, `N pass / N fail`, version banners) were added **because they are
     what tools print**, not to make the gate easier — and the probes were re-run to prove the
     widening did **not** make it vacuous: `RED-3`, `CTRL-1`, `CTRL-2` and `CTRL-4b` all still
     REJECT (9/0).
  3. ⚠️ **And the third refusal was the check being WRONG — a false positive, stated as such.**
     It treated `docs/tasks/TEMPLATE.md` as a leaf; a template's boxes are *deliberately*
     unticked, so every commit touching the blank form would have been blocked. Excluded (the
     layer-C check in this repo already excludes `INDEX`/`TEMPLATE` — the precedent was one file
     away), and pinned by `CTRL-5`.
  ⇒ Two correct refusals and one false positive, all found by *using* the doctrine on itself
  rather than reviewing it. ⛔ Worth stating plainly rather than presenting three self-blocks as
  three successes: a gate that is only ever exercised on friendly input has not been tested.

  ⭐ The seam is also dogfooded: this repository declares its own probe-driver and driver summary
  lines in `.doctrine/evidence_tokens.txt`, so the template ships a worked example rather than an
  empty extension point.

  ⚠️ **Known overlap, recorded rather than resolved**: `TASK-TREE-OWNERSHIP` already requires a
  staged code change to have an owning leaf, which is `TASK-ACCEPTANCE`'s first leg. The new check
  is strictly stronger, so the older one may be redundant — but removing an existing green check
  is its own decision with its own failure modes, and is not made in passing here.

  Acceptance: 0 domain nouns in logic and 0 foreign tool tokens anywhere; RED/GREEN/CONTROL probes
  green incl. both leakage arms and both seam arms; `make gate` green; in the NEUTRAL allow-list;
  `DOCTRINE_VERSION` bumped.
  Verification: see the Verification Log entry for `.2.4`.
  Commit: see the Commit Log entry for `.2.4`.

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — the box extractor silently matched nothing on this
    platform: `awk --version` → `awk version 20200816` (BSD awk), which ignores the gawk-only
    `IGNORECASE`, so `root.?cause` never matched `ROOT CAUSE` and the probe run reported
    `has no 'ROOT CAUSE' box` for every leaf (9 probes, 6 failing identically).
  - [x] **ADDRESSED (verified)** — rewritten with POSIX `tolower()`; before → after on the same
    fixtures: `probes: 3 pass / 6 fail` → `probes: 9 pass / 0 fail`, `exit=0`.
  - [x] **NO REGRESSION** — `bash -n` clean on all edited scripts; the full driver re-run reports
    all doctrines green (8 checks) with `git ls-files` confirming the two new files staged; the
    neutrality counts stayed at 0 domain nouns / 0 foreign tool tokens.
  - [x] **FIX** — replace the gawk extension with `tolower()`, and ship the checklist shape in
    `docs/tasks/TEMPLATE.md` so the doctrine enforces a form the template actually teaches.
  - [x] **LOCKSTEP** — `DOCTRINE_ENFORCEMENT.md` registry mirror, `.doctrine/README.md`,
    `update_scaffold.sh` NEUTRAL allow-list, `CHANGELOG.md`, `MEMORY.md`, `DOCTRINE_VERSION`.

- ID: `BEDROCK-MAINTENANCE.2.5`
  Status: `done`
  Goal: the **day-one batch** of the 2026-09 upstream transfer — the rules a freshly generated
  project needs before its first commit and its first handoff, ported while the maintainer is
  about to create the first project from this template. Three items, each admitted by **Q1**
  (objective benefit to any project) before **Q2** (neutralizable), per `.2.3`:

  | item | Q1 | Q2 | what landed |
  |---|---|---|---|
  | **NO AGENT TRAILERS** (upstream maintainer ruling 2026-08-22) | ⭐ any project: a rule a harness overrides by default is not a rule unless a hook holds it | 0 nouns | `COMMIT.md` pre-commit safety rule rewritten (it had said the OPPOSITE — *"end commit messages with the project's co-authorship trailer"* — so every generated project inherited the wrong default); `.githooks/commit-msg` refuses the known agent/tool attribution shapes and leaves a human co-author's `Co-Authored-By:` alone |
  | **handoff background-job census** (upstream standing rule 2026-08-30) | ⭐ any project: a job that outlives its session rewrites tracked files under the next one | 0 nouns (one message word generalized) | `scripts/check_no_background_jobs.sh` — pattern-free (`lsof` over this uid: an open handle under the repo, or a command line naming the checkout); deliberately NOT a doctrine, a handoff check named in `CLAUDE.md` |
  | **LIVE-DOC-CURRENCY**, the principle (upstream `LIVE-MEANS-LIVE.4a`, 2026-07-31) | ⭐ any project: a hand-kept `Last updated:` is right the day it is typed and false the day after; git carries it | 0 nouns | the field deleted from `docs/tasks/TEMPLATE.md` and this tree; `scripts/check_live_doc_currency.sh` (structural, over `git ls-files '*.md'`, `--self-test` 3 arms) registered as doctrine #7; the upstream instrument that scores distinct dates per surface against a declared charter needs a per-project charter — backlog |

  ⏸ **PAUSED HERE by the maintainer** (2026-09-04, *"pause BEDROCK as soon as you can … I do not
  want you to work on both projects at the same time"*). Part 2 of the same transfer is queued as
  `.2.6`, read and classified but NOT written: `LESSON-PROMOTION` (Q1 ⭐; needs `DEV_NOTES.md`'s
  heading shape and a decline token), `ROUTING-EVIDENCE` (frontier #1, Q1 ⭐), `GAP-CLAIM-CENSUS`
  (Q1 ⭐; 8-arm self-test; fixtures must be re-worded, not just the comments), a fresh minimal
  `TABLE-ARITY-RATCHET` (Q1 ⭐; the upstream self-test is bound to a shipped contract file, so it is
  a rewrite, not a copy), and backlog notes for `BASELINE-IDENTITY` / `IDENTITY-CARRIER-CURRENCY`
  (principle universal, inputs project-bound) and `SCRATCH-SLOT-HEADER`.

  Acceptance: 0 domain nouns in every ported logic path; hook arms observed both ways; the new
  check's self-test observed; `make gate` green with the doctrine registered; both new scripts in
  the NEUTRAL allow-list; `DOCTRINE_VERSION` bumped.
  Verification: see the Verification Log entry for `.2.5`.
  Commit: see the Commit Log entry for `.2.5`.

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — the template carried the inverse of the trailer ruling at
    `COMMIT.md` *Pre-commit safety rules* (`grep -n 'co-authorship trailer' COMMIT.md` → 1 hit, the
    line now replaced), a hand-kept currency field in two tracked files (`grep -rn 'Last updated'
    --include='*.md' .` → 2 hits: `docs/tasks/TEMPLATE.md`, this tree), and no handoff census at
    all (`ls scripts/` → 10 scripts, none a census). Each is a rule the originating project holds
    mechanically and this template did not; `probes: 3 pass / 0 fail` on the three gaps.
  - [x] **ADDRESSED (verified)** — `bash .githooks/commit-msg <msg>`: agent `Co-Authored-By` →
    `rc=1`; human `Co-Authored-By: Jane Doe <jane@example.org>` → `rc=0`; `🤖 Generated with …` →
    `rc=1`. `bash scripts/check_live_doc_currency.sh --self-test` → `LIVE-DOC-CURRENCY --self-test:
    3/3 arms`, `rc=0`; the ordinary run → `ok (26 tracked .md files, none self-reports a currency
    date)`. `bash scripts/check_no_background_jobs.sh` → `handoff: OK — no project-owned background
    job is running`, `rc=0`. `grep -ci 'pgen\|grammar\|parser\|probe\|corpus'
    scripts/check_no_background_jobs.sh scripts/check_live_doc_currency.sh` → 0 / 0.
  - [x] **NO REGRESSION** — `bash scripts/check_doctrines.sh` → `=== doctrine enforcement (9
    checks) ===` … `=== all doctrines green ===`, `rc=0` (was 8 checks; `LIVE-DOC-CURRENCY` added,
    every prior check still ✅). `make gate` is that command.

- ID: `BEDROCK-MAINTENANCE.2.6`
  Status: `done`
  Goal: part 2 of the 2026-09 upstream transfer, resumed after the maintainer's pause — the four
  evidence / ratchet doctrines classified in `.2.5`, each admitted by **Q1** before **Q2**:

  | doctrine | Q1 | Q2 | what landed |
  |---|---|---|---|
  | `LESSON-PROMOTION` | ⭐ any project with a notes file and a retrievable layer: a lesson written down but unreachable by question is the measured failure (1 592 upstream) | 0 nouns; `DEV_NOTES.md` heading shape (dated `##`), promotion = `docs/knowledge/` or a decisions record gaining `answers:`, decline token in the leaf | `scripts/check_lesson_promotion.sh` — pure verdict + 9 controls at import |
  | `ROUTING-EVIDENCE` | ⭐ presumes only the task-tree system this template ships (frontier item 1 since `.2.3`) | 0 nouns; messages say component / family | `scripts/check_routing_evidence.sh` — semantic route-out predicate, 5-arm `--self-test` pinning the founding phrasing and the intra-tree / routed-in negatives |
  | `GAP-CLAIM-CENSUS` | ⭐ any project whose leaves make "nothing checks X" claims — a universally quantified sentence over the tree | 0 nouns in logic; the 10 self-test fixtures re-worded (the founding active and passive sentences keep their SHAPE) | `scripts/check_gap_claims.sh` — staged-diff-scoped, section-scoped discharge, `--all` advisory backlog, 10-arm `--self-test` |
  | `TABLE-ARITY-RATCHET` | ⭐ any project with markdown tables: GFM drops extra cells and pads missing ones silently | a REWRITE, not a copy — the upstream self-test is bound to a shipped contract file | `scripts/check_table_arity.sh` — per-file ratchet against HEAD, code spans and escaped pipes respected, 8-arm `--self-test` |

  ⛔ **Two defects found by the ports' own controls, both invisible in review.** (1) The table-arity
  detector was written as `python3 - <<'PY'` and read its markdown from stdin — which the heredoc
  had already consumed — so every RED arm reported 0 and only the GREEN arms "passed"; caught
  because the self-test has RED arms, rewritten as `python3 -c "$PY_SRC"`. (2) A lesson-promotion
  control used `grep -c … | grep -qx 0` under `pipefail`: `grep -c` prints `0` and exits 1, so the
  pipeline failed while the predicate was right; rewritten to capture the count. ⇒ Both are the
  class a template must not ship: a green gate that judges nothing.

  Census of the reserved and domain vocabulary in the four scripts: `grep -ciE 'grammar|parser|ebnf|systemverilog|corpus|regex|pgen' scripts/check_lesson_promotion.sh scripts/check_routing_evidence.sh scripts/check_gap_claims.sh scripts/check_table_arity.sh` → 0 / 0 / 0 / 0 **as corrected by `BEDROCK-MAINTENANCE-0009`**: at `-0008` the same census read 0 / 0 / **1** / 0 — one occurrence of a domain word on a comment continuation line (`# grammar and cannot mis-parse one.`) escaped a re-wording keyed on the one-line phrase, and the leaf published the 0 before re-running the census on the final bytes. ⛔ A census is quoted from its last run on the bytes being committed, not from the run before the last edit. Backlog census for the new claim doctrine on this tree: `bash scripts/check_gap_claims.sh --all` → 1 claim line across 1 file, 0 unbacked. Table backlog: `bash scripts/check_table_arity.sh --all` → 0 defective rows.

  promotion: declined (the lessons of this batch ARE the four doctrine texts and their controls; the notes entry names them and the enforcer carries them)

  Backlog notes (principles admitted by Q1, implementations NOT ported — each needs project-bound
  inputs): `BASELINE-IDENTITY` (a tracked baseline that holds a value derived from the tree says
  WHICH tree — it re-hashes its declared inputs on every run; upstream 1 148 lines bound to that
  project's contracts and build products), `IDENTITY-CARRIER-CURRENCY` (an artifact that tells its
  reader to re-hash its inputs IS re-hashed by a gate over a derived population), `SCRATCH-SLOT-HEADER`
  (a scratch directory carries a header naming its producer and its leaf), the full `LIVE-DOC-CURRENCY`
  instrument (distinct dates per live surface against a declared charter). `GATE-REACHABILITY` stays
  frontier item 2 as a principle. `DESTRUCTIVE-TARGET-GUARD` stays rejected as-is (`.2.3`).

  Acceptance: 0 domain nouns in every ported logic path; every self-test observed green with its
  RED arms; `make gate` green with the four doctrines registered (13 checks); all four scripts in
  the NEUTRAL allow-list; `DOCTRINE_VERSION` bumped.
  Verification: see the Verification Log entry for `.2.6`.
  Commit: see the Commit Log entry for `.2.6`.

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — four universal doctrines hardened upstream after the port
    (`.2.5`'s classification) and absent here: `grep -c '^  "' scripts/check_doctrines.sh` → 7
    registered before this leaf, 11 after; the two implementation defects above were located by the
    scripts' own RED arms (`TABLE-ARITY self-test: MISS … want=1 got=0` ×3, then `rc=0`;
    `lesson-promotion: CONTROL MISSED: an undated heading matched`, then `rc=0`).
  - [x] **ADDRESSED (verified)** — `bash scripts/check_lesson_promotion.sh --self-test` →
    `LESSON-PROMOTION --self-test: 9/9 controls`, `rc=0`; `bash scripts/check_routing_evidence.sh
    --self-test` → `ROUTING-EVIDENCE --self-test: 5/5 arms`, `rc=0`; `bash scripts/check_gap_claims.sh
    --self-test` → `GAP-CLAIM-CENSUS: --self-test: arms=10/10`, `rc=0`; `bash scripts/check_table_arity.sh
    --self-test` → `TABLE-ARITY-RATCHET --self-test: 8/8 arms`, `rc=0`; on the staged tree of this
    commit each ordinary run → `ok` / `NOT EVALUATED`, `rc=0`; `probes: 32 pass / 0 fail` across the
    four self-tests.
  - [x] **NO REGRESSION** — `bash scripts/check_doctrines.sh` → `=== doctrine enforcement (13
    checks) ===` … `=== all doctrines green ===`, `rc=0` (was 9 checks; every prior check still ✅).
    `make gate` is that command.

- ID: `BEDROCK-MAINTENANCE.2.7`
  Status: `done`
  Goal: make creating a project from bedrock **dead simple and foolproof** — proven by generating one
  from the PUSHED template and driving it through its FIRST COMMIT, which no earlier trial had done.

  **What the trial found (maintainer question 2026-09-04, *"creating a brand new project from bedrock
  shall be dead simple, fool proof. do you confirm that?"* — answered by doing it):** clone, `bootstrap`,
  `make gate` (13/13) and `make check` all passed on the fresh project, and then the user's very first
  commit — the one that records the bootstrap — was REFUSED by `TASK-TREE-OWNERSHIP` and
  `TASK-ACCEPTANCE`: the crate rename bootstrap made is a CODE change with no owning leaf. A new user's
  first contact with the discipline would have been a wall of doctrine text about a rename the tool
  itself performed. The discipline is right; the template had to ship the leaf.

  **The fix (`scripts/bootstrap.sh`):** on a fresh de-template it seeds `docs/tasks/BOOTSTRAP.md` — a
  done leaf that OWNS the bootstrap, whose ticked checklist carries the evidence that run produced (the
  crate-name count before/after, the hooks path, the enforcer's own summary and verdict lines with
  `rc=0`) — registers it in `docs/TASK_TREE.md`, points `MEMORY.md` at it, and prints the exact
  first-commit command as step 0 of "Next:". The enforcer lines are placeholders filled in step 5,
  because running the enforcer before the Knowledge Map is regenerated fails on `KNOWLEDGE-MAP`
  (measured). Idempotent: the leaf is seeded once.

  ⛔ **Two defects in the fix itself, found by the trial, not by review:** (1) the first cut ran the
  enforcer inside the seeding step (before the map) and its empty `grep | tail` under `pipefail` ended
  the script silently at `rc=1`; (2) `grep -c` prints `0` AND exits 1, so `$(grep -c … || echo 0)`
  yielded `0⏎0`, which split the ROOT CAUSE bullet at a flush-left line and hid its `rc=0` from the
  box-scoped extractor — exactly the `.2.4` soundness property doing its job on the template's own leaf.

  **Follow-up (`-0011`, maintainer question *"where should I be to run make gate and make check?"*):**
  everything after the clone runs INSIDE `<name>/` — and bootstrap itself no longer cares: it acted on
  `git rev-parse --show-toplevel` of the CALLER's directory, so `<name>/scripts/bootstrap.sh <name>` run from
  the parent directory would have failed outside a repository or, worse, de-templated the parent's
  repository. It now resolves its own location and refuses if that is not a clone root. Proven by running it
  from the parent directory: the project, not the parent, was bootstrapped.
  Acceptance: from a fresh clone, `bootstrap → first commit → make gate → make check` all green with no
  hand edits; the bootstrap re-run is idempotent (only `Cargo.lock`, created by `cargo test`, appears);
  `DOCTRINE_VERSION` bumped.
  Verification: see the Verification Log entry for `.2.7`.
  Commit: see the Commit Log entry for `.2.7`.

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — on a fresh clone of `c769113` + `bootstrap.sh myproj`, the
    first commit's hook run: `❌ TASK-TREE-OWNERSHIP` / `❌ TASK-ACCEPTANCE: a CODE change is staged
    but NO owning task-tree leaf (docs/tasks/*.md) is. staged code: crates/app/Cargo.toml`, commit
    `rc=1`; `git diff --cached --name-only | grep -E '(crates|src|scripts)/'` → 1 path.
  - [x] **ADDRESSED (verified)** — fresh clone + patched `bootstrap.sh newproj` → `rc=0`, `13 ✅`,
    `✓ docs/tasks/BOOTSTRAP.md seeded with this run's evidence`; the printed step-0 commit →
    `=== all doctrines green ===`, commit `rc=0`, `f3ae296 NEWPROJ-BOOTSTRAP-0001 (leaf BOOTSTRAP.1)`,
    `dirty=0`; `make gate` → `=== all doctrines green ===`; `make check` → `rc=0`
    (`test result: ok. 1 passed; 0 failed`); re-run of `bootstrap.sh newproj` → `rc=0`.
  - [x] **NO REGRESSION** — in this repository `bash scripts/check_doctrines.sh` → `=== all doctrines
    green ===`, `rc=0` (13 checks); `bash scripts/bootstrap.sh` without a name (the source-repo mode)
    does not seed the leaf (guarded on the de-template branch) — `ls docs/tasks/BOOTSTRAP.md` → absent,
    `rc=2`.

- ID: `BEDROCK-MAINTENANCE.2.8`
  Status: `done`
  Goal: make `MEMORY_ARCHITECTURE.md` UPRIGHT with respect to `MEMORY.md` — state the one rule the
  layer-A contract was missing, and make this template PRACTISE it in both the file it ships and the
  seed it writes into every project spawned from it.

  **Maintainer instruction, 2026-09-21:** *"`MEMORY.md` should just be a pointer to the next action,
  task, slice, lane … It is used to answer the question: 'What's next?', that's it"*, and *"its current
  size limit shall be enough to describe the next action … the idea is that `MEMORY.md` shall not grow.
  If it ever does, it means you are writing stuff that are not supposed to be there."*

  **What was missing, and it is a gap in the DOCTRINE rather than in one project.** §6 already said
  *overwrite, don't append*, *no history*, and *if it exceeds either cap, information is in the wrong
  layer*. What it did not say is the thing that makes those operational: **what the file is FOR**, and
  that **growth is itself the defect signal** rather than evidence of a tight cap. Without that, a
  reader who finds the pointer near its cap concludes the cap is small — which is what happened
  downstream, where a resume pointer reached **81% standing warnings** and its guard was green
  throughout, because every individual addition looked defensible.

  **Q1 (the admission test, asked first and without any project's nouns):** *does stating that the
  resume pointer answers exactly one question, and that its growth is the signal of misplaced content,
  objectively benefit any present and any future project?* **Yes, unconditionally.** It is a property
  of the layer-A contract this template already ships to every project; it names the failure mode that
  contract exists to prevent; and a brand-new project is better off with it on day one, because the
  accumulation it prevents is cheapest to stop before the first warning is written. No qualifier is
  needed — it is not *"any project that …"*. **Q2:** no domain nouns; the rule is stated in the
  vocabulary of the architecture itself.

  **The three parts, because a doctrine a template does not practise is a doctrine it does not teach:**
  (a) `MEMORY_ARCHITECTURE.md` §6 gains the rule; (b) this repository's OWN `MEMORY.md` is brought in
  line — it was **3,263 bytes / 46 lines against a ~50-line cap**, with a Current state block carrying a
  completed-leaf history, the neutrality bar restated from `MAINTAINING.md`, and a two-way-transfer
  note; (c) `scripts/bootstrap.sh`'s SEED is brought in line, because that is the shape every spawned
  project inherits and starts appending to.

  Acceptance: §6 states what the file is for and that growth is the signal; this repository's own
  pointer and the bootstrap seed both satisfy the rule they ship; nothing else in the pointer's
  content is lost — each evicted item is shown to exist in a durable layer first; no cap is raised;
  `make gate` green; `DOCTRINE_VERSION` bumped.
  Verification: see the Verification Log entry for `.2.8`.
  Commit: see the Commit Log entry for `.2.8`.

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — `MEMORY_ARCHITECTURE.md` §6 defined the layer-A contract by its
    MECHANICS (overwrite, no history, two caps, demote on breach) and never by its PURPOSE. A rule
    about how to write a file does not tell a reader what does not belong in it, so each addition is
    judged on its own merit and the file accumulates while every step looks correct. Measured
    downstream on a project running this spine: **26 standing warnings weighing 5,184 of 6,412 bytes —
    81% — with the pointer proper at 19%**, the file sitting on its byte cap exactly twice.
  - [x] **THE FIX** — §6 gains a first hard rule: the pointer **answers one question, *what is next?*,
    and nothing else**, and **it shall not grow** — *"if it grows, that is the signal that something is
    being written into it that does not belong, not a signal that the cap is tight"*. Raising the cap
    stays available for a genuinely larger next action and is explicitly not the answer to
    accumulation. The measurement above ships as its worked instance.
  - [x] **THE TEMPLATE NOW PRACTISES WHAT IT SHIPS** — this repository's `MEMORY.md` goes
    **3,263 → 672 bytes, 46 → 13 lines**. ⛔ Nothing was lost: the completed-leaf history is in this
    tree's own Current Frontier and Commit Log, the neutrality bar is `MAINTAINING.md`'s §"The
    neutrality bar" verbatim, the provenance is `docs/decisions/reference_bedrock_provenance.md`, and
    the two-way-transfer note is in `MAINTAINING.md`. Each was checked in its durable home BEFORE
    removal, not after.
  - [x] **AND THE SEED, WHICH IS THE PART THAT PROPAGATES** — `scripts/bootstrap.sh` writes the first
    `MEMORY.md` of every project spawned from this template. It shipped a "How to resume" block that
    duplicates `CLAUDE.md`'s bootstrap list and a framing note that invites prose. Both are gone; the
    seed is now the five pointer fields under the one-question heading, so a new project starts from
    the shape rather than converging on it later. ⭐ **Proven by a real trial, not by reading the script**:
    clone → `bootstrap.sh trialproj` → the seeded pointer is **713 bytes / 13 lines** and `make gate` is green
    in the new project. 🔴 The trial earned its keep — renaming the seed's fields silently broke the two
    `sed -i` lines that fill `active_work_unit` and `latest_commit` after bootstrap: they matched the OLD
    field names, and a `sed` that matches nothing exits 0. Both retargeted; the trial shows both values landing.
  - [x] **NO REGRESSION** — no check, registry entry or cap changed; `MEMORY-ARCH`'s line and byte caps
    are untouched and both files sit far below them. `make gate` green (13/13). The bootstrap seed was
    re-generated and inspected rather than assumed.

- ID: `BEDROCK-MAINTENANCE.2.9`
  Status: `done`
  Goal: make this template state its VISIBILITY POSTURE explicitly, and say what that means for
  confidential material, so a project spawned from it inherits the statement rather than an inference.

  **Maintainer instruction, 2026-09-21:** *"make sure BEDROCK explicitly states that GH projects created
  or spawned out of it are public and not confidential."*

  **What was missing:** nothing in this template said anything about visibility. No statement, no file,
  no check — `git grep -li "must remain public\|private repositor"` over tracked Markdown returned
  nothing relevant. A project's visibility is a property of the hosting platform and is **invisible from
  inside a clone**, so every contributor infers it, and the two possible wrong inferences are not
  symmetric: treating a private repository as public costs inconvenience, while confidential material
  placed in a public one **cannot be un-published** — deleting a file, amending a commit or force-pushing
  does not retract what was already fetched, forked, mirrored, cached or indexed.

  **Q1 (asked first, in no project's nouns):** *does stating a repository's visibility posture
  explicitly, in one named file, before content is written, objectively benefit any present and any
  future project?* **Yes, unconditionally** — every project has a visibility, every project has
  contributors who will otherwise infer it, and the failure it prevents is irreversible. It needs no
  *"any project that …"* qualifier. **Q2:** the file is written about *this repository*, with no domain
  nouns at all.

  ⛔ **The DEFAULT is bedrock's declared choice; the RULE is the neutral part.** *State your posture
  explicitly* is what belongs in a neutral spine. *That posture is public* is the maintainer's decision
  for this template and its descendants, and `VISIBILITY.md` carries it as an editable declared line
  with the procedure for changing it. A doctrine asserting *"must be public"* would be conditional and
  would fail Q1; a template that ships a stated default and the means to change it does not.

  ⛔ **NOT ported: the upstream mechanical check.** A project running this spine enforces its public
  posture with a checker that refuses any tracked sentence instructing private visibility. That check
  is correct **for a project whose posture is public** and backwards for one that is private, so it is
  conditional and fails Q1 as-is. The neutral form — verify no tracked document contradicts the
  DECLARED posture, whichever it is — is a real candidate and is left on the backlog rather than
  half-built here.

  Acceptance: the posture is stated in one named root file with the consequence for confidential
  material and the procedure for changing it; the spine catalogue names it; `bootstrap.sh` puts the
  decision in front of a new project BEFORE its first push; a spawned project inherits the file; nothing
  claims a clearance that visibility does not grant; `make gate` green.
  Verification: see the Verification Log entry for `.2.9`.
  Commit: see the Commit Log entry for `.2.9`.

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — the template shipped no visibility statement of any kind, and
    visibility is not observable from inside a clone. Every contributor therefore infers it, and the
    wrong inference in one direction is unrecoverable: content pushed to a public repository is
    published at that moment, and no later git operation retracts it.
  - [x] **THE FIX** — `VISIBILITY.md` at the root: a **declared posture** line (PUBLIC), the rule that
    nothing confidential enters the repository through any mechanism including branches and history,
    where confidential material goes instead, and the procedure for a project that must be private —
    change the declared line, state reason and authority, add a decision record. ⛔ It also states what
    the posture does **not** establish: name/crate/domain clearance, licence selection, release
    qualification and deployment security each keep their own gate, in both directions.
  - [x] **IT REACHES A NEW PROJECT BEFORE ITS FIRST PUSH** — `bootstrap.sh` now prints reading
    `VISIBILITY.md` and deciding as step **0**, ahead of replacing the roadmap, with *"do it before the
    first push, not after"*. The file is not a maintainer file, so the de-template step keeps it.
  - [x] **THE NEUTRALITY BOUNDARY IS DRAWN AND STATED** — the neutral rule is *state your posture
    explicitly*; the value *public* is this template's declared default, editable in place. The upstream
    mechanical checker is deliberately NOT ported: it refuses sentences instructing private visibility,
    which is right only for a public project and backwards for a private one, so it is conditional and
    fails Q1 as-is. The neutral form is recorded on the backlog instead of half-built.
  - [x] **NO REGRESSION** — no check, registry entry, cap or existing doctrine changed. `README.md`
    gains one row in the spine catalogue, which is that table's purpose: 75/300 lines, 3,805/16,384
    bytes, `README-STABILITY` OK. `bash -n scripts/bootstrap.sh` clean; `make gate` green.

  **FOLLOW-UP (`BEDROCK-MAINTENANCE-0014`) — the statement reached NEW projects and no existing one,
  and the maintainer's correction is what exposed it.** I had reported the survey as *"ten projects
  descend from this spine"*; the maintainer corrected it: only **REASONBRAID, SEMULITH and ARCHOGEN**
  were created from bedrock, and the others predate it and were brought to the same baseline by hand —
  which is the manual work bedrock exists to end. That correction makes the reach question concrete:
  🔴 **`VISIBILITY.md` could not arrive in any of the three.** `update_scaffold.sh` had ONE category,
  `NEUTRAL`, which blind-overwrites, and `VISIBILITY.md` must never be in it — a project is MEANT to
  edit the declared posture, so re-syncing would silently revert a deliberate decision. With no other
  category, a spine file carrying a project decision had no route to a project that predates it, and
  the instruction would have reached only projects created after today.
  ✅ **`SEED_ONCE` closes it**: copied when ABSENT, left alone when PRESENT, reported separately in the
  run summary. Both directions proven on a trial clone — absent → `seeded VISIBILITY.md`; present and
  edited to `Declared posture: PRIVATE` → `kept VISIBILITY.md`, **byte-identical**, posture intact.
  ⭐ The general rule is the part worth keeping: **a spine file that carries a project decision needs a
  reach mechanism that is not an overwrite**, and the category is now there for the next one.
  ⛔ `MEMORY_ARCHITECTURE.md` needed no such handling — it IS in `NEUTRAL`, so `.2.8`'s §6 rule already
  reaches every project that runs the updater.

- ID: `BEDROCK-MAINTENANCE.2.10`
  Status: `done`
  Goal: stop `update_scaffold.sh` destroying project content. It overwrote, the premise behind that
  was measurably false, and a real project lost four files to it.

  🔴 **THE INCIDENT, 2026-09-21.** The maintainer ran `scripts/update_scaffold.sh ../bedrock` in a
  project created from this template and asked whether it had overwritten anything modified since
  creation. It had: `docs/TASK_TREE.md` lost its index of **11 registered task trees** with their
  statuses and frontiers, `DOCTRINE_ENFORCEMENT.md` lost the project's **four own doctrine rows**,
  `TOOLBOX.md` lost its **whole tool registry** (replaced by `<your-probe>` placeholders), and
  `COMMIT.md` lost its **tiered workflow** including the exit-20 *incomplete* semantics. Recoverable
  only because nothing had been committed. Restored from `HEAD`; the project's own in-progress work in
  seven other files was never touched, and the one genuinely additive change (`MEMORY_ARCHITECTURE.md`,
  **+23 −0**) was kept.

  🔴 **AND `make gate` PASSED ON THE WRECKED TREE.** The tool's own advice is *"review `git diff`, run
  `make gate`, then commit"*, and the gate cannot see this class at all: the files it wrote are the
  TEMPLATE's, and template files satisfy template checks. The advertised safety net is structurally
  blind to the damage the tool does.

  **THE PREMISE WAS FALSE, AND IT IS MEASURED RATHER THAN ARGUED.** `NEUTRAL` was documented as *"safe
  to overwrite because it never carries project content"*. Across the three projects created from this
  template, divergence from the template version, in lines:

  | file | proj A | proj B | proj C |
  | --- | --- | --- | --- |
  | `docs/TASK_TREE.md` | 25 | 30 | 20 |
  | `TOOLBOX.md` | 27 | 48 | **616** |
  | `COMMIT.md` | 16 | 27 | 61 |
  | `DOCTRINE_ENFORCEMENT.md` | 12 | 31 | 58 |
  | `README_POLICY.md` | 0 | 161 | 156 |
  | `scripts/check_task_acceptance.sh` | 0 | 79 | **447** |
  | `scripts/check_readme_stability.sh` | 0 | 0 | **217** |
  | `scripts/check_gap_claims.sh` | 0 | 0 | **212** |

  ⛔ **The most mature project would have lost the most.** Its hardened checks — 447 lines on one, 217
  on another, 212 on a third — are exactly the work this template exists to receive, and a "pull the
  latest spine" run would have replaced every one of them with the simpler original.

  ⭐ **AND THE DIRECTION IS OFTEN PROJECT → TEMPLATE.** `MAINTAINING.md` already records that transfer
  runs both ways: a mature project hardens a check and sends it back here. A tool that overwrites the
  project from here is backwards for precisely the projects worth syncing.

  **The repair: the tool never overwrites.** Identical → nothing. Absent → seeded. Different → the
  incoming version is written BESIDE yours as `<file>.bedrock-new`, reported by name, and you merge
  deliberately. Plus a refusal on a dirty tree, because recovery is `git checkout -- <file>` and that
  is only simple when the tree was clean; `--force` overrides for someone who has read why.

  Acceptance: no path in the tool replaces an existing file; a run against a real customised project
  leaves every customised file byte-identical; a genuinely new file still arrives; the dirty-tree
  refusal fires and `--force` overrides it; the summary tells the reader exactly which files to look at.
  Verification: see the Verification Log entry for `.2.10`.
  Commit: see the Commit Log entry for `.2.10`.

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — `update_scaffold.sh` had one apply path, `cp "$tmp/bedrock/$f" "$f"`,
    over a `NEUTRAL` list documented as never carrying project content. That premise is false for most of
    the list, measured across all three spawned projects (table above), and the failure is silent
    because the tool's advertised check — `make gate` — passes on template files by construction.
  - [x] **THE FIX** — one `apply_one` path with three outcomes and no overwrite among them: identical →
    counted and untouched; absent → seeded; different → `<file>.bedrock-new` written beside the original
    and reported by name. `SEED_ONCE` entries additionally never get a sidecar, since they carry a
    project decision rather than a spine improvement. A dirty tree is REFUSED, with `--force` available.
  - [x] **ADDRESSED (verified) — against a REAL customised project, not a fixture** — a clone of the
    affected project, clean, run with the new tool: **23 already current, 1 seeded (`VISIBILITY.md`),
    6 differ** with sidecars written. `docs/TASK_TREE.md` and `TOOLBOX.md` **SHA-256 unchanged**, and its
    **11 registered trees still present**. The dirty-tree arm refuses with the override named; `--force`
    proceeds.
  - [x] **THE FIRST TRIAL NEARLY PASSED FOR THE WRONG REASON** — it copied the new tool into the clone
    and then ran `git checkout -- .`, which restored the project's OLD tool, so the "successful" run was
    the old code. Caught by reading the output — the summary said *synced*, a word the new tool no longer
    prints. The trial was re-run with the new tool committed in the clone first.
  - [x] **NO REGRESSION** — no check, doctrine, cap or registry entry changed; `bash -n` clean;
    `make gate` green. The affected project was restored from `HEAD` with its in-progress work in seven
    other files untouched, and the one additive change kept.

- ID: `BEDROCK-MAINTENANCE.2.11`
  Status: `done`
  Goal: make *never overwrite* a property of the tool that can be AUDITED, and give the differing-file
  case the only safe answer there is — ask, and merge into a side file.

  **Maintainer instruction, 2026-09-21:** *"`update_scaffold.sh` shall not update files that are
  different. Worst case it shall ask to merge, never overwrite, never."*

  `.2.10` removed the overwrite path. This closes the two ways the tool could still MODIFY something the
  maintainer had changed, and adds the merge the instruction allows as its ceiling.

  🔴 **THE BLANKET `chmod` WAS STILL A MUTATION.** The run ended with
  `chmod +x scripts/*.sh knowledge-map/scripts/*.sh .githooks/…` over every matching file in the project,
  including files the run never looked at. A mode change is a change: it appears in `git status`, it
  lands in a commit, and it is precisely *"touched a file I did not ask you to touch"*. It now applies
  ONLY to paths this run seeded, tracked in a `SEEDED` array.

  ✅ **ASK TO MERGE, INTO A COPY, NEVER INTO YOURS.** `--merge` is interactive and per file: it asks,
  and on an explicit yes computes a **three-way** merge and writes the result to
  `.bedrock-incoming/<path>.merged`. Your file is not read-modified-written, not renamed, not deleted;
  taking the result is a `cp` YOU run after reading it. A conflicted merge is reported with its count
  and keeps the `<<<<<<<` markers in the side file.

  ⭐ **The merge is a REAL three-way, and that is what makes offering it honest.** The common ancestor is
  the template version this project last synced from, resolved from the project's own
  `DOCTRINE_VERSION` through the upstream commit that introduced it
  (`git log -S"<version>" -- DOCTRINE_VERSION`). ⛔ **Without a base, two files cannot be merged — only
  diffed with opinions** — so when the version is absent or unresolvable the tool says exactly that and
  offers the diff instead, rather than producing a plausible-looking result.

  Acceptance: no code path writes to, renames, deletes or changes the mode of an existing project file;
  proven by checksum AND mode over every tracked file of a real project; the merge offer never writes
  outside `.bedrock-incoming/`; an unresolvable base is reported rather than guessed.
  Verification: see the Verification Log entry for `.2.11`.
  Commit: see the Commit Log entry for `.2.11`.

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — after `.2.10` two writes could still reach an existing file: the
    seed `cp` (guarded by `[ ! -f "$f" ]`, so correct) and a blanket `chmod +x` over glob patterns, which
    was NOT guarded and modified files the run never considered. The instruction's word is *touch*, and a
    mode change is a touch.
  - [x] **THE FIX** — `SEEDED` collects what was actually created, and the `chmod` iterates only that.
    `--merge` adds an interactive, per-file, explicitly-confirmed three-way merge whose output goes to
    `.bedrock-incoming/<path>.merged`. `--force` is documented as skipping the dirty-tree check ONLY:
    *"nothing can make this tool overwrite a file."*
  - [x] **ADDRESSED (verified) — BY AUDIT AND BY MEASUREMENT, not by reading the code once.** Every write
    in the script was enumerated: all but two land in `$tmp` or `.bedrock-incoming/`; the seed `cp` is
    inside an absence guard; the `chmod` is scoped to `SEEDED`. Then a clean clone of a real project,
    310 tracked files, run against this template: **CONTENT changed 0, MODE changed 0**, with only
    `.bedrock-incoming/` and the genuinely-new `VISIBILITY.md` appearing as untracked.
  - [x] **THE DIRTY-TREE GUARD FIRED ON MY OWN TEST, which is the control working** — the first proof run
    wrote its checksum baselines inside the repository, the tool refused, and no comparison happened. The
    baselines moved outside the tree and the run proceeded. A guard that inconveniences its author is a
    guard that would have stopped the incident.
  - [x] **NO REGRESSION** — no check, doctrine, cap or registry entry changed. `bash -n` clean;
    `make gate` green. Default behaviour without `--merge` is unchanged from `.2.10`.

  **FOLLOW-UP (`BEDROCK-MAINTENANCE-0017`) — the refusal named the wrong reason.** It said
  *"undoing it is `git checkout -- <file>`"*. That is true for COMMITTED content and silently wrong
  for the case that actually cost work: the incident's real loss was uncommitted, and `git checkout`
  restores HEAD — it does not recover an uncommitted edit, it discards it. Confirmed by exhausting the
  alternatives on the affected project afterwards: no dangling blob held the file, no stash, no
  `fsck` object, and `tmutil` reported **no local snapshots on either volume**. Uncommitted content
  lives in the working file and nowhere else, so a single write ends it. The refusal now says that,
  and says it is why it refuses rather than warns — the sentence a reader needs BEFORE reaching for
  `--force`.

- ID: `BEDROCK-MAINTENANCE.3`
  Status: `done`
  Goal: close the consolidated external review of 2026-09-30 (`docs/reviews/2026-09-30-consolidated-review.md`:
  59 items, `BK`/`BR`/`NT`), under three decisions recorded the same day — the spine is project-, harness- and
  language-neutral with Rust, mdBook and harness files as opt-in packs; a leaf owns a commit only if that
  commit's evidence is in it; the spine is LGPL-2.1-or-later. The work is executed in its own tree file,
  `docs/tasks/REVIEW-2026-09.md` (leaves `REVIEW-2026-09.1` … `.9`), because nine large leaves would double
  this file. Its frontier is the authoritative one while it is active.
  Acceptance: the review's §9 test matrix green in a conformance suite CI runs; every item closed or recorded.
  Verification: per leaf, in `docs/tasks/REVIEW-2026-09.md` — `arms: 85 pass / 0 xfail` under bash 5.3 and 3.2 at 1.0.0.
  Commit: `BEDROCK-REVIEW-0001` … `BEDROCK-REVIEW-0010`.

- ID: `BEDROCK-MAINTENANCE.4`
  Status: `active`
  Goal: the standing enhancement loop after 1.0.0 — the backlog below, each item its own leaf, each
  passing the admission test (`MAINTAINING.md`: Q0 pack gate, Q1 value, Q2 nouns) and landing with a
  suite arm. Steered by the maintainer's north star (`docs/decisions/decision_fleet_north_star.md`):
  trustworthy BEDROCK → project updates (`.4.3`), artifact cleanup and self-rule alignment (`.4.4`),
  fleet doctrine monitoring (`.4.5`), session/host instruction packaging (`.4.6`), then candidates:
  1. **Evidence re-run in CI** — the un-fakeable leg: for every `evidence: rc=N cmd="…"` line a commit
     adds, CI re-runs `cmd` in the child and compares `rc`; a mismatch is a breach. Closes the honest
     limit every acceptance check states.
  2. **A derived resume pointer** — `scripts/pointer` regenerates `MEMORY.md`'s current-state block
     from `git log` and the frontier rows, so layer A cannot drift (MEMORY_ARCHITECTURE §6).
  3. **More language packs** — Python (pytest, ruff), Go, Dart, Julia, Perl, C/CMake: each a `packs/lang/`
     directory, its verbs, its result shapes, a suite arm; the spine needs no change.
  4. **More docs packs** — mkdocs, Documenter.jl, dartdoc, POD.
  5. **`GATE-REACHABILITY`** — *a check nothing invokes is indistinguishable from one that does not
     exist*: enumerate what the hooks, the driver and the workflows invoke and refuse a registered
     check that none reaches (needs the enumeration seam the old backlog names).
  6. **`VISIBILITY-CONSISTENCY`** — no tracked document contradicts the posture `VISIBILITY.md` declares.
  7. **A release ritual as a script** — `scripts/release`: bump, changelog entry with the
     "for existing children" paragraph, suite under both bashes, tag; refuses when a migration is
     missing for a shape change.
  8. **A dependency-freshness doctrine behind a project seam** — the project declares the command that
     lists outdated dependencies; the gate ratchets the count.
  9. **Signed commits and tags** as a declared posture in `VISIBILITY.md`'s sibling, verified in CI.
  10. **The cross-repo behavioural differential** — run bedrock's check and a child's hardened copy of
      it against one fixture and compare verdicts (the trigger `MAINTAINING.md` still calls owed).
  11. **A `docs/knowledge` authoring tool** — `scripts/knowledge new "<question>"` seeds a
      question-shaped record with `answers:` so promotion is one command.
  12. **Shellcheck baseline** checked in, then blocking in CI (the report is advisory today).
  Acceptance: each item lands as its own leaf with an arm; the suite stays green under both bashes.
  Verification: pending
  Commit: pending

- ID: `BEDROCK-MAINTENANCE.4.1`
  Status: `done`
  Goal: a user guide for bedrock, as an mdBook (maintainer request 2026-09-30: *"document every aspect of
  BEDROCK for the user to read … walk the user into how bootstrap.sh and update_scaffold.sh work in detail,
  explain everything worth knowing"*). The root documents are rules and reference for agents and maintainers;
  the book is the guided read for a person: concepts, creating a project, the bootstrap step by step, the
  daily loop, commits and evidence, memory, hand-off, every gate and how to satisfy it, configuration, packs,
  upgrading step by step, CI and repository settings, extending, troubleshooting, reference. Real transcripts,
  captured from the scripts at 1.0.3. bedrock-only (class `maintainer`): a child never inherits a book about
  the template. A `BOOK-COVERAGE` gate keeps it complete — every doctrine, entry point, `.doctrine/` file, pack
  and migration must be named in it — and CI builds it and publishes it on GitHub Pages.
  Acceptance: `mdbook build docs/book` succeeds; `BOOK-COVERAGE` green and refuses when a doctrine is
  dropped from the book; a child carries neither the book nor its workflow (and gets the pack's skeleton when
  it selects the mdBook pack); the suite stays green; the book is served from GitHub Pages.
  Verification: see the checklist below and the Verification Log.
  Commit: `BEDROCK-MAINTENANCE-0018` (b3bdb5c, tagged `v1.1.0`); the GitHub observation recorded by the docs-only
  `BEDROCK-MAINTENANCE-0019`, which closed the leaf.

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — at `c8603bb` (1.0.3) bedrock had no guided read for a person and no
    gate that would keep one complete: `git ls-tree -r --name-only HEAD -- docs/book | wc -l` → `0`;
    `git show HEAD:scripts/check_doctrines.sh | grep -c BOOK-COVERAGE` → `0` (`rc=1`). And the bootstrap's
    de-template was a hand-kept list — `git show HEAD:scripts/bootstrap.sh | grep -c '^rm -f MAINTAINING.md'`
    → `1`, `grep -c maintainer` → `0` (`rc=1`) — so a new maintainer-class file (a book about the template)
    would have shipped to every child. The transcripts captured for the book showed three more defects: the
    plan printed a migration's `since` with its trailing comment (`sed -n 's/^# since: *//p' … | head -1`,
    no field split); migration 0004 printed `the instruction body moved` when it had moved nothing; the
    bootstrap still said `(or: make hooks)` / `make gate` with no Makefile in the spine.
  - [x] **ADDRESSED (verified)** — `docs/book/`: 17 chapters + `SUMMARY.md`, 1,862 lines; `mdbook build
    docs/book` → `HTML book written` (`rc=0`), `ls docs/book/book/*.html | wc -l` → `21`. The gate:
    `bash scripts/check_book_coverage.sh` → `BOOK-COVERAGE: OK — 18 chapters name every doctrine, entry point,
    seam, pack and migration` (`rc=0`), registered as check 15 of 18 (`grep -c BOOK-COVERAGE
    scripts/check_doctrines.sh` → `1`). The bootstrap reads the manifest: `grep -c maintainer
    scripts/bootstrap.sh` → `10` (`rc=0`), and the manifest classifies `docs/book/` and
    `.github/workflows/book.yml` as `maintainer`, `scripts/check_book_coverage.sh` as `spine`:
    `bash scripts/check_manifest.sh` → `MANIFEST: OK — 95 entries` (`rc=0`). The `since` parse gains
    `| awk '{ print $1 }'` in both loops; migration 0004 prints the move only when `moved=1` — its first form,
    `[ "$moved" = 1 ] && echo …` as the script's last line, made the migration exit `1` whenever nothing had
    moved, and the suite's two old-child arms caught it (`update: 0004-agents-canonical.sh failed (rc=1)`)
    before any commit; it is an `if … fi` now; no `make` in the bootstrap's output. Suite arms `child_carries_no_book` and `book_coverage_refuses_dropped_doctrine`
    added, `mdbook_pack_child` and `bedrock_itself_green_in_ci_mode` extended: `scripts/tests/spine_tests.sh` → `arms: 88 pass / 0 xfail / 0 fail / 0 xpass (of 88)` (`rc=0`), the three
    book arms among them.
  - [x] **NO REGRESSION** — the same suite under stock bash 3.2 (`/bin/bash scripts/tests/spine_tests.sh`) →
    `arms: 88 pass / 0 xfail / 0 fail / 0 xpass (of 88)` (`rc=0`); every `--self-test` (`check_gap_claims`, `check_lesson_promotion`,
    `check_live_doc_currency`, `check_routing_evidence`, `check_table_arity`) → `rc=0`; both probe drivers
    → `rc=0`; `bash -n` over every script, hook and migration clean; `bash scripts/check_neutrality.sh` →
    `NEUTRALITY: OK — 42 spine logic files scanned` (`rc=0`); `bash scripts/check_readme_stability.sh` →
    `README.md is 88/300 lines, 5131/16384 bytes` (`rc=0`); the full gate with this commit's subject →
    `=== all doctrines green ===` (`rc=0`). shellcheck is not installed on this machine; CI runs it.
  - [x] **LOCKSTEP** — `CHANGELOG.md` 1.1.0, `DOCTRINE_VERSION`, `MEMORY.md`, `MAINTAINING.md` (the book in
    the architecture table and in the three recipes), `DOCTRINE_ENFORCEMENT.md` (the `BOOK-COVERAGE` row),
    `README.md` (one line to the Guide), `.gitignore` (`/docs/book/book`).

- ID: `BEDROCK-MAINTENANCE.4.1.1`
  Status: `done`
  Goal: the Knowledge Map generator printed a false `KNOWLEDGE-MAP: REFUSED — git show :docs/tasks/BEDROCK-MAINTENANCE.md
  failed` on every commit once that tree file outgrew a pipe buffer — noise that says REFUSED and is not, on the
  hook a maintainer reads at every commit. Follow-up of `.4.1`, whose record pushed the file past the size.
  Acceptance: the generator reads a tree file of any size without a message; a suite arm holds it.
  Verification: see the checklist below.
  Commit: `BEDROCK-MAINTENANCE-0020`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — `bash knowledge-map/scripts/gen_knowledge_map.sh > /dev/null` → stderr
    `KNOWLEDGE-MAP: REFUSED — git show :docs/tasks/BEDROCK-MAINTENANCE.md failed` with `rc=0` (the map itself
    correct). `wc -c docs/tasks/BEDROCK-MAINTENANCE.md` → `85264`, above the 65,536-byte pipe buffer.
    `knowledge-map/scripts/gen_knowledge_map.sh:61`: `st="$(spine_read "$f" | grep -m1 …)"` — `grep -m1` closes
    the pipe after the first match, `git show` dies of EPIPE with a nonzero status, and `spine_read` calls
    `spine_refuse` INSIDE the `$( )`, which prints and ends only the subshell (the trap `MAINTAINING.md` and
    `scripts/lib/spine.sh` both name). Line 72 (`answers:`) has the same shape. Census of the same pattern
    elsewhere: `grep -n '\$(spine_read[^)]*| *\(grep\|head\|sed -n\)' scripts/check_*.sh scripts/*.sh
    knowledge-map/scripts/*.sh scripts/lib/*.sh migrations/*.sh` → `7` hits, of which only the generator's two
    pipe into a reader that stops early; the five in `check_docpaths.sh`, `check_neutrality.sh`,
    `check_task_acceptance.sh` and `spine.sh` consume the whole stream (`grep -n`, `grep -v`, `sed`).
  - [x] **ADDRESSED (verified)** — both reads go to a file first (`spine_read "$f" > "$SPINE_TMP/src.md" ||
    spine_refuse …`), then `grep -m1` reads the file: `bash knowledge-map/scripts/gen_knowledge_map.sh > map.md` → no stderr line, `rc=0`, and
    `cmp map.md KNOWLEDGE_MAP.md` → identical (`rc=0`), so the map is unchanged by the fix. New suite arm
    `knowledge_map_large_tree_no_false_refusal` (a 135 KB tree file, the generator's stderr must carry no
    `REFUSED`, the map must show the tree's status): `scripts/tests/spine_tests.sh --only knowledge_map_large_tree_no_false_refusal` →
    `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`); its first fixture wrote the status indented under
    the ID, which the generator reads as `unknown` — corrected to the tree-level `- Status:` line the real trees use.
  - [x] **NO REGRESSION** — `scripts/tests/spine_tests.sh` → `arms: 89 pass / 0 xfail / 0 fail / 0 xpass (of 89)` (`rc=0`) and the
    same under stock bash 3.2 (`/bin/bash scripts/tests/spine_tests.sh`) → `89 pass … (of 89)` (`rc=0`); the full gate with this commit's subject → `=== all doctrines green ===`
    (`rc=0`).
  - [x] **LOCKSTEP** — `CHANGELOG.md` 1.1.1, `DOCTRINE_VERSION`, `MEMORY.md`.

- ID: `BEDROCK-MAINTENANCE.4.2`
  Status: `done`
  Goal: the conformance suite's refusal pointed at a log it had just deleted. Opened on a wrong premise — the
  maintainer was told the suite "never removes its own work directory" after twenty leftover `tmp.*` directories
  (1.4 GB) were found; a tool check showed the cleanup has existed since the suite's first commit and runs on
  INT, TERM and HUP under both bashes, and that the leftovers came from `--only` / `--keep` runs (kept by
  design) and killed runs. What was real: on a REFUSED run the message `see $WORK/bootstrap.log` named a path
  the EXIT trap removed the moment it was printed.
  Acceptance: a refused run keeps its work directory and says so; a green run still removes it.
  Verification: see the checklist below.
  Commit: `BEDROCK-MAINTENANCE-0022`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — the premise disproved first: `git log -S'trap '\''rm -rf "$WORK"'\'' EXIT' --
    scripts/tests/spine_tests.sh` → `ab9913c` (the suite's first commit), and a signal experiment (a script with
    the same trap, killed) → `SIGINT → removed`, `SIGTERM → removed`, `SIGHUP → removed` under bash 5.3.15 and
    bash 3.2.57. The real defect: `scripts/tests/spine_tests.sh:148` at `d7444eb` armed `rm -rf "$WORK"` for every
    exit, while line 880 printed `REFUSED — could not build the base child (see $WORK/bootstrap.log …)`; measured
    in a scratch copy with a bootstrap that exits 1: the old suite → `rc=2`, and the printed path
    `the printed path does NOT exist (deleted by the EXIT trap)`.
  - [x] **ADDRESSED (verified)** — the trap is a function that keeps `$WORK` on `--keep`/`--only` and on exit `2`,
    and removes it otherwise. The same scratch copy with the new suite → `rc=2`, `work kept under
    <tmpdir>/tmp.FzmQZQHSgl for inspection — remove it when done`, and `bootstrap.log exists at the printed path`.
  - [x] **NO REGRESSION** — `scripts/tests/spine_tests.sh` → `arms: 89 pass / 0 xfail / 0 fail / 0 xpass (of 89)` (`rc=0`) and the
    same under stock bash 3.2 → `89 pass … (of 89)` (`rc=0`); after both green runs the temp folder holds `0`
    suite-shaped directories (a green run still removes its work); the full gate with this commit's subject → `=== all doctrines green ===`
    (`rc=0`).
  - [x] **LOCKSTEP** — `CHANGELOG.md` 1.1.2, `DOCTRINE_VERSION`, `MEMORY.md`.

- ID: `BEDROCK-MAINTENANCE.4.3`
  Status: `active`
  Goal: make BEDROCK → project updates trustworthy enough to run on a live project — guarantee that
  nothing in the project is lost or amended in a negative way (`decision_fleet_north_star.md`).
  Children: `.4.3.1` (done), `.4.3.2`, `.4.3.3` (pending).

- ID: `BEDROCK-MAINTENANCE.4.3.1`
  Status: `done`
  Goal: resolve the updater's merge base by VERSION NUMBER, not the full `DOCTRINE_VERSION` label line,
  so children that renamed the label prefix (measured live: `reasonbraid-scaffold 0.6.1`) fast-forward
  their unmodified spine files instead of sidecar-ing all of them; say so explicitly when base is unknown.
  Acceptance: `-G` version-number match resolves the same boundary commits as `-S` on the full line;
  a custom-prefix child fast-forwards an unmodified old spine file (`--plan` writes nothing); a suite
  arm pins it and was observed RED on the old updater.
  Verification: see the checklist below.
  Commit: `BEDROCK-MAINTENANCE-0025`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — `scripts/update_scaffold.sh:92-93` resolved `base_rev` / `removal`
    with `git log -S"$old_version"`, the whole `DOCTRINE_VERSION` line, although `old_v` (the bare version
    number) was already parsed at line 75. Measured on a scratch clone of a sibling carrying
    `reasonbraid-scaffold 0.6.1` (run from `scripts/update_scaffold.sh --plan`, `rc=0`): header printed
    `base unresolved` and summary printed `33 to seed, 0 to update (unmodified), 29 differ`. Also measured
    in a first probe attempt: invoking the script copied outside a repo's `scripts/` dir made `ROOT`
    follow the script location (`target/`) and read `bedrock-scaffold 0.0.0` — recorded as a lesson.
  - [x] **ADDRESSED (verified)** — base lookup now searches `-G"[[:space:]]${esc_v}\$"` (dots escaped) over
    `DOCTRINE_VERSION` into `$tmp/version_commits`, with a `die` on git failure and an explicit stdout line
    when `base_rev` is empty. Same boundary check before edit: `-G` on `0.6.1` and `-S` on
    `bedrock-scaffold 0.6.1` both returned top `72644f5` / bottom `f210a96`. After on the same scratch
    clone (`--plan`, `rc=0`): `base f210a96` and `33 to seed, 4 to update (unmodified), 25 differ`; `rc=0`
    and `--plan` left the scratch git tree clean. New suite arm: revert-and-reapply — old updater →
    `arms: 0 pass / 0 xfail / 1 fail / 0 xpass (of 1)` (`rc=1`); fixed updater →
    `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`).
  - [x] **NO REGRESSION** — full suite under bash 5.3.15 in an isolated clone of this slice's staged tree →
    `arms: 90 pass / 0 xfail / 0 fail / 0 xpass (of 90)` (`rc=0`); stock `/bin/bash` 3.2.57 targeted updater
    arms (`updater_custom_version_prefix_finds_base`, `updater_never_overwrites_modified`,
    `updater_self_replaces`, `updater_plan_writes_nothing`) → `rc=0` each (1 pass each); full enforcer on the
    index with this commit's subject → `=== all doctrines green ===` (`rc=0`), `mdbook build docs/book` →
    `HTML book written` (`rc=0`).
  - [x] **FIX** — version-number `-G` match in `scripts/update_scaffold.sh`, explicit unknown-base notice,
    suite arm `updater_custom_version_prefix_finds_base`, Guide `updating.md` base rule documented.
  - [x] **LOCKSTEP** — `DOCTRINE_VERSION` 1.1.2 → 1.1.3, `CHANGELOG.md` 1.1.3 (for-existing-children note),
    `docs/book/src/updating.md`, `docs/decisions/decision_fleet_north_star.md` (+ `INDEX.md` and manifest
    `maintainer` entry), `MAINTAINING.md` north star, `.4.3`–`.4.6` leaves + frontier, `MEMORY.md`,
    `LIVE_STATUS.md`, `DEV_NOTES.md` lesson.

  promotion: declined (encoded in the updater's version-number match and its suite arm; lesson also in DEV_NOTES.md and Guide)

- ID: `BEDROCK-MAINTENANCE.4.3.2`
  Status: `pending`
  Goal: make an update run **atomically in an isolated trial copy on the repository's own volume** and
  keep bookkeeping honest, so a refusal leaves the real checkout byte-identical and clean, and nothing
  authored is replaced by boilerplate. Logged 2026-12-24 from code inspection (§15 defect ownership).
  Repro / measured facts (in `scripts/update_scaffold.sh` at 1.1.2):
  - migrations run at `:249` (`out="$(bash "$m" "$new_version" 2>&1)"`) **directly in the project worktree
    before classification**, and a migration failure (`die`, `:252`) or gate refusal (`exit 1`, `:373`)
    exits **without restoring worktree or index** (migrations even stage deletions: `0002` runs
    `git rm -q --cached`). Message `nothing is committed` is true of `HEAD`, not of the index.
  - `migrations/0001` deletes `Last updated:` lines from **every** `git ls-files '*.md'` path, including
    project books and records, not just spine-governed templates.
  - `MEMORY.md` fallback (`:355-358`) rewrites the current-state block with generated boilerplate when
    `awk` repair finds no match (previous text only in gitignored `.bedrock-incoming/`).
  - `.bedrock-incoming/` is gitignored (`.gitignore`), so backups (`.previous`, step-0 updater backup) and
    unmerged sidecars are untracked and nothing tracks which were reviewed across runs.
  - `docs/tasks/UPDATE-<ver>.md` is generated with `- Status: done` before the user reviews or merges any
    `.bedrock-incoming/` sidecar.
  - The gate runs via `spine_config` from `before` (`HEAD`), so new `.doctrine/config` values shipped by
    the update are **untested** on the upgrade commit and first bite on the user's next commit; updater
    never runs `scripts/run check` or tests an ordinary next commit.
  Impact: half-applied worktree/index on refusal; project-authored doc lines or pointer content replaced;
  false confidence from a `done` leaf whose gate never saw the new config.
  Acceptance (planned): trial executes in an on-volume scratch clone/copy; real checkout is touched only
  after gate (with AFTER config) + declared `check` verb + hash-preservation audit pass; hashes of all
  locally modified and project-owned files unchanged before → after; `MEMORY.md` authored fields never
  replaced by boilerplate; sidecars left unmerged keep an open review leaf (`pending`/`active`), never
  auto-`done`; suite arms inject a failing migration and a failing gate and prove `git status --porcelain`
  and `git rev-parse HEAD` and full index unchanged.

- ID: `BEDROCK-MAINTENANCE.4.3.3`
  Status: `pending`
  Goal: stop `.doctrine/` namespace collisions between spine-retired seam names and project-owned files,
  and scope migrations so they never break non-spine project scripts. Logged 2026-12-24 (§15).
  Repro / measured facts:
  - `archogen` (0.10.0 child) and `reasonbraid` (custom 0.6.1 prefix) still use `.doctrine/code_paths.txt`
    for their own gates: `archogen/scripts/check_untracked_code.sh:39-40` requires it to exist (notes and
    fails when absent); `reasonbraid/scripts/check_task_acceptance.sh:83` and
    `reasonbraid/scripts/check_task_tree_ownership.sh:88` read it; `reasonbraid/scripts/control_receipts.py:34`
    lists it. Measured by read-only grep on 2026-12-24.
  - Yet bedrock's `scripts/lib/spine.sh:185-188` (`spine_load_docs_re`) REFUSES every governed change if
    `.doctrine/code_paths.txt` exists in `before`, and `migrations/0002-retire-code-paths.sh` (`since:
    0.14.0`) unconditionally deletes it (`git rm -q --cached` + `rm -f`). Upgrading `archogen` runs `0002`
    and removes a file `check_untracked_code.sh` needs; upgrading `reasonbraid`'s `spine.sh` while its
    locally hardened `check_task_acceptance.sh` is kept (never overwritten) would make every code commit
    REFUSE. That is a concrete negative amendment of a running project — the maintainer's exact fear.
  - Child `.doctrine/` extension is real and varied: `reasonbraid/.doctrine/` holds 16 entries (custom TSV
    registries and a `workflows` subdir); `stitchcad/.doctrine/` holds subdirs `history_archive`,
    `live_document_size`. Meanwhile `semulith`, `fsmgen`, `linkedspec`, `specforge` have an un-dotted
    `doctrine/` directory of containment registries — a different convention, not spine's.
  Acceptance (planned): migration `0002` (and its successor behaviour) checks whether non-spine scripts in
  the project still reference `.doctrine/code_paths.txt` and refuses with a named explanation instead of
  deleting; `spine.sh`'s retired-seam refusal applies only to spine's own governance path (or is enforced
  via updater migration refusal, never by `spine.sh` hard-failing on a file a child's checks own); a suite
  arm builds a child whose custom check reads `.doctrine/code_paths.txt` and proves upgrade neither deletes
  that file nor bricks the child's commits.

- ID: `BEDROCK-MAINTENANCE.4.4`
  Status: `active`
  Goal: artifact cleanup cadence and bedrock living by its own rules (and refining rules that do not earn
  their keep). Children: `.4.4.1` (done), `.4.4.2` (pending), `.4.4.3` (done), `.4.4.4` (done).

- ID: `BEDROCK-MAINTENANCE.4.4.1`
  Status: `done`
  Goal: run the §8 startup artifact cleanup (no `docs/ARTIFACT_CLEANUP.md` existed at session start), record
  the date and one-line summary in a tracked maintainer-class record, and check scratch residues without
  touching ambiguously shared or active temporary directories.
  Acceptance: cleanup record committed and classified `maintainer` in `.bedrock/manifest`; enforcer green.
  Verification: see checklist below.
  Commit: `BEDROCK-MAINTENANCE-0026`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — at session start `cat docs/ARTIFACT_CLEANUP.md` printed
    `NO CLEANUP FILE` and `git cat-file -e HEAD:docs/ARTIFACT_CLEANUP.md` gives `rc=128` (record missing,
    cleanup overdue under §8). `du -sk` on the 15 stale gitignored
    entries (`target/foo`, `foo2`, `trial`, `trial2`, `trial3`, `doctrine_scratch` from pre-`spine_tmp`
    self-test runs, `debug` + `.rustc_info.json` from an obsolete root Cargo build, and 7 root `.log` files
    from 2026-09-04) measured `targets=15 total_KiB=10224 bytes=10469376`. Off-volume check in system temp
    found four `tmp.*` dirs containing `enclosing/.git` (not bedrock's suite shape — left untouched) and a
    `changes.z` temp dir belonging to an in-flight run (left untouched; it was later removed by its own
    process). Session's own `target/probe_base`, `target/verify_1`, `target/slice1.patch` and suite logs
    were removed before this slice.
  - [x] **ADDRESSED (verified)** — removed the 15 `target/` entries after checking no process referenced
    them (`no processes referencing trial dirs`); removal summary reported `removing 15 paths with logs=21
    bins=30` and `remaining files in target/: 0`; before removal `git diff --stat` and `git status --short`
    were both empty (all 15 untracked and gitignored, 0 tracked paths touched). Record written to
    `docs/ARTIFACT_CLEANUP.md` and classified `maintainer` in `.bedrock/manifest`; `bash
    scripts/check_manifest.sh` → `MANIFEST: OK` (`rc=0`).
  - [x] **NO REGRESSION** — no tracked code, check, doctrine or `.doctrine/` seam changed (no
    `DOCTRINE_VERSION` bump: maintainer-only change, same rule as `.2.3`); full enforcer on the staged index
    with this commit's subject → `=== all doctrines green ===` (`rc=0`).
  - [x] **LOCKSTEP** — `docs/ARTIFACT_CLEANUP.md`, `.bedrock/manifest`, this tree (`.4.4` status, `.4.4.1`
    evidence, frontier `.4.3.2`), `MEMORY.md` (`latest_commit` `BEDROCK-MAINTENANCE-0026`), `LIVE_STATUS.md`
    note.

- ID: `BEDROCK-MAINTENANCE.4.4.3`
  Status: `done`
  Goal: make a first prompt able to reference doctrines/policies by repository-relative names only (no
  absolute or cross-project paths) by shipping the reference `.md` files inside every new project
  (maintainer rule 2026-12-24): ship `CLAIM_VERIFICATION.md` as `seed`, require its presence in
  `MEMORY-ARCH`, and put the containment lifecycle boundary (cap views, never `docs/tasks/` or the book)
  into `MEMORY_ARCHITECTURE.md` §3.
  Acceptance: a bootstrapped child carries `CLAIM_VERIFICATION.md` and `MEMORY-ARCH` fails when it is
  deleted (old `MEMORY-ARCH` proven blind); an upgrade seeds it once when absent; file is domain-noun
  clean and has no absolute paths; suite arms green.
  Verification: see checklist below and Verification Log entry for `2026-12-24`.
  Commit: `BEDROCK-MAINTENANCE-0027`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — before this slice `CLAIM_VERIFICATION.md` did not exist in bedrock
    or its children (`git cat-file -e HEAD:CLAIM_VERIFICATION.md` → `rc=128`), so an instruction prompt
    citing it without an absolute path had no file to resolve.
    Also the containment lifecycle boundary (never cap layer-B trees or the book) lived only in a
    maintainer-only decision record, not in `MEMORY_ARCHITECTURE.md` shipped to projects. Measured in an
    isolated clone of the candidate tree with `CLAIM_VERIFICATION.md` removed from the index: old
    `scripts/check_memory_architecture.sh` (from `HEAD^`) → `old rc=0` (blind), new script → `new rc=1`
    with stderr `MEMORY-ARCH: CLAIM_VERIFICATION.md (spine document) is missing`.
  - [x] **ADDRESSED (verified)** — `CLAIM_VERIFICATION.md` shipped as `seed` (`1.1.4` in `.bedrock/manifest`),
    neutralized from the upstream standard: census `grep -ciE 'grammar|parser|ebnf|systemverilog|corpus|
    regex|pgen'` → `0` (count printed `0`), zero `/Volumes` or `/Users` strings. `check_memory_architecture.sh`
    requires it; `MEMORY_ARCHITECTURE.md` §3 states the lifecycle boundary. New suite arm
    `claim_verification_shipped_and_required` (bootstrap inheritance, `MEMORY-ARCH` exit `1` on deletion,
    seed-on-upgrade restoration by `update_scaffold.sh`) → `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)`
    (`rc=0`) under BOTH bash 5.3.15 and `/bin/bash` 3.2.57. Corrected earlier `CHANGES.md` census miscount
    in `decision_fleet_north_star.md` (`specforge` tracks `CHANGES.md`; 7 track it, 2 lack both changelogs).
  - [x] **NO REGRESSION** — focused suite arms in isolated clone `target/v443` all `rc=0` and `1 pass` each:
    `claim_verification_shipped_and_required` (bash 5.3 and bash 3.2), `spine_docs_deleted`,
    `child_carries_no_book`; full enforcer on staged index with this commit's subject →
    `=== all doctrines green ===` (`rc=0`); `mdbook build docs/book` green.
  - [x] **FIX** — `CLAIM_VERIFICATION.md` added, `scripts/check_memory_architecture.sh` inventory +
    `MEMORY_ARCHITECTURE.md` §3, Guide `gates.md`/`memory.md`/`commits.md`, suite arm.
  - [x] **LOCKSTEP** — `DOCTRINE_VERSION` 1.1.3 → 1.1.4, `CHANGELOG.md` 1.1.4 (for-existing-children note),
    `.bedrock/manifest`, `docs/decisions/decision_fleet_north_star.md`, this tree (`.4.4.3` evidence,
    `.4.4.2` split, `.4.4.4` opened, frontier, Commit/Verification Logs), `MEMORY.md`, `LIVE_STATUS.md`.

- ID: `BEDROCK-MAINTENANCE.4.4.2`
  Status: `pending`
  Goal: close the remaining measured places where bedrock does not live by what it tells projects
  (`LIVE_STATUS.md` retired from spine lockstep by `.4.4.4`). Items logged 2026-12-24:
  1. (`LIVE_STATUS.md` — moved to leaf `.4.4.4`, including the verified `CHANGES.md` census correction.)
  2. `LESSON-PROMOTION` reports `ok` at `0` new dated lessons in `DEV_NOTES.md` (bedrock's own
     `DEV_NOTES.md` had no entry between 2026-09-04 and 2026-12-24). State its honest limit in header and
     `DOCTRINE_ENFORCEMENT.md` / Guide: it governs lessons *written*, it cannot prove a lesson was learned;
     do NOT add a ceremonial per-commit `DEV_NOTES.md` requirement (containment anti-pattern).
  3. `.github/workflows/doctrines.yml:66` runs `--self-test` on a hardcoded list of 5 filenames while
     `MAINTAINING.md` tells authors to write `--self-test` into every new check: a 6th check's self-test is
     silently never run in CI. Replace with discovery over checks advertising `--self-test` (or over all
     `scripts/check_*.sh` with a derived skip list) plus a non-empty census assertion so empty discovery
     REFUSES. Suite arm: a new check with a failing `--self-test` added without editing the workflow fails CI
     self-test step.
  4. Bedrock's own `.doctrine/config` leaves `readme_line_cap = 300` / `readme_byte_cap = 16384` untightened
     on its 88-line README although `README_POLICY.md` asks each adopter to set reviewed caps with modest
     headroom. Set reviewed caps for bedrock's own README (in a dedicated governed config commit as
     required by BK-06 `.doctrine/` seam repair rules — check `config` edit rules first).

- ID: `BEDROCK-MAINTENANCE.4.4.4`
  Status: `done`
  Goal: retire `LIVE_STATUS.md` from bedrock's `COMMIT.md` lockstep and `bootstrap.sh` seed (and from
  `DOCTRINE_ENFORCEMENT.md` LOCKSTEP and Guide mentions as a required surface), and remove bedrock's own
  tracked placeholder `LIVE_STATUS.md`, while leaving existing children's `LIVE_STATUS.md` untouched
  (`project` class in manifest — updater never touches or deletes it).
  Why — verified from sibling git history and decisions on 2026-12-24 (maintainer question):
  - `LIVE_STATUS.md` is tracked in 7 repos (`archogen`, `bedrock`, `gramorph`, `portweave`, `reasonbraid`,
    `semulith`, `stitchcad`) and **0** repos have a `git log --diff-filter=D` deletion of a tracked
    `LIVE_STATUS.md` — the other 9 simply never tracked it. It has **no gate or executable consumer**
    (`MEMORY-ARCH` never required it), yet `COMMIT.md` made it a review/edit obligation every commit —
    and bedrock's own copy stayed the unbootstrapped placeholder while all gates passed.
  - What projects actually deleted were `CHANGES.md` / `CHANGELOG.md` and `LIVE_*_STATUS.md` journals:
    (a) `anvil` `e0a71bd3` + `docs/decisions/0053-changes-md-retirement.md` (directive 2026-08-08:
        *"CHANGES.md is replaceable by git log+task-trees"*; file had grown to **2,691,675 B / 49,640 lines /
        718 entries**, `COMMIT.md` mandated per-commit entries, containment invariant broken: both an
        indefinitely growing history and a mandatory current read; coverage proven against full
        `git ls-files` after `.8a`/` .8a2` denominator holes — final uncovered residue 582/5,958 words
        decomposed to commit-pointers, slugs and ordinary English, all 15 flagged identifiers had live
        homes; two redundant gates retired, evidence collapsed onto task leaf; retired object kept
        retrievable via pushed git object + `ARCHIVE-RETRIEVAL` executed digest check). Anvil deliberately
        left project-neutral template mentions of `CHANGELOG` unedited.
    (b) `fsmgen` `e8bd8f05a` + `docs/decisions/0047-changes-history-is-task-trees-and-git.md` (2026-08-01:
        retired `CHANGES.md` at **32,299 lines / 2,696,664 B**; consumer census found 64 tracked
        references of which only ONE executable — its own policy's test; zero product/build/runtime/
        book/continuity consumers; reader question already answered better by task node +
        `git log --grep=<UNIT-ID>`; explicitly *"do not migrate it into a bounded ledger and do not
        generate a replacement changelog"* — deleting the duplicate beats shrinking the duplicate;
        exact retired blob recoverable via `git show <sha>:CHANGES.md` under retention contract).
    (c) Status journals: `pgen` `dac7c25f6` (`LIVE-MEANS-LIVE.1c3`, 2026-07-31, directive *"Live means
        live, fullstop"* / *"migrate-and-delete"*) deleted `LIVE_ACHIEVEMENT_STATUS.md` at
        **1,563,641 B / 1,684 lines — 94.7% dated changelog around 14 status rows**, after re-measuring
        census (452 → 467 IDs, 467/467 reachable elsewhere, 0 orphans) and keeping live status as a
        gated book page; `fsmgen` `d0c0e1830` (decision `0048`) deleted `LIVE_ACHIEVEMENT_STATUS.md`
        (955,308 B / 16,618 lines, untouched for 1,784 commits, zero executable consumers) with gates
        enforcing **absence** of the path and exact retrieval, and `3084d8c7b` (decision `0049`)
        retired `ROADMAP_STATUS.md` without a replacement status projection.
  - Bedrock keeps `CHANGELOG.md` for its own template releases (the "for existing children" paragraph is
    genuinely consumed by `update_scaffold.sh` users and Guide). For product children: stop seeding
    `LIVE_STATUS.md` in `bootstrap.sh`; `COMMIT.md` mentions `CHANGELOG.md` only as the release-history
    home if the project keeps one (never a mandatory per-slice narration — anvil/fsmgen evidence).
  Verification: see checklist below and Verification Log for `2026-12-24`.
  Commit: `BEDROCK-MAINTENANCE-0028`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — before the change `git grep -c -i live_status` on the pre-slice tree
    matched `COMMIT.md`, `DOCTRINE_ENFORCEMENT.md` and `scripts/bootstrap.sh` (seed at `:211`), and after
    removal `grep -c -i live_status COMMIT.md DOCTRINE_ENFORCEMENT.md scripts/bootstrap.sh` gives
    `0` / `0` / `0` (`rc=1`). Before removal, no script read `LIVE_STATUS.md` — only bootstrap wrote it,
    so it had zero executable consumers. In bedrock itself it stayed
    the unbootstrapped template placeholder for months with gate green. Sibling history: `LIVE_STATUS.md`
    deleted in 0 repos (`git log --diff-filter=D`), never tracked in 9; status *journals* deleted in
    `pgen` (`dac7c25f6`, 94.7% dated changelog) and `fsmgen` (`0048`, `0049`), changelogs deleted in
    `anvil` (0053) and `fsmgen` (0047).
  - [x] **ADDRESSED (verified)** — removed the bootstrap seed block, `LIVE_STATUS.md` manifest `project`
    row and bedrock's own `LIVE_STATUS.md` (`git rm`), cleaned `COMMIT.md` (plus `CHANGELOG.md` release-only
    framing and `DEV_NOTES.md` non-ceremonial wording), `DOCTRINE_ENFORCEMENT.md`, `README.md`,
    `MAINTAINING.md` and 4 Guide chapters, and added a Guide note that pre-1.1.5 copies are untouched.
    `git grep -n -i live_status` over `COMMIT.md DOCTRINE_ENFORCEMENT.md scripts/` → **0** hits. New arm
    `live_status_not_seeded_or_required` (fresh child has none, `COMMIT.md` clean, a pre-existing project
    `LIVE_STATUS.md` is SHA-256 unchanged after updater) → `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)`
    (`rc=0`) under bash 5.3.15 and `/bin/bash` 3.2.57.
  - [x] **NO REGRESSION** — focused arms in isolated clone all `rc=0` with `1 pass` each:
    `bootstrap_first_commit_as_printed` and `bootstrap_identity_and_history_reset` (bootstrap first commit
    through hooks still green without `LIVE_STATUS.md`), plus both runs above; message-free checks →
    `BOOK-COVERAGE: OK` (`rc=0`), `README-STABILITY: OK` (88/300 lines, 5132/16384 bytes), `MANIFEST: OK`
    (97 entries), `TABLE-ARITY-RATCHET: ok`, `LIVE-DOC-CURRENCY: ok`; `mdbook build docs/book` →
    `HTML book written`; full enforcer with this commit's subject → `=== all doctrines green ===` (`rc=0`).
  - [x] **FIX** — `scripts/bootstrap.sh`, `COMMIT.md`, `DOCTRINE_ENFORCEMENT.md`, `.bedrock/manifest`,
    Guide `bootstrap.md`/`getting-started.md`/`memory.md`/`reference.md`, suite arm.
  - [x] **LOCKSTEP** — `DOCTRINE_VERSION` 1.1.4 → 1.1.5, `CHANGELOG.md` 1.1.5 (for-existing-children note),
    `README.md`, `MAINTAINING.md`, this tree (`.4.4.4` evidence, `.4.8` bootstrap UX leaf added, frontier,
    Commit/Verification Logs), `MEMORY.md` (`latest_commit` `BEDROCK-MAINTENANCE-0028`, frontier `.4.3.2`).

- ID: `BEDROCK-MAINTENANCE.4.5`
  Status: `pending`
  Goal: a **read-only fleet doctrine monitor** (maintainer-class only, never child `spine` — children do
  not have sibling fleets) plus the cross-repo behavioural differential (`.4` item 10 below) as its
  verdict engine, per `decision_fleet_north_star.md`.
  Scope: read-only census/classification of every git repo beside bedrock into the four measured families
  (manifest child / pre-manifest child / hand-aligned driver / non-spine); map universal checks by
  registry ID inside the driver (hand-aligned repos mix domain checks into `DOCTRINES` — `pgen` has 52
  `check_*.sh` files and no `project.sh` slot) and find CI enforcement by grepping ALL workflow files for
  enforcer invocations (never test `workflows/doctrines.yml` existence — all 7 hand-aligned repos lack that
  filename while having CI workflows); three-way drift `(base, child, HEAD)` with base from
  `.bedrock/manifest`/`DOCTRINE_VERSION` or an explicitly-labelled estimated tag match (never two-way diff
  against `HEAD`); enforcement pain/escape signals (`Spine-Exception:` counts in `git log`,
  `ci_range_since` moves, cap changes in `.doctrine/config`, new files in `.doctrine/`, added project
  checks); ranked promotion candidates only for inherently project-neutral invariants, converged on
  independently in ≥2 repos preferred. Verdict differential runs each candidate check version against
  shared RED/GREEN fixtures in isolated on-volume scratch copies (never inside a live sibling checkout),
  comparing verdicts — never text `diff` (11 of 12 shared files differ by 15–559 lines by design).
  Hard boundaries: strictly read-only on every sibling repo (§21 — no `git fetch` into sibling `.git`, no
  config write, no commit); report written inside bedrock; no auto-port; host-specific paths never
  hardcoded in logic (discover siblings relative to bedrock root or via maintainer-only config; keep
  `NEUTRALITY` green and `BOOK-COVERAGE` satisfied if an entry-point script is added — Guide
  `maintaining.md` chapter names maintainer tooling). Acceptance: census reproduces the 2026-12-24
  family table from tools on demand, differential proves child-harder vs child-looser on fixtures, suite
  arm covers both.

- ID: `BEDROCK-MAINTENANCE.4.6`
  Status: `pending`
  Goal: retire the 356-line manual first-prompt paste (`instructions.txt` lines 1–356 at the parent of the
  repos) by putting every instruction in the layer that auto-loads it. Measured 2026-12-24:
  - `instructions.txt` (840 lines, untracked host scratchpad, parent dir is not a git repo) holds lines
    1–356 active and 357–840 stale doctrine-intro notes + ad-hoc Q&A. Below the cut at lines 379–396 sits
    `## 25. REASONBRAID Onboarding` (localhost onboarding URL + *do not ask me about quiet windows, handle
    via REASONBRAID peers autonomously*; peer notifications highest priority) — NOT being pasted today, and
    **contradicting** §23 RAM policy inside lines 1–356 which tells agents to ask the user for a quiet
    window and wait for confirmation.
  - **Harness neutrality is binding for session delivery** (maintainer correction 2026-12-24): sessions
    on this host run under **Codex, Claude, DSH, Pi, OpenCode or Kimi** interchangeably — the harness that
    happens to run one session is incidental. Project `AGENTS.md` is canonical and harness-neutral;
    harness-specific files or hooks belong only in `packs/harness/<name>/` (Q0). Existing harness packs:
    `claude` (`CLAUDE.md` with `@AGENTS.md`), `codex`/`kimi`/`pi` (no adapter — title says reads `AGENTS.md`
    natively), `gemini` (`GEMINI.md`), `qwen` (`QWEN.md`). `dsh` and `opencode` have **no** harness pack yet
    and their global-instruction paths / `AGENTS.md` support are **unverified here** — verify from official
    docs before adding packs or writing global files. Global files already present on this machine:
    `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, `~/.gemini/GEMINI.md` — all byte-identical (2,074 B, the
    director's 2026-11-18 generated-artifacts rule). Kimi's `~/.kimi-code/AGENTS.md` and cross-tool
    `~/.agents/AGENTS.md` exist per Kimi's `data-locations` docs but are absent on disk today.
  - `CLAUDE.md` drift in older repos: `pgen/CLAUDE.md` and `archogen/CLAUDE.md` are full-body bootstrap
    copies (not `@AGENTS.md` adapters like fsmgen's and bedrock's claude pack), so Claude Code in those
    repos can read stale rules unless their own sessions convert them (never edited by bedrock — §21).
  **Maintainer ruling 2026-12-24 (prompt content vs delivery):** the first prompt itself must contain
  **no project-specific or absolute paths** to doctrines/policies/rules — every policy `.md` it names
  must already be inside the project at a repository-relative path (`README_POLICY.md`,
  `CLAIM_VERIFICATION.md` shipped from 1.1.4 by `.4.4.3`, `MEMORY_ARCHITECTURE.md` which now carries the
  containment lifecycle boundary). Maintainer also stated preference to **keep editing one master prompt
  outside projects** and have new sessions pick up its current text without manual copying, under **any**
  harness (Codex, Claude, DSH, Pi, OpenCode or Kimi — not a Kimi-only hook).
  **Harness-neutral delivery mechanism (chosen over per-harness hooks):** one identical short instruction
  block in **each** harness's user-global instruction file (which every harness already auto-loads at
  session start regardless of project): *"At the start of every session (and after `/clear` or compaction
  if these rules are not in context), Read `<master prompt path>` and follow it as this session's startup
  instructions."* One master file outside projects to edit; a tiny idempotent sync script keeps that exact
  block in every harness global file and verifies all copies match and preserve the existing 2026-11-18
  generated-artifacts block. Never rely on `Read` indirection inside global files without a check: the
  sync script / session startup self-check prints a warning if the master file is missing or empty.
  Per-harness `SessionStart` hook JSON formats are not used for this (differ per harness; Q0 pack boundary).
  Also fix master file's brittle magic cut line (`1–356` shifts when lines are inserted — already stranded
  line 379 REASONBRAID block outside paste): archive lines 357+ separately or wrap active prompt in
  explicit `BEGIN`/`END` markers.
  Plan: (a) land universal rules from `instructions.txt` 1–356 into spine `AGENTS.md` / `COMMIT.md` where
  Q1-neutral (defect ownership §15, CI tiering §16/§22, product priority §24, read-only sibling repos §21,
  submodule black-box §20 — host-neutral wording, no `mounted-volume...` paths); (b) clean master prompt outside
  projects to relative policy references and archive 357+ (preserving useful lines like REASONBRAID
  behavioural rules after reconciling §23 quiet windows: use rb peers for quiet windows when an rb
  instance is running, ask maintainer only when none is — flag exact wording to maintainer before writing
  home files; NO stale `tenant_id` URL from line 381 — fresh link from maintainer at enrollment time);
  (c) verify official global-instruction paths & `AGENTS.md` behaviour for **Codex, Claude, DSH, Pi,
  OpenCode, Kimi** (add `packs/harness/dsh` and `packs/harness/opencode` if they need adapters or pack
  metadata — follow `MAINTAINING.md` pack recipe including neutrality terms + suite arms + Guide pack table);
  (d) sync mechanism = **generic text-block syncer over a caller-supplied path list** (code names ZERO
  harnesses and ZERO projects; data lists target instruction-file paths, maintainer-supplied) — run with
  maintainer's explicit go-ahead and backups across verified paths (preserving the 2,074 B global rule
  verbatim) so zero copy-paste works regardless of harness, today or for a future harness.
  Candidate pack admission check: any new harness adapter in `packs/harness/` is class `pack`, never spine
  logic — passes Q0 by construction.

- ID: `BEDROCK-MAINTENANCE.4.7`
  Status: `pending`
  Goal: use ReasonBraid (rb) as the transport for peer-driven BEDROCK → project upgrades and feedback
  (maintainer steering 2026-12-24): bedrock's peer sends a structured upgrade brief to a project's peer;
  **the peer agent in charge of that project** applies the required doctrine/policy/rule changes in its
  own repository and replies with verified outcomes. Decision + protocol invariants recorded in
  `docs/decisions/decision_fleet_north_star.md` ("Upgrade propagation through ReasonBraid peers").
  Public CLI surface verified from `../reasonbraid/docs/book/src/cli.md` (read-only, 2026-12-24):
  `rb mailbox join '<link>'` from each worktree (ignored `.reasonbraid-cli/` state per worktree, default
  display name = lowercase git root), `rb mailbox peers --json`, `rb mailbox send "<peer>" --kind …`
  (`--idempotency-key`, `retry-send` for unconfirmed), `rb mailbox reply "$MESSAGE_ID"`, `rb mailbox open`,
  `rb mailbox ack`, `rb mailbox inbox`/`wait`, `rb mailbox broadcast --summary-json`, and wake adapters
  (`rb mailbox wake kimi-once`, `kimi-configure`, `claude-*`, `codex-*`, `pi-*`). Keep role IDs out of
  shared command logs per cli.md guidance; address by enrollment name / `--enrollment-name`.
  External blocker for LIVE trials only: all rb instances torn down (maintainer confirmed 2026-12-24, rb
  under active debug); maintainer will announce when rb is back in service and provide a fresh onboarding
  link. Never start rb ourselves or modify `../reasonbraid`. Never reuse the stale `tenant_id` link from
  `instructions.txt:381`.
  Slices planned: (1) offline-testable brief format + reply outcome contract + sender/renderer script
  (transport seam invokes `rb` CLI by name so suite stubs `rb` on `PATH` — proves idempotency keys,
  handoff-ready guard wording, refusal on missing commit SHA in an `applied` reply, and parse/timeout
  errors without any rb server; name new entry-point script in Guide `maintaining.md` for `BOOK-COVERAGE`);
  (2) once maintainer signals rb is ready: bedrock joins with maintainer-supplied link (`.gitignore` entry
  for `.reasonbraid-cli/` verified), creates 2 fresh scratch children in `target/` at an older version with
  seeded local customisations, enrolls one scratch peer per child, sends pinned briefs and verifies peers
  apply on handoff-ready state, pass their hooks and reply with real commit SHAs + friction reports;
  (3) only when maintainer asks, extend to live sibling peers. Acceptance: offline suite arms green under
  bash 5.3 and `/bin/bash` 3.2 before live phase; live phase evidence recorded with exact commit SHAs.

- ID: `BEDROCK-MAINTENANCE.4.8`
  Status: `pending`
  Goal: make project creation run **from start to finish automatically**, prompting the user only when
  it genuinely needs their input or an irreversible choice (maintainer request 2026-12-24: after
  answering bootstrap's questions the user is left doing manual last steps like the first commit,
  replacing ROADMAP.md and creating the first tree, then pushing — drive it all, ask once up front).
  Measured current state (2026-12-24, after 1.1.5):
  - `scripts/bootstrap.sh` (direct "Use this template" path and `bootstrap.sh <name> --yes` flag path)
    leaves everything **staged and uncommitted** and prints a manual `Next:` list (`:367-382`): step
    `0) Commit the bootstrap itself` (`git commit -F git_message_brief.txt`), step `1) Read VISIBILITY.md`,
    step `2) Replace ROADMAP.md`, step `3) Create your first task-tree: cp docs/tasks/TEMPLATE.md ...`
    (also register in `docs/TASK_TREE.md` and point `MEMORY.md` at it). Its seeded `MEMORY.md` (`:280`)
    says `next_action: replace ROADMAP.md; create your first task-tree...` and `active_work_unit:
    BOOTSTRAP` whose only leaf is already `done` — a new project starts with **no open frontier leaf**.
  - `scripts/new_project.sh` already commits the bootstrap (`:114`) and offers push (`:119-120`, also
    `--push`/`--no-push` flags), and creates a GitHub repo via `gh` or local git init (`:101`). But it
    duplicates commit logic that direct `bootstrap.sh` leaves manual, and still leaves `ROADMAP.md`
    placeholder and an all-`done` tree index (Next step `1) ... replace the roadmap with yours`).
  Design (all neutral — packs supply language specifics, no language/tool named in spine logic):
  - **One upfront question pass + summary confirmation** (reuse `scripts/lib/setup_questions.sh`):
    existing name/title/prefix/visibility/packs questions plus (a) optional **one-sentence project
    objective** (Enter accepts a clearly labelled starter objective to refine in leaf `.1`), and
    (b) **push preference asked ONCE before any work** (`--push` / `--no-push` flags already exist on
    `new_project.sh`; add to `bootstrap.sh` when a remote exists or GitHub repo is created via `gh`).
    Visibility posture is explicitly confirmed in the summary (irreversible once pushed — `VISIBILITY.md`).
    Interactive prompts ONLY on a TTY; `--yes` never hangs; prompt mid-run only for a genuine missing
    authority (e.g. `gh` auth needed for requested GitHub repo creation).
  - **Automatic execution without further prompts:** de-template + packs + `.bedrock/project` + hooks
    (existing) → write starter `ROADMAP.md` from title + objective (drop-in consumer comments stripped,
    editable milestones) → seed **one real open starter task-tree** from `docs/tasks/TEMPLATE.md` (or a
    minimal tree section with open leaf `.1` owning "refine roadmap and first slice", registered in
    `docs/TASK_TREE.md` and `MEMORY.md` `active_work_unit` frontier — `RESUME-POINTER` happy) → seed
    `MEMORY.md` pointing at that open frontier → run `scripts/gate` / measure evidence → **commit the
    bootstrap itself through the hooks** inside `bootstrap.sh` (single shared path; `new_project.sh`
    stops duplicating commit logic and consumes the same behaviour, or `bootstrap.sh` exposes
    `--no-commit` for callers that commit themselves — pick one owner of the commit and test it) →
    clear `git_message_brief.txt` → verify `git status` clean and `scripts/handoff` → `handoff: OK` →
    push automatically if confirmed upfront (failure to push reported with exact `git push` command,
    never silently swallowed).
  - **Keep `BOOTSTRAP.1` done leaf semantics**: it owns the bootstrap commit's evidence as today
    (`.2.7`); the new starter tree is a separate open tree so `active_work_unit` frontier is an open
    leaf, satisfying `RESUME-POINTER` without pointing at a `done` leaf. `MEMORY.md` size caps hold.
  - **More engaging terminal wizard (`new_project.sh` + `bootstrap.sh`, shared `setup_questions.sh`):**
    maintainer 2026-12-24: uses GitHub's web "Use this template" today (so `bootstrap.sh` direct UX is
    primary) and *would* create locally via terminal if `new_project.sh`'s UI were more engaging.
    Measured on 2026-09-30 constraint (`setup_questions.sh` header): plain prompts, **no TUI library**
    so stock Mac / Linux / CI all behave identically — keep that constraint, improve within it:
    - Sectioned wizard with one-line context at top (repo destination, `gh` logged-in state and what
      `new_project.sh` will do: create from GitHub template `gh repo create --template` — already true
      at `new_project.sh:88` — vs local git init; commit prefix preview e.g. `MYAPP-BOOTSTRAP-0001`).
    - Shorten the `HARNESS_PACKS` 5-line prose question (`setup_questions.sh` ~line 120) to a one-line
      question with a short per-option description (titles already in `pack` files); keep defaults on
      Enter and `none` first-class.
    - **Editable summary loop** (`setup_summary` today only prints once): numbered fields + `Enter` =
      create; typing a number re-asks just that field and returns to summary (no restarting from
      question 1 on one typo). Put **push choice inside that pre-creation summary** (`--push`/`--no-push`
      flags respected; remove the post-bootstrap `ask_yes_no "Push the first commit..."` at
      `new_project.sh:119` so after "Create the project now?" nothing asks again).
    - Stream concise step progress live instead of redirecting all of `bootstrap.sh` to a hidden
      `.bootstrap.log` and deleting it (`new_project.sh:107-115`): keep a log only on failure (or under
      `target/`), show the ✓ step lines and measured gate result as they happen, and print the GitHub
      repo URL / clone path plus the open frontier leaf at the end — no `cp TEMPLATE.md` manual step.
  - **CI / Guide / suite alignment:** update `README.md` flow text (stay within README-STABILITY caps),
    Guide `getting-started.md` and `bootstrap.md` (rewrite manual Next transcript from an actual captured
    run, never hand-invented output!), `AGENTS.md` fresh-copy section (`scripts/bootstrap.sh` now commits
    itself — update instructions that say "commit with the exact command it prints"!). Suite arms:
    update `arm_bootstrap_first_commit_as_printed` (which tests the printed manual commit command today!)
    to assert `bootstrap.sh` made the commit through hooks itself (clean tree, `handoff` OK, open frontier
    leaf, pointer true), keep `bootstrap_rerun_*` / `bootstrap_dirty_tree_refused` / `bootstrap_bad_names_refused`
    green, add arm for `--no-push` / push mock and `--no-commit` (if retained) or non-interactive `--yes`
    end-to-end. `BOOK-COVERAGE` green. Do NOT run real pushes to external GitHub repos in tests — use
    local bare git remotes (`git init --bare`) in suite scratch to verify push end-to-end safely!

- ID: `BEDROCK-MAINTENANCE.4.9`
  Status: `done`
  Goal: harden `NEUTRALITY` so services and infrastructure stay harness- and project-neutral as a pure
  function of the change snapshot — cover extensionless/dashed entry-point names, hardcoded machine
  paths and the harness terms missing from `.doctrine/neutrality_terms` — WITHOUT naming projects in
  spine code or data, and without any environment-dependent sibling-directory scan.
  Maintainer steering (2026-12-24): bedrock and its services/infrastructure must be project- and
  harness-neutral/agnostic; the cited harnesses are only today's best-known ones — bedrock itself must
  not care which harness or project it runs in. Mid-slice correction: a sibling-project noun scan over
  `../` was designed, then **removed before commit** because it depended on local sibling checkouts
  (would differ between local machine and GitHub CI) and encoded project names. Principle enforced:
  **mechanism never names a harness or project; it transforms declared data (packs and `.doctrine/`
  seams) into actions.** Terms list in `.doctrine/neutrality_terms` is data appended by packs, never
  logic branching.
  Acceptance: new arm refuses each new probe on new check and fails on old check; green under bash 5.3
  and `/bin/bash` 3.2; direct gate green on repository itself.
  Verification: see checklist below.
  Commit: `BEDROCK-MAINTENANCE-0030`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — before this slice `check_neutrality.sh` filtered script paths with
    `^scripts/[a-z_]+$` (missing dashed or digit-containing extensionless entry points like
    `scripts/run-tools`), had no machine-path check, and `.doctrine/neutrality_terms` lacked `pi`, `dsh`,
    `opencode`, `deepseek` (measured baseline on 42 spine logic files: 0 matches for each of those 4 and
    1 `home-directory` match, which is `check_docpaths.sh`'s own detection regex). Measured on the first draft
    directly: `bash scripts/check_neutrality.sh` → `rc=1` because `check_neutrality.sh` matched its own
    pattern string (`machine_re` line), and a first arm run had passed vacuously because its
    `[ -f MAINTAINING.md ]` guard sat before `cd` into the template clone — both caught by tools, fixed
    before commit (guard moved after `cd`, plus `pwd` equality assertion, and allow-list row for the
    pattern-owning script itself).
  - [x] **ADDRESSED (verified)** — `check_neutrality.sh` filter widened to `^scripts/[^/]+$` (same set as
    `BOOK-COVERAGE` entry points), adds `home-directory`/`mounted-volume` machine-path scan with labelled error,
    allow-list rows with reasons for `check_docpaths.sh` and `check_neutrality.sh` themselves; 4 harness
    terms added as data in `.doctrine/neutrality_terms`. Direct staged run → `NEUTRALITY: OK — 42 spine
    logic files scanned, no language, tool, harness or machine path named (7 allowed with a recorded
    reason)` (`rc=0`). New suite arm `neutrality_covers_terms_paths_scripts` (asserts inside cloned
    template after `cd`, includes host sibling-dir independence probe `mkdir $T/acmeproj/.git`) →
    `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`) under bash 5.3 and `/bin/bash` 3.2; with
    old `check_neutrality.sh` from `HEAD^` swapped in → `0 pass / 1 fail` (`rc=1`).
  - [x] **NO REGRESSION** — suite arms above and direct `check_neutrality.sh` green (`rc=0`); full
    enforcer on staged index with this commit's subject → `=== all doctrines green ===` (`rc=0`);
    `mdbook build docs/book` green (run before commit). Nothing committed from the discarded
    sibling-scan draft (`git diff` contains no sibling scan).
  - [x] **LOCKSTEP** — `DOCTRINE_VERSION` 1.1.5 → 1.1.6, `CHANGELOG.md` 1.1.6, `MAINTAINING.md` services
    & infrastructure neutrality note, Guide `gates.md` and `configuration.md` updated, `.4.6` / north
    star decision updated to generic path-list text syncer (no harness names in mechanism), `MEMORY.md`
    (`latest_commit` `BEDROCK-MAINTENANCE-0030`), Commit Log.

- ID: `BEDROCK-MAINTENANCE.4.10`
  Status: `done`
  Goal: turn the untracked `../instructions.txt` paste (lines 1–356) into a canonical, **git-versioned**
  Markdown initial prompt (`INITIAL_PROMPT.md`) with impactful agent-facing rules, only repo-relative
  in-project policy names, reconciled quiet-window rules and peer coordination — `maintainer` manifest
  class so it is versioned in bedrock and never shipped to children (maintainer decision 2026-12-24).
  Acceptance: file committed and pushed (`maintainer` class in manifest, stripped by bootstrap);
  `DOCPATH` clean; every original section 0–25 represented in forceful agent wording plus peer section;
  quiet-window contradiction resolved per maintainer approval; enforcer green; no host global files
  modified without explicit confirmation.
  Verification: see checklist below.
  Commit: `BEDROCK-MAINTENANCE-0031`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — measured on the untracked master file beside the repositories:
    `wc -l -c ../instructions.txt` → `840` lines and `52136` bytes, and `git -C .. rev-parse` → `rc=128`
    (its parent directory is not a git repository, so it had zero version control, history or rollback).
    Lines 357–840 mixed stale doctrine notes and ad-hoc Q&A with the live section-25 REASONBRAID block at
    line 379 — which therefore sat outside the pasted `1–356` range. Sections §14/§17/§18 cited cross-
    checkout policy paths, and §23 quiet-window rules contradicted line 379. Original `instructions.txt`
    is deliberately left untouched on disk as maintainer's fallback copy.
  - [x] **ADDRESSED (verified)** — `INITIAL_PROMPT.md` written at root (`wc -l -c INITIAL_PROMPT.md` →
    `226` lines and `24515` bytes; sections 0–26 plus startup checklist and PNT close), classified
    `maintainer` in `.bedrock/manifest` (bootstrap's de-template loop at `scripts/bootstrap.sh:156-159`
    removes every `maintainer` entry — covered by existing manifest/bootstrap suite arms). Policy names
    are repository-relative only (`README_POLICY.md`, `CLAIM_VERIFICATION.md`, `MEMORY_ARCHITECTURE.md`);
    `grep -cE` for home-dir, mounted-volume or currency-date literals → `0` (`rc=1`). Quiet windows
    reconciled per maintainer approval (rb peers first when rb reachable, ask maintainer otherwise);
    stale line-379 tenant URL excluded. Leaf acceptance boxes verified by full enforcer → `rc=0`.
  - [x] **NO REGRESSION** — full enforcer on staged index with this commit's subject →
    `=== all doctrines green ===` (`rc=0`); `scripts/bootstrap.sh` logic untouched (no script changes),
    `mdbook build docs/book` → HTML written (`rc=0`); pre-push `--range` check green (`rc=0`).
  - [x] **LOCKSTEP** — `.bedrock/manifest`, `MAINTAINING.md` dual-role list names `INITIAL_PROMPT.md`,
    this tree (`.4.10` evidence, `.4.6` pointer note, Commit Log, frontier), `MEMORY.md`
    (`latest_commit` `BEDROCK-MAINTENANCE-0031`, frontier stays `.4.3.2`). `DOCTRINE_VERSION` unchanged
    (`maintainer`-only file, no child-facing change).

- ID: `BEDROCK-MAINTENANCE.4.11`
  Status: `done`
  Goal: make the verified global instruction targets installable on a brand-new machine or host by an
  explicit, versioned host-level command — mechanism knowing no harness names (target paths are data),
  master path computed from wherever bedrock is cloned on that host, and nothing auto-run by project
  `bootstrap.sh` or `git pull` (maintainer question 2026-12-24: how and by whom on a new host).
  Acceptance: `maintainer/` versioned and class `maintainer` (stripped by bootstrap, suite-pinned);
  installer `--check` green on real home after real setup; isolated new-host suite arm proves create,
  idempotency, check, moved-clone re-point and byte-exact rollback under bash 5.3 and 3.2; enforcer green.
  Verification: see checklist below and Verification Log.
  Commit: `BEDROCK-MAINTENANCE-0032`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — the six global files on this host were wired by a one-off script
    sitting untracked outside git (`../sync_initial_prompt.py`) and block text pointed at a fixed
    `/Volumes/...` mount path hardcoded by that machine's layout — nothing versioned told a future host
    how to create them or who should run the setup. Measured gap: loose script had no task-tree owner and
    was not in git (`git ls-files` on it → untracked); no `maintainer/` tooling existed before this leaf
    (`test -d maintainer` → `rc=1` at HEAD `b9ddc47`).
  - [x] **ADDRESSED (verified)** — versioned `maintainer/install_host_prompt.py` and data list
    `maintainer/initial_prompt_targets.txt` under manifest directory row `maintainer/` (`maintainer`
    class); master path defaults to `<repo>/INITIAL_PROMPT.md` from script location and master is
    verified git-tracked; `~` expands from `HOME`. Measured on real home after setup (done earlier via
    fixture-verified syncer): `--check` on real home printed 6 `ok:` lines and `rc=0`. Direct bootstrap
    trial in scratch copy → `bootstrap rc=0` and child has neither `maintainer/` nor `INITIAL_PROMPT.md`.
  - [x] **NO REGRESSION** — isolated clone results: `host_prompt_installer_new_machine` → `arms: 1 pass /
    0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`) under bash 5.3 and under `/bin/bash` 3.2.57; `child_carries_no_book`
    → `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`); `bedrock_itself_green_in_ci_mode` →
    `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`); full enforcer with this commit's subject →
    `=== all doctrines green ===` (`rc=0`), `mdbook build docs/book` → HTML written (`rc=0`).
  - [x] **LOCKSTEP** — `.bedrock/manifest` `maintainer/` row, `DOCTRINE_VERSION` 1.1.6 → 1.1.7,
    `CHANGELOG.md` 1.1.7 (for-existing-children note), `MAINTAINING.md` recipe and inventory, Guide
    `maintaining.md`, `MEMORY.md` (`latest_commit` `BEDROCK-MAINTENANCE-0032`, frontier `.4.3.2`), Commit
    and Verification Logs. Loose `../sync_initial_prompt.py` and `../initial_prompt_targets.txt` removed
    once versioned replacement verified so two copies cannot drift.

- ID: `BEDROCK-MAINTENANCE.4.12`
  Status: `done`
  Goal: close every documentation gap between bedrock's Guide (`docs/book/src/`) / doctrine mirror and
  what actually shipped in 1.1.3–1.1.7 plus the initial-prompt and host-delivery design — maintainer
  asked whether all of this is thoroughly documented in the mdBook and audit answered honestly no before
  this slice. §7 rule: Guide is the maintainer's only view into the project; built vs planned must be
  labelled, never implied.
  Acceptance: `mdbook build docs/book` succeeds; `BOOK-COVERAGE` green; `TABLE-ARITY-RATCHET` and
  `DOCPATH` clean; ownership table names `CLAIM_VERIFICATION.md`, `INITIAL_PROMPT.md` and `maintainer/`;
  `DOCTRINE_ENFORCEMENT.md` mirror matches 1.1.6 `NEUTRALITY` and `MEMORY-ARCH`; Guide documents north
  star three-lineage loop, containment boundary, `INITIAL_PROMPT.md` content & semantics, six verified
  global targets + block text, installer usage/rollback/transcript, and built-vs-planned REASONBRAID state.
  Verification: see checklist below.
  Commit: `BEDROCK-MAINTENANCE-0034` (pure documentation commit; `DOCTRINE_VERSION` unchanged)

- ID: `BEDROCK-MAINTENANCE.4.13`
  Status: `done`
  Goal: make codebase ↔ mdBook and registry-mirror lockstep mechanically enforced, not remembered —
  strengthen `BOOK-COVERAGE` from bare name presence to four legs (name presence, per-gate `### <ID>`
  section in `gates.md`, exact `DOCTRINE_ENFORCEMENT.md` mirror ID and script-path equality, and conscious
  Guide update or specific `book: unchanged — <reason>` leaf declaration on logic-surface commits).
  Maintainer directive 2026-12-24: "the codebase and the mdbook shall always be in sync, in lockstep,
  always !" Admission: Q0 no language/tool/harness named (pure git/awk/sed paths and Markdown parsing;
  `NEUTRALITY` green); Q1 prevents the measured drift where gate logic changed while its name stayed in
  the book and mirror rows drifted silently; Q2 zero domain nouns in logic.
  Acceptance: all four legs enforced with explicit RED and GREEN arms; old check proven blind on
  renamed-heading case that new Leg 2 refuses; `no_python3_gate_green` and existing
  `book_coverage_refuses_dropped_doctrine` still pass; `NEUTRALITY` green; full enforcer green.
  Verification: see checklist below and Verification Log.
  Commit: `BEDROCK-MAINTENANCE-0035`

  ### Acceptance Checklist (enforced by `TASK-ACCEPTANCE`)

  - [x] **ROOT CAUSE (WHY + WHERE)** — old `scripts/check_book_coverage.sh` checked only that names
    appeared in concatenated `docs/book/src/*.md`. Measured live before change: `NEUTRALITY` gained
    machine-path checks and a new script glob while its `DOCTRINE_ENFORCEMENT.md` mirror row still said
    pre-1.1.6 text; `MEMORY-ARCH` mirror row was a one-line stub — `bash scripts/check_book_coverage.sh`
    returned `rc=0` throughout. No script referenced `DOCTRINE_ENFORCEMENT.md` for mirror equality
    (`grep -rn DOCTRINE_ENFORCEMENT scripts/` matched only presence and a comment). Old check was proven
    blind on a heading-removed tree in the suite arm (`rc=0` on old script vs `rc=1` on new).
  - [x] **ADDRESSED (verified)** — `scripts/check_book_coverage.sh` now enforces four legs (name presence
    with unchanged messages; per-gate `### <ID>` non-empty section in `gates.md`; exact mirror ID set and
    script paths against `DOCTRINE_ENFORCEMENT.md` registry table; message-time logic-surface Guide
    addition or leaf `book: unchanged — <reason>` ≥25 non-space chars after backtick strip). Pure
    POSIX awk/sed/sort (`no_python3_gate_green` → `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)`,
    `rc=0`). New arm `book_lockstep_and_mirror_enforced` covers mirror-path RED, heading RED with old
    check `rc=0` control, Leg 4 missing/placeholder RED and specific/Guide GREEN →
    `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`) under bash 5.3 and `/bin/bash` 3.2.57.
  - [x] **NO REGRESSION** — isolated clone runs: `book_coverage_refuses_dropped_doctrine` →
    `arms: 1 pass / 0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`); `no_python3_gate_green` → `arms: 1 pass /
    0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`); `bedrock_itself_green_in_ci_mode` → `arms: 1 pass /
    0 xfail / 0 fail / 0 xpass (of 1)` (`rc=0`); `bash scripts/check_neutrality.sh` green on index; full
    enforcer with message below → `=== all doctrines green ===` (`rc=0`); `mdbook build docs/book` green.
  - [x] **FIX** — four-leg `check_book_coverage.sh`, driver `proves` string, mirror `BOOK-COVERAGE` row,
    Guide `gates.md`/`commits.md`/`extending.md` sections, suite arm + `ARMS` entry.
  - [x] **LOCKSTEP** — `DOCTRINE_VERSION` 1.1.7 → 1.1.8, `CHANGELOG.md` 1.1.8 (for-existing-children note),
    `DOCTRINE_ENFORCEMENT.md`, Guide, this leaf + Commit/Verification Logs, `MEMORY.md`
    (`latest_commit` `BEDROCK-MAINTENANCE-0035`).

## Current Frontier

| Order | Leaf | Status | Why next |
| --- | --- | --- | --- |
| — | `BEDROCK-MAINTENANCE.4.13` | `done` | `BOOK-COVERAGE` enforces per-gate sections, registry mirror equality and logic-change Guide lockstep (`1.1.8`, `0035`) |
| — | `BEDROCK-MAINTENANCE.4.12` | `done` | mdBook and registry mirror brought to full coverage of 1.1.3–1.1.7 and initial-prompt architecture (`0034`) |
| — | `BEDROCK-MAINTENANCE.4.11` | `done` | versioned `maintainer/install_host_prompt.py` + data target list for one-command new-host setup (`0032`) |
| — | `BEDROCK-MAINTENANCE.4.10` | `done` | canonical git-versioned `INITIAL_PROMPT.md` (maintainer class) with impactful, reconciled rules (`0031`) |
| — | `BEDROCK-MAINTENANCE.4.9` | `done` | `NEUTRALITY` snapshot-pure hardening: dashed/extensionless scripts, user-home and mounted-volume machine paths, missing harness terms as data (1.1.6) |
| 1 | `BEDROCK-MAINTENANCE.4.3.2` | `pending` | atomic isolated trial updates — the core of trusting BEDROCK → project updates |
| — | `BEDROCK-MAINTENANCE.4.4.4` | `done` | `LIVE_STATUS.md` retired from spine lockstep and seed (updater leaves children's copies untouched); `CHANGELOG.md` reframed as release-only (1.1.5) |
| 2 | `BEDROCK-MAINTENANCE.4.3.3` | `pending` | `.doctrine/code_paths.txt` collision breaks `archogen`/`reasonbraid` on update; migrations need write scope |
| 3 | `BEDROCK-MAINTENANCE.4.4.2` | `pending` | bedrock lives by its own rules: `LIVE_STATUS.md` retirement, self-test discovery, `LESSON-PROMOTION` limit, README caps |
| 4 | `BEDROCK-MAINTENANCE.4.5` | `pending` | read-only fleet doctrine monitor + behavioural differential (promotes what works back to bedrock) |
| 5 | `BEDROCK-MAINTENANCE.4.6` | `pending` | canonical session/host instructions — end the 356-line copy-paste |
| 6 | `BEDROCK-MAINTENANCE.4.7` | `pending` | rb-mediated peer-driven upgrades: bedrock sends briefs, each project's peer applies & replies (live part waits for rb service) |
| 7 | `BEDROCK-MAINTENANCE.4.8` | `pending` | start-to-finish bootstrap: commit through hooks, seed open starter tree/roadmap, one upfront push choice (bare-repo test) |
| — | `BEDROCK-MAINTENANCE.4.4.1` | `done` | §8 artifact cleanup run and recorded in `docs/ARTIFACT_CLEANUP.md` (10.2 MB of stale `target/` scratch removed, 0 files left in `target/`) |
| — | `BEDROCK-MAINTENANCE.4.3.1` | `done` | updater base resolved by version number, fixing custom `DOCTRINE_VERSION` prefixes such as `reasonbraid-scaffold 0.6.1` (1.1.3) |
| — | `BEDROCK-MAINTENANCE.4.3` | `active` | trustworthy BEDROCK → project updates umbrella (`.4.3.1` done, `.4.3.2`–`.4.3.3` open) |
| — | `BEDROCK-MAINTENANCE.4.2` | `done` | a refused suite run keeps the work directory its message points at (1.1.2) |
| — | `BEDROCK-MAINTENANCE.4.1.1` | `done` | the Knowledge Map generator reads a tree file of any size without a false REFUSED (1.1.1) |
| — | `BEDROCK-MAINTENANCE.4.1` | `done` | the bedrock Guide (mdBook) live at <https://rdje.github.io/bedrock/>, the `BOOK-COVERAGE` gate, the `book` workflow (1.1.0) |
| — | `BEDROCK-MAINTENANCE.3` | `done` | the 2026-09-30 review closed in `docs/tasks/REVIEW-2026-09.md` (0.11.0 → 1.0.0) |
| 2 | `BEDROCK-MAINTENANCE.2` | `active` | the ongoing transfer loop; pick a backlog item below |
| — | `BEDROCK-MAINTENANCE.2.1` | `done` | README Stability Policy + the layer-A byte cap (0.2.0) |
| — | `BEDROCK-MAINTENANCE.2.2` | `done` | `WAIVER-ROUTING` ported + the neutrality bar written down (0.3.0) |
| — | `BEDROCK-MAINTENANCE.2.3` | `done` | applicability (Q1) put AHEAD of neutralizability (Q2); backlog re-ranked by benefit |
| — | `BEDROCK-MAINTENANCE.2.4` | `done` | `TASK-ACCEPTANCE` universal core ported behind `.doctrine/` seams (0.4.0) |
| — | `BEDROCK-MAINTENANCE.2.5` | `done` | day-one batch: NO AGENT TRAILERS + hook, the handoff census, `LIVE-DOC-CURRENCY` principle (0.5.0) |
| — | `BEDROCK-MAINTENANCE.2.6` | `done` | part 2 of the 2026-09 transfer: `LESSON-PROMOTION`, `ROUTING-EVIDENCE`, `GAP-CLAIM-CENSUS`, a fresh `TABLE-ARITY-RATCHET` (0.6.0) |
| — | `BEDROCK-MAINTENANCE.2.11` | `done` | *never overwrite* is now auditable — the blanket `chmod` scoped to seeded files, and `--merge` asks then merges 3-way into a side file; 0 content and 0 mode changes over 310 tracked files (0.10.0) |
| — | `BEDROCK-MAINTENANCE.2.10` | `done` | `update_scaffold.sh` NEVER overwrites — a real project lost its task-tree index, doctrine rows, tool registry and commit workflow to it, and `make gate` passed on the wreck (0.9.0) |
| — | `BEDROCK-MAINTENANCE.2.9` | `done` | `VISIBILITY.md`: the declared posture is PUBLIC and spawned projects carry nothing confidential; bootstrap puts the decision before the first push (0.8.0) |
| — | `BEDROCK-MAINTENANCE.2.8` | `done` | `MEMORY_ARCHITECTURE.md` §6 made upright w.r.t. `MEMORY.md`: it answers ONE question and shall not grow; this repo's own pointer 3,263 → 672 B and the bootstrap seed brought in line, trial-proven (0.7.0) |
| — | `BEDROCK-MAINTENANCE.2.7` | `done` | foolproof project creation: `bootstrap.sh` seeds the leaf that owns its own crate rename, so the FIRST commit passes the hooks (0.6.1) |
| — | `.2.x` — port `ROUTING-EVIDENCE` | `done` (as `.2.6`) | ⭐ passes Q1 outright: presumes **only** the task-tree system this template ships (measured: 0 build-system references). Universal discipline — a finding routed elsewhere must record what was measured, above all whether it reproduces outside the area it is being sent to |
| 2 | `.2.x` — `GATE-REACHABILITY`, principle only | `todo` | universal principle (*a check nothing invokes is indistinguishable from one that does not exist*) but the implementation is **37 lines bound to make + workflow files**. Needs an enumeration seam before it can pass Q1. ⚠️ Its instrument produced six different confident answers upstream before it was right — port the ground-truth controls with it or not at all |
| — | ⛔ `DESTRUCTIVE-TARGET-GUARD` — **do NOT port as-is** | `rejected` | fails **Q1**: hardcodes a `Makefile` path and a `clean:` recipe, so it benefits *any project that builds with make* — a conditional, not an objective benefit. Scored well on Q2, which is exactly why Q2 must not run first. Revisit only with a project-declared target list |

## Improvement backlog (seed — for a future session to pick up)

- **`VISIBILITY-CONSISTENCY` (neutral form of an upstream check) — candidate, not built.** A project running this spine enforces its public posture with a checker that refuses any tracked sentence instructing PRIVATE visibility. ⛔ That is conditional — right for a public project, backwards for a private one — so it fails Q1 as-is and `.2.9` declined to port it. The neutral form is *no tracked document contradicts the posture DECLARED in `VISIBILITY.md`, whichever that posture is*, which works in both directions and would catch the real failure: a declared line and a document that disagree. ⚠️ Needs the census first (`.11.6`-style): how many tracked sentences state a visibility at all, and can the two directions be told apart mechanically without a prose matcher?

Concrete candidates, each to become a `.2.x` leaf when worked:

- **Generalize PGEN's `run_with_memory_guard.sh`** into a neutral `scripts/run_with_resource_guard.sh`
  (RAM/disk/timeout guard for heavy jobs) — a broadly useful utility.
- **Add more universal doctrine checks** as they prove general in PGEN: e.g. a commit-message
  co-authorship-trailer check, a "no unguarded destructive make targets" check, a
  "generated artifacts not staged" check.
- **Wire cargo-generate placeholders properly** (`{{project-name}}` substitution + a rename
  hook) if the cargo-generate path is used often — currently naming is done by `bootstrap.sh`.
- **A `docs/decisions/` linter** (every record has the required frontmatter fields).
- **Port memory-architecture refinements** (§ any new enforcement or layer discipline).
  ⭐ Partly discharged by `.2.1` (layer-A byte cap) and `.2.2` (layer-C reconcile was already
  stronger here, and went the other way). Still open: the rest of the upstream enforcement
  surface — see the ranked frontier rows above, which are now evidence-backed rather than a
  wish list.
- **Build the behavioural cross-repo differential** — where both repos implement the same
  invariant, run both against one fixture and compare verdicts. This is the trigger that would
  have surfaced the layer-C gap deliberately instead of by accident. ⛔ A raw text `diff` is NOT
  the answer: 11 of the 12 shared files differ by 15–559 lines, by design.
- **An example filled-in slice** (a tiny worked task-tree + commit) as living documentation.

## Decisions

- `2026-07-24`: bedrock extracted from PGEN as a separate repo; kept out of PGEN's git; its
  own memory layers describe its maintenance (this tree + `reference_bedrock_provenance`),
  so a cold future session picks up with no lost context.

## Blockers

- None.

## Verification Log

- `2026-12-24` — `.4.13`: `book_lockstep_and_mirror_enforced` green under bash 5.3 (`rc=0`) and `/bin/bash` 3.2.57 (`rc=0`), including in-arm old-script blind control (`rc=0` old on renamed-heading case where new fails Leg 2). `book_coverage_refuses_dropped_doctrine`, `no_python3_gate_green`, `bedrock_itself_green_in_ci_mode` each `1 pass` (`rc=0`). Two fixture bugs caught by the arm before commit and fixed: old-script control file placed inside repo got committed then removed by checkout (moved to `$T/oldscripts/` with its own `lib/` copy); `base_rev~1` in suite's working-tree snapshot clone was the candidate itself (replaced by `git log -n 2 -- scripts/check_book_coverage.sh | tail -1` to find the last commit actually touching the script before candidate).

- `2026-12-24` — `.4.11`: direct bootstrap trial → `rc=0` and child has neither `maintainer/` nor `INITIAL_PROMPT.md`; isolated clone suite arms `host_prompt_installer_new_machine` (bash 5.3 and `/bin/bash` 3.2.57), `child_carries_no_book`, `bedrock_itself_green_in_ci_mode` each `1 pass / 0 fail` (`rc=0`). Read-only `install_host_prompt.py --check` on real home → 6 `ok:` lines, `rc=0`. Loose `../sync_initial_prompt.py` and `../initial_prompt_targets.txt` removed after versioned installer verified; rollback backups retained in `../initial_prompt_backups/`.

- `2026-12-24` — `.4.9`: `neutrality_covers_terms_paths_scripts` green on new `check_neutrality.sh` under bash 5.3 (`1 pass`, `rc=0`) and `/bin/bash` 3.2 (`1 pass`, `rc=0`); with old script from `HEAD^` → `0 pass / 1 fail` (`rc=1`). Direct staged `check_neutrality.sh` → `NEUTRALITY: OK — 42 spine logic files scanned` (`7` allowed, `rc=0`). Discarded sibling-scan draft never committed (maintainer rule: gate must not depend on host neighbour checkouts or name projects).

- `2026-12-24` — `.4.4.3`: old vs new `check_memory_architecture.sh` on index without `CLAIM_VERIFICATION.md` in isolated clone → old `rc=0` (blind), new `rc=1` (`MEMORY-ARCH: CLAIM_VERIFICATION.md (spine document) is missing`). Focused suite arms (`--only`) in isolated clone → `claim_verification_shipped_and_required` `1 pass` under bash 5.3.15 (`rc=0`) and `/bin/bash` 3.2.57 (`rc=0`); `spine_docs_deleted` and `child_carries_no_book` `1 pass` each under bash 5.3 (`rc=0`).

- `2026-12-24` — `.4.3.1`: before → after on a scratch clone of `reasonbraid` (`reasonbraid-scaffold 0.6.1`, `--plan`, `rc=0`): `base unresolved`, `33 to seed, 0 to update (unmodified), 29 differ` → `base f210a96`, `33 to seed, 4 to update (unmodified), 25 differ`. Revert-and-reapply on `updater_custom_version_prefix_finds_base`: old updater `0 pass / 1 fail` (`rc=1`), fixed updater `1 pass` (`rc=0`). Full suite in an isolated clone of the staged tree under bash 5.3.15 → `arms: 90 pass / 0 xfail / 0 fail / 0 xpass (of 90)` (`rc=0`); under `/bin/bash` 3.2.57 four updater arms (`updater_custom_version_prefix_finds_base`, `updater_never_overwrites_modified`, `updater_self_replaces`, `updater_plan_writes_nothing`) → all `rc=0`. Host note: full suite took ~20 min under host-wide exec contention from parallel sibling jobs (load average ~55, memory ~69% free throughout); run in an isolated on-volume clone so main worktree edits were not blocked.

- `2026-09-30` — `.4.2` observed on GitHub for `13bf595` (1.1.2): `doctrines` run `36768963131` → `enforce success`, `enforcer-selftest (ubuntu-latest) success`, `enforcer-selftest (macos-latest) success`; `book` run `36768963222` → `build success`, `deploy success`. Tagged `v1.1.2`.

- `2026-09-30` — `.4.1.1` observed on GitHub for `521aa36` (1.1.1): `doctrines` run `36765134421` → `enforce success`, `enforcer-selftest (ubuntu-latest) success`, `enforcer-selftest (macos-latest) success`; `book` run `36765134195` → `build success`, `deploy success`; <https://rdje.github.io/bedrock/> → `200`. Tagged `v1.1.1`.

- `2026-09-30` — `.4.1` observed on GitHub for `b3bdb5c` (1.1.0): `doctrines` run `36762088861` → `enforce success`, `enforcer-selftest (ubuntu-latest) success`, `enforcer-selftest (macos-latest) success`; `book` run `36762088748` → `build success`, `deploy success`; `curl -s -o /dev/null -w '%{http_code}' https://rdje.github.io/bedrock/` → `200`, the title `Introduction - The bedrock Guide`, and `updating.html`, `bootstrap.html`, `gates.html`, `reference.html` each `200`. Tagged `v1.1.0`. Leaf closed.

- `2026-09-30` — `.4.1`: the book built locally with mdBook 0.5.2 (`21` HTML pages); `BOOK-COVERAGE` green on the staged index and RED (`rc=1`, `never names the doctrine \`TABLE-ARITY-RATCHET\``) on a clone of the same tree with that name removed from every chapter — the suite arm `book_coverage_refuses_dropped_doctrine`; a bootstrapped child (`rust`, `claude`) carries no `docs/book`, no `book.yml`, no `MAINTAINING.md`, and its `check_book_coverage.sh` says `not the template itself` — the arm `child_carries_no_book`. The first full run was RED, `arms: 86 pass / 0 xfail / 2 fail / 0 xpass (of 88)`, both old-child upgrade arms: the migration 0004 fix's first form exited `1` when nothing had moved; corrected, the two arms pass alone (`--only`, `1 pass` each) and the full suite is `88 pass` under bash 5.3 and bash 3.2 (`rc=0` both). GitHub Pages was not yet enabled on `rdje/bedrock` when this was written (`gh api repos/rdje/bedrock/pages` → `404`); it is enabled with `build_type=workflow` before the push.

- `2026-09-21` — `.2.11`: write audit — every write lands in `$tmp` or `.bedrock-incoming/`, except the seed `cp` (inside `[ ! -f ]`) and the `chmod` (scoped to `SEEDED`). Clean clone of a real project, **310 tracked files: CONTENT changed 0, MODE changed 0**; only `.bedrock-incoming/` and the new `VISIBILITY.md` appear. ⚠️ The first proof run was REFUSED by the dirty-tree guard because its own baselines were written inside the repo — the control working on its author. `bash -n` clean; `make gate` green.

- `2026-09-21` — `.2.10`: new tool against a clean clone of the affected project — **23 already current, 1 seeded, 6 differ** (sidecars); `docs/TASK_TREE.md` and `TOOLBOX.md` SHA-256 unchanged; 11 registered trees intact. Dirty-tree arm refuses and names `--force`; `--force` proceeds. `bash -n scripts/update_scaffold.sh` clean; `make gate` green. ⚠️ The first trial was invalid — `git checkout -- .` had restored the project's old tool — and was caught by the summary printing a word the new tool does not use.

- `2026-09-21` — `.2.9` follow-up: trial clone, both directions — absent → `seeded VISIBILITY.md`, file present; edited to `Declared posture: PRIVATE` → `kept VISIBILITY.md`, SHA-256 unchanged and the posture line intact. `bash -n scripts/update_scaffold.sh` clean; `make gate` green.

- `2026-09-21` — `.2.9`: `bash -n scripts/bootstrap.sh` clean; `bash scripts/check_readme_stability.sh` OK at 75/300 lines and 3,805/16,384 bytes; `make gate` green. `git grep -li "must remain public" -- '*.md'` returned nothing before this leaf — the template had no visibility statement at all.

- `2026-09-21` — `.2.8`: trial from a fresh clone — `bootstrap.sh trialproj`, seeded `MEMORY.md` **713 bytes / 13 lines** with both post-bootstrap `sed` substitutions landing, `make gate` **green** in the new project. This repo's own `MEMORY.md` 3,263 → 672 B / 46 → 13 lines; `make gate` green here. No cap changed; `MEMORY-ARCH`'s line and byte caps untouched and both files far below them.

- `2026-09-04` — `.2.7`: trial from a fresh clone — `bootstrap.sh newproj` **13/13**, first commit through
  the hooks **green** (`f3ae296`), `make gate` green, `make check` green, bootstrap re-run idempotent. Before
  the fix the same first commit was refused by two doctrines (measured on `c769113`).
- `2026-09-04` — `.2.6`: `make gate` → **13/13 green** (adds `LESSON-PROMOTION`, `ROUTING-EVIDENCE`,
  `GAP-CLAIM-CENSUS`, `TABLE-ARITY-RATCHET`). Self-tests 9/9 · 5/5 · 10/10 · 8/8, every RED arm
  observed; two implementation defects caught by those arms (a heredoc that ate the detector's
  stdin; a `pipefail` control) before the gate ever ran green on friendly input. Neutrality: 0 domain
  nouns in all four scripts. `--all` backlogs: 1 claim line / 0 unbacked; 0 defective table rows.
- `2026-09-04` — `.2.5`: `make gate` → **9/9 green** (adds `LIVE-DOC-CURRENCY`). Hook arms:
  agent trailer `rc=1` · human co-author `rc=0` · `🤖 Generated with` `rc=1`. `check_live_doc_currency.sh
  --self-test` **3/3**; ordinary run `ok (26 tracked .md files …)`. `check_no_background_jobs.sh` →
  `handoff: OK`. Neutrality: 0 domain nouns in both new scripts.
- `2026-07-30` — `.2.4`: `make gate` → **8/8 green** (adds `TASK-ACCEPTANCE`).
  Probes **9 pass / 0 fail** (`docs/tasks/artifacts/task_acceptance/run_task_acceptance_probes.sh`):
  GREEN-1 compliant leaf · RED-1 code with no owning leaf · RED-2 unticked box · RED-3 ticked but
  unevidenced · ⭐⭐ **CTRL-1 evidence present in the FILE but outside the box ⇒ a whole-file grep
  PASSES while the box-scoped check REJECTS** · ⭐ CTRL-2 evidence in a co-staged unrelated leaf ⇒
  rejected · CTRL-3 a pure-docs change is not governed · ⭐ **CTRL-4/4b the same leaf PASSES with a
  project-declared token and FAILS without it** ⇒ the seam, not a hardcoded vocabulary, does the
  work. Neutrality: 0 domain nouns in logic, 0 foreign tool tokens anywhere.
  ⚠️ The probes caught a **gawk-only `IGNORECASE`** in the box extractor which BSD awk silently
  ignores — every leaf read as having no checklist. Rewritten with POSIX `tolower()`.
- `2026-07-30` — `.2.3`: `make gate` → **7/7 green** (docs/process only; no check changed).
  Q1 re-applied to every shipped port — **4/4 pass**, each presuming only files this template
  ships (`README.md`, `MEMORY.md`, `docs/decisions/INDEX.md`, `docs/tasks/`, the driver), all
  verified present. Q1 re-applied to the backlog **changed one verdict**:
  `DESTRUCTIVE-TARGET-GUARD` measured hardcoding `rust/Makefile` + a `clean:` recipe ⇒ rejected
  as-is; `ROUTING-EVIDENCE` measured **0** build-system references ⇒ promoted to top.
- `2026-07-30` — `.2.2`: `make gate` → **7/7 green** (adds `WAIVER-ROUTING`).
  Neutrality: `sed 's/#.*//' scripts/check_waiver_routing.sh | grep -ciE '<domain nouns>'` → **0**;
  project references anywhere in the file (including comments) → **0**.
  Probes **5 pass / 0 fail** (`docs/tasks/artifacts/waiver_routing/run_waiver_routing_probes.sh`):
  GREEN-1 ordinary leaf passes · RED-1 unrouted waiver blocked · **GREEN-2 the same waiver WITH an
  owner passes** (the doctrine must not punish honesty) · **CTRL-1 the shipped form CATCHES a
  343,376-byte staged addition while the unfixed pipe form MISSES it (exit 0)** ⇒ the port closed a
  real fail-open · CTRL-2 an honest SCOPE statement is not bound.
  `bash -n` clean. ⚠️ CTRL-1's first fixture (113,776 B) did **not** reproduce the fail-open; the
  threshold was measured (65,606 B → no SIGPIPE, 131,139 B → SIGPIPE) and the fixture rebuilt past
  the band. The probe caught the over-claim.

- `2026-07-30` — `.2.1`: `make gate` → **6/6 green** (`MEMORY-ARCH`, `DOCPATH`,
  `TASK-TREE-OWNERSHIP`, **`README-STABILITY`** (new), `KNOWLEDGE-MAP`, `PROJECT-SPECIFIC`).
  Live readings: `README-STABILITY: OK — README.md is 73/300 lines, 3571/16384 bytes`;
  layer A 30 lines / 1,654 bytes against caps 50 / 7168.
  **RED arms:** a **13-line / 19,304-byte** fixture — comfortably under the 300-line cap — is
  REJECTED by the byte cap (exit 1), for both the README guard and the layer-A guard.
  ⭐ **CONTROL (the arm that matters):** the **retired** layer-A guard, extracted with
  `git show HEAD:scripts/check_memory_architecture.sh`, returns **exit 0** over that same
  19,304-byte file ⇒ the previous check was genuinely blind, so the change is proven necessary
  by execution rather than argued. `bash -n` clean on all 4 edited/added scripts.
  Neutrality: `grep -ciE 'pgen|grammar|parser|ebnf|systemverilog|regex' README_POLICY.md` → **0**.
  ⚠️ Not verified: no book chapter covers the memory layers or doctrines (`docs/book/` is still
  an introduction-only skeleton), so there was no book surface to sync — stated rather than
  implied.

| Date | Leaf | Checks | Result |
| --- | --- | --- | --- |
| `2026-07-24` | `.1` | enforcer (5 checks) · cargo metadata · commit-msg hook · KM gen | all green |

## Commit Log

- `2026-12-24` — `.4.13` — `BEDROCK-MAINTENANCE-0035`: `BOOK-COVERAGE` gains per-gate section, registry mirror equality and logic-change Guide lockstep legs; `DOCTRINE_VERSION` 1.1.7 → 1.1.8

- `2026-12-24` — `.4.12` — `BEDROCK-MAINTENANCE-0034`: thorough mdBook and `DOCTRINE_ENFORCEMENT.md` sync for 1.1.3–1.1.7 and `INITIAL_PROMPT.md` / host installer / north star / peer upgrade status (built vs planned explicit); fixed mangled `gates.md` wording and `reference.md` ownership rows (docs only, version unchanged)

- `2026-12-24` — `.4.11` — `BEDROCK-MAINTENANCE-0032`: versioned host installer `maintainer/install_host_prompt.py` and target data list for auto-loading `INITIAL_PROMPT.md` on new machines; `maintainer/` directory class `maintainer`; `DOCTRINE_VERSION` 1.1.6 → 1.1.7

- `2026-12-24` — `.4.10` — `BEDROCK-MAINTENANCE-0031`: version `INITIAL_PROMPT.md` as maintainer-class master initial prompt (impactful phrasing, repo-relative policy names, reconciled quiet-window + peer rules); original untracked `instructions.txt` left untouched

- `2026-12-24` — `.4.9` — `BEDROCK-MAINTENANCE-0030`: `NEUTRALITY` covers every `scripts/<name>` entry point (`^scripts/[^/]+$`) and hardcoded `home-directory`/`mounted-volume` machine paths; `neutrality_terms` gains `pi`, `dsh`, `opencode`, `deepseek` as data; `DOCTRINE_VERSION` 1.1.5 → 1.1.6

- `2026-12-24` — `.4.4.4` — `BEDROCK-MAINTENANCE-0028`: retired `LIVE_STATUS.md` from `COMMIT.md` lockstep, `DOCTRINE_ENFORCEMENT.md`, `bootstrap.sh` seed and manifest (kept class-free / updater-untouched for existing children); reframed `CHANGELOG.md` as release-only and `DEV_NOTES.md` as non-ceremonial; logged `.4.8` start-to-finish bootstrap + engaging plain-text wizard; `DOCTRINE_VERSION` 1.1.4 → 1.1.5

- `2026-12-24` — `.4.4.3` — `BEDROCK-MAINTENANCE-0027`: `CLAIM_VERIFICATION.md` shipped as `seed` and required by `MEMORY-ARCH`; containment lifecycle boundary added to `MEMORY_ARCHITECTURE.md` §3 (cap views, never `docs/tasks/` or the book); corrected `CHANGES.md` census recorded; `.4.4.4` opened for `LIVE_STATUS.md` retirement; `DOCTRINE_VERSION` 1.1.3 → 1.1.4

- `2026-12-24` — `.4.3.1` — `BEDROCK-MAINTENANCE-0025`: `update_scaffold.sh` finds its merge base by version number (`-G` on last field of `DOCTRINE_VERSION`) instead of full label line, fixing custom prefixes like `reasonbraid-scaffold 0.6.1`; explicit notice when base is unknown; `decision_fleet_north_star.md` + leaves `.4.3`–`.4.7` (incl. rb-mediated peer-driven upgrades); `DOCTRINE_VERSION` 1.1.2 → 1.1.3

- `2026-09-30` — `.4.2` — `BEDROCK-MAINTENANCE-0022`: a REFUSED suite run keeps its work directory and says where, so the `see $WORK/bootstrap.log` it prints is true; green and failed runs still remove it; `DOCTRINE_VERSION` 1.1.1 → 1.1.2

- `2026-09-30` — `.4.1.1` — `BEDROCK-MAINTENANCE-0020`: the Knowledge Map generator reads each tree and knowledge file to a temp file before `grep -m1`, so a file above the pipe buffer no longer makes `git show` die of EPIPE and print a false `REFUSED`; a suite arm with a 135 KB tree; `DOCTRINE_VERSION` 1.1.0 → 1.1.1

- `2026-09-30` — `.4.1` — `BEDROCK-MAINTENANCE-0018`: the bedrock Guide (`docs/book/`, 17 chapters, mdBook), the `BOOK-COVERAGE` gate, the `book` workflow publishing it on GitHub Pages, the bootstrap de-templating from the manifest, three transcript-found fixes; `DOCTRINE_VERSION` 1.0.3 → 1.1.0

- `2026-09-21` — `.2.11` follow-up — `BEDROCK-MAINTENANCE-0017`: the dirty-tree refusal named `git checkout` as the undo, which is true for committed content and silently wrong for the uncommitted content that is the actual risk; it now states that uncommitted work is recoverable by nothing and that this is why it refuses rather than warns

- `2026-09-21` — `.2.11` — `BEDROCK-MAINTENANCE-0016`: the blanket `chmod` is scoped to seeded files (a mode change is a change), and `--merge` asks per file then writes a three-way merge to `.bedrock-incoming/<path>.merged` with the base resolved from the project's recorded `DOCTRINE_VERSION`; proven by content AND mode over 310 tracked files; `DOCTRINE_VERSION` 0.9.0 → 0.10.0

- `2026-09-21` — `.2.10` — `BEDROCK-MAINTENANCE-0015`: `update_scaffold.sh` never overwrites — identical/seed/sidecar, plus a dirty-tree refusal; the `NEUTRAL` premise was measurably false and one project lost four files to it; `DOCTRINE_VERSION` 0.8.1 → 0.9.0

- `2026-09-21` — `.2.9` follow-up — `BEDROCK-MAINTENANCE-0014`: `update_scaffold.sh` gains a `SEED_ONCE` category — copied when absent, never overwritten when present — because a spine file carrying a project decision could not otherwise reach a project that predates it; `VISIBILITY.md` is its first member; `DOCTRINE_VERSION` 0.8.0 → 0.8.1

- `2026-09-21` — `.2.9` — `BEDROCK-MAINTENANCE-0013`: `VISIBILITY.md` states the declared posture (PUBLIC) and what it means for confidential material; the spine catalogue names it and `bootstrap.sh` puts the decision in front of a new project before its first push; the upstream mechanical checker is deliberately not ported, with the reason recorded; `DOCTRINE_VERSION` 0.7.0 → 0.8.0

- `2026-09-21` — `.2.8` — `BEDROCK-MAINTENANCE-0012`: `MEMORY_ARCHITECTURE.md` §6 gains the rule the layer-A contract was missing — the resume pointer answers ONE question, *what is next?*, and its growth is the signal that something belongs in another layer rather than that the cap is tight; the template now practises it in its own pointer and in the seed every spawned project starts from; `DOCTRINE_VERSION` 0.6.1 → 0.7.0

- `2026-07-30` — `.2.2` — `BEDROCK-MAINTENANCE-0004`: port `WAIVER-ROUTING` (fixing its
  fail-open), write down the neutrality bar and the both-ways transfer rule;
  `DOCTRINE_VERSION` `0.2.0` → `0.3.0`.
- `2026-07-30` — `.2.3` — `BEDROCK-MAINTENANCE-0005`: put applicability ahead of
  neutralizability in the admission test; re-rank the backlog by benefit; reject
  `DESTRUCTIVE-TARGET-GUARD` as-is.
- `2026-07-30` — `.2.4` — `BEDROCK-MAINTENANCE-0006`: port the `TASK-ACCEPTANCE` universal core
  behind `.doctrine/` seams; `DOCTRINE_VERSION` `0.3.0` → `0.4.0`.
- `2026-09-04` — `.2.5` — `BEDROCK-MAINTENANCE-0007`: the day-one batch of the 2026-09 transfer —
  NO AGENT TRAILERS (rule + `commit-msg` hook), the handoff background-job census, the
  `LIVE-DOC-CURRENCY` principle (fields deleted, check registered); `DOCTRINE_VERSION` `0.4.0` → `0.5.0`.
  Paused by the maintainer before part 2 (`.2.6`).
- `2026-09-04` — `.2.6` — `BEDROCK-MAINTENANCE-0008`: part 2 — `LESSON-PROMOTION`, `ROUTING-EVIDENCE`,
  `GAP-CLAIM-CENSUS` ported (neutralized, fixtures re-worded), `TABLE-ARITY-RATCHET` rewritten minimal
  with an 8-arm self-test; backlog notes for the input-bound principles; `DOCTRINE_VERSION` `0.5.0` → `0.6.0`.
- `2026-09-04` — `.2.6` — `BEDROCK-MAINTENANCE-0009`: CORRECTION — the neutrality census the `.2.6` leaf
  published (0 / 0 / 0 / 0) was 0 / 0 / 1 / 0 at `-0008`; the word is re-worded and the claim corrected in place.
- `2026-09-04` — `.2.7` — `BEDROCK-MAINTENANCE-0011`: `bootstrap.sh` acts on the repository it lives in, not on
  the caller's directory; proven from the parent directory.
- `2026-09-04` — `.2.7` — `BEDROCK-MAINTENANCE-0010`: `bootstrap.sh` seeds `docs/tasks/BOOTSTRAP.md` (a done
  leaf owning the bootstrap, evidence from the run itself) and prints the first-commit command; proven on a
  fresh clone through the first commit. `DOCTRINE_VERSION` `0.6.0` → `0.6.1`.

- `2026-07-30` — `.2.1` — `BEDROCK-MAINTENANCE-0002`: adopt the README Stability Policy and
  close the layer-A size-cap bypass; `DOCTRINE_VERSION` `0.1.0` → `0.2.0`.

| Leaf | Commit subject or reference | Notes |
| --- | --- | --- |
| `.1` | genesis commit — bedrock spine extraction | full spine, verified green |

## Changelog

- `2026-07-24`: Created the maintenance tree; `.1` spine-extraction done, `.2` transfer loop active.
