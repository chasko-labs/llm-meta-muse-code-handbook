# status

## 2026-12-15

- hooks/floor-muse.sh runs the shared kiro floor (hooks/floor.sh in the kiro home, haunting-kiro-cli pr 2803) instead of its own 284-line copy. git is no longer gated for muse, and a command whose text names review records (a STATUS.md edit that says "reviews") no longer trips a review-record block. the shared safety rules still apply. denials go to ~/.local/state/muse-core/denials.jsonl
- muse/AGENTS.md and muse/agents/build-lead.md merge with the kiro merge-reviewed and prune with the kiro prune-merged, matching kiro
- tests/test-floor-muse.sh covers both: git and the review-text case pass, aws without a profile, bare sudo and auth.json writes block
- live settings already point at hooks/floor-muse.sh, so muse sessions pick this up on the next tool call after the muse home pulls
