-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Necessity
public import GBRD.Complement
public import GBRD.Integral
public import GBRD.Eventual
public import GBRD.Completion
public import GBRD.Transport

/-! Theorem 1 in full, assuming `Realization` and `BoundedGroups`. -/

@[expose] public section

namespace GBRD

open Finset

/-- There are finitely many group structures on `Fin n`. -/
private theorem finite_group_fin (n : ℕ) : Finite (Group (Fin n)) :=
  Finite.of_injective (fun g : Group (Fin n) => g.mul) fun _ _ h => Group.ext h

/-- Theorem 1 (existence), assuming `Realization k` and `BoundedGroups k`. -/
theorem theorem_one {k : ℕ} (hk : 3 ≤ k) (hR : Realization k) (hB : BoundedGroups k) :
    ∃ C : ℕ, ∀ (G : Type) [Group G] [Fintype G],
      ∀ v : ℕ, k < v → ∀ t : ℕ, C ≤ max (max (Fintype.card G) v) t →
        ((∃ μ : SBlock k v G → ℕ, IsDesign μ t) ↔ Admissible k v (Fintype.card G) t) ∧
          ((∃ B : Finset (SBlock k v G), IsSimpleDesign B t)
            ↔ Admissible k v (Fintype.card G) t ∧ t ≤ P k v (Fintype.card G)) := by
  classical
  obtain ⟨n₀, H1⟩ := large_group_simple hk hR
  obtain ⟨n₁, H2⟩ := large_group_repeated hk hR
  set N := max n₀ n₁ with hN
  have key : ∀ s : (Σ n : Fin N, Group (Fin (n : ℕ))), ∃ M : ℕ, ∀ v : ℕ, k < v → ∀ t : ℕ,
      M ≤ max v t →
        letI := s.2
        ((∃ μ : SBlock k v (Fin (s.1 : ℕ)) → ℕ, IsDesign μ t)
            ↔ Admissible k v (Fintype.card (Fin (s.1 : ℕ))) t) ∧
          ((∃ B : Finset (SBlock k v (Fin (s.1 : ℕ))), IsSimpleDesign B t)
            ↔ Admissible k v (Fintype.card (Fin (s.1 : ℕ))) t
              ∧ t ≤ P k v (Fintype.card (Fin (s.1 : ℕ)))) := by
    rintro ⟨n, g⟩
    let := g
    obtain ⟨v₀, hv₀⟩ := hB (Fin (n : ℕ))
    have hT : ∀ v : ℕ, ∃ T : ℕ, k < v → ∀ t : ℕ, T ≤ t →
        ((∃ μ : SBlock k v (Fin (n : ℕ)) → ℕ, IsDesign μ t)
          ↔ Admissible k v (Fintype.card (Fin (n : ℕ))) t) := by
      intro v
      by_cases hv : k < v
      · obtain ⟨T, hT⟩ := eventually_isDesign_iff (G := Fin (n : ℕ)) hk hv
        exact ⟨T, fun _ => hT⟩
      · exact ⟨0, fun h => absurd h hv⟩
    choose T hT using hT
    set M₁ := (range v₀).sup T with hM₁
    set M₂ := (range v₀).sup (fun v => P k v (Fintype.card (Fin (n : ℕ)))) with hM₂
    refine ⟨v₀ + M₁ + M₂ + 1, fun v hv t hM => ?_⟩
    by_cases hbig : v₀ ≤ v
    · have hs := hv₀ v hbig hv
      refine ⟨⟨fun ⟨μ, hμ⟩ => admissible_of_isDesign hk hv μ hμ,
          fun hadm => exists_isDesign_of_simple hk hv hs hadm⟩,
        ⟨fun ⟨B, hB'⟩ => theorem_one_necessity_simple hk hv B hB',
          fun h => hs t h.1 h.2⟩⟩
    · have hvm : v ∈ range v₀ := mem_range.mpr (by omega)
      have h1 : T v ≤ M₁ := le_sup (f := T) hvm
      have h2 : P k v (Fintype.card (Fin (n : ℕ))) ≤ M₂ :=
        le_sup (f := fun v => P k v (Fintype.card (Fin (n : ℕ)))) hvm
      have ht : v₀ + M₁ + M₂ + 1 ≤ t := by
        rcases le_max_iff.mp hM with h | h
        · omega
        · exact h
      refine ⟨hT v hv t (by omega),
        ⟨fun ⟨B, hB'⟩ => theorem_one_necessity_simple hk hv B hB', fun h => ?_⟩⟩
      have h3 : t ≤ P k v (Fintype.card (Fin (n : ℕ))) := h.2
      omega
  choose M hM using key
  have : ∀ n : Fin N, Fintype (Group (Fin (n : ℕ))) := fun n =>
    have := finite_group_fin (n : ℕ)
    Fintype.ofFinite _
  refine ⟨N + univ.sup M, fun G _ _ v hv t hC => ?_⟩
  by_cases hn : N ≤ Fintype.card G
  · exact ⟨H2 G (le_trans (le_max_right _ _) hn) v hv t,
      H1 G (le_trans (le_max_left _ _) hn) v hv t⟩
  · have hlt : Fintype.card G < N := by omega
    let e : Fin (Fintype.card G) ≃ G := (Fintype.equivFin G).symm
    let gs : Group (Fin (Fintype.card G)) := e.group
    -- `Fin n` has its own multiplication; the transferred one has to take precedence
    let : Mul (Fin (Fintype.card G)) := gs.toMulOneClass.toMulOne.toMul
    let f : Fin (Fintype.card G) ≃* G := e.mulEquiv
    let s : (Σ n : Fin N, Group (Fin (n : ℕ))) := ⟨⟨Fintype.card G, hlt⟩, gs⟩
    have hs : M s ≤ univ.sup M := le_sup (f := M) (mem_univ s)
    have hmax : M s ≤ max v t := by
      rcases le_max_iff.mp hC with h | h
      · rcases le_max_iff.mp h with h' | h'
        · omega
        · exact le_trans (by omega) (le_max_left _ _)
      · exact le_trans (by omega) (le_max_right _ _)
    obtain ⟨a, b⟩ := hM s v hv t hmax
    have hcard : Fintype.card (Fin (Fintype.card G)) = Fintype.card G := Fintype.card_fin _
    have a' : (∃ μ : SBlock k v (Fin (Fintype.card G)) → ℕ, IsDesign μ t)
        ↔ Admissible k v (Fintype.card G) t := by
      have h : (∃ μ : SBlock k v (Fin (Fintype.card G)) → ℕ, IsDesign μ t)
          ↔ Admissible k v (Fintype.card (Fin (Fintype.card G))) t := a
      rwa [hcard] at h
    have b' : (∃ B : Finset (SBlock k v (Fin (Fintype.card G))), IsSimpleDesign B t)
        ↔ Admissible k v (Fintype.card G) t ∧ t ≤ P k v (Fintype.card G) := by
      have h : (∃ B : Finset (SBlock k v (Fin (Fintype.card G))), IsSimpleDesign B t)
          ↔ Admissible k v (Fintype.card (Fin (Fintype.card G))) t
            ∧ t ≤ P k v (Fintype.card (Fin (Fintype.card G))) := b
      rwa [hcard] at h
    exact ⟨⟨fun h => a'.mp (exists_isDesign_of_mulEquiv f.symm h),
        fun h => exists_isDesign_of_mulEquiv f (a'.mpr h)⟩,
      ⟨fun h => b'.mp (exists_isSimpleDesign_of_mulEquiv f.symm h),
        fun h => exists_isSimpleDesign_of_mulEquiv f (b'.mpr h)⟩⟩

end GBRD

end
