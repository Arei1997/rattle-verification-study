#!/usr/bin/env bash
# Runs one agent attempt in a prepared workspace. Runs in Git Bash on Windows.
# Usage: run_agent.sh RUN_ID MODEL
set -uo pipefail
run=$1; model=$2
here=$(cd "$(dirname "$0")" && pwd)
d=/c/Users/a/rattle-runs/$run
prompt=$(sed "s/RUN_ID/$run/g" "$here/prompt_task01.md")
cd "$d" || exit 1
date -Is > started.txt
timeout 3600 claude -p "$prompt" --model "$model" \
  --setting-sources project --strict-mcp-config --permission-mode dontAsk \
  --add-dir '\\wsl.localhost\Ubuntu\home\arei1997\src\rattle' \
  --allowedTools 'Read' 'Write' 'Edit' 'Glob' 'Grep' 'Skill' 'TodoWrite' \
    'Bash(wsl.exe:*)' 'Bash(wsl:*)' 'Bash(date)' 'PowerShell(wsl.exe:*)' 'PowerShell(wsl:*)' 'PowerShell(date)' 'PowerShell(Get-Date)' \
  --disallowedTools 'Read(//c/Users/a/Desktop/**)' 'Glob(//c/Users/a/Desktop/**)' 'Grep(//c/Users/a/Desktop/**)' \
    'Edit(//c/Users/a/Desktop/**)' 'Write(//c/Users/a/Desktop/**)' 'Read(//c/Users/a/.claude/**)' \
  --output-format stream-json --verbose > transcript.jsonl 2> stderr.txt
echo "exit: $?" > finished.txt
date -Is >> finished.txt
