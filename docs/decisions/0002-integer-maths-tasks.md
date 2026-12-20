# 0002. Integer-heavy maths tasks with known answers
- Status: Accepted
- Date: 2026-12-20

## Context
I want correctness judged against truth no AI or language defined ("1 + 1 = 2"). The areas I proposed included set theory, fluid mechanics and geometry. Set theory is mostly proofs rather than computation; fluid mechanics depends on floating point, which is notoriously hard to verify.

## Decision
Use 30–50 small kernels with independently known answers, preferring integer arithmetic: number theory, combinatorics, integer geometry, fixed-point finance.

## Alternatives considered
- A single difficult problem: rejected (sample of one cannot support a general claim).
- Floating-point numerics: excluded for now; may be a later extension.

## Consequences
Results generalise to integer/fixed-point code, not numerical simulation. Task selection bias is listed as a threat to validity.
