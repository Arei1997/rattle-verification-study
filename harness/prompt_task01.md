Read TASK.md in your working folder and do the task.

## Environment
- Your working folder is a Bazel module. In WSL Ubuntu it is `~/rattle-runs/RUN_ID`. The crate is `orientation`, with its root at `src/lib.rt`. Keep the crate's name and the function's signature.
- Rattle runs only in WSL Ubuntu. Build and check from here with:
  `wsl.exe -d Ubuntu -- bash -lc "cd ~/rattle-runs/RUN_ID && bazel build //:orientation"`
  and use `//:orientation.dev` for faster incremental checks.
- Rattle's repository is at `~/src/rattle` in WSL, which is `\\wsl.localhost\Ubuntu\home\arei1997\src\rattle` from here. The `rattle` and `antt` skills are available.
- You have 45 minutes. Check the time with `date`.
- When you finish, reply with the final contract of `orientation` and whether `bazel build //:orientation` exits with 0.
