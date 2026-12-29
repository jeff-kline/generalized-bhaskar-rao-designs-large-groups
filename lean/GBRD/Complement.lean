-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Definitions

/-! The full set of blocks and complementation (Sections 2 and 6). -/

@[expose] public section

namespace GBRD

variable {k v t : ℕ} {G : Type} [Group G] [Fintype G]

/-- Exactly `P` signed blocks use a given tag (Section 2). -/
theorem card_filter_uses (hk : 2 ≤ k) (i j : Fin v) (hij : i < j) (x : G) :
    (Finset.univ.filter (fun b : SBlock k v G => b.Uses i j x)).card
      = P k v (Fintype.card G) := by
  sorry

/-- The full set of signed blocks is a simple design of multiplicity `P`. -/
theorem isSimpleDesign_univ (hk : 2 ≤ k) :
    IsSimpleDesign (Finset.univ : Finset (SBlock k v G)) (P k v (Fintype.card G)) := by
  sorry

/-- One copy of every signed block is a design of multiplicity `P`. -/
theorem isDesign_one (hk : 2 ≤ k) :
    IsDesign (fun _ : SBlock k v G => 1) (P k v (Fintype.card G)) := by
  sorry

/-- Complementation exchanges multiplicities `t` and `P - t`. -/
theorem isSimpleDesign_compl_iff (hk : 2 ≤ k) (hv : 2 ≤ v)
    (ht : t ≤ P k v (Fintype.card G)) (B : Finset (SBlock k v G)) :
    IsSimpleDesign Bᶜ (P k v (Fintype.card G) - t) ↔ IsSimpleDesign B t := by
  sorry

/-- The only simple design of multiplicity `0` is empty. -/
theorem isSimpleDesign_zero_iff (hk : 2 ≤ k) (B : Finset (SBlock k v G)) :
    IsSimpleDesign B 0 ↔ B = ∅ := by
  sorry

/-- The only simple design of multiplicity `P` is the full set. -/
theorem isSimpleDesign_P_iff (hk : 2 ≤ k) (hv : 2 ≤ v) (B : Finset (SBlock k v G)) :
    IsSimpleDesign B (P k v (Fintype.card G)) ↔ B = Finset.univ := by
  sorry

/-- The numbers of simple designs of multiplicities `t` and `P - t` agree. -/
theorem card_simpleDesign_symm (hk : 2 ≤ k) (hv : 2 ≤ v)
    (ht : t ≤ P k v (Fintype.card G)) :
    Nat.card {B : Finset (SBlock k v G) // IsSimpleDesign B t}
      = Nat.card {B : Finset (SBlock k v G) //
          IsSimpleDesign B (P k v (Fintype.card G) - t)} := by
  sorry

/-- The endpoint counts are one (Theorem 2, last sentence). -/
theorem card_simpleDesign_endpoints (hk : 2 ≤ k) (hv : 2 ≤ v) :
    Nat.card {B : Finset (SBlock k v G) // IsSimpleDesign B 0} = 1 ∧
      Nat.card {B : Finset (SBlock k v G) //
          IsSimpleDesign B (P k v (Fintype.card G))} = 1 := by
  sorry

end GBRD

end
