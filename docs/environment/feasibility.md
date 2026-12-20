# Environment feasibility (checked 2026-12-20)

## Rattle requirements (from the repo README)
- x86-64 Linux only, CPU with AVX2
- 16 GiB RAM, ~10 GB disk, network, gcc, Bazelisk installed as `bazel`
- Quick start: first build of logic and std library ~5 min on 12 cores
- Build from source: 4–6 h on 12 cores / 32 GiB (not needed for the study)
- Full test suite: 100 GB disk (not needed); run tests in a sandbox as they execute unverified programs

## Workstation
| Item | Value | OK? |
|---|---|---|
| OS | Windows 10 Home 19045 | Via WSL2 |
| CPU | Intel i7-14700KF, 20 cores / 28 threads | Yes (AVX2) |
| RAM | 31.8 GB | Yes |
| Free disk (C:) | 98.8 GB | Yes |
| WSL | WSL2, Ubuntu installed | Yes |
| Firmware virtualisation | Enabled | Yes |

## Risk
WSL2 gives Linux 50% of host RAM by default (~16 GB), exactly the Rattle minimum. Likely fix: raise `memory=` in `%UserProfile%\.wslconfig` (e.g. 24GB). Not yet changed.

## Next
Install Bazelisk and gcc in Ubuntu, clone `anthropics/rattle` at a pinned commit, run the quick start, build the `vec` and `rounding` examples.
