# Installation and setup

**Goal:** install only the plugins you need, then run the setup owned by that plugin.

The published [`v0.3.4`](https://github.com/alsi-lawr/HUMANS.md/releases/tag/v0.3.4) marketplace
contains three independent plugins: [humans-md](Humans-md), [Casefile](Casefile), and [coding](Coding).
Start with `humans-md` for the standing contract; add the others only when their jobs apply.

## Install plugins

### Codex

```sh
codex plugin marketplace add alsi-lawr/humans-md-marketplace --ref v0.3.4
codex plugin add humans-md@humans-md

# Optional siblings
codex plugin add casefile@humans-md
codex plugin add coding@humans-md
```

### Claude

```sh
claude plugin marketplace add alsi-lawr/humans-md-marketplace@v0.3.4
claude plugin install humans-md@humans-md --scope user

# Optional siblings
claude plugin install casefile@humans-md --scope user
claude plugin install coding@humans-md --scope user
```

## Run the setup that applies

- **humans-md:** after installation, invoke `codex-setup` in Codex or `claude-setup` in Claude.
  Review the preview before applying it. This setup manages only the standing global `AGENTS.md` or
  `CLAUDE.md` contract and keeps recovery state; it does not configure Casefile.
- **Casefile on Codex:** after installation, invoke `casefile-codex-setup` if you want its model
  catalog, selected multi-agent runtime, profiles, and role integration. Review its plan before
  applying it. It never replaces `AGENTS.md`.
- **Casefile on Claude and coding on either host:** the installed package supplies its skills; no
  separate setup transaction is required.

Use an owning uninstall skill before manually removing a plugin: `codex-uninstall` or
`claude-uninstall` for humans-md, and `casefile-codex-uninstall` for Casefile’s Codex integration.
Removing one plugin does not remove the marketplace or a sibling plugin.

## Optional Casefile CLI

Installing the Casefile plugin gives your agent the workflow skills. It does **not** install a
`casefile` executable. The optional CLI reads, validates, and displays a centralized planning Store;
it is needed only for commands such as the terminal and browser workbenches.

With Nix available, run the released CLI without building the repository yourself:

```sh
nix run github:alsi-lawr/HUMANS.md/v0.3.4#casefile -- --help
```

For the normal workflow, start with [Start and run a Casefile](Start-and-Run-a-Casefile). That guide
shows how to point the optional CLI at a Store; the workbench guides show the terminal and browser
commands.
