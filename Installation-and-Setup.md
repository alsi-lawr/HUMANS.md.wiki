# Installation and setup

**Goal:** install only the plugins you need, then run the setup owned by that plugin.

The published [`v0.4.0`](https://github.com/alsi-lawr/HUMANS.md/releases/tag/v0.4.0) marketplace
contains three independent plugins: [humans-md](Humans-md), [Casefile](Casefile), and [coding](Coding).
Start with `humans-md` for the standing contract; add the others only when their jobs apply.

## Install plugins

### Codex

```sh
codex plugin marketplace add alsi-lawr/humans-md-marketplace --ref v0.4.0
codex plugin add humans-md@humans-md

# Optional siblings
codex plugin add casefile@humans-md
codex plugin add coding@humans-md
```

### Claude

```sh
claude plugin marketplace add alsi-lawr/humans-md-marketplace@v0.4.0
claude plugin install humans-md@humans-md --scope user

# Optional siblings
claude plugin install casefile@humans-md --scope user
claude plugin install coding@humans-md --scope user
```

## Run the setup that applies

- **humans-md:** after installation, invoke `codex-setup` in Codex or `claude-setup` in Claude.
  Review the preview before applying it. This setup manages only the standing global `AGENTS.md` or
  `CLAUDE.md` contract and keeps recovery state; it does not configure Casefile.
- **Casefile on Codex:** after installation, invoke `casefile-codex-setup` with one absolute
  activated planning Store. It binds the bundled executable as well as the selected model catalog,
  multi-agent runtime, profiles, and roles. Model availability comes from Codex's supported
  app-server protocol, not a debug command; Sol, Terra, Luna, and Spark must all be available.
  Review its plan before applying it. It never replaces `AGENTS.md`.
- **Casefile on Claude:** invoke `casefile-claude-setup` with one absolute activated planning Store
  and review its plan before applying it.
- **coding on either host:** the installed package supplies its skills; no separate setup transaction
  is required.

Use an owning uninstall skill before manually removing a plugin: `codex-uninstall` or
`claude-uninstall` for humans-md, and `casefile-codex-uninstall` or
`casefile-claude-uninstall` for Casefile. Removing one plugin does not remove the marketplace or a
sibling plugin.

## Configure the Casefile MCP server

The Casefile package contains its complete supported executable matrix. Setup detects the host,
verifies the source-bound artifact manifest and selected SHA-256, copies the executable atomically
to a stable versioned user path, probes its identity, Provider contract, and 12 MCP tools, then
registers the exact absolute command and planning root. Unsupported hosts, invalid roots, tampered
artifacts, incompatible executables, and existing unowned `casefile` MCP bindings refuse before a
durable binding is left behind. Upgrades install side-by-side before switching; uninstall removes
only receipt-owned bindings and binaries.

Codex model discovery runs in a private configuration-free home, so project configuration and the
active Casefile-owned catalog cannot be mistaken for service availability. The app-server result
must match the fresh Codex cache used to construct Casefile's catalog. Safe file authentication and
environment API-key authentication are supported; keyring-only homes fail closed rather than
copying home-derived credentials. Scheduled checks without authenticated discovery report that
availability is unknown and leave drift issues untouched.

MCP runtime startup uses `casefile mcp-package --planning-root <absolute-root>` directly and needs
no Cargo, Rust, Python, Node, network, or `PATH` lookup. At the 0.4.0 candidate boundary, Codex
0.145.0 and Claude Code 2.1.217 had no direct marketplace OS/architecture selector, so both packages
carry all six binaries. Claude npm indirection was intentionally rejected to retain one symmetric
release path; this is a dated compatibility concession rather than a permanent vendor claim.

## Optional Casefile CLI

Casefile setup installs the bundled executable for MCP use. The terminal and browser workbenches
remain optional operator-facing uses of the same CLI.

With Nix available, run the released CLI without building the repository yourself:

```sh
nix run github:alsi-lawr/HUMANS.md/v0.4.0#casefile -- --help
```

For the normal workflow, start with [Start and run a Casefile](Start-and-Run-a-Casefile). That guide
shows how to point the optional CLI at a Store; the workbench guides show the terminal and browser
commands.
