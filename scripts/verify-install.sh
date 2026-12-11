#!/usr/bin/env bash
set -euo pipefail

package_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
copilot_home="${COPILOT_HOME:-$HOME/.copilot}"

rg -q 'wstack-mode/SKILL.md' "$copilot_home/copilot-instructions.md"
[[ -L "$copilot_home/agents/wstack-worker.md" ]]
[[ "$(readlink "$copilot_home/agents/wstack-worker.md")" == "$package_dir/agents/wstack-worker.md" ]]
[[ -L "$copilot_home/agents/wstack-agent.md" ]]
[[ -L "$copilot_home/agents/comment-sicko.md" ]]

discovered="$(copilot skill list --json)"
printf '%s' "$discovered" | python3 -c '
import json
import pathlib
import sys

package = pathlib.Path(sys.argv[1])
expected = sorted(
    path.name
    for path in (package / "skills").iterdir()
    if (path / "SKILL.md").is_file()
)
rows = {row["name"]: row for row in json.load(sys.stdin)}
missing = [
    name for name in expected
    if name not in rows or not rows[name]["enabled"]
]
if missing:
    raise SystemExit("Missing or disabled skills: " + ", ".join(missing))
print(f"Discovered {len(expected)} enabled skills")
' "$package_dir"

copilot instruction list | rg -q 'copilot-instructions.md'

printf 'Install OK: startup instruction, worker agents, and all skills discovered\n'
