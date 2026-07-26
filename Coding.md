# coding

**Goal:** give coding agents focused guidance for common repository work without taking over the
standing contract or Casefile record.

Install [coding](Installation-and-Setup) when you want reusable instructions for a specific job. It
has no separate setup transaction: invoke the relevant skill when the request matches it.

## Choose the skill that matches the job

- **`code-writing`** — implement, debug, or refactor code and tests while keeping ownership,
  recovery, and verification boundaries clear.
- **`git-contribution`** — make reviewable Git and forge changes while preserving existing work and
  requiring authority for publication or history rewrites.
- **`readme-generator`** — create or maintain a repository README as the reader-facing statement of
  intent; keep references, changelogs, contribution guides, and agent contracts in their own
  artifacts.
- **`skill-generator`** — create, revise, or audit an agent skill by modelling its boundary and
  selecting its verification contract before drafting.

Use [humans-md](Humans-md) for the standing agent contract. Use [Casefile](Casefile) when the work
needs an investigation, tickets, decisions, and durable implementation evidence. The products are
complementary: coding guidance can be used inside a Casefile without replacing its workflow.
