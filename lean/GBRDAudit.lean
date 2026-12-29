-- SPDX-License-Identifier: GPL-3.0-only
import GBRD

-- One #print axioms line for each main theorem and for selected helpers. CI fails on any axiom beyond
-- propext, Classical.choice and Quot.sound.
#print axioms GBRD.SBlock.toPair_injective
#print axioms GBRD.normalize
#print axioms GBRD.admissible_of_isIntDesign
#print axioms GBRD.admissible_of_isDesign
#print axioms GBRD.le_P_of_isSimpleDesign
#print axioms GBRD.theorem_one_necessity_simple
#print axioms GBRD.card_filter_uses
#print axioms GBRD.isSimpleDesign_univ
#print axioms GBRD.isDesign_one
#print axioms GBRD.isSimpleDesign_compl_iff
#print axioms GBRD.isSimpleDesign_zero_iff
#print axioms GBRD.isSimpleDesign_P_iff
#print axioms GBRD.card_simpleDesign_symm
#print axioms GBRD.card_simpleDesign_endpoints
#print axioms GBRD.Core.Vanishing.total
#print axioms GBRD.exists_isIntDesign
#print axioms GBRD.integral_theorem
#print axioms GBRD.lattice_theorem
#print axioms GBRD.compatible_of_passesTests
#print axioms GBRD.passesTests_of_int
#print axioms GBRD.passesTests_of_compatible
#print axioms GBRD.compatible_iff_passesTests
#print axioms GBRD.eventually_isDesign_iff
#print axioms GBRD.theorem_three_low
#print axioms GBRD.theorem_three_high
#print axioms GBRD.large_group_simple
#print axioms GBRD.large_group_repeated
#print axioms GBRD.theorem_one
#print axioms GBRD.sum_uses_smul
#print axioms GBRD.sum_card_uses
#print axioms GBRD.exists_uses
#print axioms GBRD.compatible_of_int
#print axioms GBRD.SBlock.uses_map
#print axioms GBRD.exists_isDesign_of_mulEquiv
#print axioms GBRD.exists_isSimpleDesign_of_mulEquiv
#print axioms GBRD.exists_isDesign_of_simple
