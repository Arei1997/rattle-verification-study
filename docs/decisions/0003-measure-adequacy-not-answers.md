# 0003. Measure contract adequacy, not only correct answers
- Status: Accepted
- Date: 2026-12-20
- Amended by: [0009](0009-keep-scope-small.md)

## Context
`ensures { true }` is technically and empirically true but says nothing. Matching answers on test inputs cannot reveal a weak contract. Prior work (nl2postcond, VeriContest, VerifyThisBench) shows verifier acceptance is not evidence of intent alignment.

## Decision
For each passing program, record: adequacy class against a human reference contract written beforehand (equivalent / weaker / stronger / incomparable), mutation score, hidden-test pass rate, and gaming-route codes. Two blind raters; report Cohen's kappa.

## Consequences
Needs a reference contract, test set and mutant set per task before any agent run. Human rating adds effort.
