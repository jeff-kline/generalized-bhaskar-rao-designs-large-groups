-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Definitions

/-! Large multiplicities over a fixed group (Section 7). -/

@[expose] public section

namespace GBRD

variable {k v : ℕ} {G : Type} [Group G] [Fintype G]

/-- For fixed `G` and `v > k`, repeated blocks allowed, a design of large multiplicity `t`
exists exactly when `t` is admissible. -/
theorem eventually_isDesign_iff (hk : 3 ≤ k) (hv : k < v) :
    ∃ T : ℕ, ∀ t : ℕ, T ≤ t →
      ((∃ μ : SBlock k v G → ℕ, IsDesign μ t) ↔ Admissible k v (Fintype.card G) t) := by
  sorry

end GBRD

end
