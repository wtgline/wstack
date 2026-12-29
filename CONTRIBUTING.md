# Contributing to WStack

WStack improves coding-agent workflows. Contributions should make the agent
more rigorous, easier to verify, or easier to adopt.

## Good contributions

- A focused skill with a clear trigger and a verifiable outcome.
- A playbook that names its phases and proof.
- A Copilot integration fix with a clean-install test.
- A documentation example tied to a real task.
- A regression check for an installation or discovery failure.

Avoid generic advice that a current coding model already follows without adding
specialized workflow, evidence, or enforcement.

## Before changing a skill

1. Start from the smallest trigger that needs dedicated behavior.
2. Keep `name` aligned with the folder name.
3. Keep `description` specific enough for automatic routing.
4. Reference bundled files by stable relative paths.
5. Add an observable example or check for nontrivial behavior.

The repository treats [adapters/copilot.md](adapters/copilot.md) as the source
of truth for Copilot tool names and model routing.

## Development

```bash
./scripts/verify-package.sh
npx skills add "$PWD" --list -y
copilot --plugin-dir "$PWD" plugin list
```

For installation changes, also run:

```bash
./wstack install
./wstack verify
```

## Pull requests

- Explain the user-visible outcome in the title.
- State why the change belongs in WStack.
- Include the exact verification commands and results.
- Keep upstream-derived changes attributable in `UPSTREAM.txt`.
- Update `CHANGELOG.md` for release-visible behavior.

## Release policy

WStack uses semantic versions. Skill additions and behavior changes require a
version bump in both plugin manifests and a changelog entry.
