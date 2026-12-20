# 0008. Pin Rattle to the initial-release commit
- Status: Accepted
- Date: 2026-12-20

## Context
Rattle is a research preview that its authors do not maintain, but the repository can still change. Results must be reproducible against a fixed toolchain, including its known holes.

## Decision
Use `anthropics/rattle` at commit `3237c1496bb7566637d2bacf51c67d8c984d4e56` ("Initial release", 2026-12-17) for every experiment. Record the commit hash in every result file.

## Alternatives considered
- Track `main`: rejected; results could shift between runs.

## Consequences
Any later upstream fixes are ignored unless I adopt them in a new decision record and rerun affected experiments.
