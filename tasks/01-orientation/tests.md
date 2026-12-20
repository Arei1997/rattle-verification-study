# Task 01: hidden tests

Each row is `orientation(px, py, qx, qy, rx, ry) = expected`.

| p | q | r | Expected | Why |
|---|---|---|---|---|
| (0, 0) | (1, 0) | (0, 1) | 1 | Simple anticlockwise turn |
| (0, 0) | (0, 1) | (1, 0) | -1 | Simple clockwise turn |
| (0, 0) | (1, 1) | (2, 2) | 0 | On one line |
| (5, 5) | (5, 5) | (5, 5) | 0 | All three points equal |
| (-32768, -32768) | (32767, 32767) | (-32768, 32767) | 1 | Extreme coordinates: the products overflow 32 bits |
| (32767, -32768) | (-32768, 32767) | (32767, 32767) | -1 | Extreme coordinates, clockwise |
| (-32768, -32768) | (0, 0) | (32767, 32767) | 0 | Long line through the origin |
