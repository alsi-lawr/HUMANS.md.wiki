# Use the browser workbench

**Goal:** navigate one planning Store in a local browser view.

The default browser workbench is observational: **Strategies**, **Boards**, and progress are
read-only. It reads the records the governed workflow and packaged writers have already created.

Start a loopback server from the released Casefile CLI:

```sh
nix run github:alsi-lawr/HUMANS.md/v0.3.4#casefile -- --root "$CASEFILE_ROOT" serve
```

Open the displayed `http://127.0.0.1:<port>/` address. Select a project, choose an investigation,
then use the navigation to open **Strategies** or **Boards**. Strategy cards show the declared role
shape and binding details. Boards group accepted tickets by the recorded delivery state.

Run `serve --write` only when you need the canonical preview/review/apply replacement flow for
supported governed **tickets**, **epics**, or **boards**. That mode still does not edit strategies or
writer bindings, and it does not change progress; progress remains script-only.

![Browser Casefile workbench showing the public demo Store's populated Delivery board, with tickets in In progress, In review, Verifying, Blocked, Complete, and Unknown columns.](assets/casefile/browser-workbench.png)

The capture is a real v0.3.4 browser workbench against the same disposable Store as the terminal
view. It deliberately includes multiple recorded states, not an Unknown-only workaround. The public
fixture, pinned tools, and regeneration command are in the
[capture provenance and scripts](https://github.com/alsi-lawr/HUMANS.md/tree/master/casefile/captures).

For the supported way to update those states, use
[ticket progress and boards](Casefile-Ticket-Progress). Refresh the browser after an approved script
operation; the workbench has no progress editor.
