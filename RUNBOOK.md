# wstack runbook

## Prerequisites

- GitHub Copilot CLI on `PATH`
- `python3`, `rg`, `find`, and standard POSIX shell tools
- GitHub Copilot if you want to start GitHub Copilot CLI sessions

Run:

```bash
./wstack doctor
```

## Project layout

```text
wstack/
  wstack                            entry-point CLI
  plugin.json                      Copilot plugin metadata
  adapters/copilot.md              Copilot tool and model policy
  agents/                          personal worker agents
  docs/harness/copilot-cli.md      Copilot CLI harness guide
  scripts/                         install, uninstall, and verification
  skills/                          61 Copilot skills
  skills/wstack-engine/playbooks/  22 engineering workflows
```

## Installation

```bash
git clone https://github.com/wtgline/wstack.git
cd wstack
./wstack install
```

Installation writes only inside the user's home:

- `$COPILOT_HOME/agents/`
- `~/.agents/skills/`
- `$COPILOT_HOME/settings.json`
- `$COPILOT_HOME/copilot-instructions.md`

It does not require `sudo`.

## Verify startup

Run:

```bash
./wstack verify
copilot skill list --json | python3 -m json.tool
copilot instruction list
```

Expected:

- 61 wstack skills are enabled.
- `wstack-worker`, `wstack-agent`, and `comment-sicko` resolve from
  `$COPILOT_HOME/agents`.
- `copilot-instructions.md` contains the `wstack-start` and
  `wstack-end` markers.

Start a new session because Copilot discovers startup instructions when the
session begins.

## Common failures

### Skills are missing

Run:

```bash
./wstack install
./wstack status
```

Check that the source directory still exists. The personal skill links point to
this checkout.

### A worker agent is missing

Run:

```bash
ls -l "$HOME/.copilot/agents"
./wstack install
```

Only links pointing into this project are replaced.

### A new session does not apply the mode

Check:

```bash
copilot instruction list
```

Then start a new session. Existing sessions keep the startup context they loaded.

### The package asks for a Cursor-only feature

Read `adapters/copilot.md`. The Copilot adapter maps supported operations to
Copilot tools. If no equivalent exists, the workflow must name the skipped step
and its reason.

### A model override is requested

If the current request explicitly names a model that the session exposes, use
that exact model. If it is unavailable, stop and report the exact blocker.
Never silently substitute another model. Auto and Anthropic models remain
prohibited.
Run:

```bash
rg -n 'claude-|auto|inherit-parent' skills
```

Some historical model names can remain in upstream reference guides. Without
an explicit override, active skills must route to `mai-code-2`, then
`gpt-6.2-sol` once.

## Update

Pull the catalog repository and reinstall:

```bash
git pull
./wstack install
```

The installer refreshes registrations without duplicating the startup block.

## Uninstall

```bash
./wstack uninstall
```

The command removes only links and instructions owned by this package. It leaves
other personal skills, agents, and startup instructions unchanged.
