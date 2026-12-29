-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Definitions

/-! The integral theorem (Sections 4 and 7). -/

@[expose] public section

namespace GBRD

variable {k v t : ℕ} {G : Type} [Group G] [Fintype G]

/-- An integer combination of signed blocks covers every tag exactly `t` times if and only if
`t` is admissible. -/
theorem integral_theorem (hk : 3 ≤ k) (hv : k < v) :
    (∃ c : SBlock k v G → ℤ, IsIntDesign c (t : ℤ))
      ↔ Admissible k v (Fintype.card G) t := by
  sorry

end GBRD

end
