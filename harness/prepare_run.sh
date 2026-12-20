#!/usr/bin/env bash
# Creates a fresh agent workspace for one run. Runs in WSL.
# Usage: prepare_run.sh RUN_ID TASK_DIR
set -euo pipefail
run=$1; task=$2
R=$HOME/src/rattle
root=/mnt/c/Users/a/rattle-runs
d=$root/$run
[ -e "$d" ] && { echo "exists: $d"; exit 1; }
mkdir -p "$d/src" "$d/.claude/skills"
ln -sfn "$root" "$HOME/rattle-runs"
cp "$R/rattle/tests/outside/.bazelversion" "$d/"
cat > "$d/MODULE.bazel" <<M
bazel_dep(name = "rattle")
local_path_override(module_name = "rattle", path = "$R/rattle")
M
cat > "$d/.bazelrc" <<B
try-import $R/rattle/user.bazelrc
build --disk_cache=$HOME/.cache/rattle-runs-disk
B
cat > "$d/BUILD.bazel" <<'B'
load("@rattle//bazel:rules.bzl", "rattle_library")

rattle_library(
    name = "orientation",
)
B
: > "$d/src/lib.rt"
cp -r "$R/skills/rattle" "$R/skills/antt" "$d/.claude/skills/"
cp "$task/task.md" "$d/TASK.md"
echo "$d"
