# Setup log

Chronological record of installing Rattle. Each entry: date, what was run, result.

## 2026-12-20 — Attempt 1: blocked before WSL starts

**Target:** Rattle at commit `3237c1496bb7566637d2bacf51c67d8c984d4e56` ("Initial release", 2026-12-17). See [ADR 0008](../decisions/0008-pin-rattle-commit.md).

**Checked**
| Item | Result |
|---|---|
| WSL version | 3.0.5.0, kernel 6.18.58.1-1 |
| Distro | Ubuntu, WSL 2 (stopped) |
| Firmware virtualisation | Enabled |
| Hypervisor present | **No** |
| `.wslconfig` | None (defaults apply) |

**Error on starting Ubuntu**
```
WSL2 is unable to start since virtualisation is not enabled on this machine.
Error code: Wsl/Service/CreateInstance/CreateVm/HCS/HCS_E_HYPERV_NOT_INSTALLED
```
The Windows "Virtual Machine Platform" optional component is off.

**Fix (needs an administrator PowerShell, then a reboot)**
```powershell
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
```

**Finding: requirements are heavier than first recorded.** Rattle's "Getting started" requires building the compiler from source first. That needs rustup, Bash 4.4+, coreutils 8.31+, the `x86-model` folder, 4–6 hours on 12 cores and 32 GiB of memory. The 5-minute figure is only the first proof-checking build *after* the compiler exists. [feasibility.md](feasibility.md) has been corrected.

**Status:** blocked until Virtual Machine Platform is enabled.

**Update (same day):** ran the `dism` command in an administrator PowerShell; it reported "The operation completed successfully". The hypervisor is still not present because Windows has not restarted (last boot 2026-12-15). Next: reboot, then retry.

**Update after restart (12:27):** still blocked. Hypervisor still not present and WSL2 fails with the same `HCS_E_HYPERV_NOT_INSTALLED` error. CPU reports VT-x enabled in firmware and SLAT supported, so the hardware is fine. Suspects: the hypervisor launch type is set to off in the boot configuration, or the feature is not fully enabled. Diagnosis needs an administrator prompt (`dism /get-featureinfo`, `bcdedit /enum {current}`).

**Diagnosis:** `VirtualMachinePlatform` state is **Enabled**; boot configuration has `hypervisorlaunchtype Off`. Root cause: the hypervisor is disabled at boot (typically set by other virtualisation software or anti-cheat tools).

**Fix (administrator PowerShell, then restart):**
```powershell
bcdedit /set hypervisorlaunchtype auto
```
Side effect to watch: software that disabled the hypervisor (older VirtualBox/VMware, some emulators or anti-cheat) may run slower or refuse to start. Reverse with `bcdedit /set hypervisorlaunchtype off`.

## 2026-12-20 — Attempt 2: WSL2 running, toolchain partly installed

Ran `bcdedit /set hypervisorlaunchtype auto` (administrator) and restarted at 12:31. Hypervisor now present; Ubuntu starts. WSL printed a harmless network notice (`Failed to create network endpoint ... assigned new address`).

**Ubuntu environment**
| Item | Value |
|---|---|
| Distro | Ubuntu 24.04.4 LTS |
| Memory visible to WSL | 15 GiB (WSL default: half of host) |
| CPUs | 28 threads, AVX2 present |
| Bash / coreutils | 5.2.21 / 9.4 (meet 4.4+ / 8.31+) |
| Already present | git, curl, python3 |
| Missing (need sudo) | gcc, g++, make, unzip |

**Installed without sudo**
| Tool | Version | Source |
|---|---|---|
| Bazelisk (as `~/.local/bin/bazel`) | v1.31.0 | github.com/bazelbuild/bazelisk release binary |
| rustup / cargo | 1.29.4 / 1.100.1 | sh.rustup.rs, `--profile minimal` |

`~/.profile` now adds `~/.local/bin` and `~/.cargo/env` to PATH.

**Rattle source**: cloned to `~/src/rattle` (Linux filesystem), checked out `3237c1496` "Initial release". 1.0 GB including `antt/`, `rattle/`, `skills/`, `x86-model/`. Repo pins Bazel 9.3.1 via `.bazelversion`; Bazelisk fetches it on first use.

**Build tools**: installed through WSL's root user (no Ubuntu password needed): `wsl -d Ubuntu -u root -- apt-get install -y build-essential unzip`. Result: gcc 13.3.0, GNU Make 4.3, UnZip 6.00. Ubuntu username is `arei1997`.

**WSL memory**: created `C:\Users\a\.wslconfig` with `[wsl2] memory=28GB swap=16GB`, ran `wsl --shutdown`. Ubuntu now sees 27 GiB RAM + 16 GiB swap, 28 threads.

## 2026-12-20 — Bootstrap started

- Started 2026-12-20 12:40 (local time). Expected 4–6 h on 12 cores per the README; this host has 28 threads.
- Commands: `(cd antt && rustup target add x86_64-unknown-linux-musl)`, then `cd rattle && /usr/bin/time -v ./bootstrap.sh`
- Output: `~/src/bootstrap.log` in Ubuntu; `/usr/bin/time -v` records elapsed time and peak memory at the end.
- Stage 0 began (Cargo building AnTT, Rust 1.99.0-nightly toolchain selected by the repo).
- PC kept awake for the duration; closing the lid or choosing Sleep would still interrupt it.


## 2026-12-20 — Bootstrap finished

- Finished 14:53, exit status 0. The log ends with: "Stages 4 and 5 are equal. The compiler is build/rattle, and no theorem covers it."
- Wall clock 2 h 14 min (2:13:39), well under the README's 4–6 h on 12 cores. CPU time 8 h 57 min, about 4 cores busy on average.
- Peak memory 7.3 GiB (7,651,172 KB resident); swap never used. The 32 GiB requirement was generous for this machine, so the RAM risk in [feasibility](feasibility.md) did not happen.
- Output: `rattle/build/rattle`, 107 MiB, SHA-256 `f33002fbf311d44a0c1d4df229dbcbed5bdb06e401a992fb12f615fdc35747e0`.
- The log has many harmless notes that some functions stay as calls in the MIR optimiser; the README warns about these.
- Note on "no theorem covers it": the compiler's proofs are about its source, but the `rattle` executable links AnTT and musl, which are not verified. This is part of the trusted base I record in the [overview](../research/rattle-overview.md).

## 2026-12-20 — First test: `cat`

- Command: `bazel test //tests/programs/cat:all` in `rattle/`.
- Result: 4 of 4 tests pass (baseline, O3, O3 crates, plain). Exit status 0.
- Time: 2 min 54 s wall clock, 109 Bazel actions. Most of it was checking the theorems and typing of `//library/core` and `//library/std`, which Bazel now caches.
- Bazel runs each check in its Linux sandbox, which the Rattle README recommends because tests run unverified programs.

## 2026-12-20 — `vec` and `rounding`

- Command: `bazel test //tests/programs/vec/... //examples/rounding/...` in `rattle/`.
- Result: 9 of 9 tests pass. Exit status 0. 17.7 s wall clock, 164 Bazel actions, with the standard library already cached from the `cat` run.
- `vec`: the list type whose `at` accessor has no bounds check, because each caller must prove the index is in range. Bazel checked its contracts and ran the app's tests (baseline, O3, O3 crates, interpreter, plain).
- `rounding`: 17 `f32` maths functions proved to return the nearest float for every argument. Bazel checked the library's typing and theorem, including the proof search for hard cases, and ran the `hard` tests.
- I checked that the build log shows the theorem check for `//examples/rounding:rounding` and that no build file sets `proved = False`, so the short time is not proofs being skipped.

## 2026-12-20 — Building task crates from this repo

- In WSL, `~/src/rattle/rattle/study` links to this repo's `tasks/` folder (`ln -sfn /mnt/c/.../rattle-verification-study/tasks study`), so I edit in Windows and Bazel builds the same files with no copying.
- Rattle rejects Windows line endings (`error: carriage return (U+000D): use LF line endings`). I added `.gitattributes` (`tasks/** text eol=lf`) and `.editorconfig` to keep task files on LF.
- Build example: `bazel run //study/01-orientation/reference:orientation`.

## Setup complete

The toolchain builds, verifies and runs Rattle programs on this machine. Next is the study itself: writing the task set and reference contracts in the [protocol](../design/study-protocol.md).
