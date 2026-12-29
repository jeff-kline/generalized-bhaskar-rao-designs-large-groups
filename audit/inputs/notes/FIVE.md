# Five points, multiplicity one

Codex first derivation, 29 December 2026. This is a specialization of the earlier proposal (internal note, link removed). It takes [Müyesser–Pokrovskiy, Theorem 1.1](https://doi.org/10.1007/s00222-025-01328-x) as an input, without certifying its proof. See the earlier dependency audit (internal note, link removed). No priority assertion.

**Claim under that input.** Fix $0<\delta<1$. For every sufficiently large finite group of order n divisible by three, every prescription of at most $n^{1-\delta}$ signed triples on five named points, with no repeated quotient at any pair, extends to a multiplicity-one design. No group restriction beyond order is needed. Necessity of $3\mid n$ follows by counting $10n/3$ blocks.

**Sizes.** Use n/3 blocks on each of the ten supports. In fact these counts are forced. Each point occurs in $2n$ blocks by counting incident pairs. A given pair occurs in n, so the number avoiding both its points is $10n/3-4n+n=n/3$. Subtract the prescribed blocks on each support S from n/3 to obtain its remaining size. On every pair the three requested sizes sum to the number of labels left.

**Sums.** For $A=G/G'$ and $\sigma=\sum_{x\in G}\pi(x)$, the full vector of pair sums is constant $\sigma$. Its class under the gradient quotient in [the compatibility calculation](README.md) is $10\sigma=0$ in $A/2A$. Subtracting prescribed gradients preserves decomposability. Fix a decomposition of the remaining sums as one gradient on each triangle. This step is automatic for perfect groups.

**Random lists.** Independently for each pair and each group element, assign that label to one of the three triangles on that pair uniformly. The three lists for each particular triangle are independent Bernoulli samples at density 1/3. Across triangles independence is unnecessary. Apply the simultaneous edit conclusion of the cited theorem by a union bound over ten triangles. With high probability all sizes are within $O(\sqrt n\log n)$ of n/3.

For every pair, ordered pair of distinct incident triangles B,C and nonidentity g, initially there are linearly many disjoint pairs $(x,gx)$ assigned respectively to B and C. Indeed alternate along the cycles of left multiplication to take at least $n/3$ disjoint pairs, each succeeding independently with probability 1/9. A Chernoff bound and union bound over at most $60n$ choices suffice.

Delete prescribed labels from whichever list received them, then move labels between lists at the same pair to meet the requested sizes. Fix a reference triangle C at this pair. For each of the other two B, to increase its image sum by a nonzero amount choose g projecting to that amount and exchange one of the surviving pairs $(x,gx)$ between B and C. Only $O(n^{1-\delta}+\sqrt n\log n)$ edits have been made, so one survives. Conservation forces the final sum on C. The total edit count is within the theorem's allowance at fixed density.

**Assembly.** On $i<j<k$ apply the theorem to the lists on ij, jk, ik respectively. It matches x,y to xy. Potentials $(xy,y,1)$ give exactly these three quotients in that order, even in nonabelian groups. Restore prescribed blocks. The partition at every pair ensures exact coverage and simplicity. This argument does not permit linear-size prescriptions from the cited edit budget alone.
