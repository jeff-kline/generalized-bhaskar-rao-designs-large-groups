# The generalized Hall–Paige conjecture and Bhaskar Rao designs over large finite groups

Jeffery Kline

**Status: version 1.1.0 admitted 2026-12-29 (UTC).** Tag [`v1.1.0`](https://github.com/jeff-kline/generalized-bhaskar-rao-designs-large-groups/releases/tag/v1.1.0), version DOI [10.5281/zenodo.25770756](https://doi.org/10.5281/zenodo.25770756), all versions [10.5281/zenodo.25769143](https://doi.org/10.5281/zenodo.25769143). The proofs were checked by process-separated AI reviews; no independent human expert has examined them. Admission is a release decision, not peer review. [Read the paper (PDF)](paper/main.pdf) · [Review record](audit/README.md) · [Release record](ADMISSION.md)

Choose blocks of $k$ points from a set of $v$ points, and label each point of a block with an element of a finite group $G$. A block with labels $g_i,g_j$ on points $i<j$ gives that pair the quotient $g_ig_j^{-1}$. In a generalized Bhaskar Rao design, every pair of points receives every element of $G$ exactly $t$ times. With three points, blocks of size three and $t=1$, existence is the Hall–Paige problem, posed in 1955 and since solved. For blocks of size three on four or more points, [Abel, Combe, Price and Palmer](https://doi.org/10.1016/j.disc.2008.12.003) conjectured that the necessary divisibility and parity conditions are also sufficient. This is the generalized Hall–Paige conjecture.

We prove this conjecture for every sufficiently large group. Three is not special. For every fixed block size $k\ge3$ and all $v>k$, two divisibility conditions and one parity condition decide existence, with only finitely many possible exceptions $(|G|,v,t)$ for each $k$. Our argument gives no explicit cutoff. The extra point matters. On exactly $k$ points, no cyclic group of even order has a design with $t=1$. On more than $k$ points, every sufficiently large cyclic group of order divisible by four has one whenever the divisibility conditions hold.

Suppose that no block may be repeated, with labels counted up to common right translation. The same conditions suffice for every $t$ up to $P=\binom{v-2}{k-2}|G|^{k-2}$, the number of labelled blocks that give a pair a specified quotient, again with finitely many possible exceptions. As $|G|$ grows, we estimate the logarithm of the number of these designs, uniformly in $G$, $v$ and admissible $0<t<P$, with error $o(1)$ per block used or left out, whichever are fewer. Finally, for some $\varepsilon_k>0$ and large $G$, a partial design with at most $\varepsilon_k|G|$ blocks through each pair and no quotient repeated at the same pair extends to a design with $t=1$ whenever the conditions hold. Parts of the argument are formalized in Lean 4: the necessity of the conditions with no assumption, and the existence and completion theorems assuming results that Lean does not prove.

## What is new

For blocks of size three, earlier work settles the question exactly for many classes of groups, including all abelian groups and all supersolvable groups. For a fixed group and many points, existence follows from general decomposition theorems. For blocks of size three, the sources we searched gave no single order threshold valid for every group, every $v\ge4$ and every admissible multiplicity. Below, $k\ge3$ is fixed, $v>k$ is the number of points, $n=|G|$ and $P$ is as above. The admissibility conditions are the two divisibility conditions and the parity condition of Section 2.

- **Existence (Theorem 1, principal result).** There is a constant $C_k$ such that, whenever at least one of $n$, $v$, $t$ is at least $C_k$, a design exists exactly when $t$ is admissible. Without repeated blocks this holds for every admissible $t\le P$. For $k=3$ this gives the generalized Hall–Paige conjecture for all sufficiently large groups.
- **Counting (Theorem 2).** As $n$ grows, the theorem estimates the logarithm of the number of designs without repeated blocks, on named points and group elements, uniformly over $G$, $v>k$ and admissible $0<t<P$. At $t=0$ and $t=P$ there is exactly one.
- **Completion (Theorem 3).** For some $\varepsilon_k>0$, let $n$ be large and let $t\le P/2$ be admissible. A set of prescribed blocks extends to a design without repeated blocks if it uses at most $\varepsilon_knt$ blocks through each pair of points and no quotient more than $t$ times at any pair. The design can also avoid a set of forbidden blocks disjoint from the prescribed set if at most $\varepsilon_kP$ forbidden blocks give any specified quotient at any pair. For admissible $P/2<t\le P$, exchange the two sets and replace $t$ by $P-t$ in the tests.
- **Formal verification.** Theorem 3 is proved in Lean 4 assuming Theorem 9 of the paper. Theorem 1 is proved assuming Theorem 9 and the case of simple designs over a fixed group with many points, which the paper derives from published theorems. The necessary conditions, and the fact that they decide existence when integer combinations of blocks are allowed, are proved with no assumption. The logarithmic count is not formalized. See [Formal verification](#formal-verification).

Not new: for block sizes $k\ge8$, a theorem of Kuperberg, Lovett and Peled covers part of the range of Theorems 1 and 2 at high density; see below. For a fixed group and many points, existence with repeated blocks allowed is an application of known decomposition theorems (Section 7). The local tools come from the author's [paper on difference matrices](https://doi.org/10.5281/zenodo.25737881), which treats the case $v=k$. The reading of designs with $t=1$ as group divisible designs is well known. Novelty is claimed only relative to the sources searched: in them we found no earlier existence theorem with one threshold depending only on $k$ for all $v>k$ and all admissible $t$, no earlier logarithmic count uniform over all $v>k$ and admissible $0<t<P$ as $n$ grows, and no earlier completion theorem with these bounds on both prescribed and forbidden blocks. See [the prior-work record](audit/P1-SEARCH-LOG.md).

## Earlier work

- **The conjecture.** [Abel, Combe, Price and Palmer](https://doi.org/10.1016/j.disc.2008.12.003) conjectured that the necessary conditions are sufficient for blocks of size three. [Abel, Combe, Nelson and Palmer](https://ajc.maths.uq.edu.au/pdf/52/ajc_v52_p123.pdf) called this a generalized Hall–Paige conjecture. We use the formulation of [Nelson](https://doi.org/10.1016/j.disc.2018.11.003).
- **Exact results for blocks of size three.** [Ge, Greig, Seberry and Seberry](https://doi.org/10.1007/s00373-007-0728-x) completed the case of abelian groups, after work of several authors. Abel, Combe, Nelson and Palmer settled [groups of odd order](https://ajc.maths.uq.edu.au/pdf/52/ajc_v52_p123.pdf), [supersolvable groups and solvable groups of order prime to three](https://doi.org/10.1007/s10623-012-9646-x) and groups of order $2^a3^b$ ([paper](https://doi.org/10.1016/j.disc.2017.07.023)). Nelson summarizes these and adds further groups.
- **Blocks of size four and five.** [Abel, Chan, Combe and Palmer](https://doi.org/10.1007/s10623-010-9477-6) study generalized designs with block size four and ordinary Bhaskar Rao designs with block size five.
- **A fixed group and many points.** The decomposition theorem of Lamken and Wilson, strengthened by Hartmann, in the form of [Chee and coauthors](https://arxiv.org/abs/1401.3925). We also use [Keevash](https://arxiv.org/abs/1802.05900) to partition the remaining supports into designs.
- **Exactly $k$ points.** [Kline](https://doi.org/10.5281/zenodo.25737881) treats difference matrices over large groups and supplies the local tools.
- **General existence and counting.** [Kuperberg, Lovett and Peled](https://arxiv.org/abs/1302.4295) treat many regular structures. For fixed $v>k\ge8$ and admissible multiplicities their theorems already give existence, with a more precise count, when the group grows and the fraction of all labelled blocks used stays away from zero and one. Their size condition misses every fixed multiplicity and, for $3\le k\le7$, every multiplicity as the group grows. The [comparison](audit/reviews/klp-overlap.md) gives the range and its proof.

## Formal verification

The Lean 4 proofs are in [`lean/`](lean/) and use the library Mathlib. The CI build compiles every Lean file there. The files contain no `sorry` (Lean's marker for a missing proof), and the [axiom report](evidence/lean-axioms.txt) for 36 listed declarations shows no axioms beyond Lean's three standard ones, `propext`, `Classical.choice` and `Quot.sound`.

| Result | Proof in the paper | Formalized in Lean 4 |
|---|---|---|
| Theorem 1 (existence) | yes | yes, assuming Theorem 9 and the case of a fixed group with many points (see below) |
| Theorem 3 (completion) | yes | yes, assuming Theorem 9 |
| Theorem 2 (count) | yes | partial: the counts at both endpoints, and the symmetry between $t$ and $P-t$ used in the proof (see below) |
| Lemma 4 (bounded generators) | yes | partial: for $v\ge k+2$ the tests (3) suffice when all supports are allowed (see below) |
| Theorem 9; Lemmas 5, 6, 7, 8 and 10 | yes | no |

Lean does not prove Theorem 9, on which existence over large groups rests, or the case of a fixed group with many points, which the paper derives from published decomposition theorems, or the logarithmic count. The proofs of Theorem 9 and of the count use random choices, absorption and entropy estimates. Formalizing the rest was outside the budget for this release.

The [review record](audit/README.md) identifies which proofs the AI examiners checked. No independent human expert has examined them.

Below, $k\ge3$, $v>k$, $n=|G|$ and $P=\binom{v-2}{k-2}n^{k-2}$. All names are in the namespace `GBRD`.

- **Definitions.** `SBlock` is a signed block in the normal form whose label is the identity at the least point of its support. `normalize` proves that every choice of labels on a $k$-set has exactly one such form.
- **The two assumptions.** They are hypotheses of the theorems that need them. `Realization k` is the statement of Theorem 9 for block size $k$. `BoundedGroups k` says that for each fixed group and every sufficiently large $v$, simple designs exist for all admissible $t\le P$. Section 7 of the paper derives this from theorems of Lamken and Wilson, Hartmann, and Keevash.
- **Theorem 1, with no assumption.** For every finite group, conditions (1) and (2) are necessary, and $t\le P$ is necessary for simple designs (`admissible_of_isDesign`, `theorem_one_necessity_simple`). For each fixed group and $v$, a design with repeated blocks allowed exists for every sufficiently large admissible $t$, where the threshold depends on the group and on $v$ (`eventually_isDesign_iff`).
- **Theorem 1, with the assumptions.** `theorem_one` is the full statement. For large groups, `large_group_simple` and `large_group_repeated` need only `Realization k`.
- **Theorem 3.** `theorem_three_low` covers $t\le P/2$ and `theorem_three_high` covers $P/2<t\le P$, each with its own constants. Both assume `Realization k`.
- **Integer combinations, with no assumption.** `integral_theorem`: for every finite group, an integer combination of signed blocks covers every tag exactly $t$ times if and only if $t$ satisfies conditions (1) and (2). The argument under "Repetitions" in Section 7 of the paper gives the "if" part. `lattice_theorem`: for $v\ge k+2$, any integer demands on the tags are an integer combination of signed blocks if and only if they pass the tests (3).
- **Lemma 4.** `compatible_iff_passesTests`: for $v\ge k+2$, demands are compatible on the family of all supports if and only if they pass the tests (3). The sufficiency half is weaker than Lemma 4, which finds a family of bounded pair degree and can avoid prescribed bad supports.
- **Theorem 2.** `card_simpleDesign_endpoints` shows that there is exactly one simple design at $t=0$ and exactly one at $t=P$. `card_simpleDesign_symm` gives equal counts at $t$ and $P-t$. The logarithmic estimate is not formalized.

## What the theorems do not say

- The results are asymptotic. No explicit threshold is given for $n$, $v$ or $t$, so the threshold alone does not tell whether a specified small triple is covered.
- For $k=3$ the existence theorem leaves at most finitely many triples $(n,v,t)$ outside its guarantee. It does not identify them.
- Theorem 2 estimates the logarithm of the count. It gives no relative error tending to zero for the count itself.

## Reviews

A fresh Codex examiner read an earlier draft of the whole paper and found one local gap, which was repaired and reread. A second fresh examiner tried to break the two hardest sections, on the local constructions and on counting with arbitrarily many points, and found no obstruction. A third checked the claims in the opening sections, this README and the release records. All are AI reviews. [audit/README.md](audit/README.md) gives the coverage and what no review has covered.

## Paper

The paper is [`paper/main.pdf`](paper/main.pdf), built from [`paper/main.tex`](paper/main.tex) with `make paper`. [VERIFICATION.md](VERIFICATION.md) gives the build and the recorded hash. `make lean` builds the Lean files and compares the axiom report.

## Citation

Jeffery Kline, *The generalized Hall–Paige conjecture and Bhaskar Rao designs over large finite groups*, version 1.1.0, 2026, [doi:10.5281/zenodo.25770756](https://doi.org/10.5281/zenodo.25770756). All versions: [doi:10.5281/zenodo.25769143](https://doi.org/10.5281/zenodo.25769143). See the [citation metadata](CITATION.cff) and [correction policy](CORRECTIONS.md).

The paper is also deposited on Hexagon as [hexagon:2612.11610](https://hexagonmath.org/abs/2612.11610) under CC BY 4.0. Hexagon does not assign DOIs, so please cite the version DOI.

## License

GPL-3.0-only; see [LICENSE](LICENSE). The paper itself (the `.tex` files and `main.pdf` in `paper/`) is also available under CC BY 4.0.
