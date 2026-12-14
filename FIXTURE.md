# Contingency-tables smoke fixture

This repository is a maintainer smoke fixture of the [Big O Speedrun verifier](https://github.com/bigospeedrun/verifier)
(issue 321). It holds a repacked copy of the package of Max Petersen (@mvp593) at
[mvp593/math@6f0043b65456eb22b494ddbc398a66d3308d213c](https://github.com/mvp593/math/tree/6f0043b65456eb22b494ddbc398a66d3308d213c),
with Max's own LICENSE (Apache-2.0), NOTICE and README. Max's package is a fork of
[EcoDataLab/contingency-tables](https://github.com/EcoDataLab/contingency-tables) (Apache-2.0), which builds on
result #115 of the [OpenAI mathematics repository](https://github.com/openai/math) (Apache-2.0).

## Changes by Big O Speedrun (2026-12-13)

- All Lean files move under `Submission/`. Imports of `OAI.*` and `Math115.*` become `Submission.OAI.*` and
  `Submission.Math115.*`.
- `Submission/ContingencyTablesStatement.lean` is the verifier's trusted statement
  (`challenges/other-contingency-tables/Statement.lean`), byte for byte.
- In the 53 files that the statement copies from, the copied declarations are removed, and these files import the
  statement instead. So each name has one definition, in the statement.
- `Submission.lean` is new. It states `Race.bound` for the coefficient `20400/1` from Max's theorem
  `Math115.IdealImprovement.feasibleChain_poincare_d17_improved`.
- Each changed Lean file starts with a line that says it was changed. No other line of a proof changes.

## Branches

| Branch | Change | Expected result |
| --- | --- | --- |
| `main` | none | passes at `20400/1` (since 2026-12-14: `Bound 17 (20400/1)`) |
| `m1-bound18` | the statement copy says `d ^ 18` in `Bound` (a weaker claim; the proof builds) | refused at the compare step: `statement_mismatch` on `BigOSpeedrun.ContingencyTables.Bound` |
| `m2-idealU` | the statement copy says `idealU d := 5 * d ^ 3 + 0` (the proof builds) | refused at the compare step: `statement_mismatch` on `Math115.IdealOracleScales.idealU` |
| `control-sorry` | `Race.bound` is proved by `sorry` | refused by the axiom check: `Race.bound` uses `sorryAx` |

All runs are test runs and post nothing.

## Changes for the exponent p (2026-12-14, verifier issue 371)

The trusted statement now takes the exponent: `Bound (p : ℕ) (A : ℚ)` with `d ^ p`. Each branch gets one more commit:
`Submission/ContingencyTablesStatement.lean` is the new trusted statement, byte for byte (with the branch's one change
on `m1-bound18` and `m2-idealU`), and `Race.bound` states `Bound 17 ((20400 : ℚ) / 1)`, which is the old
`Bound ((20400 : ℚ) / 1)`. The proofs do not change, except in `m1-bound18`: there the statement copy says
`d ^ (p + 1)` in `Bound`, so the target `Bound 17` means `d ^ 18`, and the proof's last step shows
`d ^ 17 ≤ d ^ (17 + 1)`. The expected results stay as in the table.
