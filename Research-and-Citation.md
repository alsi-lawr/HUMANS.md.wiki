# Research and citation

This section collects research context, provenance, and historical evidence for `humans-md`. It is
optional background, not installation guidance or authority for running a Casefile. Start with
[Installation and Setup](Installation-and-Setup) or the [Casefile guide](Casefile) for current use.

## Current artifact status

The current published release is
[`v0.3.4`](https://github.com/alsi-lawr/HUMANS.md/releases/tag/v0.3.4), source commit
[`7cd49f0`](https://github.com/alsi-lawr/HUMANS.md/commit/7cd49f04aacc34f3f7b27d60aa0c2ee3f771c5e7).
It distributes three independently installable plugins for Codex and Claude: `humans-md` for the
standing behaviour contract, `casefile` for governed work, and `coding` for focused coding guidance.
The `0.3.x` series added explicit Casefile strategy and writer bindings, canonical ticket progress
and boards, and a Nix-runnable Casefile CLI. The terminal and browser workbenches expose those
records. `v0.3.4` corrects the browser to recognise the existing `progress` record kind.

`humans-md` is a research-adjacent software artifact, not a peer-reviewed paper, human-subject
dataset, or completed benchmark. The release contains deterministic validators and reusable
verification definitions, but the published tree does not contain a completed project-wide
candidate-versus-baseline behavioural result. Mechanical release evidence supports reproducibility;
it does not establish general effectiveness, causal improvement, or cross-model replication.

## Provenance

Use immutable release paths when describing an evaluated artifact:

- [`v0.3.4` source](https://github.com/alsi-lawr/HUMANS.md/tree/v0.3.4) fixes the thesis, standing
  contract, portable skills, Casefile workflow, validators, and packaging inputs at the release
  cutoff.
- [`v0.3.4` marketplace](https://github.com/alsi-lawr/humans-md-marketplace/tree/v0.3.4) fixes the
  generated Codex and Claude packages distributed from that source release.
- [`HUMANS.md` thesis](https://github.com/alsi-lawr/HUMANS.md/blob/v0.3.4/HUMANS.md) records the
  project's argument, vocabulary, and cited motivation.
- [`AGENTS.md` contract](https://github.com/alsi-lawr/HUMANS.md/blob/v0.3.4/AGENTS.md) is the standing
  repository behaviour contract under study.
- [Casefile workflow](https://github.com/alsi-lawr/HUMANS.md/tree/v0.3.4/casefile/casefile-workflow)
  contains roles, schemas, strategy matrices, and governance records for traced work.
- [Casefile verification](https://github.com/alsi-lawr/HUMANS.md/tree/v0.3.4/casefile/verification)
  and [coding verification](https://github.com/alsi-lawr/HUMANS.md/tree/v0.3.4/coding/verification)
  contain versioned prompts, rubrics, suites, and structural, balanced, and comparative strategy
  definitions.

Record the release tag and exact source commit together with the runtime, model, effort, feature
flags, and selected Casefile strategy matrix. A tag identifies the distributed artifact; those
additional inputs identify the conditions under which it was observed.

## Citation

The release's machine-readable citation is
[`CITATION.cff`](https://github.com/alsi-lawr/HUMANS.md/blob/v0.3.4/CITATION.cff), using Citation
File Format 1.2.0. Until an archival DOI exists, cite the release and identify the exact evaluated
commit.

Suggested human-readable citation:

> alsi-lawr. (2026). _humans-md: Portable Behaviour Contracts and Casefile Workflows for Coding
> Agents_ (Version 0.3.4) [Computer software]. GitHub.
> <https://github.com/alsi-lawr/HUMANS.md/releases/tag/v0.3.4>

The MIT licence governs software reuse. Citation records provenance and credit; it does not replace
the licence.

## Historical design records

- [Casefile design record](Casefile-Design-Record) preserves the July 2026 migration inputs,
  decisions, implementation sequence, review, and verification ledger. Its version statements and
  open-state claims describe that historical cutoff, not the current product.
- [Skill-generator forward test](Skill-Generator-Forward-Test) preserves the June 2026 comparison
  that merged `skill-creator` into `skill-generator`. Its embedded skill drafts and one-run-per-cell
  results are historical evidence, not current guidance or a general benchmark.

The design record includes human-authored prompts under the author's explicit instruction. It is an
authored process record, not a consented corpus of independent research participants.

## Forward tests

The release verification directories provide test inputs rather than published effectiveness
results. For a new forward test or comparison:

1. Pin and hash the source, marketplace release, runtime, model, effort, strategy, suite, prompts,
   rubrics, and any baseline.
2. Select the verification strategy before running the candidate; do not choose the most favourable
   strategy after seeing results.
3. Run candidate and baseline arms in isolated contexts without exposing diagnoses, expected
   answers, or rubrics to the evaluated model.
4. Report absolute acceptance before comparative deltas. Classify evidence as `mechanical`,
   `sampled_behavior`, `comparative`, `model_judgement`, `human_judgement`, or `unverified`.
5. Preserve failures, missing runs, runtime mismatches, raw artifacts, and human judgements as
   first-class outcomes.
