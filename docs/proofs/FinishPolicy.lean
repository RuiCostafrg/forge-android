-- Common valid-weight, dated subset. No UI, storage or floating-point semantics.
structure Entry where
  done : Bool
  positiveReps : Bool
  warmup : Bool
  units : Nat

def complete (s : Entry) : Bool := s.done && s.positiveReps
def working (s : Entry) : Bool := complete s && !s.warmup
def iosFinish (xs : List Entry) : Bool := xs.any working
def androidFinish (xs : List Entry) : Bool := xs.any complete
def workUnits (s : Entry) : Nat := if working s then s.units else 0

theorem warmup_zero (s : Entry) (h : s.warmup = true) : workUnits s = 0 := by
  simp [workUnits, working, h]

theorem ios_accept_implies_android_accept (xs : List Entry) :
    iosFinish xs = true → androidFinish xs = true := by
  simp only [iosFinish, androidFinish, List.any_eq_true]
  rintro ⟨s, hs, hw⟩
  refine ⟨s, hs, ?_⟩
  cases hc : complete s with
  | true => rfl
  | false => simp [working, hc] at hw

theorem dated_warmup_only_differs :
    iosFinish [⟨true, true, true, 10⟩] = false ∧
    androidFinish [⟨true, true, true, 10⟩] = true := by decide
