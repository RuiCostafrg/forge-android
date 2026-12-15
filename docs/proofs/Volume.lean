import Std
namespace WorkoutVolume
structure SetRow where
  done : Bool
  valid : Bool
  warmup : Bool
  units : Nat

-- Models iOS and Android predicate selection on a valid-weight subset.
def ios (s : SetRow) : Nat := if s.done && !s.warmup then s.units else 0
def android (s : SetRow) : Nat := if s.done && s.valid && !s.warmup then s.units else 0
def volume (measure : SetRow → Nat) (rows : List SetRow) : Nat :=
  (rows.map measure).sum

theorem equivalentOnValidRows (s : SetRow) (h : s.valid = true) :
    ios s = android s := by simp [ios, android, h]

theorem workoutEquivalentOnValidRows (rows : List SetRow)
    (h : ∀ s ∈ rows, s.valid = true) : volume ios rows = volume android rows := by
  induction rows with
  | nil => rfl
  | cons x xs ih =>
    have hh := equivalentOnValidRows x (h x (by simp))
    have ht := ih (fun s hs => h s (by simp [hs]))
    change ios x + volume ios xs = android x + volume android xs
    rw [hh, ht]

theorem warmupInsertionIsNeutral (rows : List SetRow) (s : SetRow) (h : s.warmup = true) :
    volume ios (s :: rows) = volume ios rows ∧
    volume android (s :: rows) = volume android rows := by
  simp [volume, ios, android, h]

-- Negative control for incorrectly extending the parity claim to invalid rows.
theorem invalidRowParityNotGeneral :
    ios ⟨true, false, false, 1⟩ ≠ android ⟨true, false, false, 1⟩ := by decide
end WorkoutVolume
