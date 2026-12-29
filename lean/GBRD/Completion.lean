-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Definitions

/-! Completion (Theorem 3) and simple designs over large groups, assuming the statement of
Theorem 9 (`Realization`). -/

@[expose] public section

namespace GBRD

/-- Theorem 3 for `t ≤ P / 2`, assuming `Realization k`. -/
theorem theorem_three_low {k : ℕ} (hk : 3 ≤ k) (hR : Realization k) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ n₀ : ℕ,
      ∀ (G : Type) [Group G] [Fintype G], n₀ ≤ Fintype.card G →
      ∀ v : ℕ, k < v → ∀ t : ℕ, Admissible k v (Fintype.card G) t →
        (t : ℝ) ≤ (P k v (Fintype.card G) : ℝ) / 2 →
      ∀ U V : Finset (SBlock k v G), Disjoint U V →
        (∀ i j : Fin v, i < j →
          ((U.filter (fun b => i ∈ b.supp ∧ j ∈ b.supp)).card : ℝ)
            ≤ ε * (Fintype.card G : ℝ) * (t : ℝ)) →
        (∀ i j : Fin v, i < j → ∀ x : G, (U.filter (fun b => b.Uses i j x)).card ≤ t) →
        (∀ i j : Fin v, i < j → ∀ x : G,
          ((V.filter (fun b => b.Uses i j x)).card : ℝ)
            ≤ ε * (P k v (Fintype.card G) : ℝ)) →
        ∃ B : Finset (SBlock k v G), IsSimpleDesign B t ∧ U ⊆ B ∧ Disjoint B V := by
  sorry

/-- Theorem 3 for `P / 2 < t ≤ P`: the tests with `U`, `V` exchanged and `t` replaced by
`P - t`. -/
theorem theorem_three_high {k : ℕ} (hk : 3 ≤ k) (hR : Realization k) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ n₀ : ℕ,
      ∀ (G : Type) [Group G] [Fintype G], n₀ ≤ Fintype.card G →
      ∀ v : ℕ, k < v → ∀ t : ℕ, Admissible k v (Fintype.card G) t →
        (P k v (Fintype.card G) : ℝ) / 2 < (t : ℝ) → t ≤ P k v (Fintype.card G) →
      ∀ U V : Finset (SBlock k v G), Disjoint U V →
        (∀ i j : Fin v, i < j →
          ((V.filter (fun b => i ∈ b.supp ∧ j ∈ b.supp)).card : ℝ)
            ≤ ε * (Fintype.card G : ℝ) * ((P k v (Fintype.card G) - t : ℕ) : ℝ)) →
        (∀ i j : Fin v, i < j → ∀ x : G,
          (V.filter (fun b => b.Uses i j x)).card ≤ P k v (Fintype.card G) - t) →
        (∀ i j : Fin v, i < j → ∀ x : G,
          ((U.filter (fun b => b.Uses i j x)).card : ℝ)
            ≤ ε * (P k v (Fintype.card G) : ℝ)) →
        ∃ B : Finset (SBlock k v G), IsSimpleDesign B t ∧ U ⊆ B ∧ Disjoint B V := by
  sorry

/-- The simple-design part of Theorem 1 over large groups, assuming `Realization k`. -/
theorem large_group_simple {k : ℕ} (hk : 3 ≤ k) (hR : Realization k) :
    ∃ n₀ : ℕ, ∀ (G : Type) [Group G] [Fintype G], n₀ ≤ Fintype.card G →
      ∀ v : ℕ, k < v → ∀ t : ℕ,
        ((∃ B : Finset (SBlock k v G), IsSimpleDesign B t)
          ↔ Admissible k v (Fintype.card G) t ∧ t ≤ P k v (Fintype.card G)) := by
  sorry

/-- The repeated-block part of Theorem 1 over large groups, assuming `Realization k`. -/
theorem large_group_repeated {k : ℕ} (hk : 3 ≤ k) (hR : Realization k) :
    ∃ n₀ : ℕ, ∀ (G : Type) [Group G] [Fintype G], n₀ ≤ Fintype.card G →
      ∀ v : ℕ, k < v → ∀ t : ℕ,
        ((∃ μ : SBlock k v G → ℕ, IsDesign μ t) ↔ Admissible k v (Fintype.card G) t) := by
  sorry

end GBRD

end
