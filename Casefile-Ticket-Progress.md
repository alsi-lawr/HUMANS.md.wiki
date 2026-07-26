# Casefile ticket progress

Casefile separates the review decision on a ticket from its delivery progress. Review disposition
remains `provisional`, `accepted`, or `rejected`. Progress belongs to one selected investigation's
`progress/log.toml` and can be `unknown`, `in_progress`, `in_review`, `verifying`, `blocked`, or
`complete`.

`unknown` is meaningful: an accepted ticket with no recorded progress derives as unknown. It is not
a claim that work started or failed.

## Boards

Select an investigation, then open **Boards** in the browser workbench or press `6` in the terminal
workbench. Boards show the columns declared by that investigation. Existing boards continue to use
ticket disposition; a board declared with `status_source = "progress"` shows accepted tickets by
delivery state, including unknown work.

Casefile v0.3.2 gives new Casefiles one explicit `boards/delivery.toml` during startup. Explicitly
consolidating an older investigation offers a separate preview and apply gate for the same board
after its progress-log outcome. The board has one column for each canonical progress state and uses
the activated project's prefix and final mapped investigation directory name for its
`<PREFIX>-<FINAL-MAPPED-DIRECTORY>-delivery` identity. If multiple activated mappings in one project
share that final directory name, startup and consolidation refuse before board preview or apply
until the mapping collision is resolved; neither target is written. Casefile does not hash the name
or rescope board identities. An exact existing default is a no-op; a different `delivery.toml` is
preserved and refused rather than replaced. Older Casefiles that have not been consolidated continue
to show the honest no-board state.

Boards are read-only for delivery progress. Selecting a resolved card opens its existing ticket
detail; it does not move the card or change status. Missing or ambiguous cards stay visible but do
not open the wrong ticket. Loading, stale, query-failure, invalid-log, no-board, and empty-board
states are shown explicitly rather than replaced with an empty result.

Boards do not edit progress. Every progress change remains owned by the governed transition script
described below; there is no drag-and-drop or browser/TUI progress editor.

## Explicit migration

Use `casefile-consolidate` only when you explicitly want to adopt the progress log for a selected,
activated Casefile investigation. It first shows a non-mutating preview of the exact target, valid
accepted tickets that will derive as unknown, proposed empty log, scoped diagnostics, and diff. It
waits for an explicit apply decision.

Applying that preview creates only an absent empty log with `schema_version = 1`. It does not add
one history entry per ticket, infer historical progress, alter ticket disposition, or change any
other investigation. A valid existing log is a no-op. After either successful outcome, consolidation
separately previews `boards/delivery.toml` and asks before applying it. Progress and board writes
stay independent; Casefile does not add a transaction, rollback, or recovery journal.

The selected investigation can be valid even when other planning-root diagnostics remain. The board
preview compares against the exact pre-write baseline, so unchanged diagnostics are reported as
inherited context without blocking the board write. Any diagnostic introduced or changed by the
board request is refused, and the complete Store revision pins that baseline until apply. Canonical
scan, check, and query output still reports the full Store diagnostics; nothing is silently ignored
or repaired.

## Transitions and notes

Every progress change uses
[`transition-ticket-progress.py`](https://github.com/alsi-lawr/HUMANS.md/blob/master/casefile/casefile-workflow/scripts/transition-ticket-progress.py).
It previews by default, saves one immutable operation outside the planning root, and applies only
after an explicit decision. A transition asserts the current state and is rejected if the log has
changed. Exact retries are safe; conflicting operation-ID reuse is rejected.

Deviation and quirk notes use the same script and do not change the ticket state. Record a note when
the real workflow departed from the plan or a stage was not captured when it happened; do not invent
or backfill history.

Default-board setup uses the separate
[`provision-delivery-board.py`](https://github.com/alsi-lawr/HUMANS.md/blob/master/casefile/casefile-workflow/scripts/provision-delivery-board.py)
wrapper. It delegates rendering, validation, revision checks, and the one-file write to the
canonical Casefile CLI. It does not read or change the progress log or tickets.

## Exact malformed-log repair

If the progress log is malformed, provide the exact replacement content. Consolidation does not
guess a corrected state or reconstruct history. It copies the original log bytes into the current
task's `.agent-workspace/<session-id>/` scratch directory using a SHA-256 content-hash filename,
shows the full replacement preview, and waits for an explicit apply decision.

The canonical progress writer atomically replaces only that one log and validates the result. The
backup remains in task scratch until closeout. If the target changed after preview, the repair stops
for a new preview; it never merges changes or makes a direct file edit.

## Limits

This feature does not convert old Casefile layouts, rewrite ticket or plan records, infer missing
history, or provide a general planning cleanup tool. Ordinary Casefile setup, investigation, review,
implementation, closeout, strategy switching, and generic validation use their own skills.

For script, validation, package, and contributor details, see
[CONTRIBUTING.md](https://github.com/alsi-lawr/HUMANS.md/blob/master/CONTRIBUTING.md). The source
script is
[`transition-ticket-progress.py`](https://github.com/alsi-lawr/HUMANS.md/blob/master/casefile/casefile-workflow/scripts/transition-ticket-progress.py).
