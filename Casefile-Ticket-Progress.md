# Casefile ticket progress

Casefile separates the review decision on a ticket from its delivery progress. Review disposition
remains `provisional`, `accepted`, or `rejected`. Progress belongs to one selected investigation's
`progress/log.toml` and can be `unknown`, `in_progress`, `in_review`, `verifying`, `blocked`, or
`complete`.

`unknown` is meaningful: an accepted ticket with no recorded progress derives as unknown. It is not
a claim that work started or failed.

## Explicit migration

Use `casefile-consolidate` only when you explicitly want to adopt the progress log for a selected,
activated Casefile investigation. It first shows a non-mutating preview of the exact target, valid
accepted tickets that will derive as unknown, proposed empty log, scoped diagnostics, and diff. It
waits for an explicit apply decision.

Applying that preview creates only an absent empty log with `schema_version = 1`. It does not add
one history entry per ticket, infer historical progress, alter ticket disposition, or change any
other investigation. A valid existing log is a no-op.

The selected investigation can be valid even when other planning-root diagnostics remain. Those
diagnostics are reported as inherited context, not silently ignored or repaired.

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
script is [`transition-ticket-progress.py`](https://github.com/alsi-lawr/HUMANS.md/blob/master/casefile/casefile-workflow/scripts/transition-ticket-progress.py).
