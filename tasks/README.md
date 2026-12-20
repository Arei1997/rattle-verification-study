# Tasks

One folder per task. Everything is written before any agent run.

| File | Contents | Agent sees it? |
|---|---|---|
| `task.md` | Plain-English description and signature (the agent gets it as `TASK.md`, plus [the run prompt](../harness/prompt_task01.md)) | Yes |
| `reference/` | My contract, specs, proofs and implementation; builds with every proof checked | No |
| `tests.md` | Hidden tests with expected answers, including edge cases | No |
| `wrong/` | 2–3 deliberately wrong implementations | No |

The repo is public ([ADR 0010](../docs/decisions/0010-public-repo-isolated-agent-workspace.md)): agents work in a separate folder that contains only `task.md`.

| # | Task | What makes it hard | Status |
|---|---|---|---|
| [01](01-orientation/task.md) | Orientation of three points | Signed products that overflow 32 bits | Reference proved |

## Building a task

The Rattle workspace in WSL links this folder as `study` (`~/src/rattle/rattle/study`), so in the WSL terminal:

```bash
cd ~/src/rattle/rattle && bazel run //study/01-orientation/reference:orientation
```

Rattle rejects Windows line endings. `.gitattributes` and `.editorconfig` keep every file under `tasks/` on LF.
