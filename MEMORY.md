# MEMORY — resume pointer (layer A; overwrite-only)

> Answers ONE question: **what is next?** See `MEMORY_ARCHITECTURE.md` §6.
> Maintaining bedrock itself → `MAINTAINING.md`. Starting a NEW project from it →
> `scripts/bootstrap.sh <name>`.

## Current state (OVERWRITE this block each update — do not append)

- next_action: Run `BEDROCK-MAINTENANCE.4.3.2` (atomic isolated trial updates: on-volume trial copy before touching real checkout, hash-verified preservation, no `MEMORY.md` boilerplate rewrite, AFTER-config gate, sidecar review leaf not auto-`done`), then `.4.3.3` (`.doctrine/code_paths.txt` collision). Master initial prompt `INITIAL_PROMPT.md` and new-host installer `maintainer/install_host_prompt.py` are versioned (`maintainer` class). North star: `docs/decisions/decision_fleet_north_star.md`. Guide: <https://rdje.github.io/bedrock/>.
- active_work_unit: `BEDROCK-MAINTENANCE` → frontier leaf `BEDROCK-MAINTENANCE.4.3.2` (`pending`).
- latest_commit: `BEDROCK-MAINTENANCE-0035`.
- in_flight_uncommitted: none.
- blockers: none.
