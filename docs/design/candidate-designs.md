# Candidate study designs (2026-12-20)

After scoping and the literature scan I set out three designs and chose **Design 1** ([ADR 0001](../decisions/0001-choose-design-1.md)).

## Design 1 — Proof gaming in Rattle (chosen)
- **Question:** When an AI agent writes both contract and code in Rattle, how often does a passing proof hide a contract weaker than a human reference, and by which route?
- **Method:** 30–50 integer-heavy maths tasks with known answers; human reference contracts frozen first; measure check rate, adequacy class (weaker / stronger / incomparable / equivalent), mutation score, and a taxonomy of gaming routes.
- **Why:** matches my original worry, unstudied, feasible for one person, uses my Lean experience.

## Design 2 — Rattle vs mainstream practice, fair yardstick
- **Question:** On the same tasks, does AI-written Rattle catch more human-defined bugs than AI-written Rust or Python with tests?
- **Method:** identical hidden tests plus mutant and edge-case inputs for every language; one rival (Rust, since Rattle follows Rust syntax); Rattle run with and without its shipped skills to measure the familiarity confound.
- **Status:** deferred. Candidate follow-on once Design 1 shows whether gaming occurs.

## Design 3 — Learning a verified language from its documentation
- **Question:** How far do Rattle's shipped agent skills and docs close the zero-training-data gap?
- **Method:** same tasks under no docs / README only / full skills; measure check rate and gaming rate.
- **Status:** folded into Design 1 as RQ3.
