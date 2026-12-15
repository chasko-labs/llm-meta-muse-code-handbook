#!/usr/bin/env bash
# test-floor-muse.sh: floor-muse.sh runs the shared kiro floor. git and text that names review records pass; the shared
# safety rules (aws literal profile, bare sudo, credential files) still block.
set -uo pipefail
HOOK="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/hooks/floor-muse.sh"
STATE="$(mktemp -d)"
trap 'rm -rf "$STATE"' EXIT
fail=0
run() { # want json
	local want="$1" json="$2" rc
	printf '%s' "$json" | MUSE_CORE_STATE_DIR="$STATE" bash "$HOOK" >/dev/null 2>&1
	rc=$?
	if [ "$rc" = "$want" ]; then echo "PASS rc=$rc $json"; else
		echo "FAIL want $want got $rc $json"
		fail=1
	fi
}
cmd() { jq -cn --arg c "$2" '{tool_name: "bash", cwd: "/tmp", tool_input: {command: $c}}' | {
	read -r j
	run "$1" "$j"
}; }
cmd 0 "git push origin main"
cmd 0 "git push --force origin agent/x"
cmd 0 "gh pr merge 5"
cmd 0 "git branch -D agent/x"
cmd 0 $'python3 - <<EOF\nopen("STATUS.md", "a").write("reviews keep working")\nEOF'
cmd 2 "aws s3 ls"
cmd 2 "sudo ls"
run 2 '{"tool_name":"write_file","tool_input":{"path":"'"$HOME"'/.config/muse/auth.json","content":"x"}}'
[ "$fail" = 0 ] && echo "all passed" || echo "some failed"
exit "$fail"
