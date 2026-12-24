# MEMORY — resume pointer (layer A; overwrite-only)

> Answers ONE question: **what is next?** See `MEMORY_ARCHITECTURE.md` §6.
> Maintaining bedrock itself → `MAINTAINING.md`. Starting a NEW project from it →
> `scripts/bootstrap.sh <name>`.

## Current state (OVERWRITE this block each update — do not append)

- next_action: Run `BEDROCK-MAINTENANCE.4.4.4` (retire `LIVE_STATUS.md` from spine lockstep and bootstrap seed, keep it class `project` so existing children are untouched), then `.4.3.2` (atomic isolated trial updates), then `.4.3.3` (`.doctrine/code_paths.txt` collision). North star: `docs/decisions/decision_fleet_north_star.md`. Guide: <https://rdje.github.io/bedrock/>.
- active_work_unit: `BEDROCK-MAINTENANCE` → frontier leaf `BEDROCK-MAINTENANCE.4.4.4` (`pending`).
- latest_commit: `BEDROCK-MAINTENANCE-0027`.
- in_flight_uncommitted: none.
- blockers: none.
