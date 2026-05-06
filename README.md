# rubysigner

`rubysigner` keeps a focused Ruby implementation around security tooling. The project goal is to canonicalize payloads into deterministic webhook signing strings.

## Reason For The Project

The project exists to keep a narrow engineering decision visible and testable. For this repo, that decision is how trust boundary and replay exposure should influence a review result.

## Rubysigner Review Notes

For a quick review, compare `policy width` with `claim drift` before reading the middle cases.

## What It Does

- `fixtures/domain_review.csv` adds cases for trust boundary and claim drift.
- `metadata/domain-review.json` records the same cases in structured form.
- `config/review-profile.json` captures the read order and the two review questions.
- `examples/rubysigner-walkthrough.md` walks through the case spread.
- The Ruby code includes a review path for `policy width` and `claim drift`.
- `docs/field-notes.md` explains the strongest and weakest cases.

## How It Is Put Together

The implementation keeps the scoring rule plain: reward signal and confidence, preserve slack, penalize drag, then classify the result into a review lane.

The Ruby addition stays small enough to inspect in one sitting.

## Run It

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/verify.ps1
```

## Check It

The check exercises the source code and the review fixture. `recovery` is the high score at 237; `stress` is the low score at 130.

## Boundaries

No external service is required. A deeper version would add more negative cases and a clearer boundary around invalid input.
