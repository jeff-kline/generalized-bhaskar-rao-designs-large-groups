-- SPDX-License-Identifier: GPL-3.0-only
module

public import GBRD.Definitions

/-! Transport of designs along an isomorphism of groups. -/

@[expose] public section

namespace GBRD

open Finset

variable {k v t : ℕ} {G H : Type} [Group G] [Group H]

/-- The image of a signed block under a group isomorphism. -/
def SBlock.map (e : G ≃* H) (b : SBlock k v G) : SBlock k v H where
  supp := b.supp
  card_supp := b.card_supp
  pot i := e (b.pot i)
  pot_off i hi := by rw [b.pot_off i hi, map_one]
  pot_min i hi h := by rw [b.pot_min i hi h, map_one]

/-- The bijection of signed blocks induced by a group isomorphism. -/
def SBlock.mapEquiv (e : G ≃* H) : SBlock k v G ≃ SBlock k v H where
  toFun := SBlock.map e
  invFun := SBlock.map e.symm
  left_inv b := SBlock.toPair_injective (by simp [SBlock.map])
  right_inv b := SBlock.toPair_injective (by simp [SBlock.map])

theorem SBlock.uses_map (e : G ≃* H) (b : SBlock k v G) (i j : Fin v) (x : H) :
    (SBlock.mapEquiv e b).Uses i j x ↔ b.Uses i j (e.symm x) := by
  show (i ∈ b.supp ∧ j ∈ b.supp ∧ e (b.pot i) * (e (b.pot j))⁻¹ = x)
    ↔ (i ∈ b.supp ∧ j ∈ b.supp ∧ b.pot i * (b.pot j)⁻¹ = e.symm x)
  rw [← map_inv, ← map_mul, MulEquiv.eq_symm_apply]

theorem exists_isDesign_of_mulEquiv [Fintype G] [Fintype H] (e : G ≃* H)
    (h : ∃ μ : SBlock k v G → ℕ, IsDesign μ t) : ∃ μ : SBlock k v H → ℕ, IsDesign μ t := by
  classical
  obtain ⟨μ, hμ⟩ := h
  refine ⟨fun b => μ ((SBlock.mapEquiv e).symm b), fun i j hij x => ?_⟩
  rw [← hμ i j hij (e.symm x)]
  symm
  refine sum_equiv (SBlock.mapEquiv e) (fun b => ?_) (fun b _ => ?_)
  · simp only [mem_filter, mem_univ, true_and]
    exact (SBlock.uses_map e b i j x).symm
  · simp

theorem exists_isSimpleDesign_of_mulEquiv (e : G ≃* H)
    (h : ∃ B : Finset (SBlock k v G), IsSimpleDesign B t) :
    ∃ B : Finset (SBlock k v H), IsSimpleDesign B t := by
  classical
  obtain ⟨B, hB⟩ := h
  refine ⟨B.map (SBlock.mapEquiv e).toEmbedding, fun i j hij x => ?_⟩
  rw [← hB i j hij (e.symm x), filter_map, card_map]
  congr 1
  refine filter_congr fun b _ => ?_
  exact SBlock.uses_map e b i j x

end GBRD

end
