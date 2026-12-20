# 0007. Language for human reference contracts
- Status: Proposed (open)
- Date: 2026-12-20

## Context
My instinct was to write reference contracts in a language other than Rattle, for independence. Comparing contracts across languages needs a procedure to decide weaker / stronger / incomparable / equivalent.

## Options
1. **AnTT (Rattle's contract language):** both implication proofs can be attempted mechanically. Less independent.
2. **Lean:** I already know it; independent of Rattle; needs manual or tool-assisted translation for comparison.
3. **Plain-English spec + executable tests:** most independent; comparison relies on mutation score and human judgement.

## Open
Decide after the 5-task pilot.
