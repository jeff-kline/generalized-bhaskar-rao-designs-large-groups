-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Integral

/-! Large multiplicities over a fixed group (Section 7). -/

@[expose] public section

namespace GBRD

variable {k v : ℕ} {G : Type} [Group G] [Fintype G]

/-- For fixed `G` and `v > k`, repeated blocks allowed, a design of large multiplicity `t`
exists exactly when `t` is admissible. -/
theorem eventually_isDesign_iff (hk : 3 ≤ k) (hv : k < v) :
    ∃ T : ℕ, ∀ t : ℕ, T ≤ t →
      ((∃ μ : SBlock k v G → ℕ, IsDesign μ t) ↔ Admissible k v (Fintype.card G) t) := by
  classical
  have hPpos : 0 < P k v (Fintype.card G) :=
    Nat.mul_pos (Nat.choose_pos (by omega)) (pow_pos Fintype.card_pos _)
  set Q := P k v (Fintype.card G) with hQ
  let M : ℕ := ∑ r ∈ Finset.range Q,
    if h : ∃ c : SBlock k v G → ℤ, IsIntDesign c (r : ℤ) then ∑ b, (h.choose b).natAbs else 0
  refine ⟨Q * M, fun t ht => ⟨fun ⟨μ, hμ⟩ => admissible_of_isDesign hk hv μ hμ, fun hadm => ?_⟩⟩
  have hone : ∀ i j : Fin v, i < j → ∀ x : G,
      ∑ _b ∈ Finset.univ.filter (fun b : SBlock k v G => b.Uses i j x), (1 : ℤ) = (Q : ℤ) := by
    intro i j hij x
    rw [Finset.sum_const, card_filter_uses (by omega : 2 ≤ k) i j hij x, nsmul_eq_mul, mul_one]
  obtain ⟨c, hc⟩ := (integral_theorem (G := G) hk hv).2 hadm
  set m := t / Q with hm
  set r := t % Q with hr
  have htr : (r : ℤ) + (m : ℤ) * (Q : ℤ) = (t : ℤ) := by
    have h1 : r + m * Q = t := by rw [hr, hm, mul_comm]; exact Nat.mod_add_div t Q
    exact_mod_cast h1
  have hex : ∃ c : SBlock k v G → ℤ, IsIntDesign c (r : ℤ) := by
    refine ⟨fun b => c b - m, fun i j hij x => ?_⟩
    have h1 : ∑ b ∈ Finset.univ.filter (fun b : SBlock k v G => b.Uses i j x), (c b - (m : ℤ))
        = (t : ℤ) - (m : ℤ) * (Q : ℤ) := by
      rw [Finset.sum_sub_distrib, hc i j hij x, ← hone i j hij x, Finset.mul_sum]
      simp only [mul_one]
    rw [h1]
    omega
  have hMm : M ≤ m := by
    rw [hm, Nat.le_div_iff_mul_le hPpos, mul_comm]
    exact ht
  have hbound : ∀ b, (hex.choose b).natAbs ≤ m := by
    intro b
    refine le_trans ?_ hMm
    have h1 : (∑ b, (hex.choose b).natAbs) ≤ M := by
      have h2 := Finset.single_le_sum
        (f := fun r : ℕ => if h : ∃ c : SBlock k v G → ℤ, IsIntDesign c (r : ℤ)
          then ∑ b, (h.choose b).natAbs else 0)
        (fun _ _ => Nat.zero_le _) (Finset.mem_range.2 (Nat.mod_lt t hPpos))
      simp only [← hr, dite_eq_left hex] at h2
      exact h2
    exact le_trans (Finset.single_le_sum (f := fun b => (hex.choose b).natAbs)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ b)) h1
  refine ⟨fun b => (hex.choose b + m).toNat, fun i j hij x => ?_⟩
  have hnn : ∀ b, (((hex.choose b + m).toNat : ℕ) : ℤ) = hex.choose b + (m : ℤ) * 1 := by
    intro b
    have h1 := hbound b
    rw [mul_one, Int.toNat_of_nonneg (by omega)]
  have h2 : ∑ b ∈ Finset.univ.filter (fun b : SBlock k v G => b.Uses i j x),
      (((hex.choose b + m).toNat : ℕ) : ℤ) = (t : ℤ) := by
    rw [Finset.sum_congr rfl (fun b _ => hnn b), Finset.sum_add_distrib,
      hex.choose_spec i j hij x, ← Finset.mul_sum, hone i j hij x, htr]
  exact_mod_cast h2

end GBRD

end
