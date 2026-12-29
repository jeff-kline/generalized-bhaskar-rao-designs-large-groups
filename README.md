# The generalized Hall–Paige conjecture and Bhaskar Rao designs over large finite groups

Jeffery Kline

**Status: version 1.0.0 admitted 2026-12-29 (UTC).** Tag [`v1.0.0`](https://github.com/jeff-kline/generalized-bhaskar-rao-designs-large-groups/releases/tag/v1.0.0), version DOI [10.5281/zenodo.25769144](https://doi.org/10.5281/zenodo.25769144), all versions [10.5281/zenodo.25769143](https://doi.org/10.5281/zenodo.25769143). The proofs were checked by process-separated AI reviews; no independent human expert has examined them. Admission is a release decision, not peer review. [Read the paper (PDF)](paper/main.pdf) · [Review record](audit/README.md) · [Release record](ADMISSION.md)

Choose blocks of $k$ points from a set of $v$ points, and label each point of a block with an element of a finite group $G$. A block with labels $g_i,g_j$ on points $i<j$ gives that pair the quotient $g_ig_j^{-1}$. In a generalized Bhaskar Rao design, every pair of points receives every element of $G$ exactly $t$ times. With three points, blocks of size three and $t=1$, existence is the Hall–Paige problem, posed in 1955 and since solved. For blocks of size three on four or more points, [Abel, Combe, Price and Palmer](https://doi.org/10.1016/j.disc.2008.12.003) conjectured that the necessary divisibility and parity conditions are also sufficient. This is the generalized Hall–Paige conjecture.

We prove this conjecture for every sufficiently large group. Three is not special. For every fixed block size $k\ge3$ and all $v>k$, two divisibility conditions and one parity condition decide existence, with only finitely many possible exceptions $(|G|,v,t)$ for each $k$. Our argument gives no explicit cutoff. The extra point matters. On exactly $k$ points, no cyclic group of even order has a design with $t=1$. On more than $k$ points, every sufficiently large cyclic group of order divisible by four has one whenever the divisibility conditions hold.

Suppose that no block may be repeated, with labels counted up to common right translation. The same conditions suffice for every $t$ up to $P=\binom{v-2}{k-2}|G|^{k-2}$, the number of labelled blocks that give a pair a specified quotient, again with finitely many possible exceptions. As $|G|$ grows, we estimate the logarithm of the number of these designs, uniformly in $G$, $v$ and admissible $0<t<P$, with error $o(1)$ per block used or left out, whichever are fewer. Finally, for some $\varepsilon_k>0$ and large $G$, a partial design with at most $\varepsilon_k|G|$ blocks through each pair and no quotient repeated at the same pair extends to a design with $t=1$ whenever the conditions hold.

## What is new

For blocks of size three, earlier work settles the question exactly for many classes of groups, including all abelian groups and all supersolvable groups. For a fixed group and many points, existence follows from general decomposition theorems. For blocks of size three, the sources we searched gave no single order threshold valid for every group, every $v\ge4$ and every admissible multiplicity. Below, $k\ge3$ is fixed, $v>k$ is the number of points, $n=|G|$ and $P$ is as above. The admissibility conditions are the two divisibility conditions and the parity condition of Section 2.

- **Existence (Theorem 1, principal result).** There is a constant $C_k$ such that, whenever at least one of $n$, $v$, $t$ is at least $C_k$, a design exists exactly when $t$ is admissible. Without repeated blocks this holds for every admissible $t\le P$. For $k=3$ this gives the generalized Hall–Paige conjecture for all sufficiently large groups.
- **Counting (Theorem 2).** As $n$ grows, the theorem estimates the logarithm of the number of designs without repeated blocks, on named points and group elements, uniformly over $G$, $v>k$ and admissible $0<t<P$. At $t=0$ and $t=P$ there is exactly one.
- **Completion (Theorem 3).** For some $\varepsilon_k>0$, let $n$ be large and let $t\le P/2$ be admissible. A set of prescribed blocks extends to a design without repeated blocks if it uses at most $\varepsilon_knt$ blocks through each pair of points and no quotient more than $t$ times at any pair. The design can also avoid a set of forbidden blocks disjoint from the prescribed set if at most $\varepsilon_kP$ forbidden blocks give any specified quotient at any pair. For admissible $P/2<t\le P$, exchange the two sets and replace $t$ by $P-t$ in the tests.

Not new: for block sizes $k\ge8$, a theorem of Kuperberg, Lovett and Peled covers part of the range of Theorems 1 and 2 at high density; see below. For a fixed group and many points, existence with repeated blocks allowed is an application of known decomposition theorems (Section 7). The local tools come from the author's [paper on difference matrices](https://doi.org/10.5281/zenodo.25737881), which treats the case $v=k$. The reading of designs with $t=1$ as group divisible designs is well known. Novelty is claimed only relative to the sources searched: in them we found no earlier existence theorem with one threshold depending only on $k$ for all $v>k$ and all admissible $t$, no earlier logarithmic count uniform over all $v>k$ and admissible $0<t<P$ as $n$ grows, and no earlier completion theorem with these bounds on both prescribed and forbidden blocks. See [the prior-work record](audit/P1-SEARCH-LOG.md).

## Earlier work

- **The conjecture.** [Abel, Combe, Price and Palmer](https://doi.org/10.1016/j.disc.2008.12.003) conjectured that the necessary conditions are sufficient for blocks of size three. [Abel, Combe, Nelson and Palmer](https://ajc.maths.uq.edu.au/pdf/52/ajc_v52_p123.pdf) called this a generalized Hall–Paige conjecture. We use the formulation of [Nelson](https://doi.org/10.1016/j.disc.2018.11.003).
- **Exact results for blocks of size three.** [Ge, Greig, Seberry and Seberry](https://doi.org/10.1007/s00373-007-0728-x) completed the case of abelian groups, after work of several authors. Abel, Combe, Nelson and Palmer settled [groups of odd order](https://ajc.maths.uq.edu.au/pdf/52/ajc_v52_p123.pdf), [supersolvable groups and solvable groups of order prime to three](https://doi.org/10.1007/s10623-012-9646-x) and groups of order $2^a3^b$ ([paper](https://doi.org/10.1016/j.disc.2017.07.023)). Nelson summarizes these and adds further groups.
- **Blocks of size four and five.** [Abel, Chan, Combe and Palmer](https://doi.org/10.1007/s10623-010-9477-6) study generalized designs with block size four and ordinary Bhaskar Rao designs with block size five.
- **A fixed group and many points.** The decomposition theorem of Lamken and Wilson, strengthened by Hartmann, in the form of [Chee and coauthors](https://arxiv.org/abs/1401.3925). We also use [Keevash](https://arxiv.org/abs/1802.05900) to partition the remaining supports into designs.
- **Exactly $k$ points.** [Kline](https://doi.org/10.5281/zenodo.25737881) treats difference matrices over large groups and supplies the local tools.
- **General existence and counting.** [Kuperberg, Lovett and Peled](https://arxiv.org/abs/1302.4295) treat many regular structures. For fixed $v>k\ge8$ and admissible multiplicities their theorems already give existence, with a more precise count, when the group grows and the fraction of all labelled blocks used stays away from zero and one. Their size condition misses every fixed multiplicity and, for $3\le k\le7$, every multiplicity as the group grows. The [comparison](audit/reviews/klp-overlap.md) gives the range and its proof.

## What the theorems do not say

- The results are asymptotic. No explicit threshold is given for $n$, $v$ or $t$, so the threshold alone does not tell whether a specified small triple is covered.
- For $k=3$ the existence theorem leaves at most finitely many triples $(n,v,t)$ outside its guarantee. It does not identify them.
- Theorem 2 estimates the logarithm of the count. It gives no relative error tending to zero for the count itself.

## Reviews

A fresh Codex examiner read an earlier draft of the whole paper and found one local gap, which was repaired and reread. A second fresh examiner tried to break the two hardest sections, on the local constructions and on counting with arbitrarily many points, and found no obstruction. A third checked the claims in the opening sections, this README and the release records. All are AI reviews. [audit/README.md](audit/README.md) gives the coverage and what no review has covered.

## Paper

The paper is [`paper/main.pdf`](paper/main.pdf), built from [`paper/main.tex`](paper/main.tex) with `make paper`. [VERIFICATION.md](VERIFICATION.md) gives the build and the recorded hash.

## Citation

Jeffery Kline, *The generalized Hall–Paige conjecture and Bhaskar Rao designs over large finite groups*, version 1.0.0, 2026, [doi:10.5281/zenodo.25769144](https://doi.org/10.5281/zenodo.25769144). All versions: [doi:10.5281/zenodo.25769143](https://doi.org/10.5281/zenodo.25769143). See the [citation metadata](CITATION.cff) and [correction policy](CORRECTIONS.md).

## License

GPL-3.0-only; see [LICENSE](LICENSE).
