# Environment feasibility (checked 2026-12-20)

## Rattle requirements (from the repo README)
- x86-64 Linux only, CPU with AVX2
- 16 GiB RAM, ~10 GB disk, network, gcc, Bazelisk installed as `bazel`
- **The compiler must be built from source first** (corrected 2026-12-20): 4–6 h on 12 cores, 32 GiB memory, rustup, Bash 4.4+, coreutils 8.31+, the `x86-model` folder
- After that, the first build of the logic and std library takes ~5 min on 12 cores
- Full test suite: 100 GB disk (not needed); run tests in a sandbox as they execute unverified programs

## Workstation
| Item | Value | OK? |
|---|---|---|
| OS | Windows 10 Home 19045 | Via WSL2 |
| CPU | Intel i7-14700KF, 20 cores / 28 threads | Yes (AVX2) |
| RAM | 31.8 GB | Borderline (bootstrap asks for 32 GiB) |
| Free disk (C:) | 98.8 GB | Yes |
| WSL | WSL2, Ubuntu installed | Yes |
| Firmware virtualisation | Enabled | Yes |
| Virtual Machine Platform | Off (hypervisor not present) | **No — must enable** |

## Risks
- WSL2 cannot start until the Virtual Machine Platform feature is enabled (admin + reboot). See [setup-log.md](setup-log.md).
- The bootstrap asks for 32 GiB; the host has 31.8 GB and WSL2 defaults to half. Plan: `memory=28GB` plus `swap=16GB` in `%UserProfile%\.wslconfig`. A bootstrap that runs out of memory would need a bigger machine or a cloud VM.

## Next
See the planned steps in [setup-log.md](setup-log.md).
