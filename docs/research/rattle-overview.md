# What Rattle is, and how it differs from Python, Java and C++

Written 2026-12-20 from Rattle's own README, language guide and threat model at commit `3237c14` ([ADR 0008](../decisions/0008-pin-rattle-commit.md)).

## In one paragraph

Rattle is a systems programming language from Anthropic, released on 17 December 2026 as an unmaintained research preview under Apache 2.0. It looks and behaves like Rust, but every program can carry a machine-checked proof that it does what its contract says, and that proof is carried all the way down to the x86-64 machine code that actually runs. Its stated motivation is that formal verification becomes critical once AI writes most code.

## The core ideas

### 1. Contracts are part of the function
A function states what it assumes (`requires`) and what it guarantees (`ensures`). Contracts are written in AnTT, a mathematical language, and never run.

```rattle
#[total]
pub fn max(x: u8, y: u8) -> u8
    ensures { result ≡ specs.larger x y }
{
    if x < y { y } else { x }
}
```

`#[total]` adds two more promises: the function never panics and always terminates.

### 2. Proofs are checked at compile time
The compiler turns each contract into a list of goals. Many are proved automatically by tactics; the rest need a handwritten proof in AnTT. A build fails if any goal is unproved. Nothing is checked at run time: a `requires` clause is a promise every caller must *prove*, not a runtime assertion.

### 3. Even ordinary operators create proof obligations

| You write | You must prove |
|---|---|
| `a + b`, `a * b` | It doesn't overflow |
| `a / b` | `b` isn't zero |
| `a[i]` | `i` is in bounds |
| `n as u8` | The number fits |
| Float arithmetic | The result isn't NaN |

There are no runtime overflow or bounds checks, because the proof already rules the failure out.

### 4. The proof reaches the machine code
Most verified languages stop at the source code and trust the compiler. Rattle's back end (intermediate representation to x86) is itself proved to preserve the program's meaning, so the guarantee holds for the executable's bytes. The front end (source to intermediate representation) is still trusted.

### 5. A gentler starting point
A Rust dialect (`#![dialect(Rust)]` or `.rs` files) lets ordinary Rust-style code be proved memory-safe without any contracts. It is not proved correct, only safe: it may still panic, loop forever or print the wrong answer.

### 6. Other differences from Rust
- **Linear types by default**: a value must be used exactly once unless its type implements `Drop`.
- **Panics abort** with no unwinding.
- **Deadlock freedom** can be proved using levelled mutexes.
- **Inline assembly** is verified against its contract.

## The same task in four languages

*Return the element at position `i` of a list.*

| Language | What happens if `i` is out of range | When you find out |
|---|---|---|
| **Python** | `IndexError` raised (negative `i` silently counts from the end) | At run time, if that input occurs |
| **Java** | `ArrayIndexOutOfBoundsException` thrown | At run time, if that input occurs |
| **C++** | `v[i]`: undefined behaviour (may read garbage or crash); `v.at(i)`: throws `std::out_of_range` | At run time, or never |
| **Rattle** | Cannot happen: every caller must prove `i < length` before the program compiles | At compile time, for all inputs |

Rattle's own `Vec` accessor shows this. It has no bounds check because callers carry the proof:

```rattle
#[total]
pub fn at(&self, index: usize) -> &T
    requires { index < length self.now }
    ensures { specs.IsAt self.now index result.now }
{
    unsafe { &*self.buffer.as_ptr().add(index) }
}
```

## Side-by-side comparison

| | **Python** | **Java** | **C++** | **Rattle** |
|---|---|---|---|---|
| Typing | Dynamic; optional type hints checked by external tools | Static | Static | Static, plus dependent types in contracts |
| Memory management | Garbage collected | Garbage collected | Manual / RAII | Ownership and borrowing (Rust-style), no garbage collector |
| Memory safety | Safe (interpreter checks) | Safe (JVM checks) | Not guaranteed | Proved, including inside `unsafe` blocks |
| Integer overflow | Impossible (unbounded ints) | Wraps silently | Undefined for signed ints | Must be proved not to happen |
| Array bounds | Runtime exception | Runtime exception | Unchecked with `[]` | Proved at compile time |
| Null | `None` errors at run time | `NullPointerException` | Null pointer is undefined behaviour | No null references (Rust-style `Option`) |
| Built-in contracts | None | None (`assert` at run time; JML via add-on tools) | C++26 adds `pre`/`post`/`contract_assert`, checked at run time | `requires`/`ensures`, proved at compile time, never run |
| What "it works" means | Tests passed | Tests passed | Tests passed | Proved for every input, down to machine code (within the trusted base) |
| Error handling | Exceptions | Exceptions | Exceptions or error codes | Panics abort; `Result` types; `#[never_panics]` can be proved |
| Platforms | Everywhere | Everywhere (JVM) | Everywhere | x86-64 Linux only |
| Ecosystem | Huge (PyPI) | Huge (Maven) | Huge | No package manager; Bazel monorepo; incomplete standard library |
| Maturity | Decades | Decades | Decades | Days old; unmaintained research preview with known holes |
| Effort to write | Low | Medium | Medium–high | High: contracts and proofs on top of Rust-level effort |
| Speed of output | Slow (interpreted) | Fast (JIT) | Fastest class | Aims for LLVM O3 level (preliminary) |

## What Rattle still trusts

A proof is only as strong as what it rests on. Rattle is explicit that these are trusted, not proved:

- **The front end**, which turns source code into the intermediate representation
- **AnTT's implementation** in Rust, and the Rust toolchain that builds it
- **The x86 and Linux model**, which is tested against real machines, not proved to match them; it assumes no processor or kernel bugs and no debugger attached
- **Foreign code**: a call into C takes its declared contract as an axiom
- **Known holes** in AnTT and Rattle, listed in the threat model

It also does not prove: freedom from stack overflow, liveness, constant-time behaviour (side channels), or anything about programs built with `--unproved`.

## What is missing

From the language guide: no `static mut`, `union`, `asm!` macro, procedural macros, build scripts or package manager; a standard library with mostly safety proofs but few functional contracts; no verified foreign-function calls; incomplete automatic proof generation; no debug line tables.

## Why this matters for the study

Python, Java and C++ ask you to trust tests: the code was right where someone looked. Rattle asks you to trust a contract and a proof: the code is right everywhere the contract covers. That moves the question from "did it pass the tests?" to "does the contract say what was meant?", which is exactly where an AI agent could weaken a contract until the proof is easy. The trusted parts listed above are also the routes the study's gaming taxonomy watches for.

## Sources
- [Rattle README](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/README.md)
- [Rattle language guide](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/docs/GUIDE.md)
- [Rattle threat model](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/docs/THREAT_MODEL.md)
- C++26 contracts: ISO C++ proposal P2900
