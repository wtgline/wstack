---
name: wstack-setup
description: "Install or verify the user's personal wstack package across Copilot CLI Copilot sessions."
---

# Set up wstack

Use this skill when the user asks to install, repair, verify, or update the
personal wstack package.

1. Resolve this skill's project directory.
2. Run `./scripts/verify-package.sh`.
3. Run `./wstack install` if registration is missing or stale.
4. Run `./wstack verify`.
5. Report the exact discovered skill count, custom agent state, and startup
   instruction state.

The package is shared by personal Copilot configuration. Repository-specific
instructions still take priority.
