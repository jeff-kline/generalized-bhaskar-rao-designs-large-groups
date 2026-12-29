# Lean fidelity check

Commit checked: `2026be612af175e851fe42ac286a2b20c59fc061` (clean tree). Read-only review by an AI reviewer of the Lean source against `paper/main.pdf` (Sections 2, 4 to Lemma 4, statement of Theorem 9, Section 7). No local build. CI run 52619202659 at this commit succeeded; its axiom report has 36 lines, each `[propext, Classical.choice, Quot.sound]`. A text search of `lean/GBRD` found no `sorry`, `axiom`, `native_decide` or `implemented_by`.

## Definitions

| Definition | Against the paper | Notes |
|---|---|---|
| `SBlock` | equal | Normal form (identity at the least point of the support) picks one element of each right-translation class; `normalize` proves it. |
| `Uses` | equal | Quotient `g_i g_j^{-1}`; read only for `i < j` everywhere checked. |
| `IsDesign` | equal | Natural multiplicities, every tag exactly `t` times. |
| `IsSimpleDesign` | equal | A `Finset`, so no signed block twice; shared supports allowed. |
| `IsIntDesign` | helper | Integer version; not a paper definition. |
| `Admissible` | equal | (1) and (2). `v - 1`, `v - 2`, `k - 1` do not truncate under `k >= 3`, `v > k`. `n % 4 = 2`, `t = 0` behave correctly. |
| `P` | equal | `C(v-2, k-2) n^(k-2)`. |
| `Compatible` | equal | Full family of supports; separate integer and abelianization conditions; gradient `a_i - a_j` with `i < j`. |
| `Realization` | equal to Theorem 9 | Order of quantifiers `beta`, then `eta, n0` (depending on `k, beta`), then `G`, then `v > k`, then `r, y, V`; all hypotheses match. Restricting `G` to `Type` only weakens it. Not stronger in any case examined (`k = 3`, `v = k + 1`, `r = P/2`, empty `V`). |
| `BoundedGroups` | equal to the simple-design conclusion of Section 7 for large `v` | `v0` depends on `G` (and `k`) and not on `t`, which the Section 7 argument supports: `u < d*lambda` is bounded and `D >= 2nu` holds for large `v`. Not stronger. |
| `PassesTests` | equal to (3) | Third test imposed only for odd `k`; integer demands allowed. |

## Declarations in `GBRDAudit.lean` (36)

"Equal" means the same statement in the stated range; assumptions in brackets.

| Declaration | Paper result | Relation |
|---|---|---|
| `SBlock.toPair_injective` | none | helper |
| `normalize` | Section 2, signed block | helper (justifies the definition) |
| `admissible_of_isIntDesign` | Theorem 1, only if | stronger (integer coefficients) |
| `admissible_of_isDesign` | Theorem 1, only if | equal, all orders (`k >= 3`, `v > k`) |
| `le_P_of_isSimpleDesign` | Theorem 1, `t <= P` | equal, all orders |
| `theorem_one_necessity_simple` | Theorem 1, only if, simple | equal, all orders |
| `card_filter_uses` | Section 2, `P` blocks per tag | equal |
| `isSimpleDesign_univ` | full set of blocks | helper |
| `isDesign_one` | full set of blocks | helper |
| `isSimpleDesign_compl_iff` | complementation (Section 6) | helper |
| `isSimpleDesign_zero_iff` | endpoint | helper |
| `isSimpleDesign_P_iff` | endpoint | helper |
| `card_simpleDesign_symm` | complementation; not part of the statement of Theorem 2 | helper |
| `card_simpleDesign_endpoints` | Theorem 2, last sentence | equal (slightly wider range) |
| `Core.Vanishing.total` | Section 7, "Repetitions" | helper (abstract core) |
| `exists_isIntDesign` | Section 7, integer representation | equal |
| `integral_theorem` | Section 7 plus necessity | equal |
| `lattice_theorem` | no numbered result; (3) characterizes the block lattice | stronger than the integer input to Lemma 4 (full family) |
| `compatible_of_passesTests` | Lemma 4 | weaker (no bounded pair degree, no avoidance of bad supports) |
| `passesTests_of_int` | Section 4, necessity of (3) | equal |
| `passesTests_of_compatible` | Section 4, necessity of (3) | equal |
| `compatible_iff_passesTests` | Section 4 and Lemma 4 | weaker than Lemma 4 in the direction "if" |
| `eventually_isDesign_iff` | Section 7, "Repetitions" | equal; weaker than Theorem 1 (threshold depends on `G`, `v`) |
| `theorem_three_low` | Theorem 3, `t <= P/2` | equal [`Realization`] |
| `theorem_three_high` | Theorem 3, `t > P/2` | equal [`Realization`]; its own constants |
| `large_group_simple` | Theorem 1, simple, large `n` | equal [`Realization`] |
| `large_group_repeated` | Theorem 1, repeated, large `n` | equal [`Realization`] |
| `theorem_one` | Theorem 1 | equal [`Realization`, `BoundedGroups`] |
| `sum_uses_smul`, `sum_card_uses`, `exists_uses`, `compatible_of_int` | none | helpers |
| `SBlock.uses_map`, `exists_isDesign_of_mulEquiv`, `exists_isSimpleDesign_of_mulEquiv`, `exists_isDesign_of_simple` | none | helpers |

No vacuous statement was found. `Realization k` and `BoundedGroups k` are the paper's own assertions and no conflict between them, or with the necessity theorems, was found; Lean does not prove either is satisfiable. Nothing here re-checks the paper's proofs of Theorem 9 or Section 7.

## Findings

### Must fix

1. **Draft line 3, placeholder and missing file.** `NN` is unfilled, and the linked `evidence/lean-axioms.txt` does not exist at this commit. Wording: "for 36 listed declarations"; commit the CI `lean-axioms` artifact at that path before the section goes live. (`.github/workflows/lean.yml` lines 58-59 also mention `make lean`, which the `Makefile` does not have yet.)

### Should fix

2. **Draft line 10, Theorem 2 cell.** The symmetry between `t` and `P - t` is not part of the statement of Theorem 2; it is a step its proof uses. Wording: "partial: only the two endpoint counts, and the symmetry between $t$ and $P-t$ that the proof uses". In line 24: "`card_simpleDesign_endpoints` is the last sentence of Theorem 2; `card_simpleDesign_symm` is the complementation symmetry. The logarithmic estimate is not formalized."
3. **Draft line 13, one unproved input omitted.** It names Theorem 9 and the count only. The other assumption is also not proved in Lean. Add: "Nor does it prove the case of a fixed group with many points, which Section 7 of the paper derives from the decomposition theorems of Lamken and Wilson, Hartmann and Keevash; those theorems are not formalized here."
4. **Draft lines 15-23, missing hypotheses.** The necessity bullet gives no `k` or `v` condition although both theorems need `k >= 3`, `v > k`; `eventually_isDesign_iff` and `lattice_theorem` also need `k >= 3`. Wording for line 15: "Below, $k\ge3$, $v>k$, $n=|G|$ and ...". In line 19 replace "necessary at every order" by "necessary for every finite group".
5. **`lean/GBRD/Core.lean` line 10, wrong name.** `total_vanishes` does not exist. Replace with `Vanishing.total`.
6. **`lean/GBRDAudit.lean` line 4, overclaim.** "One #print axioms line per public theorem": there are 36 lines and 73 public `theorem`s. Replace with "#print axioms for the main theorems and selected lemmas." (Axioms used by the helpers these depend on are included in their reports.)

### Optional

7. Draft line 9 / line 23: add "for $v\ge k+2$" to the Lemma 4 cell or bullet, and say the full-family statement is weaker than the lemma.
8. Draft line 21: the two Lean theorems each state their own constants; the paper states one `eps_k`. "each with its own constants".
9. Draft line 19: for `eventually_isDesign_iff` add "(the threshold depends on the group and on $v$)".
10. `lean/GBRD/Lattice.lean`, doc comment above `PassesTests` (before line 33): "The last one, imposed for odd k, says ...".
11. `lean/GBRD/Definitions.lean` line 138: "(the simple-design conclusion of Section 7 for large `v`)".

`lean/README.md`: no inaccuracy found. The remaining doc comments, section numbers (2, 4, 6, 7) and result numbers (Theorems 1, 2, 3, 9; Lemma 4) agree with the paper and the source. The status table has a row for every numbered result (Theorems 1, 2, 3, 9; Lemmas 4-8 and 10).

Verdict: CHANGES NEEDED

## Recheck

Commit checked: `f0b456826276e9872f8fc676bb38c3fdc6364445`. It differs from the first commit checked only in four comments; CI run 52619860720 at this commit succeeded. `README-lean-draft.md` (parts A-D) was read in full.

Items 2-11 are applied and agree with the source. Item 1: the count now reads 36; the missing `evidence/lean-axioms.txt` is to be added in the v1.1 candidate and is not counted here.

**Section 7 and `integral_theorem`.** The claim holds in substance. The argument under "Repetitions" uses Section 4, which treats both `v >= k + 2` and `v = k + 1`, and nothing in it needs `n` or `v` to be small, so it gives the "if" part for all `v > k >= 3`. The paper's text, however, applies it only to "the remaining finitely many (G, v)", and the `v = k + 1` gradient step is stated in one line.

### Should fix

R1. **Part C, second sentence: the assumption is stated without its multiplicities.** `BoundedGroups` asks for every admissible multiplicity up to `P`. Wording: "... assuming Theorem~\ref{global} and the existence of simple designs of every admissible multiplicity $t\le P$ over each fixed group for all large $v$, which Section~\ref{sec:finite} derives from published decomposition theorems."

### Optional

R2. Part A: "the known case of a fixed group with many points" is looser than parts B and C. Wording: "... and the case of simple designs over a fixed group with many points, which the paper derives from published theorems."

R3. Part B, "Integer combinations": "Section 7 of the paper proves the "if" part under "Repetitions"" could read "The argument under "Repetitions" in Section 7 of the paper gives the "if" part."

R4. Part B, "Lemma 4": "In the sufficiency direction this is weaker than Lemma 4, ...".

R5. Part B, "Theorem 2": "gives one simple design" to "shows there is exactly one simple design".

R6. Some edited comment lines now exceed 100 characters (`Definitions.lean` line 138, `GBRDAudit.lean` line 4). The build accepts them.

No other discrepancy found in parts A-D or the four comments.

Verdict: CHANGES NEEDED
