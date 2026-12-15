# Proof coverage

| Production surface | Evidence and limits |
|---|---|
| iOS SessionEditor.finish / Android Training.finish | Shared `FinishPolicy.lean` properties and a concrete dated, valid-weight warm-up-only witness. Different policy unchanged. |
| iOS SetLog/Exercise/Session volume / Android Workout volume | `Volume.lean` abstracts per-set contributions as natural numbers. On common valid rows the predicates agree, hence list sums agree; warm-up insertion is neutral. Deliberately invalid row refutes unrestricted parity in the model; not a claim that the iOS UI admits that row. This is not a proof of floating-point order, rounding, validation or serialized data. |
| History/import, state persistence and date handling, workout generation, app UI and native behavior | Not formally verified in this pass. No simulator or native test run in this pass. |

Recheck with Lean 4.35.0: `lean docs/proofs/Volume.lean`. Updated the existing findings branch without changing product code.
