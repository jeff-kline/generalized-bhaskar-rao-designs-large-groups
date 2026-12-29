# The generalized Hall–Paige conjecture and Bhaskar Rao designs over large finite groups

Jeffery Kline

**Status: draft of version 1.0.0, December 29, 2026, under review.** This repository is private. There is no release and no DOI. An end-to-end reading of the paper, a check of the results it imports and a search of earlier work are in progress. No independent human expert has examined the proofs. The [review record](audit/README.md) lists what has been checked. [Read the paper (PDF)](paper/main.pdf).

Choose blocks of $k$ points from a set of $v$ points, and give each point of a block an element of a finite group $G$. For any two points, look at the quotients of their elements in the blocks they share. We ask that every pair of points see every element of $G$ exactly $t$ times. Such a system is a generalized Bhaskar Rao design. With $v=k=3$ and $t=1$ its existence is the Hall–Paige problem, posed in 1955 and since solved. For blocks of size three on more points, the generalized Hall–Paige conjecture says that elementary counting and parity conditions are enough.

We prove this conjecture for every sufficiently large group. More generally, fix any block size $k\ge3$. For $v>k$ points, two divisibility conditions and one parity condition decide existence, for all but finitely many triples $(|G|,v,t)$. One extra point makes a real difference. On $k$ points alone, no cyclic group of even order has a design with $t=1$. On more than $k$ points, a large cyclic group of order divisible by four has one whenever the divisibility conditions hold. For a fixed group and many points, existence follows from known decomposition theorems; the new difficulty is a group that grows.

If no block may be repeated, the same conditions suffice for all $t$ up to the obvious limit. For large groups we also find the logarithm of the number of these designs, with an error of $o(1)$ per block used or, past the halfway point, per block left out, uniformly in the number of points. The designs are flexible too: for $t=1$, any partial design with at most $\varepsilon_k|G|$ blocks through each pair of points, and no repeated quotient, extends to a full one whenever the conditions hold.

The results are asymptotic. We give no explicit bound on the size of the group, and we do not settle the finitely many remaining cases.

## What is new

This section is provisional until the search of earlier work is complete. Below, $k\ge3$ is fixed, $v>k$ is the number of points and $n=|G|$. The admissibility conditions are the two divisibility conditions and the parity condition of Section 1.

- **Existence (Theorem 1, principal result).** There is a constant $C_k$ such that, whenever at least one of $n$, $v$, $t$ is at least $C_k$, a design exists exactly when $t$ is admissible. Without repeated blocks this holds for every admissible $t$ up to $\binom{v-2}{k-2}n^{k-2}$. For $k=3$ this is the generalized Hall–Paige conjecture for all sufficiently large groups.
- **Counting (Theorem 2).** As $n$ grows, the logarithm of the number of designs without repeated blocks is determined, uniformly in the group, the number of points and the index.
- **Completion (Theorem 3).** For large $n$, a sufficiently small set of prescribed blocks extends to a design that also avoids a prescribed set of forbidden blocks.

Not new: for a fixed group and many points, existence is an application of known decomposition theorems (Section 5). The local tools come from the author's [paper on difference matrices](https://doi.org/10.5281/zenodo.25737881), which treats the case $v=k$.

## Earlier work

To be completed from the search record. The paper builds on [Nelson](https://doi.org/10.1016/j.disc.2018.11.003) for the generalized Hall–Paige conjecture, on the theorem of Lamken, Wilson and Hartmann in the form of [Chee and coauthors](https://arxiv.org/abs/1401.3925), on [Keevash](https://arxiv.org/abs/1802.05900) for large sets of designs, and on [Kline](https://doi.org/10.5281/zenodo.25737881) for difference matrices.

## What the theorems do not say

- The results are asymptotic. No usable bound on the order of $G$ is given, and no particular small group is settled.
- The generalized Hall–Paige conjecture remains unproved here for finitely many triples $(n,v,t)$.
- The counts are logarithmic, not asymptotic counts.

## Reviews

[audit/README.md](audit/README.md) gives the coverage so far and what no review has covered.

## Paper

The paper is [`paper/main.pdf`](paper/main.pdf), built from [`paper/main.tex`](paper/main.tex) with `make paper`. [VERIFICATION.md](VERIFICATION.md) gives the build and the recorded hash.

## License

GPL-3.0-only; see [LICENSE](LICENSE).
