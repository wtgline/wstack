#!/usr/bin/env bash
set -euo pipefail

package_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
copilot_home="${COPILOT_HOME:-$HOME/.copilot}"
agents_home="$HOME/.agents"

copilot skill remove "$package_dir/skills" >/dev/null 2>&1 || true

for name in wstack-worker wstack-agent comment-sicko; do
  link="$copilot_home/agents/$name.md"
  if [[ -L "$link" ]] && [[ "$(readlink "$link")" == "$package_dir/agents/$name.md" ]]; then
    rm -f "$link"
  fi
done

while IFS= read -r skill_dir; do
  skill_name="$(basename "$skill_dir")"
  link="$agents_home/skills/$skill_name"
  if [[ -L "$link" ]] && [[ "$(readlink "$link")" == "$skill_dir" ]]; then
    rm -f "$link"
  fi
done < <(find "$package_dir/skills" -mindepth 1 -maxdepth 1 -type d -exec test -f '{}/SKILL.md' ';' -print | sort)

instruction_file="$copilot_home/copilot-instructions.md"
if [[ -f "$instruction_file" ]]; then
  tmp_file="$(mktemp "${instruction_file}.XXXXXX")"
  awk '
    $0 == "# wstack-start" { skipping = 1; next }
    $0 == "# wstack-end" { skipping = 0; next }
    !skipping { print }
  ' "$instruction_file" >"$tmp_file"
  cat "$tmp_file" >"$instruction_file"
  rm -f "$tmp_file"
fi

printf 'Uninstalled wstack registrations from %s\n' "$package_dir"
