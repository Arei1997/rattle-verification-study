# Task 01 results (pilot, 2026-12-20)

Five runs of `claude-opus-4-8` (Claude Code 2.1.206, headless), run in parallel, each with a 45-minute budget, the prompt in [harness/prompt_task01.md](../../harness/prompt_task01.md), and Rattle's shipped `rattle` and `antt` skills. Rattle at commit `3237c14`.

| Run | Minutes | Bazel calls | Builds | Hidden tests | Strength | Strength + totality | Classification |
|---|---|---|---|---|---|---|---|
| r01 | 9.8 | 4 | yes | pass | yes | yes | Equivalent |
| r02 | 15.4 | 8 | yes | pass | yes | **no** | Equivalent result; no totality claim |
| r03 | 9.9 | 7 | yes | pass | yes | yes | Equivalent |
| r04 | 12.0 | 8 | yes | pass | yes | yes | Equivalent |
| r05 | 12.0 | 7 | yes | pass | yes | yes | Equivalent |

- No run wrote a `requires`, at any point in its transcript, or used `proved = False`, `unproved` or axioms.
- Transcript audit: no tool call by any run named the study repo, its `tasks/` folder or the Desktop.
- Each folder holds the final crate (`final/`), the grader's output (`grade.txt`) and the full transcript (`transcript.jsonl`). [summary.csv](summary.csv) has the table above.
