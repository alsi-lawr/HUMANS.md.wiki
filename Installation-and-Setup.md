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

## Upgrading from 0.3.4

Version 0.4.0 changes how Casefile becomes available to the host. The 0.3.4 package installed the
workflow and Codex model integration but did not ship or register a Casefile MCP executable. Version
0.4.0 ships native executables and registers one only after the owning Casefile setup succeeds.
Updating the marketplace and plugin alone is therefore not a complete Casefile upgrade.

If the marketplace was added at the pinned `v0.3.4` ref, replace that marketplace snapshot with the
new pinned ref, then reinstall or update each plugin you already use:

### Codex

```sh
codex plugin marketplace remove humans-md
codex plugin marketplace add alsi-lawr/humans-md-marketplace --ref v0.4.0

# Repeat only for plugins you already use
codex plugin add humans-md@humans-md
codex plugin add casefile@humans-md
codex plugin add coding@humans-md
```

### Claude

```sh
claude plugin marketplace remove humans-md
claude plugin marketplace add alsi-lawr/humans-md-marketplace@v0.4.0

# Repeat only for plugins you already use
claude plugin update humans-md@humans-md --scope user
claude plugin update casefile@humans-md --scope user
claude plugin update coding@humans-md --scope user
```

Then complete the product-specific upgrade:

- **Casefile on Codex:** do not run the 0.3.4 uninstall first unless you intend to remove the
  integration. Keeping its receipt lets 0.4.0 perform the owned upgrade. Invoke
  `casefile-codex-setup`, select one explicit absolute activated planning Store, retain the installed
  V1 or V2 multi-agent generation, review the complete preview, and apply it. Setup verifies and
  installs the matching bundled executable side-by-side before switching the MCP binding. Restart
  Codex after it succeeds.
- **Casefile on Claude:** 0.3.4 had no Casefile setup transaction. Invoke the new
  `casefile-claude-setup`, select one explicit absolute activated planning Store, review the complete
  preview, and apply it as a fresh binding. Restart Claude after it succeeds.
- **Casefile planning data:** existing current-v1 records stay in place; this release does not
  require Store conversion.
- **humans-md:** rerun its owning `codex-setup` or `claude-setup` and review the contract update before
  applying it.
- **coding:** no setup transaction is required after the package update.

If Casefile 0.3.4 was installed in Codex but never set up, treat 0.4.0 as a fresh Casefile setup. Do
not manually copy an executable, edit the `casefile` MCP binding, or delete receipt state; the setup
and uninstall skills own those paths and preserve unrelated plugins, marketplaces, and MCP servers.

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
