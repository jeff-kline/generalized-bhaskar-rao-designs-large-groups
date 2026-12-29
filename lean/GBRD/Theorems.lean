-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Necessity
public import GBRD.Complement
public import GBRD.Integral
public import GBRD.Eventual
public import GBRD.Completion

/-! Theorem 1 in full, assuming `Realization` and `BoundedGroups`. -/

@[expose] public section

namespace GBRD

/-- Theorem 1 (existence), assuming `Realization k` and `BoundedGroups k`. -/
theorem theorem_one {k : ℕ} (hk : 3 ≤ k) (hR : Realization k) (hB : BoundedGroups k) :
    ∃ C : ℕ, ∀ (G : Type) [Group G] [Fintype G],
      ∀ v : ℕ, k < v → ∀ t : ℕ, C ≤ max (max (Fintype.card G) v) t →
        ((∃ μ : SBlock k v G → ℕ, IsDesign μ t) ↔ Admissible k v (Fintype.card G) t) ∧
          ((∃ B : Finset (SBlock k v G), IsSimpleDesign B t)
            ↔ Admissible k v (Fintype.card G) t ∧ t ≤ P k v (Fintype.card G)) := by
  sorry

end GBRD

end
