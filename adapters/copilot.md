# wstack adapter

Use this adapter for every wstack skill in Copilot CLI.

## Model policy

If the current request explicitly names a model that the session exposes, use
that exact model for every delegated task. Use `high` reasoning and
`long_context` when the model supports them. Do not silently substitute another
model. If the named model is unavailable, stop and report the exact blocker.

Without an explicit model override, use `mai-code-2` for every delegated task.
Set reasoning effort to `high` and context tier to `long_context`. If
`mai-code-2` is unavailable, retry the same task once with `gpt-6.2-sol`, also
at `high` reasoning and `long_context`. Report the fallback in the result. Do
not try another model after that fallback.

Never select, request, or fall back to an Anthropic model. Never use Auto.
An explicit model override does not remove these prohibitions. If both
`mai-code-2` and `gpt-6.2-sol` are unavailable, stop and report the exact
blocker.

Do not reproduce an original wstack model table that conflicts with this policy.

## Tool mapping

| wstack or Cursor term | Copilot equivalent |
|---|---|
| `Task` or `Agent` | `task` |
| `generalPurpose` | `agent_type: general-purpose` |
| `Explore` or readonly worker | `agent_type: explore` |
| `run_in_background: true` | background task mode |
| `AskQuestion` | `ask_user` |
| todolist | session `todos` table or the built-in task list |
| Cursor skill | load the matching `SKILL.md` with the skill tool when listed, or read the local path |
| `environment: cloud` | isolated worktree when the task supports one |
| `environment: local` | normal local task |
| project worker | Copilot custom agent or general-purpose subagent |
| `/loop` | scheduled prompt or dynamic workflow |
| Cursor custom mode | personal startup instructions |
| Bugbot | read and assess existing PR comments with GitHub or the forge CLI |
| Cursor Automation | Copilot scheduled prompt or dynamic workflow |

If Copilot does not expose a mapped tool, skip only that step and record the
reason. Do not pretend the step ran.

## Delegation rules

Keep the parent responsible for the plan, integration, and final verification.
Give each worker a narrow goal, exact scope, file pointers, a done predicate, and
a result format of `PASS`, `ISSUES`, or `BLOCKED`.

Never spawn a panel or race that requires an unknown or Anthropic model.
Use independent model workers only when separate context materially helps.

## Startup behavior

For every non-trivial engineering task, load
`skills/wstack-mode/SKILL.md` and let it select one playbook.
Specialized user skills take priority when their trigger is exact.
Repository instructions take priority over this package for repository-specific
behavior.
