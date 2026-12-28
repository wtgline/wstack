---
name: wstack-mode
description: "Default engineering router for rigorous Copilot work. Use for any non-trivial investigation, design, implementation, debugging, review, migration, performance, verification, or shipping task. Selects a wstack playbook and adapts Cursor-era instructions for GitHub Copilot CLI."
---

# wstack mode

Read `../../adapters/copilot.md` before any work.

This skill routes non-trivial engineering work to one wstack playbook while
preserving Copilot's tool names, model policy, and repository instructions.

## First actions

1. Restate the smallest useful outcome and the done predicate.
2. Read the repository instructions that apply to the target files.
3. Classify the task:
   - question or architecture trace: `investigation`
   - defect: `bug-fix`
   - performance problem: `perf-issue`
   - sustained metric improvement: `hillclimb`
   - new behavior: `feature`
   - behavior-preserving reshape: `refactoring`
   - cheap comparison or uncertain approach: `prototype`
   - large or long-running task: `multi-phase-plan`, `autonomous-run`, or `figure-it-out`
   - PR readiness: `babysit`
   - release or merge: `shipping`
4. Read the selected playbook from `../wstack-engine/playbooks/`.
5. Copy its verifiable phases into the session todo list.
6. Execute one verifiable phase at a time.

## Core rules

- Start from the current repository and preserve unrelated work.
- Name the data shape before adding logic across a function boundary.
- Prefer deletion and the smallest complete design.
- Put validation at system boundaries. Keep internal types trusted.
- Prove behavior with a targeted runtime or test command, not compilation alone.
- Make each phase end in a checkable state.
- Delegate only work that benefits from separate context.
- Review every delegated result. A report is not proof.
- Keep external writes reversible. Pause for deployment, deletion, force-push,
  or a message sent to another person.

## Routing skills

Load these wstack skills when the work calls for them:

- `architect`: design across a boundary
- `swarm`: parallel independent work
- `arena`: compare competing implementations
- `interrogate`: adversarial review
- `tdd`: behavior-first regression work
- `no-comments`: remove comments that duplicate code
- `unslop`: remove vague or inflated prose
- `technical-writing`: reader-facing engineering documents
- `show-me-your-work`: long-run decision trail
- `principle-*`: the exact engineering principle that changes a decision

## Model policy

If the current user request explicitly names a model that the session exposes,
set that exact model for every subagent. Use `high` reasoning and
`long_context` when supported. If the named model is unavailable, stop and
report the blocker without substituting another model.

Otherwise, set `model: mai-code-2`, reasoning effort `high`, and context tier
`long_context`. If `mai-code-2` is unavailable, retry once with `gpt-6.2-sol`
at the same effort and context tier, then report that the fallback ran. Never
use Auto or an Anthropic fallback.

## Final check

Do not declare completion until the requested artifact exists and the smallest
test that proves the behavior passes. Report blockers with the exact command or
tool error.
