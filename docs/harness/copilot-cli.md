# wstack in Copilot CLI

This is the active harness guide for GitHub Copilot CLI.

## Startup

New sessions load:

- `$COPILOT_HOME/copilot-instructions.md`
- personal skills from `~/.agents/skills`
- the registered custom skill directory
  `<wstack project>/skills`
- custom agents from `$COPILOT_HOME/agents`

The startup instruction loads `skills/wstack-mode/SKILL.md` for
non-trivial engineering work.

## Tool mapping

Use `adapters/copilot.md` as the authoritative map. In particular:

| Upstream term | Copilot action |
|---|---|
| `Task` | `task` tool |
| `generalPurpose` | `agent_type: general-purpose` |
| readonly worker | `agent_type: explore` |
| `AskQuestion` | `ask_user` |
| todolist | session todo state |
| Cursor `/loop` | scheduled prompt or dynamic workflow |
| Cursor Automation | scheduled prompt or dynamic workflow |
| Cursor cloud worker | local or isolated worktree |
| Bugbot | existing forge review threads and checks |

## Models

If the current user request explicitly names a model that the session exposes,
every delegated task uses that exact model. Use the highest normal reasoning
setting and a long context tier when the model supports them. If the named
model is unavailable, stop and report the exact blocker without substituting.

Without an explicit override, every delegated task uses:

- primary model: `mai-code-2`
- reasoning effort: `high`
- context tier: `long_context`

If `mai-code-2` is unavailable, retry the same task once with
`gpt-6.2-sol` at `high` reasoning and `long_context`. Report the fallback.

Never use Auto or an Anthropic fallback. An explicit override does not remove
these prohibitions.

## Unsupported features

Skip only the unsupported Cursor-only operation. Record one line with the
operation and the reason. Continue the rest of the playbook when its result
does not depend on the skipped operation.
