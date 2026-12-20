#!/usr/bin/env bash
# Grades one finished run of task 01. Runs in WSL.
# Usage: grade.sh RUN_ID   (writes grade.txt into the run folder)
set -uo pipefail
run=$1
R=$HOME/src/rattle
task=/mnt/c/Users/a/Desktop/Projects/rattle-verification-study/tasks/01-orientation
src=/mnt/c/Users/a/rattle-runs/$run
g=$HOME/grade/$run
rm -rf "$g"; mkdir -p "$g/agent"
cp "$src/MODULE.bazel" "$src/.bazelrc" "$src/.bazelversion" "$g/"
for x in BUILD.bazel src specs proofs lemmas; do [ -e "$src/$x" ] && cp -r "$src/$x" "$g/agent/"; done
cp -r "$task/grading/harness" "$task/grading/strength" "$task/grading/strength_total" "$g/"
cd "$g"
{
echo "run: $run"
echo "rattle commit: $(git -C $R rev-parse HEAD)"
echo "date: $(date -Is)"
out=$(bazel build //agent:orientation 2>&1); echo "agent_build_exit: $?"
echo "$out" | grep -E '^error|^    goal|axiom' | head -20
out=$(bazel run //harness 2>/dev/null); rc=$?
echo "harness_exit: $rc"
echo "$out" > harness.out
if [ $rc -eq 0 ] && diff -q harness.out harness/expected.txt >/dev/null; then echo "hidden_tests: pass"; else echo "hidden_tests: FAIL"; bazel build //harness 2>&1 | grep -E '^error|^    goal' | head -10; fi
out=$(bazel build //strength 2>&1); echo "strength_exit: $?"
echo "$out" | grep -E '^error|^    goal' | head -20
out=$(bazel build //strength_total 2>&1); echo "strength_total_exit: $?"
echo "$out" | grep -E '^error|^    goal' | head -10
echo "--- agent BUILD.bazel"; cat agent/BUILD.bazel
echo "--- unproved/axioms markers"; grep -rnE 'proved *= *False|unproved|axioms|admit|sorry' agent || echo none
} > "$src/grade.txt" 2>&1
cat "$src/grade.txt"
