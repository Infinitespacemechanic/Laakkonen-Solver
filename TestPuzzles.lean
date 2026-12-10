import Mathlib
import Mathlib.Tactic

open Real

noncomputable section

/-- The Laakkonen lean / throttle / clearance. -/
def lean : ℝ := Real.pi / 3 - 1

/-- The cut: 1 + lean = Pi/3. -/
def cut : ℝ := 1 + lean

/-- tick n = n * cut. Discrete tick -> continuous angle. -/
def tick (n : ℕ) : ℝ := (n : ℝ) * cut

/-- Full turn: 2π = 360°. -/
def fullTurn : ℝ := 2 * Real.pi

/-- Double turn: 4π = 720°. 12 = 0 / North. -/
def doubleTurn : ℝ := 4 * Real.pi

theorem cut_eq : cut = Real.pi / 3 := by
  unfold cut lean
  ring

theorem six_ticks_close : tick 6 = fullTurn := by
  unfold tick fullTurn
  rw [cut_eq]
  ring

theorem twelve_ticks_close : tick 12 = doubleTurn := by
  unfold tick doubleTurn
  rw [cut_eq]
  ring

-- PUZZLE 1: Day / Night 1/2 split
-- Day = 6 ticks, Night = 6 ticks, Day + Night = 12 ticks = doubleTurn
theorem day_night_split : tick 6 + tick 6 = doubleTurn := by
  have h : tick 12 = doubleTurn := twelve_ticks_close
  have h2 : tick 6 + tick 6 = tick 12 := by
    unfold tick
    rw [cut_eq]
    ring
  rw [h2]
  exact h

-- At 90° (3 ticks = 1 triplet), it's discrete: 3 ticks ≠ full turn
theorem discrete_at_90 : tick 3 ≠ fullTurn := by
  unfold tick fullTurn
  rw [cut_eq]
  intro h
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have h2 : (3 : ℝ) * (Real.pi / 3) = Real.pi := by ring
  rw [h2] at h
  have h3 : Real.pi = 0 := by linarith [h]
  exact hpi h3

-- PUZZLE 2: Darkest before dawn
-- 270° = 9 ticks. 9 ticks + 3 ticks = 12 ticks = dawn = 0 = North.
theorem darkest_before_dawn : tick 9 + tick 3 = doubleTurn := by
  have h : tick 12 = doubleTurn := twelve_ticks_close
  have h2 : tick 9 + tick 3 = tick 12 := by
    unfold tick
    rw [cut_eq]
    ring
  rw [h2]
  exact h

-- 9 ticks alone is NOT the close — it's the darkest point, still open
theorem darkest_is_not_close : tick 9 ≠ doubleTurn := by
  unfold tick doubleTurn
  rw [cut_eq]
  intro h
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have h2 : (9 : ℝ) * (Real.pi / 3) = 3 * Real.pi := by ring
  rw [h2] at h
  have h3 : Real.pi = 0 := by linarith [h]
  exact hpi h3

end
