# Installation and setup

**Goal:** install only the plugins you need, then run the setup owned by that plugin.

The published [`v0.4.2`](https://github.com/alsi-lawr/HUMANS.md/releases/tag/v0.4.2) marketplace
contains three independent plugins: [humans-md](Humans-md), [Casefile](Casefile), and [coding](Coding).
Start with `humans-md` for the standing contract; add the others only when their jobs apply.

## Install plugins

### Codex

```sh
codex plugin marketplace add alsi-lawr/humans-md-marketplace --ref v0.4.2
codex plugin add humans-md@humans-md

# Optional siblings
codex plugin add casefile@humans-md
codex plugin add coding@humans-md
```

### Claude

```sh
claude plugin marketplace add alsi-lawr/humans-md-marketplace@v0.4.2
claude plugin install humans-md@humans-md --scope user

# Optional siblings
claude plugin install casefile@humans-md --scope user
claude plugin install coding@humans-md --scope user
```

## Upgrading from 0.3.4

Version 0.4.0 changes how Casefile becomes available to the host. Casefile 0.3.4 installed workflow
and Codex model integration but did not ship or register an MCP executable. Version 0.4.0 ships
native executables and registers one only after its setup succeeds. Updating the marketplace and
plugin alone is therefore not a complete Casefile upgrade.

The 0.4.2 MCP surface publishes exact tool input schemas, serves independent reads and previews
concurrently, and checks preview freshness at the changed target rather than pinning the whole
Store. It retains exact previews internally, returns compact review envelopes, and applies by
`preview_id`. Routine work no longer creates a second confirmation; a record request or atomic
batch containing a deletion asks once. Initial Codex writer selection is permitted before tickets
exist when the new investigation already has its canonical empty progress log.

### Codex: clean upgrade

Casefile 0.3.4 configured agent definitions by their versioned plugin-cache paths. Installing the
0.4.2 package removes that old cache version before the new setup can replace those paths, which
causes missing-0.3.4-agent warnings if the integration is left active across the package swap.
Avoid that gap by removing the old Casefile-owned integration before changing the marketplace ref:

1. While the 0.3.4 marketplace and plugin are still present, invoke `casefile-codex-uninstall`.
   Review its preview and apply it. This restores only Casefile-owned catalog, feature, profile, and
   agent configuration, removes the old Casefile plugin, and preserves the marketplace, humans-md,
   coding, and unrelated configuration. If Casefile was installed but never set up, skip this step.
2. Replace the pinned marketplace snapshot and reinstall only the plugins you use:

```sh
codex plugin marketplace remove humans-md
codex plugin marketplace add alsi-lawr/humans-md-marketplace --ref v0.4.2

# Repeat only for plugins you already use
codex plugin add humans-md@humans-md
codex plugin add casefile@humans-md
codex plugin add coding@humans-md
```

3. Invoke the new `casefile-codex-setup`, select one explicit absolute activated planning Store and
   V1 or V2, review the setup preview, and apply it. Setup verifies and installs the matching
   bundled executable before registering the MCP binding. Restart Codex after it succeeds.
4. If you updated humans-md, rerun its `codex-setup` and review the contract update before applying
   it. Coding has no setup transaction.

The uninstall-before-upgrade step removes the 0.3.4 integration receipt from active use, so the
0.4.2 Casefile setup is a fresh binding. It does not remove or convert the selected planning Store.
Existing current-v1 Casefile records stay in place.

### Already switched and seeing warnings

Warnings naming missing paths below
`plugins/cache/humans-md/casefile/0.3.4/agents/` mean the 0.3.4 owned configuration survived after
Codex activated the newer package and pruned the old cache. They do not mean that planning data is
missing.

If `casefile-codex-setup` is available, invoke it immediately, retain the installed V1 or V2
multi-agent generation, select the absolute activated planning Store, review the preview, and apply
it. The receipt-aware 0.4.2 setup replaces the stale agent paths and the warnings stop after Codex
restarts.

If the warnings prevent the setup skill from loading, run the installed setup script directly. The
following example preserves V1; change the option to `v2` only when the existing receipt used V2:

```sh
plugin_root="$HOME/.codex/plugins/cache/humans-md/casefile/0.4.2"
python "$plugin_root/scripts/setup-codex.py" install \
  --plugin-root "$plugin_root" \
  --planning-root /absolute/path/to/activated-planning-store \
  --multi-agent-version v1

# After reviewing the preview, repeat the same command with --apply.
```

Do not manually delete the stale agent blocks or the receipt: setup owns their replacement and
rollback.

### Claude

Casefile 0.3.4 had no Claude Casefile setup transaction, so there are no old Casefile-owned agent
paths to remove. Replace the pinned marketplace snapshot and update only the plugins you use:

```sh
claude plugin marketplace remove humans-md
claude plugin marketplace add alsi-lawr/humans-md-marketplace@v0.4.2

# Repeat only for plugins you already use
claude plugin update humans-md@humans-md --scope user
claude plugin update casefile@humans-md --scope user
claude plugin update coding@humans-md --scope user
```

Then invoke `casefile-claude-setup`, select one explicit absolute activated planning Store, review
the preview, and apply the fresh executable binding. Restart Claude after it succeeds. Rerun
humans-md's `claude-setup` if that plugin was updated; coding needs no setup transaction.

## Run the setup that applies

- **humans-md:** after installation, invoke `codex-setup` in Codex or `claude-setup` in Claude.
  Review the preview before applying it. This setup manages only the standing global `AGENTS.md` or
  `CLAUDE.md` contract and keeps recovery state; it does not configure Casefile.
- **Casefile on Codex:** after installation, invoke `casefile-codex-setup` with one absolute
  activated planning Store. It binds the bundled executable as well as the selected model catalog,
  multi-agent runtime, profiles, and roles. Model availability comes from Codex's supported
  app-server protocol, not a debug command; Sol, Terra, Luna, and Spark must all be available.
  Review its plan before applying it. Setup reads, merges, and rewrites existing `[features]` and
  `[agents]` tables, and uninstall removes only Casefile-owned keys and tables even when Codex has
  inserted another table, such as `[marketplaces.humans-md]`, inside the managed region. It never
  replaces `AGENTS.md`.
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

The executable advertises all 12 tools with explicit JSON `inputSchema` values through the standard
MCP `tools/list` response. Queries are passed directly; preview operations use their documented
`request`, `operation`, or `investigation` wrapper; every apply operation accepts only
`{"preview_id":"provider-preview-…"}`. The live MCP session retains the complete immutable preview.
Its public review envelope contains the approval flag, operation counts and paths, diagnostics,
no-op state, and diff size/hash without repeating ticket bodies or byte arrays. Restart the host
after an upgrade so it discovers these definitions instead of retaining an earlier session's cached
schemas.

The stdio server may process snapshots, queries, and previews in parallel. Applies remain short,
serialized writes. Routine work applies without a separate confirmation; record deletions require
one confirmation for the whole atomic request or batch. Freshness is enforced on each changed
target, so unrelated Store changes may proceed without forcing every agent to repeat its preview.

## Optional Casefile CLI

Casefile setup installs the bundled executable for MCP use. The terminal and browser workbenches
remain optional operator-facing uses of the same CLI.

With Nix available, run the released CLI without building the repository yourself:

```sh
nix run github:alsi-lawr/HUMANS.md/v0.4.2#casefile -- --help
```

For the normal workflow, start with [Start and run a Casefile](Start-and-Run-a-Casefile). That guide
shows how to point the optional CLI at a Store; the workbench guides show the terminal and browser
commands.
