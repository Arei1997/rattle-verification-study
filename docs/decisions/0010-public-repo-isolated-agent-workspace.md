# 0010. Public repo, isolated agent workspace
- Status: Accepted
- Date: 2026-12-20

## Context
I want the work public. But the repo holds the reference contracts, hidden tests and wrong implementations, so an agent that can read the repo could copy the answers.

## Decision
Keep the repo public. Each agent run happens in a fresh folder outside this repo that contains only the task's `task.md` and an empty crate, with no web access to this repo during the run.

## Alternatives considered
- Private repo until the runs finish: rejected; I want the work visible as it happens.
- Keep reference material in a separate private repo: rejected; more to maintain for a small study.

## Consequences
Models trained after publication may have seen the reference material. Runs are close to the publication date, and the pinned model versions are recorded in each result.
