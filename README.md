# Earned or gamed? AI agents and Rattle's verifier

A small empirical study of how AI coding agents satisfy the verifier of [Rattle](https://github.com/anthropics/rattle), Anthropic's Rust-like, dependently typed language whose proofs are carried down to x86-64 machine code (research preview, released 2026-12-17).

**Question:** when an agent writes both the contract and the code and the proof checks, has it earned the pass, or has it weakened the contract until the check is easy?

## Status
Pilot phase: writing the first tasks. No agent runs yet. Rattle compiler built from source in WSL2 (2 h 14 min) and checked on three of its own example programs (see [setup log](docs/environment/setup-log.md)).

## Questions
- **Q1:** when the proof checks, is the agent's contract as strong as one I wrote beforehand, or weaker?
- **Q2:** when it is weaker, how did the agent get there?
- **Q3 (light):** do Rattle's shipped skills and docs change the answer?

Scope: about 10 integer maths tasks and a short write-up ([ADR 0009](docs/decisions/0009-keep-scope-small.md)).

## Repository map
| Path | Contents |
|---|---|
| [docs/research/rattle-overview.md](docs/research/rattle-overview.md) | What Rattle is and how it differs from Python, Java and C++ |
| [docs/research/scoping-notes.md](docs/research/scoping-notes.md) | How the research question was formed |
| [docs/research/literature-scan.md](docs/research/literature-scan.md) | Prior work and the gap |
| [docs/design/candidate-designs.md](docs/design/candidate-designs.md) | The three designs considered |
| [docs/design/study-protocol.md](docs/design/study-protocol.md) | Full protocol for the chosen design |
| [docs/decisions/](docs/decisions/) | Numbered decision records |
| [docs/environment/feasibility.md](docs/environment/feasibility.md) | Hardware and toolchain check |
| [docs/environment/setup-log.md](docs/environment/setup-log.md) | Dated log of installing Rattle |
| [tasks/](tasks/) | The study tasks: descriptions, reference contracts, hidden tests, wrong implementations |

## Roadmap
1. ~~Finish the Rattle build; run the `cat` smoke test and the `vec` example~~ Done 2026-12-20
2. Write 3 pilot tasks; try one run by hand (in progress: [task 01](tasks/README.md))
3. Write the remaining tasks; run everything
4. Short write-up

## Caveat
Rattle is unaudited and unmaintained by its authors. A passing check may reflect a toolchain hole rather than agent behaviour; the protocol logs these separately.
