# Casefile workflow

Casefile is a governed workflow for investigating repository work, turning evidence into reviewable
tickets, and implementing only the tickets that pass review. It keeps the human-selected strategy,
root-agent authority, write ownership, decisions, and verification visible throughout the task.

It is not a fixed chain of autonomous agents. The agent that receives the request remains the root
orchestrator, using whatever model and effort the human invoked. The human selects a compatible
strategy for each phase, and the selected vendor adapter supplies concrete bindings only for
delegated roles.

## V1 record boundary

The adjacent `casefile/` Cargo workspace scans the compact governed-record v1 shape and provides
JSON `scan`, `check`, `preview`, and one-path `apply` operations for complete ticket, epic, and
board drafts. It uses Git only for reviewable diffs and never stages changes; workflow skills remain
responsible for human authority and the planning process.

`casefile check` emits only `{ activation, valid, revision, diagnostics }`. An unactivated root has
`activation: "unactivated"` and `valid: null`; it exits zero unless `--require-activation` is
supplied. Active invalid records and an invalid activation exit nonzero. `preview` and `apply`
exchange their existing JSON protocol: they are a routed, validated writer, not interception of
native writes.

### Interfaces and enforcement boundary

The installed plugin supplies the governed workflow; it does not bundle the optional `casefile`
binary. A separately provisioned binary can scan and validate a planning root, open the hierarchical
terminal workbench, or serve the embedded browser workbench on an IPv4 loopback address:

```sh
casefile --root "$CASEFILE_ROOT" check --require-activation
casefile --root "$CASEFILE_ROOT" tui
casefile --root "$CASEFILE_ROOT" serve
```

Browser writes are disabled unless the server is launched with `--write` and the printed,
non-persisted capability is supplied to the workbench. Both workbenches show projects,
investigations, ticket scopes, decisions, evidence, review records, and implementation plans from
the canonical planning files. The browser's SQLite index is disposable derived state.

A check is authoritative only when its hosting provider makes it a required merge check. Casefile
does not install or manage hooks, and neither native writes nor shell commands are fail-closed.
Source build, test, architecture, and CI instructions belong in
[CONTRIBUTING.md](https://github.com/alsi-lawr/HUMANS.md/blob/master/CONTRIBUTING.md).

## Skill surface

- `casefile` starts or resumes governed work.
- `casefile-investigate` selects solo, atomic, or inspector-tree investigation.
- `casefile-review` selects atomic, dialogue, or two-stage review.
- `casefile-implement` selects serial batches or a bounded implementation pipeline.
- `casefile-switch` changes strategy without losing work or root authority.
- `casefile-close` promotes resolved evidence and reports what remains.
- `casefile-consolidate` handles an explicitly selected investigation's progress migration or
  malformed-log repair, then separately offers its canonical delivery board.

## Default delivery boards

Casefile v0.3.2 provisions an explicit `boards/delivery.toml` during startup, after activation and
before delegation. Explicit consolidation offers the same board after its separate progress-log
outcome. Both paths use the canonical preview/apply writer and never change tickets or progress.

The board identity is `<PREFIX>-<FINAL-MAPPED-DIRECTORY>-delivery`. That identity must resolve to
exactly one activated investigation in the project. If two mappings share the same final directory
name, startup and consolidation refuse before board preview or apply until the mapping collision is
resolved; neither target is written, and Casefile does not hash or rescope the identity.

An exact existing default board is a no-op. A different target, unsafe path, stale preview, or
diagnostic introduced by the board request is refused. Unchanged diagnostics elsewhere in the
planning Store remain visible but do not block the valid board write; the complete Store revision
still pins the saved preview through apply.

The terminal and browser Boards views are read-only. Ticket delivery state remains owned by the
governed progress-transition script.

## Lifecycle

```mermaid
flowchart TB
    H[Human request] --> R[Root orchestrator]
    R --> M[Map project and open casefile]
    M --> SI{Select investigation strategy}
    SI --> I[Read-only investigation]
    I --> C[Candidate findings]
    C --> T[Root reserves and disposes tickets]
    T --> SR{Select review strategy}
    SR --> V[Evidence-only review]
    V --> D{Root disposition}
    D -->|Rejected| X[Rejected ticket with rationale]
    D -->|Accepted| P[Dependency-safe implementation plan]
    P --> SM{Select implementation strategy}
    SM --> W[Exclusive implementation writer]
    W --> Q[Exact-commit review and focused verification]
    Q -->|Correction| W
    Q -->|Accepted| O[Closeout and durable evidence]
```

## Investigation agent graphs

The human chooses one compatible investigation shape. Casefile never silently falls back to another
strategy.

```mermaid
flowchart TB
    CHOICE{Human-selected investigation strategy}

    CHOICE --> SROOT
    subgraph SOLO[Solo]
        SROOT[Root] --> SREAD[Investigate read-only]
        SREAD --> STICKETS[Reserve and dispose tickets]
    end

    CHOICE --> AROOT
    subgraph ATOMIC[Atomic]
        AROOT[Root] --> A1[Detective A]
        AROOT --> A2[Detective B]
        AROOT --> AN[Detective N]
        A1 --> AC[Candidate reports]
        A2 --> AC
        AN --> AC
        AC --> AROOT
    end

    CHOICE --> TROOT
    subgraph TREE[Inspector tree]
        TROOT[Root] --> INS[Inspector]
        INS --> D1[Detective A]
        INS --> D2[Detective B]
        D1 --> IC[Verified candidates]
        D2 --> IC
        IC --> INS
        INS --> TROOT
    end
```

- **Solo** keeps investigation and disposition at the root for narrow, inseparable work.
- **Atomic** assigns disjoint questions or source surfaces to independent detectives. Detectives
  cannot spawn children.
- **Inspector tree** gives each inspector a bounded domain. Inspectors may delegate disjoint
  questions to detectives and recommend dispositions, but the root retains cross-domain duplicate
  and final ticket authority.

All delegated investigation is source-read-only. Investigators report a candidate before the root
reserves a ticket ID and path.

## Review and implementation agent graphs

```mermaid
flowchart TB
    RSEL{Human-selected review strategy}

    RSEL --> AR
    subgraph ATOMIC_REVIEW[Atomic review]
        AR[Root] --> RV1[Reviewer A]
        AR --> RV2[Reviewer B]
        RV1 --> AR
        RV2 --> AR
    end

    RSEL --> DR
    subgraph DIALOGUE[Dialogue review]
        DR[Root] --> CH[Chair]
        CH --> CL[Challenger]
        CL --> CH
        CH --> DR
    end

    RSEL --> TR
    subgraph TWO_STAGE[Two-stage review]
        TR[Root] --> PR[Primary reviewer]
        PR --> VR[Verification reviewer]
        VR --> TR
    end

    AR --> ACCEPT[Accepted tickets]
    DR --> ACCEPT
    TR --> ACCEPT
    ACCEPT --> IS{Implementation strategy}
    IS -->|Ticket batch| IW[Implementation writer]
    IS -->|Pipeline| LA[Read-only look-ahead]
    LA --> IW
    IW --> IC[Immutable ticket commit]
    IC --> IR[Ticket review]
    IR --> IV[Focused verification]
    IV -->|Correction| FIX[Same writer correction]
    IV -->|Accepted| DONE[Root completes ticket]
    IC -->|Pipeline only| PG{Next ticket independent and disjoint?}
    PG -->|Yes, while review runs| NEXT[Same writer starts next ticket]
    PG -->|No| WAIT[Wait for accepted review]
```

Reviewers write evidence only; they do not edit source or tickets. The root reconciles reports,
routes corrections, records human decisions, and escalates unresolved contention. During
implementation, one writer owns every set of overlapping paths. The optional pipeline keeps at most
two tickets active: one under exact-commit review and one in read-only look-ahead or implementation.
It overlaps only dependency-independent tickets with disjoint write paths. Corrections preempt
forward work and return to the same writer. The root completes a ticket only after its recorded
review flow accepts it.

## How it works

1. **Open the casefile.** Resolve the configured planning store, map the project namespace to its
   absolute source directory in `projects.toml`, validate the map, activate the investigation, and
   provision its explicit delivery board under the rules above before delegation.
2. **Select a strategy.** Enumerate compatible matrices for the current phase, explain their
   requirements, and wait for the human to choose. Copy and validate the exact selected matrix in
   the casefile.
3. **Investigate without writes.** Give every worker a disjoint scope. Workers return
   evidence-backed candidates; the root arbitrates duplicates and alone reserves ticket IDs, paths,
   and dispositions.
4. **Review the tickets.** Apply the selected evidence-only review graph. Rejected tickets retain
   rationale. Non-obvious decisions return to the human and are recorded before disposition.
5. **Plan accepted work.** Order accepted tickets by dependency, assign one owner to overlapping
   mutations, and preserve the selected review flow in the implementation plan.
6. **Implement and verify.** Choose serial batches or the bounded pipeline. Writers return one
   immutable commit per ticket and focused evidence. The pipeline may preflight one next ticket and
   begin it while the prior commit is reviewed only when dependency and ownership gates pass. Review
   and verification findings route back as bounded corrections; accepted tickets close only after
   the recorded gates pass.
7. **Close out.** Promote resolved evidence, decisions, tickets, matrices, and verification records
   to configured durable storage. Keep active or failed work in task scratch.

Strategies may change during any phase through the `casefile-switch` skill. Before switching,
Casefile inventories active work and ownership, requires a new explicit selection, and refuses
unavailable capabilities, changed root authority, lost work, or overlapping active writers.

## Durable record

A governed casefile follows the
[`investigation-layout.md`](https://github.com/alsi-lawr/HUMANS.md/blob/master/casefile/casefile-workflow/schemas/investigation-layout.md)
schema:

```text
projects.toml
projects/<project>/investigations/<date>-<slug>/
  request.md
  strategy/
  tickets/{provisional,accepted,rejected}/
  decision-log/
  evidence/
  boards/delivery.toml
  progress/log.toml
  review/
  implementation-plan/
```

The portable core contains:

- [`roles/`](https://github.com/alsi-lawr/HUMANS.md/tree/master/casefile/casefile-workflow/roles)
  for agent responsibilities and authority boundaries;
- [`schemas/`](https://github.com/alsi-lawr/HUMANS.md/tree/master/casefile/casefile-workflow/schemas)
  for project maps, matrices, transitions, tickets, decisions, and verification records;
- [`scripts/`](https://github.com/alsi-lawr/HUMANS.md/tree/master/casefile/casefile-workflow/scripts)
  for deterministic project-map and strategy-transition checks.

Runtime-specific matrices and agent profiles live in vendor adapters, not in this portable core.

For delivery-progress states, explicit migration, exact-log repair, and unsupported legacy layouts,
see [Casefile Ticket Progress](Casefile-Ticket-Progress).

For the governed strategy record, explicit Codex writer choice, binding states, and the terminal and
browser inspection surfaces, see
[Casefile Strategies and Writer Selection](Casefile-Strategies-and-Writer-Selection).

## Start a Casefile

Invoke the installed `casefile` skill with a bounded investigation request:

```text
Investigate this repository with Casefile. Preserve accepted findings as governed tickets, show me the compatible investigation strategies, and wait for my selection.
```
