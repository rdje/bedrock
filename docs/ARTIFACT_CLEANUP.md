# Artifact cleanup record

Owner: bedrock maintenance (startup directive §8). Overwrite this entry after each cleanup; keep only the latest one.

Last cleanup: 2026-12-24 — removed 15 stale gitignored `target/` entries (Sep-4 trial sandboxes `foo`, `foo2`, `trial`, `trial2`, `trial3`, pre-`spine_tmp` `doctrine_scratch`, obsolete `debug` Cargo build dir and `.rustc_info.json`, and 7 root `.log` files): 21 `.log` and 30 `.bin` files plus trial child checkouts, 10,469,376 bytes measured by `du -sk`; post-cleanup `target/` file count = 0 and no tracked path changed.
