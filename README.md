# wstack

Rigorous engineering workflows for GitHub Copilot CLI.

## Fork and attribution

`wstack` is a downstream fork and adaptation of
[`cursor/plugins/pstack`](https://github.com/cursor/plugins/tree/main/pstack)
`0.15.48` for GitHub Copilot CLI.

This repository is not affiliated with Cursor, GitHub, or Microsoft. It preserves
the upstream MIT license and attribution in `LICENSE`, `NOTICE.md`, and
`UPSTREAM.txt`. Files derived from pstack remain subject to that license.

## What it adds

- 61 reusable Copilot skills
- 22 engineering playbooks
- `wstack-mode`, the default router for non-trivial engineering tasks
- Three personal agents: `wstack-worker`, `wstack-agent`, and
  `comment-sicko`
- Copilot mappings for Cursor-only tools and features
- Explicit user-requested models override the default when the session exposes
  them
- Default delegation settings: `mai-code-2`, `high` reasoning, and
  `long_context`, with one fallback to `gpt-6.2-sol`
- A ban on Auto and Anthropic fallbacks

## Install

Clone the repository, then run:

```bash
git clone https://github.com/wtgline/wstack.git
cd wstack
./wstack doctor
./wstack install
```

The installer:

1. Registers `skills/` with Copilot.
2. Creates personal skill links for Copilot discovery.
3. Registers the worker agents under `$COPILOT_HOME/agents`.
4. Adds a marked startup block to
   `$COPILOT_HOME/copilot-instructions.md`.
5. Verifies all skills, agents, and startup instructions.

Start a new Copilot CLI session after installation.

## Use it

For normal engineering work, state the goal and how to verify it. The startup
instruction loads `wstack-mode` for non-trivial tasks.

Example:

```text
Investigate why message edits return 401 in the local lab. Reproduce it,
trace the root cause, fix it, and run the smallest end-to-end test.
```

For direct invocation:

```text
/wstack-mode
```

Use a specific skill when you already know the workflow:

```text
/investigate
/bug-fix
/architect
/interrogate
/swarm
/tdd
/technical-writing
```

To start a dedicated worker:

```bash
copilot --agent wstack-worker \
  --model mai-code-2 \
  --reasoning-effort high
```

If the request explicitly names another available model, pass that exact model
instead. Do not silently substitute it if it is unavailable. Without an
override, retry an unavailable MAI Code 2 worker once with
`--model gpt-6.2-sol`. Do not use Auto or an Anthropic fallback.

The same personal agent is also available from Copilot CLI:

```bash
copilot --agent wstack-worker
```

Repository-specific skills and instructions take priority. The Copilot adapter
in `adapters/copilot.md` owns tool names and model policy. Upstream Cursor guides
under `docs/guide/` are reference-only.

## Maintain

Check the package:

```bash
./wstack doctor
./wstack status
./wstack verify
```

After pulling an update, run:

```bash
./wstack install
```

The installer is idempotent. It replaces only the marked wstack block and
symlinks owned by this project.

Uninstall:

```bash
./wstack uninstall
```

Uninstall removes personal registrations and startup instructions. It does not
delete this project.

See [RUNBOOK.md](RUNBOOK.md) for troubleshooting and the project layout.
Open [docs/wstack-guide.html](docs/wstack-guide.html) for the visual capability and usage guide.
