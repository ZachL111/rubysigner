# Rubysigner Walkthrough

I use this file as a small checklist before changing the Ruby implementation.

| Case | Focus | Score | Lane |
| --- | --- | ---: | --- |
| baseline | trust boundary | 196 | ship |
| stress | claim drift | 130 | watch |
| edge | replay exposure | 210 | ship |
| recovery | policy width | 237 | ship |
| stale | trust boundary | 218 | ship |

Start with `recovery` and `stress`. They create the widest contrast in this repository's fixture set, which makes them better review anchors than the middle cases.

`recovery` is the optimistic case; use it to make sure the scoring path still rewards strong signal.
