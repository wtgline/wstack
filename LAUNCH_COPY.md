# WStack launch copy

Use these drafts as starting points. Replace examples only with work you actually
ran and include the proof output.

## GitHub release

### WStack v0.1.1: rigorous workflows for GitHub Copilot CLI

WStack is a Copilot-native engineering stack for work that needs more than a
one-shot answer. It routes investigation, design, implementation, review, and
verification through 61 reusable skills and 22 playbooks.

Install the skills:

```bash
npx skills add wtgline/wstack
```

Or install the complete personal stack:

```bash
git clone https://github.com/wtgline/wstack.git
cd wstack
./wstack install
```

This release adds a conversion-focused README, terminal demo, Copilot plugin
validation, GitHub Pages guide, contribution templates, and release checks.

Repository: https://github.com/wtgline/wstack  
Guide: https://wtgline.github.io/wstack/

## LinkedIn

I published WStack, a rigorous engineering workflow stack for GitHub Copilot CLI.

The goal is simple: stop treating a coding-agent prompt as a one-shot request.
WStack helps Copilot route non-trivial work through evidence, explicit data
design, bounded subagents, adversarial review, and proof against the real
artifact.

It includes 61 skills, 22 playbooks, and 3 agents. Start with:

```bash
npx skills add wtgline/wstack
```

Repository: https://github.com/wtgline/wstack  
Guide: https://wtgline.github.io/wstack/

If you use it on a real bug, architecture decision, or PR review, I would value
the exact command and what it caught.

## X

I published WStack: 61 Agent Skills and 22 rigorous engineering playbooks for
GitHub Copilot CLI.

Investigate -> design -> implement -> interrogate -> verify the real artifact.

`npx skills add wtgline/wstack`

https://github.com/wtgline/wstack

## Hacker News

**WStack: rigorous engineering workflows for GitHub Copilot CLI**

WStack is a Copilot-native adaptation of Cursor's pstack workflows. It routes
non-trivial engineering tasks through focused playbooks for investigation,
design, bugs, refactoring, performance, review, and shipping.

The repository includes 61 Agent Skills, 22 playbooks, and 3 reusable agents.
The part I expect to be most useful is not prompt volume; it is the requirement
that a result survive independent review and a real runtime check.

It is installable with `npx skills add wtgline/wstack`.

I would especially value feedback from people using Copilot on larger
codebases: where the routing helps, where it adds overhead, and what proof
commands are missing.

## Reddit

Title: **WStack: 61 rigorous engineering workflows for GitHub Copilot CLI**

I adapted the reusable engineering parts of Cursor's pstack to Copilot CLI and
published them as WStack. The stack can investigate and reproduce failures,
shape architecture, delegate bounded work, run adversarial review, and require
proof from tests or the real runtime.

Install:

```bash
npx skills add wtgline/wstack
```

Repository and guide: https://github.com/wtgline/wstack

I am looking for concrete failure reports and real workflow examples, not star
exchanges. What is the first Copilot task on your project where a structured
workflow would be useful?

## Case-study outline

Publish only with real evidence:

1. The original user goal and failure.
2. The WStack skill or playbook selected.
3. The root-cause evidence.
4. The smallest fix or design decision.
5. The independent review finding.
6. The exact verification commands and output.
7. One limitation or place WStack added overhead.
8. The reproducible repository link or public artifact.

## Awesome Copilot external-plugin submission

- Name: `wstack`
- Version: `0.1.1`
- Repository: `wtgline/wstack`
- Plugin path: `/`
- Ref: `v0.1.1`
- License: `MIT`
- Author: `wtgline`
- Author URL: `https://github.com/wtgline`
- Homepage: `https://wtgline.github.io/wstack/`
- Keywords: `github-copilot`, `agent-skills`, `developer-tools`,
  `engineering-workflows`, `subagents`, `verification`
- Description: Rigorous investigation, implementation, review, and verification
  workflows for GitHub Copilot CLI.
