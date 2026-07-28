# Casefile

**Goal:** take consequential repository work from a bounded question to reviewed, traceable
completion while keeping human decisions and evidence visible.

Casefile is for work where scope, compatibility, implementation ownership, or public behaviour need
an explicit trail. The workflow helps an agent investigate first, propose reviewable tickets, wait
for the decisions that matter, implement accepted work under exclusive ownership, and retain the
verification record.

## Use Casefile when the work needs a trail

A normal Casefile run follows four short phases:

1. **Investigate** the request and gather evidence.
2. **Review** proposed tickets, then accept, reject, or revise them.
3. **Implement** accepted work using a human-selected strategy and writer where available.
4. **Verify and close** the immutable commit and durable record.

Casefile does not turn this into a fixed autonomous chain. The agent handling the request remains the
root orchestrator, and the workflow asks before choices that change authority, scope, compatibility,
or public behaviour.

## Lifecycle

```mermaid
flowchart TB
    H[Human request] --> R[Root orchestrator]
    R --> M[Map project and activate Casefile]
    M --> SI{Human selects investigation strategy}
    SI --> I[Read-only investigation]
    I --> C[Evidence-backed candidates]
    C --> T[Root reserves and disposes tickets]
    T --> SR{Human selects review strategy}
    SR --> V[Evidence-only ticket review]
    V --> D{Root disposition}
    D -->|Rejected| X[Rejected ticket with rationale]
    D -->|Accepted| P[Dependency-safe implementation plan]
    P --> SM{Human selects one of three implementation strategies and a writer}
    SM --> W[Exclusive implementation writer]
    W --> Q[Exact-commit review]
    Q -->|Correction| W
    Q --> F[Focused verification]
    F -->|Correction| W
    F -->|Accepted| O[Closeout and durable evidence]
```

The root retains authority throughout. Strategy selection changes the delegated shape, not who owns
ticket disposition, consequential decisions, or closeout.

## Start the workflow

Install the [Casefile plugin](Installation-and-Setup), then begin with [Start and run a
Casefile](Start-and-Run-a-Casefile). It gives the prompt to use, distinguishes the workflow from the
optional CLI, and explains the planning Store that retains the record.

## Follow the task you are doing

- [Choose a strategy and writer](Casefile-Strategies-and-Writer-Selection) before delegation.
- [Use the terminal workbench](Casefile-Terminal-Workbench) to inspect a Store from a terminal.
- [Use the browser workbench](Casefile-Browser-Workbench) for the local browser view.
- [Track ticket progress and boards](Casefile-Ticket-Progress) through the Provider preview/apply
  boundary.

The workbenches help inspect the durable record; they do not replace the governed workflow or make
planning files editable by hand. The plugin's fixed-root local MCP server supplies typed Store
queries and governed preview/apply operations through the setup-bound executable. Operator-facing
CLI workbench and recovery use remains optional—see [Installation and setup](Installation-and-Setup)
when you need it. The server publishes exact input schemas through MCP discovery, permits
independent reads and previews to overlap, and keeps writes target-conflict-safe without globally
pinning unrelated Store work. It retains exact previews in the live session, returns compact review
envelopes, and applies them by `preview_id`; only record deletions request a separate confirmation.
