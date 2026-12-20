# 0001. Study proof gaming in Rattle, not a language contest
- Status: Accepted
- Date: 2026-12-20

## Context
Scoping left two pulls: my core worry (an agent forcing a passing check or hiding incorrectness) and a preferred headline ("Rattle produces more trustworthy AI code than Python/Java/C++"). Comparing languages by answers alone hides Rattle's main feature, and the familiarity confound (no model has trained on Rattle) makes a fair contest hard. See [scoping notes](../research/scoping-notes.md).

## Decision
Run Design 1: measure how often AI agents obtain passing Rattle checks with inadequate contracts, and by which routes.

## Alternatives considered
- Design 2 (Rattle vs Rust/Python with a shared yardstick): deferred as a follow-on.
- Design 3 (learning from documentation): folded in as RQ3 ([0004](0004-fold-documentation-study-into-rq3.md)).
- Comparing Rattle to Python, Java and C++ on answers alone: rejected; measures ability, not trust.

## Consequences
Unstudied and feasible for one person. The language-contest headline is not answered by this study.
