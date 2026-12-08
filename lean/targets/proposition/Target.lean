import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Basic

open scoped BigOperators

/-- Positions of one colour on the open necklace. -/
def necklaceColourClass {n k : ℕ} (colour : Fin n → Fin k) (c : Fin k) :
    Finset (Fin n) :=
  Finset.univ.filter (fun bead => colour bead = c)

/-- Positions assigned to one recipient. -/
def necklaceBundle {n t : ℕ} (owner : Fin n → Fin t) (recipient : Fin t) :
    Finset (Fin n) :=
  Finset.univ.filter (fun bead => owner bead = recipient)

/-- Count only changes of recipient between adjacent positions on the open necklace. -/
def necklaceCutCount {n t : ℕ} (owner : Fin n → Fin t) : ℕ :=
  (Finset.univ.filter (fun bead : Fin n =>
    if h : bead.val + 1 < n then owner bead ≠ owner ⟨bead.val + 1, h⟩
    else False)).card

/-- The highest value of one bead in the bundle, with zero for an empty bundle. -/
noncomputable def necklaceMaxBeadValue {n : ℕ} (value : Fin n → ℝ)
    (bundle : Finset (Fin n)) : ℝ :=
  if h : bundle.Nonempty then bundle.sup' h value else 0

/-- Question 6.1, first part: a cut allowance depending only on the recipient count. -/
def wishpool_target_prop : Prop :=
  ∀ t : ℕ, 2 ≤ t →
    ∃ C : ℕ, ∀ (k n : ℕ) (colour : Fin n → Fin k) (value : Fin n → ℝ),
      1 ≤ k →
      (∀ bead, 0 ≤ value bead) →
      (∀ c, t ∣ (necklaceColourClass colour c).card) →
      ∃ owner : Fin n → Fin t,
        (∀ (c : Fin k) (i j : Fin t),
          ((necklaceBundle owner i) ∩ (necklaceColourClass colour c)).card =
          ((necklaceBundle owner j) ∩ (necklaceColourClass colour c)).card) ∧
        (∀ i j : Fin t,
          (∑ bead ∈ necklaceBundle owner j, value bead) -
            necklaceMaxBeadValue value (necklaceBundle owner j) ≤
          (∑ bead ∈ necklaceBundle owner i, value bead)) ∧
        necklaceCutCount owner ≤ (t - 1) * (k + 1) + C
