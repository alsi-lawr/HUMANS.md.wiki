# Casefile strategies and writer selection

Casefile records each human-selected phase preset unchanged in `strategy/<phase>.toml`. Starting
with 0.3.0, a separate `strategy/bindings.toml` record stores one Casefile-wide Codex implementation
writer choice. The binding changes only the implementation writer used by ticket-batch, pipeline,
resume, and correction work. Root authority and every other delegated role keep the selected
matrix's existing behavior.

## Select a Codex implementation writer

When a Casefile starts under Codex, the workflow reads the authenticated effective model catalog and
the active multi-agent runtime. It offers every visible model and reasoning-effort pair that the
installed adapter can resolve for both implementation strategies.

1. Review the offered model/effort pairs.
2. Choose one exact pair through the structured selection prompt.
3. Casefile validates and stores the choice in `strategy/bindings.toml` while implementation is
   inactive.
4. Before each writer spawn, Casefile rechecks the canonical binding and a fresh effective-catalog
   offer.

Sol/high is recommended only when that exact pair is currently available. It is never selected
silently. When it is unavailable, the workflow marks the recommendation unavailable and presents
all remaining selectable pairs without choosing a replacement. If a stored pair later disappears,
Casefile stops before delegation and asks for a new explicit selection; it does not fall back to
another writer.

The pair list depends on the effective catalog and runtime, not a static model list. A model such as
Spark therefore appears only when it is visible, supports the selected effort, and the active
runtime can instantiate it.

| Runtime | How the writer is instantiated | Compatibility boundary |
| --- | --- | --- |
| Codex multi-agent V1 | Exact generated named profile for the selected pair | Only pairs with a matching installed named profile are offered. Spark/low is not offered unless such a profile can be resolved. |
| Codex multi-agent V2 | Strategy writer wrapper plus explicit model and effort spawn overrides | Visible V2 catalog pairs with the verified override contract can be offered, including Spark/low when present. |
| Claude | Existing packaged matrix and role binding | Selectable writer bindings are not provided in 0.3.0. |

## Record and state model

The selected phase matrix remains the authority for the strategy ID, root binding, concurrency and
depth limits, required capabilities, declared workers, coordination rules, and optional pipeline
gates. The separate binding records only:

- adapter;
- the literal `implementation-writer` role;
- model and reasoning effort; and
- the adapter's resolution mode and value.

Casefile reports one binding state:

| State | Meaning |
| --- | --- |
| `absent` | No binding file exists. The single writer pair declared by the selected implementation matrix is effective. |
| `pending` | A valid binding exists, but no implementation strategy has been selected yet. |
| `resolved` | The binding applies to the selected implementation strategy and supplies the effective writer pair. |
| `unresolved` | The binding cannot be applied to exactly one implementation writer. No effective pair is shown. |
| `invalid` | The binding source failed canonical validation. Inspect its diagnostics and exact source. |

Existing Casefiles without `bindings.toml` remain valid and use their matrix writer pair. A present
invalid or unresolved binding does not silently use that matrix default. Binding replacement is
prohibited while implementation or correction work is active and atomically replaces only
`bindings.toml`; repository Git history records prior selections.

## Inspect strategies in the terminal

Launch the terminal workbench and select an investigation:

```sh
casefile --root "$CASEFILE_ROOT" tui
```

Press `5` to open **Strategies**, or use `t` to cycle to it. Use `j`/`k` or the arrow keys to select
a phase matrix or `bindings.toml`; use `h`/`l` or Left/Right to move between Overview, Rendered,
Source, and Diagnostics. Overview shows declared roles and constraints plus the effective writer
source when one is available. Source preserves the exact governed TOML. Strategy and binding
records are read-only; the workbench's edit action remains limited to supported work-item records.

## Inspect strategies in the browser

Build the embedded workbench, start the loopback server, select a project and investigation, then
open **Strategies**:

```sh
casefile --root "$CASEFILE_ROOT" serve
```

Select a phase card to see its declared role graph and constraints. The graph contains the canonical
root and one node for each declared worker. Every connector runs directly from the root to a worker
because the matrix declares roles, not worker-to-worker dependencies or live execution. A root-only
matrix is shown as a valid empty-worker graph. No inferred execution edges, runtime status, or
client editing are provided.

Select nodes with a pointer, Tab and Enter, or Tab and Space. The selected node exposes its profile,
count, spawn permission, declared runtime, and effective writer runtime where applicable. The graph
uses labelled regions, visible focus, pressed state, and polite detail announcements for assistive
technology.

The browser keeps non-graph states explicit:

- `bindings.toml` is summarized as runtime configuration rather than a graph;
- legacy matrices without a typed projection retain exact Source but do not gain inferred nodes;
- invalid records show diagnostics and no graph;
- pending, unresolved, and invalid bindings show no successful effective runtime; and
- missing investigation, empty strategy, root-only, and search-empty states have distinct messages.

Both workbenches consume typed data projected by the Rust Casefile host. Neither parses strategy
TOML independently, and neither edits matrices or writer bindings.
