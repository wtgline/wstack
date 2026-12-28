---
name: wstack-setup-legacy
description: "Compatibility entry point for wstack setup. Installs and verifies the shared personal package from its project directory."
disable-model-invocation: true
---
## Copilot adapter precedence

Read `../../adapters/copilot.md` before this skill. Use that mapping for tools, workers, and model choices. It overrides Cursor-era defaults.


# Set up wstack in Copilot

Read `../../adapters/copilot.md` first.

Run these commands from the `wstack` project directory:

1. `./scripts/verify-package.sh`
2. `./wstack install`
3. `./wstack verify`

An explicit model named in the current request overrides the default when the
session exposes that model. The default delegated model is `mai-code-2` with
`high` reasoning and `long_context`. If it is unavailable, retry once with
`gpt-6.2-sol` at the same effort and context tier. Never write a Cursor model
rule, use Auto, or select an Anthropic fallback.

Report the package path, discovered skill count, worker-agent state, and startup
instruction state.
