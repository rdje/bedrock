#!/usr/bin/env bash
# BOOK-COVERAGE — the user guide and the doctrine registry mirror stay in lockstep with the codebase.
# SPDX-License-Identifier: LGPL-2.1-or-later
#
# A guide that restates the spine goes stale the day a check is added. Four legs hold the lockstep:
#   1. NAME PRESENCE: docs/book/src/ names every registered doctrine, every entry point, every `.doctrine/`
#      seam, every pack and every migration (the founding leg — omission of a new surface fails).
#   2. PER-GATE SECTION: every registered doctrine has its OWN section heading `### <ID>` (an optional
#      trailing parenthetical allowed, e.g. `### KNOWLEDGE-MAP (when the subsystem exists)`) in
#      `docs/book/src/gates.md` with at least one non-blank body line — a passing mention elsewhere is
#      not documentation of what a gate holds and how to satisfy it.
#   3. MIRROR EQUALITY: the registry table under `## The enforcer registry` in `DOCTRINE_ENFORCEMENT.md`
#      has exactly the driver-registered doctrine IDs — none missing, no stale rows — and each row's
#      script path equals the path the driver actually runs.
#   4. LOCKSTEP ON BEHAVIOUR SURFACES (message-time: commit-msg hook and CI, where SPINE_COMMIT_MSG exists):
#      when a change touches non-Markdown paths under `scripts/`, `.githooks/`, `.github/workflows/`,
#      `migrations/`, `packs/` or `.doctrine/`, either it adds at least one line to a chapter in
#      `docs/book/src/`, OR the owning leaf's section ADDS a line declaring the lockstep decision:
#        book: unchanged — <specific reason, at least 25 non-whitespace characters>
#      (`book: not applicable — ...` also accepted). An explicit reason beats a dummy Guide edit; silence
#      fails. `Spine-Exception: <reason>` and merge commits follow the ownership checks' convention.
#
# ⚠️ HONEST LIMIT: this proves coverage, sections, mirror equality and a recorded decision at commit
#    time — not that every prose sentence still describes the code. Keeping prose true is review and
#    tests (`TASK-ACCEPTANCE`), stated openly rather than claimed. Evaluated in bedrock itself only
#    (MAINTAINING.md present); a project's own book is its own business.
# POSIX awk/sed/sort only — deliberately no python3 (the gate must still run when python3 is absent).
set -uo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/lib/spine.sh"; spine_init BOOK-COVERAGE
T="$(spine_tmp)"
spine_after_has MAINTAINING.md || { spine_ok "OK — not the template itself"; exit 0; }
spine_after_ls 'docs/book/src/*.md' > "$T/chapters"
[ -s "$T/chapters" ] || { spine_fail "docs/book/src/ holds no chapter — the user guide is missing"; exit 1; }
: > "$T/book.txt"
while IFS= read -r c; do spine_read "$c" >> "$T/book.txt"; done < "$T/chapters"
fail=0
need() { # $1 = kind, $2 = the literal name the book must contain
  grep -qF -- "$2" "$T/book.txt" || { spine_fail "the user guide (docs/book/src/) never names the $1 \`$2\`"; fail=1; }
}

# ── registry entries (id<TAB>script) exactly as the driver registers them ──
spine_read scripts/check_doctrines.sh > "$T/driver" || spine_refuse "cannot read the driver"
grep -E '^[[:space:]]*(DOCTRINES\+=\()?"[A-Z-]+\|' "$T/driver" | sed -E 's/^[^"]*"//; s/"\)?$//' > "$T/raw_entries"
awk -F'|' 'NF >= 2 { print $1 "\t" $NF }' "$T/raw_entries" | LC_ALL=C sort -u > "$T/reg.tsv"
[ -s "$T/reg.tsv" ] || spine_refuse "could not parse the driver DOCTRINES registry"
cut -f1 "$T/reg.tsv" > "$T/ids"
n_reg="$(wc -l < "$T/ids" | tr -d ' ')"

# Leg 1 — name presence (founding contract)
while IFS= read -r id; do need doctrine "$id"; done < "$T/ids"
for f in $(spine_after_ls 'scripts/*' | grep -E '^scripts/[^/]+$' | grep -vE '^scripts/check_'); do need "entry point" "$f"; done
for f in $(spine_after_ls '.doctrine/*' | grep -vE 'README\.md$'); do need "project seam" "$f"; done
for d in $(spine_after_ls 'packs/*' | grep -E '^packs/[a-z]+/[a-z0-9_-]+/pack$' | sed 's|/pack$||'); do need pack "$d"; done
for m in $(spine_after_ls 'migrations/*' | sed 's|^migrations/||; s|\.sh$||'); do need migration "$m"; done

# Leg 2 — each doctrine has its own non-empty section in gates.md
spine_read docs/book/src/gates.md > "$T/gates.md" || { spine_fail "docs/book/src/gates.md is missing — the per-gate reference chapter"; exit 1; }
while IFS= read -r id; do
  read -r found body <<EOF
$(awk -v id="$id" 'BEGIN { re = "^### " id "([ (]|$)" } $0 ~ re { f = 1; next } f && /^#/ { exit } f && NF { b++ } END { print (f ? 1 : 0), b+0 }' "$T/gates.md")
EOF
  if [ "$found" = 0 ]; then
    spine_fail "the guide never gives the doctrine \`$id\` its own section heading ('### $id') in docs/book/src/gates.md — naming it in passing is not a section"; fail=1
  elif [ "$body" -lt 1 ]; then
    spine_fail "the section for \`$id\` in docs/book/src/gates.md has no body — state what it holds and how to satisfy it"; fail=1
  fi
done < "$T/ids"

# Leg 3 — DOCTRINE_ENFORCEMENT.md registry mirror matches driver IDs and script paths
spine_read DOCTRINE_ENFORCEMENT.md > "$T/de.md" || { spine_fail "DOCTRINE_ENFORCEMENT.md is missing"; exit 1; }
awk '
  /^## The enforcer registry/ { inreg = 1; next }
  /^\*\*Project-specific doctrines go in/ { inreg = 0 }
  inreg && /^\| `/ {
    n = split($0, a, "|")
    id = a[2]; p = a[n-1]
    gsub(/^[ `]+|[ `]+$/, "", id); gsub(/^[ `]+|[ `]+$/, "", p)
    if (id ~ /^[A-Z][A-Z0-9-]*$/) print id "\t" p
  }
' "$T/de.md" | LC_ALL=C sort -u > "$T/mirror.s"
if [ ! -s "$T/mirror.s" ]; then
  spine_fail "DOCTRINE_ENFORCEMENT.md has no parseable registry table rows under '## The enforcer registry'"; fail=1
else
  : > "$T/mirror.err"
  awk -F'\t' 'NR==FNR { p[$1]=$2; next } { if (!($1 in p)) print "missing from DOCTRINE_ENFORCEMENT.md registry table: " $1; else if (p[$1] != $2) print "registry mirror path mismatch for " $1 ": table names " $2 " but driver runs " p[$1] }' "$T/mirror.s" "$T/reg.tsv" >> "$T/mirror.err"
  awk -F'\t' 'NR==FNR { p[$1]=1; next } !($1 in p) { print "stale row in DOCTRINE_ENFORCEMENT.md registry table (not in driver DOCTRINES): " $1 }' "$T/reg.tsv" "$T/mirror.s" >> "$T/mirror.err"
  if [ -s "$T/mirror.err" ]; then
    while IFS= read -r m; do spine_fail "$m"; done < "$T/mirror.err"
    fail=1
  fi
fi

# Leg 4 — conscious Guide lockstep when behaviour-bearing surfaces change
decl_note="no behaviour surface touched in this change"
exception_note=""
spine_touched_paths | grep -E '^(scripts/|\.githooks/|\.github/workflows/|migrations/|packs/|\.doctrine/)' | grep -vE '\.md$' > "$T/trig.txt" || true
if [ -s "$T/trig.txt" ]; then
  guide_touched=0
  for gf in $(spine_changed_paths | grep -E '^docs/book/src/[^/]+\.md$' || true); do
    spine_added_lines "$gf" > "$T/g.added"
    if [ -s "$T/g.added" ]; then guide_touched=1; break; fi
  done
  if [ "$guide_touched" = 1 ]; then
    decl_note="Guide updated in this change ($gf)"
  elif [ "${SPINE_MERGE:-0}" = 1 ]; then
    decl_note="merge commit (book declaration exempt)"
  elif [ -z "${SPINE_COMMIT_MSG:-}" ]; then
    decl_note="book declaration checked with commit message (commit-msg hook and CI)"
  else
    exception_note="$(spine_msg_exception "$SPINE_COMMIT_MSG")"
    if [ -z "$exception_note" ]; then
      leaf="$(spine_msg_leaf "$SPINE_COMMIT_MSG")"
      if [ -z "$leaf" ]; then
        spine_fail "behaviour surface changed without a Guide update and the subject names no leaf for a book: unchanged declaration"; fail=1
      else
        tree="${leaf%%.*}"; file="docs/tasks/$tree.md"
        if ! spine_read "$file" > "$T/leaf.md"; then
          spine_fail "$file missing for leaf $leaf declaration check"; fail=1
        else
          bounds="$(spine_leaf_bounds "$T/leaf.md" "$leaf")"
          if [ -z "$bounds" ]; then
            spine_fail "$file has no section for leaf $leaf (needed for a book: unchanged declaration)"; fail=1
          else
            start="${bounds% *}"; end="${bounds#* }"
            spine_added_lines "$file" > "$T/added.nums"
            sed -n "${start},${end}p" "$T/leaf.md" | awk -v s="$start" '{ printf "%d\t%s\n", NR+s-1, $0 }' > "$T/sec.tsv"
            if [ -s "$T/added.nums" ]; then
              awk -F'\t' 'NR==FNR { a[$1]=1; next } ($1 in a) { print $2 }' "$T/added.nums" "$T/sec.tsv" > "$T/added_sec.txt"
            else
              : > "$T/added_sec.txt"
            fi
            reason="$(awk '
              {
                l = $0
                if (l !~ /^[[:space:]]*-?[[:space:]]*[Bb]ook:[[:space:]]*(unchanged|not applicable)/) next
                sub(/^[[:space:]]*-?[[:space:]]*[Bb]ook:[[:space:]]*(unchanged|not applicable)[[:space:]]*/, "", l)
                if (index(l, "—") == 1) sub(/^—[[:space:]]*/, "", l)
                else if (l ~ /^[-:]/) sub(/^[-:][[:space:]]*/, "", l)
                else next
                sub(/^[[:space:]]+/, "", l); sub(/[[:space:]]+$/, "", l)
                gsub(/`/, "", l)
                if (length(l) >= 25) { print l; found = 1; exit }
              }
              END { if (!found) exit 1 }
            ' "$T/added_sec.txt")" || true
            if [ -n "${reason:-}" ]; then
              decl_note="specific book declaration recorded in $leaf"
            else
              n_trig="$(wc -l < "$T/trig.txt" | tr -d ' ')"
              spine_fail "leaf $leaf changed $n_trig behaviour-surface path(s) (scripts/, hooks, CI workflows, migrations, packs or .doctrine/) with NO Guide addition in docs/book/src/ and NO specific 'book: unchanged — <reason>' line added in the leaf"
              spine_fail "  Either update the chapter that documents the changed behaviour (or document it if new), or add an explicit line inside leaf $leaf's section:"
              spine_fail "    book: unchanged — <specific reason why the user guide stays true, at least 25 characters>"
              spine_fail "  Short placeholders like 'n/a' do not pass. A deliberate bypass is Spine-Exception: <reason> (counted by CI)."
              fail=1
            fi
          fi
        fi
      fi
    fi
  fi
fi

[ "$fail" -eq 0 ] || { spine_fail "  Keep the Guide and DOCTRINE_ENFORCEMENT.md mirror in lockstep with this commit."; exit 1; }
if [ -n "$exception_note" ]; then
  spine_ok "EXCEPTION — book declaration waived by Spine-Exception: $exception_note"
  exit 0
fi
n_ch="$(wc -l < "$T/chapters" | tr -d ' ')"
spine_ok "OK — $n_ch chapters name every surface; $n_reg gate sections and mirror rows match the driver; $decl_note"
exit 0
