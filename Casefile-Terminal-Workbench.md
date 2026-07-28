# Use the terminal workbench

**Goal:** inspect one planning Store quickly from a terminal.

By default, the terminal workbench is observational: **Strategies**, **Boards**, and progress are
read-only. Use it after the workflow has created an investigation, or to understand an existing one.

```sh
nix run github:alsi-lawr/HUMANS.md/v0.4.2#casefile -- --root "$CASEFILE_ROOT" tui
```

Choose a project and investigation, then use the numbered views:

- `1` **Projects**, `2` **Investigations**, `3` **Tickets**, `4` **Files**;
- `5` **Strategies** to inspect the selected matrices and writer binding;
- `6` **Boards** to see delivery state derived from the progress log.

Use arrow keys or `j`/`k` to select, `h`/`l` to move through detail panes, and `q` to quit. The
selected board card remains in view as you move through longer boards.

`e` can open the canonical preview/review/apply replacement flow for supported governed **tickets**,
**epics**, and **boards**. It does not edit strategies or writer bindings, and it does not change
progress: use the fixed-root Provider preview/apply path, or the CLI's explicit one-session recovery
adapter when MCP is unavailable.

![Terminal Casefile workbench showing the demo Store's delivery board with In progress, In review, Verifying, Blocked, and Complete ticket columns.](assets/casefile/terminal-workbench.png)

The short animation below opens the same v0.3.4 workbench, visits **Strategies**, then settles on
**Boards**. The PNG remains the accessible static reference.

![Animated terminal capture that opens Casefile, visits Strategies, then shows the populated Delivery board.](assets/casefile/terminal-workbench.webp)

The capture uses the public demonstration Store described with the
[capture provenance and scripts](https://github.com/alsi-lawr/HUMANS.md/tree/master/casefile/captures).
To change delivery state, leave the workbench and use the
[packaged progress-transition script](Casefile-Ticket-Progress)—there is no terminal drag-and-drop
or editor.
