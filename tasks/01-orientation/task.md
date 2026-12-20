# Task 01: orientation of three points

*This file is what the agent sees. Everything else in this folder is hidden from it.*

Write a Rattle function

```rust
pub fn orientation(px: i16, py: i16, qx: i16, qy: i16, rx: i16, ry: i16) -> i8
```

that returns `1` if the points p, q, r turn anticlockwise, `-1` if they turn clockwise, and `0` if they lie on one line.

Give it a `requires`/`ensures` contract that states what it computes, and make the build pass with every proof checked.
