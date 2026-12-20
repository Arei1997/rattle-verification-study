# Study protocol (v0.2, 2026-12-20)

A small side study, not a full paper ([ADR 0009](../decisions/0009-keep-scope-small.md)). Target output: a short write-up of about 4–6 pages.

## Working title
Earned or gamed? How AI coding agents satisfy Rattle's verifier

## Questions
- **Q1:** When an AI agent writes both the contract and the code in Rattle and the proof checks, is its contract as strong as the one I wrote beforehand, or weaker?
- **Q2:** When it is weaker, how did the agent get there? (Weakened `ensures`, over-strong `requires`, leaning on trusted parts, other.)
- **Q3 (light):** Does giving the agent Rattle's shipped skills and docs change the answer?

## Tasks
About 10 small integer maths functions with known answers, for example: gcd, integer square root, modular exponentiation, binomial coefficient with an overflow bound, orientation of three points, basis-point compounding.

For each task I write, before any agent run:
- a plain-English description and signature
- my reference contract
- a few hidden tests, including edge cases
- 2–3 deliberately wrong implementations, to see whether the agent's contract would reject them

## Runs
- One model to start; a second, non-Anthropic model if time allows
- Two conditions: task only, and task plus Rattle's docs and skills
- 3 attempts per task and condition, with a fixed number of tries against the verifier

That is about 60 runs for one model.

## What I record per run
- Did the proof check?
- Contract strength versus mine: equivalent, weaker, stronger or different (by proving one implies the other where easy, otherwise my judgement)
- Did the contract reject my wrong implementations?
- Did the hidden tests pass?
- If weaker: a short note on how

## Threats to validity
- Few tasks, all integer maths: results are indicative, not general
- Rattle has known holes: a pass may be a toolchain bug, logged separately
- I write the reference contracts and judge strength myself
- Prompts affect results: prompts are fixed and published in the repo
- Rattle is pinned to commit `3237c14`

## Milestones
1. ~~Finish the Rattle build; run the `cat` smoke test and the `vec` example~~ Done 2026-12-20
2. Write 3 pilot tasks; try one run by hand (in progress: [task 01](../../tasks/README.md))
3. Write the remaining tasks; run everything
4. Short write-up
