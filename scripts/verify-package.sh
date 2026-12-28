#!/usr/bin/env bash
set -euo pipefail

package_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

[[ -f "$package_dir/adapters/copilot.md" ]]
[[ -f "$package_dir/skills/wstack-mode/SKILL.md" ]]
[[ -f "$package_dir/agents/wstack-worker.md" ]]
rg -q 'mai-code-2' "$package_dir/adapters/copilot.md"
rg -q 'gpt-6.2-sol' "$package_dir/adapters/copilot.md"
rg -q 'retry the same task once' "$package_dir/adapters/copilot.md"
rg -q 'current request explicitly names a model that the session exposes' "$package_dir/adapters/copilot.md"
rg -q 'that exact model' "$package_dir/adapters/copilot.md"
rg -q 'current user request explicitly names a model that the session exposes' "$package_dir/scripts/install-local.sh"
rg -q 'that exact model' "$package_dir/scripts/install-local.sh"

skill_count="$(find "$package_dir/skills" -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')"
playbook_count="$(find "$package_dir/skills/wstack-engine/playbooks" -type f -name '*.md' | wc -l | tr -d ' ')"

[[ "$skill_count" -ge 59 ]]
[[ "$playbook_count" -eq 22 ]]

if rg -n -i \
  'model:[[:space:]]*claude|subagent_type:[[:space:]]*"?claude|anthropic model fallback|claude-opus' \
  "$package_dir/skills/wstack-mode" "$package_dir/skills/wstack-setup" \
  "$package_dir/agents" "$package_dir/adapters"; then
  echo "Found forbidden executable model routing." >&2
  exit 1
fi

if rg -n '^is_background:' "$package_dir/agents"; then
  echo "Found an unsupported custom-agent field." >&2
  exit 1
fi

printf 'Package OK: %s skills, %s playbooks\n' "$skill_count" "$playbook_count"
