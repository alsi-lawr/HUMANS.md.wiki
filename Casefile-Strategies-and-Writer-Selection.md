# Choose a Casefile strategy and writer

**Goal:** choose the shape of work before delegation, then keep that choice inspectable.

Strategies are **durable governed planning records** after selection. Casefile shows compatible
choices, creates the typed Provider preview, and applies the selected strategy by its preview ID
without another confirmation. It does not silently fall back to another shape.

## Choose the phase shape

- **Investigation:** use **Solo** for a narrow inseparable question, **Atomic** for independent
  questions, or an **Inspector tree** for bounded domains that need a coordinator.
- **Review:** choose **Atomic**, **Dialogue**, or **Two-stage** review for the proposed tickets.
- **Implementation:** use **Ticket batch** for strictly serial reviewed commits, **Ticket batch
  with look-ahead** for the same serial writes plus one read-only next-ticket preflight, or the
  bounded **Pipeline** only when the next ticket is independent and its write paths do not overlap.

The selection is stored under `strategy/<phase>.toml`, alongside the request and tickets. The
diagrams below summarize the role graphs; the selected record remains authoritative for exact
limits, capabilities, and bindings.

## Investigation strategy graphs

```mermaid
flowchart TB
    CHOICE{Human-selected investigation strategy}

    CHOICE --> SROOT
    subgraph SOLO[Solo — no delegated worker]
        SROOT[Root] --> SREAD[Investigate read-only]
        SREAD --> STICKETS[Root reserves and disposes tickets]
    end

    CHOICE --> AROOT
    subgraph ATOMIC[Atomic — one to six detectives]
        AROOT[Root] --> A1[Detective 1]
        AROOT --> A2[Detective 2]
        AROOT --> AN[Detective N]
        A1 --> AC[Candidate reports]
        A2 --> AC
        AN --> AC
        AC --> AROOT
    end

    CHOICE --> TROOT
    subgraph TREE[Inspector tree — depth two]
        TROOT[Root] --> INS[One to three inspectors]
        INS --> D1[Detective 1]
        INS --> DN[Detective N]
        D1 --> IC[Verified candidates]
        DN --> IC
        IC --> INS
        INS --> TROOT
    end
```

- **Solo** keeps investigation and disposition at the root for narrow, inseparable work.
- **Atomic** assigns disjoint questions to independent detectives. Detectives cannot delegate.
- **Inspector tree** gives inspectors bounded domains and permits them to delegate disjoint questions
  to detectives. The root retains cross-domain duplicate and final ticket authority.

All delegated investigation is source-read-only. Workers return candidates; the root alone reserves
ticket identities and dispositions.

## Review strategy graphs

```mermaid
flowchart TB
    CHOICE{Human-selected review strategy}

    CHOICE --> AROOT
    subgraph ATOMIC[Atomic — one to six independent reviewers]
        AROOT[Root] --> AR1[Atomic reviewer 1]
        AROOT --> ARN[Atomic reviewer N]
        AR1 --> AE[Independent review evidence]
        ARN --> AE
        AE --> AROOT
    end

    CHOICE --> DROOT
    subgraph DIALOGUE[Dialogue — chair and challenger]
        DROOT[Root] --> CH[Review chair]
        CH --> CL[Challenger]
        CL --> CH
        CH --> DROOT
    end

    CHOICE --> TROOT
    subgraph TWO_STAGE[Two-stage — primary plus verification]
        TROOT[Root] --> PR[Atomic ticket reviewer]
        PR --> VR[Verification reviewer]
        VR --> TROOT
    end

    AROOT --> DISPOSITION[Root ticket disposition]
    DROOT --> DISPOSITION
    TROOT --> DISPOSITION
```

Reviewers write evidence only; they do not edit source or tickets. The root reconciles their reports
and records the final accepted, rejected, or revised disposition.

## Implementation strategy graphs

```mermaid
flowchart TB
    CHOICE{Human-selected implementation strategy}

    CHOICE --> BROOT
    subgraph BATCH[Ticket batch — serial, no next-ticket work]
        BROOT[Root] --> BP[Record in_progress and resolve writer]
        BP --> BW[Exclusive writer]
        BW --> BC[Immutable ticket commit]
        BC --> BR[Atomic commit review]
        BR -->|Correction| BW
        BR --> BV[Focused verification]
        BV -->|Correction| BW
        BV -->|Accepted| BD[Root completes ticket]
        BD --> BN{Next ticket?}
        BN -->|Yes| BP
    end

    CHOICE --> LROOT
    subgraph LOOKAHEAD[Ticket batch with look-ahead — serial writes, one read-only preflight]
        LROOT[Root] --> LP[Record in_progress and resolve writer]
        LP --> LW[Exclusive writer]
        LW --> LC[Immutable ticket commit]
        LW --> LA[Read-only preflight of next accepted ticket]
        LA --> LE[Advisory paths, dependencies, risks, and checks]
        LC --> LR[Atomic commit review]
        LR -->|Correction| LW
        LR --> LV[Focused verification]
        LV -->|Correction| LW
        LV -->|Accepted| LD[Root completes current ticket]
        LE --> LG{Preflight still valid?}
        LD --> LG
        LG -->|Yes| LN[Root may assign next batch]
        LG -->|No| LX[Discard or repeat preflight]
        LN --> LP
    end

    CHOICE --> PROOT
    subgraph PIPELINE[Pipeline — at most two active tickets]
        PROOT[Root] --> PP[Record in_progress and resolve writer]
        PP --> PW[Exclusive writer]
        PW --> PC[Immutable ticket commit]
        PW --> PLA[Read-only look-ahead]
        PLA --> G{Next ticket independent and write-disjoint?}
        PC --> PR[Atomic commit review]
        PR --> PV[Focused verification]
        G -->|Yes| NW[Writer may start next ticket during review]
        G -->|No| WAIT[Wait for accepted review]
        PR -->|Correction| PREEMPT[Correction preempts forward work]
        PV -->|Correction| PREEMPT
        PREEMPT --> PW
        PV -->|Accepted| PD[Root completes reviewed ticket]
    end
```

All three strategies use one exclusive writer for overlapping paths and the same exact-commit
review plus focused-verification gates. Ticket batch performs no next-ticket work. Ticket batch with
look-ahead preflights one upcoming accepted ticket read-only but keeps every write behind current-
batch acceptance. Pipeline alone may overlap implementation of one independent, write-disjoint next
ticket with current-ticket review. Corrections always take priority.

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
nix run github:alsi-lawr/HUMANS.md/v0.4.4#casefile -- --root "$CASEFILE_ROOT" tui
```

In the terminal, press `5` for **Strategies**. In the browser, open the selected project and
investigation, then choose **Strategies**. Both surfaces read the Store; neither edits strategies or
bindings.

Governed transitions create typed Store-visible transition records with deterministic identities;
they add no backup or journal artifact. Writer-binding replacement derives whether work is inactive
from canonical ticket progress: only `unknown` and `complete` permit replacement, while active,
missing, malformed, conflicting, or unsupported progress refuses it. A new investigation may create
its initial binding before tickets exist when its canonical progress log exists and is empty. Every
later implementation or correction ticket must successfully reach `in_progress` before its writer
is resolved.

The separate `casefile scratch-strategy` command is only a bounded compatibility path for an
explicit local target outside the configured Store. Its output is not governed planning state, is
not visible through Provider/MCP capabilities, and must not be used to bypass governed switching.

Next, learn the [terminal](Casefile-Terminal-Workbench) and
[browser](Casefile-Browser-Workbench) views that make those records navigable.
