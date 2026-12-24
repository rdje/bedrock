# MEMORY — resume pointer (layer A; overwrite-only)

> Answers ONE question: **what is next?** See `MEMORY_ARCHITECTURE.md` §6.
> Maintaining bedrock itself → `MAINTAINING.md`. Starting a NEW project from it →
> `scripts/bootstrap.sh <name>`.

## Current state (OVERWRITE this block each update — do not append)

- next_action: Run `BEDROCK-MAINTENANCE.4.4.1` (overdue §8 artifact cleanup + `docs/ARTIFACT_CLEANUP.md`), then `BEDROCK-MAINTENANCE.4.3.2` (atomic isolated trial updates). North star: `docs/decisions/decision_fleet_north_star.md` (fleet feedback loop; never cap task trees or book; bedrock lives by its own rules). The Guide is live at <https://rdje.github.io/bedrock/>; new doctrines, entry points, seams, packs or migrations must be named in `docs/book/src/` (`BOOK-COVERAGE`).
- active_work_unit: `BEDROCK-MAINTENANCE` → frontier leaf `BEDROCK-MAINTENANCE.4.4.1` (`pending`).
- latest_commit: `BEDROCK-MAINTENANCE-0025`.
- in_flight_uncommitted: none.
- blockers: none.
