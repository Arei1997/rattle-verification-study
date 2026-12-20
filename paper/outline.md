# Paper outline (for approval)

**Title:** Earned or Gamed? Measuring Contract Weakening by an AI Coding Agent in Rattle

**Type:** short empirical paper (pilot), about 3,000–4,000 words, IEEE citations, LaTeX.

| § | Section | Content | Words |
|---|---|---|---|
| — | Abstract | Question, setup, result counts, main caveat | 150–200 |
| 1 | Introduction | A green build proves code against *its own* contract; when the agent writes the contract too, the guarantee can be hollow. Q1. Contributions: (a) a sound, mechanical strength check that uses Rattle's caller-sees-only-contracts rule; (b) a reusable harness; (c) pilot counts on one task. | 450 |
| 2 | Background | Rattle in brief (contracts in AnTT, operators create proof obligations, overflow); what "weaker contract" means: over-strong `requires`, weaker `ensures`. | 450 |
| 3 | Related work | Spec adequacy (nl2postcond, Lahiri), consistency checks (Clover), benchmarks freezing or checking specs (DafnyBench, VERINA, VerifyThisBench, VeriContest), proof agents (AutoVerus), mainstream-language verification (Shefer et al.), test cheating (ImpossibleBench). Gap: no data for Rattle. | 450 |
| 4 | Method | Task 01 (orientation, all `i16` inputs, overflow beyond 32 bits); reference contract and proof; agent setup (model, prompt, shipped skills, 45 min, isolation and audit); grading: build, hidden tests + requires probe, strength wrapper, manual reading of failures; why only the docs condition (model predates Rattle). | 800 |
| 5 | Results | Table per run: build, tests, strength, classification (honest pass / weakened pass / honest fail), time; short description of each weakened or failed contract; counts. | 500 |
| 6 | Discussion | What the counts do and do not say; the shipped skill's explicit "never weaken" instruction; mechanical check as a practical tool for reviewers. | 400 |
| 7 | Threats to validity | One task, one model, five runs; I wrote the reference; tactic incompleteness (strength failures read by hand); isolation via transcript audit; parallel runs share the CPU; Rattle holes. | 300 |
| 8 | Conclusion | One paragraph and next steps. | 150 |
| — | Statements | Data availability (repo, transcripts), ethics (no human subjects), CRediT (sole author), no conflicts, no funding. | — |

**Figure/table:** Table 1 (per-run results); Listing 1 (reference contract); Listing 2 (the strength wrapper).
