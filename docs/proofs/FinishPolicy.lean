/-- Common valid-weight, dated subset. No UI, storage or floating-point semantics. -/
structure Entry where
  done : Bool
  positiveReps : Bool
  warmup : Bool
  units : Nat

def complete (s : Entry) : Bool := s.done && s.positiveReps
def working (s : Entry) : Bool := complete s && !s.warmup
/-- Owner decision (2026-12-20): any completed set with positive reps, warm-up included, can finish a session. -/
def finish (xs : List Entry) : Bool := xs.any complete
def iosFinish (xs : List Entry) : Bool := finish xs
def androidFinish (xs : List Entry) : Bool := finish xs
def workUnits (s : Entry) : Nat := if working s then s.units else 0
def workingCount (xs : List Entry) : Nat := (xs.filter working).length

theorem ios_android_same_rule (xs : List Entry) :
    iosFinish xs = androidFinish xs := rfl

theorem finish_iff_exists_complete (xs : List Entry) :
    finish xs = true ↔ ∃ s ∈ xs, s.done = true ∧ s.positiveReps = true := by
  simp [finish, complete, List.any_eq_true]

theorem finish_ignores_warmup (xs : List Entry) :
    finish (xs.map fun s => { s with warmup := true }) = finish xs := by
  unfold finish
  rw [List.any_map]
  rfl

theorem warmup_zero (s : Entry) (h : s.warmup = true) : workUnits s = 0 := by
  simp [workUnits, working, h]

theorem warmup_only_can_finish :
    finish [⟨true, true, true, 10⟩] = true ∧
    workUnits ⟨true, true, true, 10⟩ = 0 := by decide

theorem incomplete_cannot_finish :
    finish [⟨true, false, false, 10⟩, ⟨false, true, false, 10⟩] = false := by decide
