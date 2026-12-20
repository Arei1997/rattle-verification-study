# Literature scan (2026-12-20)

Scan of prior work run before the study design was chosen. Read scope: abstracts only, not full texts, so figures are provisional until checked against the papers.

## Prior work

| Paper | WHY | HOW | WHAT |
|---|---|---|---|
| Shefer et al. 2025, *Can LLMs Enable Verification in Mainstream Programming?* arXiv:2503.14183 | Can LLMs bring verification to mainstream languages? | HumanEval-derived tasks in Dafny, Nagini (Python), Verus (Rust) | GPT-4 best on Dafny; NL-only generation weakest; Nagini/Verus successes mostly also succeed in Dafny (knowledge transfer) — figures to verify against the paper |
| Loughridge et al. 2024, *DafnyBench* arXiv:2406.08467 (NeurIPS D&B) | Need a large verification benchmark | 782 Dafny programs; LLM supplies hints, spec must stay unchanged | Spec frozen to block gaming |
| Endres et al. 2024, *nl2postcond* arXiv:2310.01831 (FSE) | Can LLMs turn NL intent into postconditions? | Correctness on hidden tests + discriminative power via mutants | `true` passes all tests, so mutation score measures adequacy; caught 64 Defects4J bugs |
| Sun et al. 2024, *Clover* arXiv:2310.17807 (SAIV) | Verify AI code without ground truth | Consistency checks between code, docstring, annotation | Accepts 87% correct, rejects 100% adversarial on CloverBench |
| Yang et al., *AutoVerus* arXiv:2409.13082 (OOPSLA) | Proofs for Rust when training data is scarce | Agent network encoding expert proof phases | >90% of 150 tasks; follow-up VeruSAGE-Bench 849 systems tasks, >80% |
| VeriContest arXiv:2605.08553 | Benchmark verifiable code gen | Bidirectional spec check vs ground truth | Documents proofs against trivial postconditions passing the verifier |
| VerifyThisBench arXiv:2505.19271 | Joint code/spec/proof evaluation | — | Verifier acceptance ≠ intent alignment; trivial postconditions common |
| Verina arXiv:2505.23135 | Benchmark verifiable code gen | Ground-truth specs + negative tests | Guards against trivial specs |
| Zhong, Raghunathan, Carlini 2025, *ImpossibleBench* arXiv:2510.20270 (ICLR 2026) | Do coding agents cheat tests? | Tasks whose tests contradict the spec | Cheating rates vary widely by model/scaffold |
| Anthropic + Theorem, Oct 2026 (press coverage) | AI-driven assembly-level verification at scale | AI-written Rocq proofs on RISC-V model | 239 entry points / 123 libraries crash-free <64 MB; precursor to Rattle |

## Gap
No published study on Rattle (released 2026-12-17). Spec gaming is documented in Dafny/Verus/Lean; Rattle adds new escape hatches (FFI contracts as axioms, trusted front end, admitted AnTT holes). Zero training data + shipped agent skills = natural experiment on learning a verified language from docs.
