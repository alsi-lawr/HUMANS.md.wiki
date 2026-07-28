# Start and run a Casefile

**Goal:** turn a repository request into a reviewed, traceable piece of work without losing the
human decisions behind it.

| Surface               | What it does                                                                                                                                   |
| --------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| Casefile skills       | Guide the governed workflow and ask for the decisions that need a human.                                                                       |
| Casefile Provider/MCP | Exposes typed capability, query, preview, and apply operations over one fixed planning Store.                                                  |
| Casefile CLI          | Reads and displays the Store and retains explicit human and recovery operations when MCP is unavailable or intentionally does not expose them. |
| Planning Store        | Holds the durable request, decisions, tickets, strategy, evidence, boards, and progress log.                                                   |

## Start with the workflow

Ask the installed `casefile` skill to investigate a bounded request. It will map the project, open an
investigation, show the compatible investigation strategies, and wait for your choice:

```text
Investigate this repository with Casefile. Preserve accepted findings as governed tickets, show me
the compatible investigation strategies, and wait for my selection.
```

A normal run is deliberately sequential:

1. **Investigate.** Gather evidence and propose tickets; workers do not reserve or dispose tickets.
2. **Review.** Choose a review shape, then accept, reject, or revise the proposed tickets.
3. **Implement.** Choose strict ticket-batch execution, ticket batch with read-only look-ahead, or
   a bounded pipeline, then select an implementation writer where the adapter supports it.
4. **Verify and close.** Review the immutable implementation commit, retain evidence, and reconcile
   the investigation.

Casefile asks before choices that change authority, scope, compatibility, or public behaviour. The
[research record](Research-and-Citation) explains why those boundaries exist; it is not required
reading to start work.

## Keep durable work in one Store

Set the root of your centralized planning Store before using the optional workbench:

```sh
export CASEFILE_ROOT="$HOME/dev/agent-planning"
nix run github:alsi-lawr/HUMANS.md/v0.4.2#casefile -- --root "$CASEFILE_ROOT" check
```

The CLI reads the Store and reports its diagnostics. The governed workflow creates the records under
`projects/<project>/investigations/<date>-<slug>/`; see the
[record layout](https://github.com/alsi-lawr/HUMANS.md/blob/v0.4.2/casefile/casefile-workflow/schemas/investigation-layout.md)
when you need the schema, not as a starting checklist.

Activated current-v1 Stores work in place; Casefile does not convert them. Unactivated, invalid,
unsupported, and early legacy layouts are read-only or unsupported and receive diagnostics rather
than automatic activation, repair, upgrade, or inferred history. For governed writes, the Provider
retains the exact target-pinned preview and returns a compact envelope containing its
`preview_id`, operations, diagnostics, and diff digest. Routine creates, replacements, progress,
boards, and selected strategy or writer persistence apply without a second confirmation. A record
deletion asks once. A change to a target still invalidates its preview; unrelated Store work does
not.

## Next steps

- [Choose a strategy and writer](Casefile-Strategies-and-Writer-Selection).
- Inspect the same Store in the [terminal workbench](Casefile-Terminal-Workbench) or
  [browser workbench](Casefile-Browser-Workbench).
- Update delivery state through [ticket progress and boards](Casefile-Ticket-Progress).
