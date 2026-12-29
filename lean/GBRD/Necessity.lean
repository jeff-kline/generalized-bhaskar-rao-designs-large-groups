-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Definitions

/-! Necessity: the "only if" direction of Theorem 1. -/

@[expose] public section

namespace GBRD

variable {k v t : ℕ} {G : Type} [Group G] [Fintype G]

/-- Necessity for integer combinations of signed blocks. -/
theorem admissible_of_isIntDesign (hk : 3 ≤ k) (hv : k < v) (c : SBlock k v G → ℤ)
    (h : IsIntDesign c (t : ℤ)) : Admissible k v (Fintype.card G) t := by
  sorry

/-- Theorem 1, "only if", repeated blocks allowed. -/
theorem admissible_of_isDesign (hk : 3 ≤ k) (hv : k < v) (μ : SBlock k v G → ℕ)
    (h : IsDesign μ t) : Admissible k v (Fintype.card G) t := by
  sorry

/-- A simple design uses a tag at most `P` times. -/
theorem le_P_of_isSimpleDesign (hk : 3 ≤ k) (hv : k < v) (B : Finset (SBlock k v G))
    (h : IsSimpleDesign B t) : t ≤ P k v (Fintype.card G) := by
  sorry

/-- Theorem 1, "only if", simple designs. -/
theorem theorem_one_necessity_simple (hk : 3 ≤ k) (hv : k < v) (B : Finset (SBlock k v G))
    (h : IsSimpleDesign B t) :
    Admissible k v (Fintype.card G) t ∧ t ≤ P k v (Fintype.card G) := by
  sorry

end GBRD

end
