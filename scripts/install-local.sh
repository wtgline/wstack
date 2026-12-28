#!/usr/bin/env bash
set -euo pipefail

package_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
copilot_home="${COPILOT_HOME:-$HOME/.copilot}"
agents_home="$HOME/.agents"

mkdir -p "$copilot_home/agents" "$agents_home/skills"

copilot skill add "$package_dir/skills" >/dev/null

ln -sfn "$package_dir/agents/wstack-worker.md" \
  "$copilot_home/agents/wstack-worker.md"
ln -sfn "$package_dir/agents/wstack-agent.md" \
  "$copilot_home/agents/wstack-agent.md"
ln -sfn "$package_dir/agents/comment-sicko.md" \
  "$copilot_home/agents/comment-sicko.md"

while IFS= read -r skill_dir; do
  skill_name="$(basename "$skill_dir")"
  ln -sfn "$skill_dir" "$agents_home/skills/$skill_name"
done < <(find "$package_dir/skills" -mindepth 1 -maxdepth 1 -type d -exec test -f '{}/SKILL.md' ';' -print | sort)

instruction_file="$copilot_home/copilot-instructions.md"
marker_start="# wstack-start"
marker_end="# wstack-end"
tmp_file="$(mktemp "${instruction_file}.XXXXXX")"

if [[ -f "$instruction_file" ]]; then
  awk -v start="$marker_start" -v end="$marker_end" '
    $0 == start { skipping = 1; next }
    $0 == end { skipping = 0; next }
    !skipping { print }
  ' "$instruction_file" >"$tmp_file"
else
  : >"$tmp_file"
fi

cat >>"$tmp_file" <<'EOF'

# wstack-start
# wstack

For every non-trivial engineering task, load
`__PACKAGE_DIR__/skills/wstack-mode/SKILL.md`
and follow it. Read
`__PACKAGE_DIR__/adapters/copilot.md` before routing
work or spawning an agent.

Specialized user and repository skills take priority when their trigger is more
specific. This package never overrides repository rules.

If the current user request explicitly names a model that the session exposes,
all delegated work uses that exact model. Do not substitute it silently.
Otherwise, all delegated work uses `mai-code-2`, `high` reasoning, and
`long_context`. If `mai-code-2` is unavailable, retry once with `gpt-6.2-sol`
at the same effort and context tier and report the fallback.
Never use Auto, an Anthropic model, or an Anthropic fallback.
# wstack-end
EOF

sed -i.bak "s|__PACKAGE_DIR__|$package_dir|g" "$tmp_file"
rm -f "$tmp_file.bak"

cat "$tmp_file" >"$instruction_file"
rm -f "$tmp_file"

printf 'Installed wstack from %s\n' "$package_dir"
