# Track ticket progress and boards

**Goal:** record delivery state without changing a ticket’s review disposition or hand-editing the
planning Store.

A ticket remains `provisional`, `accepted`, or `rejected` through review. Delivery progress is a
separate record in the selected investigation’s `progress/log.toml`:

`unknown` · `in_progress` · `in_review` · `verifying` · `blocked` · `complete`

`unknown` is honest: an accepted ticket without a recorded transition is not assumed to have started.

## Inspect progress

Open **Boards** in the [terminal](Casefile-Terminal-Workbench) or
[browser](Casefile-Browser-Workbench) workbench. These views are read-only. A progress board groups
accepted tickets by the state recorded in the log; a selected card opens its existing ticket detail.

A new Casefile receives an explicit delivery board. For an older investigation, use
`casefile-consolidate` to preview and explicitly adopt the progress log and default board. It does
not infer historical activity or rewrite tickets.

## Change progress with the packaged script

The transition script is the **only supported progress writer**. It previews first, saves the
immutable preview outside the planning Store, and applies that exact preview only after your
explicit decision.

```sh
script=/path/to/casefile-workflow/scripts/transition-ticket-progress.py
preview=".agent-workspace/casefile-progress/HMD-042-start.json"

python "$script" --root "$CASEFILE_ROOT" --preview-file "$preview" \
  transition \
  --investigation projects/acme/investigations/20260726-fix-login \
  --recorded-by casefile-demo --ticket HMD-042 --from unknown --to in_progress \
  --operation-id hmd-042-start

# Inspect the printed diff, then apply that same preview.
python "$script" --root "$CASEFILE_ROOT" --preview-file "$preview" --apply \
  transition \
  --investigation projects/acme/investigations/20260726-fix-login \
  --recorded-by casefile-demo --ticket HMD-042 --from unknown --to in_progress \
  --operation-id hmd-042-start
```

The script rejects a changed log, conflicting operation-ID reuse, and invalid state assertions.
Exact retries are safe. Keep previews outside the planning Store—task scratch is a good place.

## Record a deviation or quirk

Use the same script for a note; it does not move the ticket:

```sh
python "$script" --root "$CASEFILE_ROOT" --preview-file "$preview" \
  note --investigation projects/acme/investigations/20260726-fix-login \
  --recorded-by casefile-demo --ticket HMD-042 --category quirk \
  --message "Staging lacked the expected browser fixture." --operation-id hmd-042-fixture-note
```

Do not backfill invented history or edit `progress/log.toml` by hand. For malformed-log repair,
consolidation, and the exact schema, use the packaged workflow and the
[source script](https://github.com/alsi-lawr/HUMANS.md/blob/v0.3.4/casefile/casefile-workflow/scripts/transition-ticket-progress.py).
