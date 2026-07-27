# Choose a Casefile strategy and writer

**Goal:** choose the shape of work before delegation, then keep that choice inspectable.

Strategies are **durable governed planning records** after selection. Casefile shows compatible
choices, creates the complete typed Provider preview, and waits for a human decision before applying
that exact preview. It does not silently fall back to another shape.

## Choose the phase shape

- **Investigation:** use **Solo** for a narrow inseparable question, **Atomic** for independent
  questions, or an **Inspector tree** for bounded domains that need a coordinator.
- **Review:** choose **Atomic**, **Dialogue**, or **Two-stage** review for the proposed tickets.
- **Implementation:** use **Ticket batch** for serial, reviewed commits, or the bounded
  **Pipeline** only when the next ticket is independent and its write paths do not overlap.

The selection is stored under `strategy/<phase>.toml`, alongside the request and tickets. For the
full role graphs and constraints, read the exact record in either workbench rather than copying a
matrix into notes.

## Select the implementation writer

Under Codex, Casefile obtains authenticated availability and reasoning levels through the stable
app-server protocol in a private configuration-free home, then combines that result with runtime
selectors from the receipt-owned Casefile catalog. It does not use a debug model command or treat
its own catalog as service evidence. Casefile offers only model/reasoning pairs it can actually
resolve. Choose one in the structured prompt. The choice is stored separately in
`strategy/bindings.toml` so it is visible without changing the selected implementation strategy.

A recommendation is only a recommendation. If the stored pair becomes unavailable, Casefile stops
and asks for a new choice; it never substitutes another model.

## Inspect, don’t edit

Open **Strategies** in either workbench to see the selected matrices and writer binding:

```sh
nix run github:alsi-lawr/HUMANS.md/v0.4.0#casefile -- --root "$CASEFILE_ROOT" tui
```

In the terminal, press `5` for **Strategies**. In the browser, open the selected project and
investigation, then choose **Strategies**. Both surfaces read the Store; neither edits strategies or
bindings.

Governed transitions create typed Store-visible transition records with deterministic identities;
they add no backup or journal artifact. Writer-binding replacement derives whether work is inactive
from canonical ticket progress: only `unknown` and `complete` permit replacement, while active,
missing, malformed, conflicting, or unsupported progress refuses it. Every implementation or
correction ticket must successfully reach `in_progress` before its writer is resolved.

The separate `casefile scratch-strategy` command is only a bounded compatibility path for an
explicit local target outside the configured Store. Its output is not governed planning state, is
not visible through Provider/MCP capabilities, and must not be used to bypass governed switching.

Next, learn the [terminal](Casefile-Terminal-Workbench) and
[browser](Casefile-Browser-Workbench) views that make those records navigable.
