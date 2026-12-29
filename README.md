# WStack

**Rigorous engineering workflows for GitHub Copilot CLI.**

WStack turns a vague coding-agent request into an inspectable workflow: understand
the system, choose the smallest design, implement, review adversarially, and prove
the result on the real artifact.

[![Release](https://img.shields.io/github/v/release/wtgline/wstack?display_name=tag)](https://github.com/wtgline/wstack/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/61-agent%20skills-2ea44f)](skills)
[![Playbooks](https://img.shields.io/badge/22-playbooks-2ea44f)](skills/wstack-engine/playbooks)

```bash
npx skills add wtgline/wstack
```

![WStack routes a task through design, implementation, review, and verification](assets/wstack-demo.gif)

## Why WStack

Most coding-agent prompts describe an outcome. WStack adds the operating method:

- **Start with evidence.** Reproduce or trace behavior before changing it.
- **Name the data shape first.** Make architecture explicit before implementation.
- **Use the smallest complete change.** Delete dead paths instead of building over them.
- **Review independently.** `interrogate`, `blast-radius`, and `swarm` find provable issues.
- **Verify the real artifact.** Run the feature, test, benchmark, or user path, not a proxy.
- **Resume without rediscovery.** Checkpoints and decision trails preserve the current state.

The package contains **61 skills**, **22 task playbooks**, and **3 reusable agents**
adapted for GitHub Copilot CLI.

## Choose the install

### Install the skills

Use the Agent Skills CLI when you want the skill catalog without personal agents
or global startup instructions:

```bash
npx skills add wtgline/wstack
```

### Install the complete Copilot stack

The complete installer links skills and agents, adds one marked startup block,
and verifies discovery:

```bash
git clone https://github.com/wtgline/wstack.git
cd wstack
./wstack doctor
./wstack install
```

Start a new Copilot session after installation. The startup instruction loads
`wstack-mode` for non-trivial engineering work while repository-specific rules
remain higher priority.

### Install as a Copilot plugin

```bash
copilot plugin install wtgline/wstack
```

## Start with the outcome

You normally do not need to choose a skill. State the work and its proof:

```text
Investigate why attachment retries create duplicates. Reproduce the failure,
trace the first bad state transition, fix it, and run the smallest end-to-end
proof.
```

WStack selects a playbook, loads focused skills, and creates verifiable phases.
Common entry points include:

| Task | Workflow |
|---|---|
| Understand a subsystem | `/how` |
| Diagnose a regression | `/wstack-mode Fix...` |
| Design a new boundary | `/architect` |
| Challenge a proposal | `/interrogate` |
| Review independent areas | `/swarm` |
| Build test-first | `/tdd` |
| Check a state machine | `/statechart` |
| Preserve long-run decisions | `/show-me-your-work` |

## Flagship workflows

### `bug-fix`: reproduce before repair

1. Establish the failing behavior.
2. Trace the symptom to the first bad boundary or state transition.
3. Fix the root cause.
4. Add the cheapest focused regression proof.
5. Run the matching project test and end-to-end path.

### `architect`: make the shape inspectable

Sketch data types, signatures, ownership, concurrency, and module boundaries
before implementation locks in the wrong shape. Competing architectures move
to `arena`; contested proposals move to `interrogate`.

### `interrogate`: keep only provable findings

Independent reviewers try to break the change, but each survives only when it
can be demonstrated from the diff, code path, existing checks, or a focused run.
The result separates blockers from noise.

## Package

| Component | What it provides |
|---|---|
| `skills/` | 61 focused skills and supporting references |
| `skills/wstack-engine/playbooks/` | 22 ordered engineering workflows |
| `agents/` | `wstack-worker`, `wstack-agent`, and `comment-sicko` |
| `adapters/copilot.md` | Copilot tool mapping and model policy |
| `scripts/` | Idempotent install, uninstall, status, and verification |
| `docs/wstack-guide.html` | Full parity and usage guide |

See the [complete guide](docs/wstack-guide.html) for the skill catalog, playbook
matrix, Copilot parity notes, and daily recipes.

## Verify

```bash
./wstack doctor
./wstack status
./wstack verify
```

Expected result:

```text
Package OK: 61 skills, 22 playbooks
Discovered 61 enabled skills
Install OK: startup instruction, worker agents, and all skills discovered
```

The package verification is also safe to run without installing WStack:

```bash
./scripts/verify-package.sh
```

## Adaptation and attribution

WStack is a downstream adaptation of
[`cursor/plugins/pstack`](https://github.com/cursor/plugins/tree/main/pstack)
`0.15.48` for GitHub Copilot CLI.

This project is not affiliated with Cursor, GitHub, or Microsoft. Upstream MIT
attribution is preserved in [LICENSE](LICENSE), [NOTICE.md](NOTICE.md), and
[UPSTREAM.txt](UPSTREAM.txt). Adapted files remain subject to their applicable
licenses.

## Contributing

WStack values reusable, testable workflow improvements over more prompt text.
See [CONTRIBUTING.md](CONTRIBUTING.md) for the expected shape of a change and
the verification gates.

Report security concerns through [SECURITY.md](SECURITY.md).
