# Review Journal

The repository goal stays the same: canonicalize payloads into deterministic webhook signing strings. This note explains the added review angle.

The local checks classify each case as `ship`, `watch`, or `hold`. That gives the project a small review vocabulary that matches its security tooling focus without claiming live deployment or external usage.

## Cases

- `baseline`: `trust boundary`, score 196, lane `ship`
- `stress`: `claim drift`, score 130, lane `watch`
- `edge`: `replay exposure`, score 210, lane `ship`
- `recovery`: `policy width`, score 237, lane `ship`
- `stale`: `trust boundary`, score 218, lane `ship`

## Note

The useful failure mode here is a wrong decision on a named case, not a vague style disagreement.
