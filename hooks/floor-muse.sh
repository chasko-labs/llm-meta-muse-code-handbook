#!/usr/bin/env bash
# floor-muse.sh: PreToolUse hook for muse. runs the shared kiro floor (hooks/floor.sh in the kiro home), which reads both
# kiro and muse tool fields: hosted ci, bare sudo, aws without literal profile and region, docker login, terraform destroy
# without a backup, secrets in written files, credential files (muse auth.json included). git is not gated, matching kiro.
# denials go to the muse state dir. exit 0 allow, exit 2 block with the reason on stderr.
set -uo pipefail
FLOOR="${MUSE_FLOOR:-$HOME/.kiro/hooks/floor.sh}"
if [ ! -r "$FLOOR" ]; then
	echo "BLOCKED (floor-missing): $FLOOR is not readable. pull the kiro home: git -C \$HOME/.kiro pull --ff-only" >&2
	exit 2
fi
KIRO_CORE_STATE_DIR="${MUSE_CORE_STATE_DIR:-$HOME/.local/state/muse-core}" exec bash "$FLOOR"
