# Task 01: grading

Used after each agent run. The grader copies the agent's crate in as package `agent` next to these two packages.

| Package | What it checks | How |
|---|---|---|
| `harness` | Hidden tests, and that the agent's `requires` allows every `i16` input | Calls the agent's `orientation` on the cases in [tests.md](../tests.md). A caller must prove the callee's `requires`, so an over-strong `requires` fails the build. The output is compared with `expected.txt`. |
| `strength` | The agent's contract is at least as strong as mine | `checked` has my reference contract and only calls the agent's function. A caller sees only the callee's contract, never its body, so this builds only if the agent's contract implies mine. |

A `strength` failure is then read by hand: the automatic tactic can miss an implication that holds, so a failure means "weaker or not shown", and I record which.
