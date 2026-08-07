# humans-md

**Goal:** install a standing behaviour contract for coding agents, with an explicit preview, apply,
and recovery path.

Use this product when you want a durable global `AGENTS.md` contract for Codex or `CLAUDE.md` contract
for Claude. It establishes how an agent should work; it is not a project-specific task plan or a
Casefile workflow.

## Set up the standing contract

1. [Install `humans-md`](Installation-and-Setup) from the `v0.4.3` marketplace.
2. In Codex, invoke `codex-setup`; in Claude, invoke `claude-setup`.
3. Review the displayed preview before approving the apply step, then restart the host if prompted.

The setup owns only the standing contract and its recovery receipt. It does not install or configure
Casefile, choose models, or modify a repository’s project files.

## Apply a repository contract deliberately

Use the `contract-bootstrap` skill only when a human explicitly asks to preview or apply the
packaged contract to a specific repository file. It shows the full diff first, requires authority to
replace a different destination, and preserves the old file before an approved replacement.

## Recover or remove it

Use `codex-uninstall` or `claude-uninstall` before manually removing the plugin. The owning tool
restores its saved standing-contract state and removes only `humans-md`; it leaves the shared
marketplace and any [Casefile](Casefile) or [coding](Coding) sibling installed.
