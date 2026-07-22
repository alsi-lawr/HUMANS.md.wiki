# Research use and citation

## Artifact status

`humans-md` is a research-adjacent software artifact. It brings a stated argument, an executable
instruction system, reproducible vendor packages, and an evidenced development record into one
inspectable project.

It is not a peer-reviewed paper, a human-subject dataset, or a completed benchmark. The `0.1.x`
series established the contract, packaging, setup recovery, model catalog, and bounded Casefile
pipeline. Version `0.2.0` split that work into three independently installable plugins. Version
`0.2.1` added the governed-record v1 store, deterministic check gate, and initial TUI. Version
`0.2.2` added hierarchical terminal and browser workbenches, source-format enforcement, and
branding. Version `0.2.3` added explicit Codex multi-agent V1/V2 setup and verified its released V2
package against Codex 0.145.0, eight effective models, and all 15 declared Casefile role profiles.

These are engineering observations, not evidence of general effectiveness, causal improvement, or
cross-model replication. The balanced behavioural suite remains unexecuted, and no equivalent live
Claude role-routing study has been recorded.

## Research surfaces

| Surface                                                                                              | Research use                                                                                                                      |
| ---------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| [`HUMANS.md`](https://github.com/alsi-lawr/HUMANS.md/blob/master/HUMANS.md)                          | Thesis, design vocabulary, and cited motivation.                                                                                  |
| [`AGENTS.md`](https://github.com/alsi-lawr/HUMANS.md/blob/master/AGENTS.md)                          | Standing behaviour contract under study.                                                                                          |
| [`skills`](https://github.com/alsi-lawr/HUMANS.md/search?q=path%3ASKILL.md&type=code)                | Portable task models that can be compared or revised independently.                                                               |
| [`casefile-workflow`](https://github.com/alsi-lawr/HUMANS.md/tree/master/casefile/casefile-workflow) | Roles, schemas, matrices, and governance machinery for traced work.                                                               |
| [`verification`](https://github.com/alsi-lawr/HUMANS.md/tree/master/casefile/verification)           | Stable prompts, rubrics, suites, and strategy presets.                                                                            |
| [`packaging`](https://github.com/alsi-lawr/HUMANS.md/tree/master/packaging)                          | Product manifests and marketplace inputs used to reproduce releases.                                                              |
| [`humans-md-marketplace`](https://github.com/alsi-lawr/humans-md-marketplace)                        | Tagged Codex and Claude release trees generated from source.                                                                      |
| [Casefile design record](Casefile-Design-Record)                                                     | Verbatim human inputs, summarized agent turns, decisions, review, and verification provenance for the original plugin transition. |
| [Skill-generator forward test](Skill-Generator-Forward-Test)                                         | A bounded comparative evaluation and its stated limitations.                                                                      |

The design record is an authored process record. Its prompts were included with the author's
explicit instruction; it is not offered as a consented corpus of independent research participants.

## Evidence model

The project distinguishes six evidence classes:

- `mechanical`: deterministic validation, generation, or configuration checks;
- `sampled_behavior`: observed model behaviour under a recorded task;
- `comparative`: candidate-versus-baseline evidence;
- `model_judgement`: an explicitly identified model assessment;
- `human_judgement`: an explicitly identified human assessment;
- `unverified`: a designed or claimed surface without executed evidence.

Absolute candidate acceptance is evaluated before comparative improvement. Passing package
validation does not establish skill effectiveness, and a model review does not become deterministic
evidence by being recorded.

## Reproduction and evaluation

For a reproducible study or case comparison:

1. Pin the source commit, marketplace tag, runtime version, model, effort, feature flags, and
   selected Casefile matrix.
2. Regenerate all packages and compare their paths, modes, and bytes with the selected marketplace
   tag.
3. Select and record a compatible verification strategy before changing a skill; do not silently
   choose the most favourable strategy after results.
4. Hash the candidate, immutable baseline, suite, prompts, rubrics, and raw run artifacts.
5. Run candidate and baseline arms in isolated contexts without exposing diagnoses, expected
   answers, or rubrics to the evaluated model.
6. Report absolute results before candidate-minus-baseline deltas, separated by skill and case
   partition.
7. Preserve failures, missing runs, runtime mismatches, and human judgements as first-class
   outcomes.

## Citation

Machine-readable citation metadata is in
[`CITATION.cff`](https://github.com/alsi-lawr/HUMANS.md/blob/master/CITATION.cff), using
[Citation File Format 1.2.0](https://github.com/citation-file-format/citation-file-format/blob/main/schema-guide.md).
Until an archival DOI exists, include the evaluated commit and release in any methods or artifact
statement.

Suggested human-readable citation:

> alsi-lawr. (2026). _humans-md: Portable Behaviour Contracts and Casefile Workflows for Coding
> Agents_ (Version 0.2.3) [Computer software]. GitHub. https://github.com/alsi-lawr/HUMANS.md

The MIT licence governs software reuse. Citation records provenance and credit; it does not replace
the licence.
