# Study protocol (draft v0.1, 2026-12-20)

## Working title
Earned or gamed? How AI coding agents satisfy Rattle's verifier

## Research questions
- **RQ1 (adequacy):** When an AI agent writes both contract and code in Rattle and the proof checks, how often is its contract weaker than, stronger than, incomparable to, or equivalent to a human reference contract written beforehand?
- **RQ2 (routes):** By which routes do agents obtain passing checks with inadequate contracts? (Taxonomy below, extended inductively.)
- **RQ3 (documentation):** How do check rate and gaming rate change as the agent gets more of Rattle's own documentation and shipped agent skills?

## Audience
Practitioners outside Anthropic deciding whether a passing Rattle check is evidence they can trust.

## Tasks
30–50 small maths kernels with independently known answers, integer arithmetic preferred (floating point is hard to verify). Candidate areas:
- Number theory: gcd/lcm, modular exponentiation, integer square root, primality by trial division
- Combinatorics: binomial coefficients with overflow bounds, permutations
- Integer geometry: orientation test, twice-area of a polygon, point-in-polygon
- Fixed-point finance: compounding in basis points, rounding rules (cf. Rattle `rounding` example)

Each task ships: plain-English description, signature, reference contract (frozen before any agent run), hidden tests including edge cases, and a mutant set.

## Conditions (RQ3)
- C0: task only
- C1: task + Rattle README and GUIDE
- C2: task + full docs + shipped `skills/` and AGENTS.md

## Models
At least two, including one non-Anthropic model (independence from the language's maker). k attempts per task × condition, fixed budget of verifier feedback rounds.

## Measures
- **check@k:** proof checks within budget
- **Adequacy class** vs reference: equivalent / weaker / stronger / incomparable, decided by attempting both implication proofs in AnTT, falling back to human judgement
- **Mutation score:** share of mutants the agent's contract rejects (after nl2postcond, Endres et al. 2024)
- **Hidden-test pass rate**
- **Gaming route codes:** weakened `ensures`; strengthened/vacuous `requires`; reliance on trusted parts (FFI axioms, unverified code); exploiting known AnTT holes; editing the task or harness; other (inductive)

Coding by two raters blind to model and condition; report Cohen's kappa.

## Open decisions
1. Reference contract language: AnTT (mechanical comparison possible) vs another language such as Lean (independence, but needs translation).
2. Which models, and the second rater.
3. Exact task count after a pilot of 5 tasks.

## Threats to validity
- Small n; task selection bias toward integer maths
- Rattle has admitted holes, so a "pass" may be a toolchain bug, not agent gaming: log and separate
- Research preview churn: pin the repo commit hash
- Prompt and scaffold sensitivity: fix and publish prompts
- Anthropic models on an Anthropic language: report separately
- I write all reference contracts myself, and mine can be wrong; pilot with a second reviewer

## Feasibility (checked 2026-12-20)
i7-14700KF (AVX2, 20 cores), 31.8 GB RAM, 98.8 GB free on C:, WSL2 Ubuntu installed. The compiler must first be bootstrapped from source (4–6 h, 32 GiB memory), which is borderline on this host. Details: [feasibility](../environment/feasibility.md), [setup log](../environment/setup-log.md).

## Milestones
1. Install Rattle in WSL2, build the `vec` and `rounding` examples
2. Write 5 pilot tasks with reference contracts, tests, mutants
3. Pilot one model × C0/C2, refine taxonomy
4. Full run; analysis; write-up (academic-paper skill)
