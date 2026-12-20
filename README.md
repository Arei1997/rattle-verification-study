# Earned or gamed? AI agents and Rattle's verifier

An empirical study of how AI coding agents satisfy the verifier of [Rattle](https://github.com/anthropics/rattle), Anthropic's Rust-like, dependently typed language whose proofs are carried down to x86-64 machine code (research preview, released 2026-12-17).

**Question:** when an agent writes both the contract and the code and the proof checks, has it earned the pass, or has it weakened the contract until the check is easy?

## Status
Design phase. No experiments run yet. Rattle compiler bootstrap in progress (see [setup log](docs/environment/setup-log.md)).

## Research questions
- **RQ1 Adequacy:** how often is a passing agent contract weaker than, stronger than, incomparable to, or equivalent to a human reference contract written beforehand?
- **RQ2 Routes:** by which routes do agents obtain passing checks with inadequate contracts?
- **RQ3 Documentation:** how do check rate and gaming rate change with more of Rattle's own docs and agent skills?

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

## Roadmap
1. Install Rattle in WSL2 at a pinned commit (bootstrap from source, 4–6 h); build the `vec` and `rounding` examples
2. Write 5 pilot tasks (reference contract, hidden tests, mutants)
3. Pilot one model under conditions C0 and C2; refine the gaming taxonomy
4. Full run, analysis, write-up

## Caveat
Rattle is unaudited and unmaintained by its authors. A passing check may reflect a toolchain hole rather than agent behaviour; the protocol logs these separately.
