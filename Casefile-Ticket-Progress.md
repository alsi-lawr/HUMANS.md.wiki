# Track ticket progress and boards

**Goal:** record delivery state without changing a ticket's review disposition or hand-editing the
planning Store.

A ticket remains `provisional`, `accepted`, or `rejected` through review. Delivery progress is a
separate record in the selected investigation's `progress/log.toml`:

`unknown` · `in_progress` · `in_review` · `verifying` · `blocked` · `complete`

`unknown` is honest: an accepted ticket without a recorded transition is not assumed to have
started.

## Inspect progress

Open **Boards** in the [terminal](Casefile-Terminal-Workbench) or
[browser](Casefile-Browser-Workbench) workbench. These views are read-only. A progress board groups
accepted tickets by the state recorded in the log; a selected card opens its existing ticket detail.

A new Casefile receives an explicit delivery board. For an older activated current-v1 investigation,
invoke `casefile-consolidate` to preview and explicitly adopt the progress log and default board. It
does not infer historical activity, convert legacy layouts, or rewrite tickets.

## Change progress through the Provider

The fixed-root MCP Provider is the governed progress path. Ask the workflow to call
`casefile_preview_progress` with the exact investigation and transition operation. It must save and
display the **complete** immutable preview outside the planning Store, including the target revision,
diagnostics, diff, replay material, and opaque preview identity. Internal proposed bytes remain in
the live Provider session rather than being emitted as a JSON integer array. Only after explicit
human approval may it pass that exact preview unchanged to `casefile_apply_progress` in the same MCP
session.

For example, the MCP arguments for a transition contain an `append` operation whose entry records
the ticket's currently derived state and a stable identity:

```json
{
  "operation": {
    "operation": "append",
    "investigation": "projects/acme/investigations/20260726-fix-login",
    "entries": [
      {
        "kind": "transition",
        "id": "hmd-042-start",
        "recorded_at": "2026-07-28T10:00:00Z",
        "recorded_by": "casefile-demo",
        "ticket_id": "HMD-042",
        "from": "unknown",
        "to": "in_progress"
      }
    ]
  }
}
```

The Provider rejects a stale target, an altered or cross-session preview, conflicting operation-ID
reuse, and an invalid state assertion without mutation. An unrelated Store change does not
invalidate this target-specific preview. Replaying the original exact operation is idempotent. Notes
use category `deviation` or `quirk` and do not move the ticket. Do not backfill stages that were not
recorded when they happened.

If MCP is unavailable, the optional CLI's `progress-session --request <operation.json>` command is
the human recovery adapter. It keeps one Provider alive, prints the complete preview, and applies
only after the operator types its exact preview ID. Malformed whole-log replacement is a separate
recovery-only `progress-repair-preview` / `progress-repair-apply` path and is intentionally absent
from MCP capabilities.

## What was retired

The former `transition-ticket-progress.py`, `provision-delivery-board.py`, and
`switch-strategy.py` workflow scripts are not part of 0.4.0. Progress and default-board writes now
use separate typed Provider preview/apply operations. The project-map validator, package/CI/model
validators, Codex writer resolver, and CLI recovery responsibilities remain.

Do not edit `progress/log.toml` by hand, use scratch strategy output as governed planning state, or
infer missing history. Activated current-v1 Stores work in place; unactivated, invalid, unsupported,
and early legacy layouts remain read-only or unsupported with diagnostics and no automatic repair or
upgrade.
