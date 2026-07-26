# Installation and setup

The marketplace contains three independent plugins. Install `humans-md` when you want the standing
behaviour contract, then add either optional sibling as needed.

## Codex

```sh
codex plugin marketplace add alsi-lawr/humans-md-marketplace --ref v0.3.1
codex plugin add humans-md@humans-md

# Optional siblings
codex plugin add casefile@humans-md
codex plugin add coding@humans-md
```

After installing `humans-md`, invoke its `codex-setup` skill. Review the preview before approving
the apply step, then restart Codex. Setup manages only the global `AGENTS.md` contract and stores
recovery state beneath `~/.codex/backups/humans-md/`.

After installing `casefile`, invoke `casefile-codex-setup` if you want its Codex model catalog,
multi-agent runtime, profiles, and role bindings. The compatible default is multi-agent V1. Select
V2 only with Codex 0.145.0 or newer. The Casefile receipt is separate from the core contract
receipt, and Casefile setup never replaces `AGENTS.md`.

Starting with 0.3.0, Casefile asks you to select the Codex implementation-writer model and reasoning
effort when a new Casefile starts. See
[Casefile Strategies and Writer Selection](Casefile-Strategies-and-Writer-Selection) for runtime
compatibility, reselection, and read-only strategy inspection.

The `coding` plugin has no setup transaction.

## Claude

```sh
claude plugin marketplace add alsi-lawr/humans-md-marketplace@v0.3.1
claude plugin install humans-md@humans-md --scope user

# Optional siblings
claude plugin install casefile@humans-md --scope user
claude plugin install coding@humans-md --scope user
```

After installing `humans-md`, invoke its `claude-setup` skill. Review the focused diff and retain
the displayed approval fingerprint for the apply step. Setup manages only the global `CLAUDE.md`
contract and records recovery state beneath the Claude configuration directory.

Casefile and coding supply their Claude skills and agents without taking ownership of the standing
contract.

## Uninstall and recovery

Use the owning uninstall skill before manually removing a plugin:

- `codex-uninstall` or `claude-uninstall` restores the prior standing contract and removes only
  `humans-md`;
- `casefile-codex-uninstall` restores only Casefile-owned Codex catalog and configuration state and
  removes only `casefile`.

No plugin lifecycle removes the shared marketplace or a sibling plugin.

## Legacy installations

The supported path is a clean installation of a current release. The retired `0.1.5 -> 0.2.0`
upgrade helper is not a supported path for later releases. Recover or remove an old installation
using its own version's tooling before installing a current package.
