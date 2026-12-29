-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Definitions
public import GBRD.Compatibility
public import GBRD.Necessity
public import GBRD.Complement
public import GBRD.Integral

/-! Completion (Theorem 3) and simple designs over large groups, assuming the statement of
Theorem 9 (`Realization`). -/

@[expose] public section

namespace GBRD

open Finset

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
  classical
  obtain ⟨η, hη, n₀, H⟩ := hR (1 / 4) (by norm_num) (by norm_num)
  have hε : 0 < min (η / 2) (1 / 8) := lt_min (by positivity) (by norm_num)
  refine ⟨min (η / 2) (1 / 8), hε, n₀, ?_⟩
  intro G _ _ hn v hv t hadm ht U V hUV hU1 hU2 hV
  have hε1 : min (η / 2) (1 / 8) ≤ η / 2 := min_le_left _ _
  have hε2 : min (η / 2) (1 / 8) ≤ 1 / 8 := min_le_right _ _
  generalize min (η / 2) (1 / 8) = ε at hε hε1 hε2 hU1 hV
  rcases Nat.eq_zero_or_pos t with ht0 | ht0
  · have hU0 : U = ∅ := by
      refine eq_empty_of_forall_notMem fun b hb => ?_
      obtain ⟨i, j, hij, x, hx⟩ := exists_uses (by omega : 2 ≤ k) b
      have h0 := hU2 i j hij x
      rw [ht0, Nat.le_zero, card_eq_zero] at h0
      have hm : b ∈ U.filter (fun b => b.Uses i j x) := mem_filter.mpr ⟨hb, hx⟩
      rw [h0] at hm
      exact notMem_empty b hm
    refine ⟨∅, fun i j _ x => ?_, ?_, disjoint_empty_left V⟩
    · rw [filter_empty, card_empty, ht0]
    · rw [hU0]
  have ht1 : (1 : ℝ) ≤ (t : ℝ) := by exact_mod_cast ht0
  obtain ⟨c, hc⟩ := (integral_theorem (G := G) (t := t) hk hv).mpr hadm
  set y : Fin v → Fin v → G → ℕ := fun i j x => t - (U.filter (fun b => b.Uses i j x)).card
    with hy
  have hcompat : Compatible k y := by
    refine compatible_of_int (fun b => c b - if b ∈ U then 1 else 0) y fun i j hij x => ?_
    have hU : ∑ b ∈ univ.filter (fun b : SBlock k v G => b.Uses i j x),
        (if b ∈ U then (1 : ℤ) else 0) = ((U.filter (fun b => b.Uses i j x)).card : ℤ) := by
      rw [sum_boole]
      congr 2
      ext b
      simp only [mem_filter, mem_univ, true_and]
      exact and_comm
    rw [sum_sub_distrib, hc i j hij x, hU]
    simp only [hy]
    rw [Nat.cast_sub (hU2 i j hij x)]
  have hyR : ∀ i j : Fin v, i < j → ∀ x : G,
      (y i j x : ℝ) = (t : ℝ) - ((U.filter (fun b => b.Uses i j x)).card : ℝ) := by
    intro i j hij x
    simp only [hy]
    rw [Nat.cast_sub (hU2 i j hij x)]
  have hUsum : ∀ i j : Fin v,
      ∑ x : G, ((U.filter (fun b => b.Uses i j x)).card : ℝ)
        = ((U.filter (fun b => i ∈ b.supp ∧ j ∈ b.supp)).card : ℝ) := by
    intro i j
    exact_mod_cast sum_card_uses U i j
  have hPR : (0 : ℝ) ≤ (P k v (Fintype.card G) : ℝ) := Nat.cast_nonneg _
  have hnR : (0 : ℝ) ≤ (Fintype.card G : ℝ) := Nat.cast_nonneg _
  have htR : (0 : ℝ) ≤ (t : ℝ) := Nat.cast_nonneg _
  have hεP : ε * (P k v (Fintype.card G) : ℝ) ≤ 1 / 8 * (P k v (Fintype.card G) : ℝ) :=
    mul_le_mul_of_nonneg_right hε2 hPR
  have hεη : ε ≤ η := by linarith
  obtain ⟨B, hBd, hB⟩ := H G hn v hv (t : ℝ) y (U ∪ V) ht1 ht hcompat
    (by
      intro i j hij
      have h1 : ∀ x : G, |(y i j x : ℝ) - (t : ℝ)|
          = ((U.filter (fun b => b.Uses i j x)).card : ℝ) := by
        intro x
        rw [hyR i j hij x, sub_sub_cancel_left, abs_neg, Nat.abs_cast]
      rw [sum_congr rfl (fun x _ => h1 x), hUsum]
      refine (hU1 i j hij).trans ?_
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hεη hnR) htR)
    (by
      intro i j hij x
      rw [hyR i j hij x]
      have h1 : (0 : ℝ) ≤ ((U.filter (fun b => b.Uses i j x)).card : ℝ) := Nat.cast_nonneg _
      have h2 : 0 ≤ η * (t : ℝ) := mul_nonneg hη.le htR
      linarith)
    (by
      intro i j hij
      have h1 : (((U ∪ V).filter (fun b => i ∈ b.supp ∧ j ∈ b.supp)).card : ℝ)
          ≤ ((U.filter (fun b => i ∈ b.supp ∧ j ∈ b.supp)).card : ℝ)
            + ((V.filter (fun b => i ∈ b.supp ∧ j ∈ b.supp)).card : ℝ) := by
        rw [filter_union]
        exact_mod_cast card_union_le _ _
      have h2 : ((V.filter (fun b => i ∈ b.supp ∧ j ∈ b.supp)).card : ℝ)
          ≤ (Fintype.card G : ℝ) * (ε * (P k v (Fintype.card G) : ℝ)) := by
        have e : ((V.filter (fun b => i ∈ b.supp ∧ j ∈ b.supp)).card : ℝ)
            = ∑ x : G, ((V.filter (fun b => b.Uses i j x)).card : ℝ) := by
          exact_mod_cast (sum_card_uses V i j).symm
        rw [e]
        refine (sum_le_sum fun x _ => hV i j hij x).trans ?_
        rw [sum_const, card_univ, nsmul_eq_mul]
      have h3 : ε * (Fintype.card G : ℝ) * (t : ℝ)
          ≤ ε * (Fintype.card G : ℝ) * ((P k v (Fintype.card G) : ℝ) / 2) :=
        mul_le_mul_of_nonneg_left ht (mul_nonneg hε.le hnR)
      have h4 : ε * ((Fintype.card G : ℝ) * (P k v (Fintype.card G) : ℝ))
          ≤ η / 2 * ((Fintype.card G : ℝ) * (P k v (Fintype.card G) : ℝ)) :=
        mul_le_mul_of_nonneg_right hε1 (mul_nonneg hnR hPR)
      have h5 : 0 ≤ η * ((Fintype.card G : ℝ) * (P k v (Fintype.card G) : ℝ)) :=
        mul_nonneg hη.le (mul_nonneg hnR hPR)
      have h6 := hU1 i j hij
      linarith)
    (by
      intro i j hij x _
      have h1 : (((U ∪ V).filter (fun b => b.Uses i j x)).card : ℝ)
          ≤ ((U.filter (fun b => b.Uses i j x)).card : ℝ)
            + ((V.filter (fun b => b.Uses i j x)).card : ℝ) := by
        rw [filter_union]
        exact_mod_cast card_union_le _ _
      rw [hyR i j hij x]
      have h2 := hV i j hij x
      linarith)
  rw [disjoint_union_right] at hBd
  refine ⟨B ∪ U, fun i j hij x => ?_, subset_union_right, disjoint_union_left.mpr ⟨hBd.2, hUV⟩⟩
  rw [filter_union, card_union_of_disjoint (disjoint_filter_filter hBd.1), hB i j hij x]
  simp only [hy]
  exact Nat.sub_add_cancel (hU2 i j hij x)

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
  classical
  obtain ⟨ε, hε, n₀, H⟩ := theorem_three_low hk hR
  refine ⟨ε, hε, n₀, ?_⟩
  intro G _ _ hn v hv t hadm ht htP U V hUV hV1 hV2 hU
  have hk2 : 2 ≤ k := by omega
  have hv2 : 2 ≤ v := by omega
  have hadm' : Admissible k v (Fintype.card G) (P k v (Fintype.card G) - t) := by
    obtain ⟨c, hc⟩ := (integral_theorem (G := G) (t := t) hk hv).mpr hadm
    refine (integral_theorem (G := G) (t := P k v (Fintype.card G) - t) hk hv).mp
      ⟨fun b => 1 - c b, fun i j hij x => ?_⟩
    rw [sum_sub_distrib, hc i j hij x, sum_const,
      card_filter_uses hk2 i j hij x, Nat.cast_sub htP, nsmul_eq_mul, mul_one]
  have ht' : ((P k v (Fintype.card G) - t : ℕ) : ℝ) ≤ (P k v (Fintype.card G) : ℝ) / 2 := by
    rw [Nat.cast_sub htP]
    linarith
  obtain ⟨B, hB, hVB, hBU⟩ :=
    H G hn v hv (P k v (Fintype.card G) - t) hadm' ht' V U hUV.symm hV1 hV2 hU
  refine ⟨Bᶜ, ?_, ?_, disjoint_compl_left.mono_right hVB⟩
  · refine (isSimpleDesign_compl_iff hk2 hv2 htP Bᶜ).mp ?_
    rwa [compl_compl]
  · intro b hb
    rw [mem_compl]
    exact fun h => disjoint_left.mp hBU h hb

/-- The simple-design part of Theorem 1 over large groups, assuming `Realization k`. -/
theorem large_group_simple {k : ℕ} (hk : 3 ≤ k) (hR : Realization k) :
    ∃ n₀ : ℕ, ∀ (G : Type) [Group G] [Fintype G], n₀ ≤ Fintype.card G →
      ∀ v : ℕ, k < v → ∀ t : ℕ,
        ((∃ B : Finset (SBlock k v G), IsSimpleDesign B t)
          ↔ Admissible k v (Fintype.card G) t ∧ t ≤ P k v (Fintype.card G)) := by
  classical
  obtain ⟨ε, hε, n₁, H1⟩ := theorem_three_low hk hR
  obtain ⟨ε', hε', n₂, H2⟩ := theorem_three_high hk hR
  refine ⟨max n₁ n₂, fun G _ _ hn v hv t => ?_⟩
  constructor
  · rintro ⟨B, hB⟩
    exact theorem_one_necessity_simple hk hv B hB
  · rintro ⟨hadm, htP⟩
    rcases le_or_gt (t : ℝ) ((P k v (Fintype.card G) : ℝ) / 2) with h | h
    · obtain ⟨B, hB, -, -⟩ := H1 G (le_trans (le_max_left _ _) hn) v hv t hadm h ∅ ∅
        (disjoint_empty_left _)
        (fun i j _ => by rw [filter_empty, card_empty, Nat.cast_zero]; positivity)
        (fun i j _ x => by rw [filter_empty, card_empty]; exact Nat.zero_le _)
        (fun i j _ x => by rw [filter_empty, card_empty, Nat.cast_zero]; positivity)
      exact ⟨B, hB⟩
    · obtain ⟨B, hB, -, -⟩ := H2 G (le_trans (le_max_right _ _) hn) v hv t hadm h htP ∅ ∅
        (disjoint_empty_left _)
        (fun i j _ => by rw [filter_empty, card_empty, Nat.cast_zero]; positivity)
        (fun i j _ x => by rw [filter_empty, card_empty]; exact Nat.zero_le _)
        (fun i j _ x => by rw [filter_empty, card_empty, Nat.cast_zero]; positivity)
      exact ⟨B, hB⟩

/-- If there is a simple design for every admissible multiplicity up to `P`, then there is a
design, repeats allowed, for every admissible multiplicity. -/
theorem exists_isDesign_of_simple {k v t : ℕ} {G : Type} [Group G] [Fintype G]
    (hk : 3 ≤ k) (hv : k < v)
    (H : ∀ r, Admissible k v (Fintype.card G) r → r ≤ P k v (Fintype.card G) →
      ∃ B : Finset (SBlock k v G), IsSimpleDesign B r)
    (hadm : Admissible k v (Fintype.card G) t) :
    ∃ μ : SBlock k v G → ℕ, IsDesign μ t := by
  classical
  have hk2 : 2 ≤ k := by omega
  have hP : 0 < P k v (Fintype.card G) :=
    Nat.mul_pos (Nat.choose_pos (by omega)) (pow_pos Fintype.card_pos _)
  set p := P k v (Fintype.card G) with hp
  have hdiv : t % p + p * (t / p) = t := Nat.mod_add_div t p
  have hrP : t % p ≤ p := (Nat.mod_lt _ hP).le
  have hr : Admissible k v (Fintype.card G) (t % p) := by
    obtain ⟨c, hc⟩ := (integral_theorem (G := G) (t := t) hk hv).mpr hadm
    refine (integral_theorem (G := G) (t := t % p) hk hv).mp
      ⟨fun b => c b - (t / p : ℕ), fun i j hij x => ?_⟩
    rw [sum_sub_distrib, hc i j hij x, sum_const, card_filter_uses hk2 i j hij x, ← hp,
      nsmul_eq_mul]
    have h2 : ((t % p : ℕ) : ℤ) + (p : ℤ) * ((t / p : ℕ) : ℤ) = (t : ℤ) := by
      exact_mod_cast hdiv
    linarith
  obtain ⟨B, hB⟩ := H _ hr hrP
  refine ⟨fun b => (if b ∈ B then 1 else 0) + t / p, fun i j hij x => ?_⟩
  have h1 : ∑ b ∈ univ.filter (fun b : SBlock k v G => b.Uses i j x),
      (if b ∈ B then 1 else 0) = t % p := by
    rw [sum_boole, Nat.cast_id, ← hB i j hij x]
    congr 1
    ext b
    simp only [mem_filter, mem_univ, true_and]
    exact and_comm
  rw [sum_add_distrib, h1, sum_const, card_filter_uses hk2 i j hij x, ← hp, smul_eq_mul]
  exact hdiv

/-- The repeated-block part of Theorem 1 over large groups, assuming `Realization k`. -/
theorem large_group_repeated {k : ℕ} (hk : 3 ≤ k) (hR : Realization k) :
    ∃ n₀ : ℕ, ∀ (G : Type) [Group G] [Fintype G], n₀ ≤ Fintype.card G →
      ∀ v : ℕ, k < v → ∀ t : ℕ,
        ((∃ μ : SBlock k v G → ℕ, IsDesign μ t) ↔ Admissible k v (Fintype.card G) t) := by
  obtain ⟨n₀, H⟩ := large_group_simple hk hR
  refine ⟨n₀, fun G _ _ hn v hv t => ?_⟩
  constructor
  · rintro ⟨μ, hμ⟩
    exact admissible_of_isDesign hk hv μ hμ
  · intro hadm
    exact exists_isDesign_of_simple hk hv (fun r hr hrP => (H G hn v hv r).mpr ⟨hr, hrP⟩) hadm

end GBRD

end
