# Counting when the point set grows with the group

Private argument, 29 December 2026. All logarithms are natural. Assume [LATTICE](LATTICE.md) and the reserve and elementary weighting calculations of [SPARSE](SPARSE.md). Notation follows [FIXED](FIXED.md), so $N=\binom vk nd$, $P=Dd$ and $F=\binom v2$.

**Claim.** Fix $k\ge3$. Uniformly as $n\to\infty$, over all G of order n, $k<v\le\exp((\log n)^2)$ and admissible $0<t<P$, the number of simple solutions satisfies
$$
 \log Z=Fn\log\binom Pt-(h-1)N H_2(t/P)+o\big(Fn\min(t,P-t)\big).
$$
The count is on named points and group elements, with unordered normalized blocks. The endpoint counts are one. This includes every fixed polynomial growth rate in n. The point bound in this proof comes from the counting error and the probability estimates. Existence in the large-group regime is uniform for all v.

By complementation take $t\le P/2$. We may assume $v\ge k+2$ by FIXED. Put $L=\log n$, $m=nt$, $a=Fm/h=Nt/P$. We count to error $o(a)$ in the logarithm.

## 1. Larger t

Suppose $t>L^{10}$. By uniform Stirling estimates the desired answer is $N H_2(t/P)+o(a)$, with error $O(Fn\log(t+1))$ in this reduction. The upper bound follows by counting all a-subsets.

For $t\le\epsilon P/8$ where $\epsilon$ is the small constant of LATTICE, sample a uniform set of $s=\lfloor(1-L^{-3})a\rfloor$ blocks. The residual mean per pair-label is $r=t(1-s/a)$. With probability tending to one every residual count differs from r by at most $\epsilon r/2$, by hypergeometric concentration with exponent $\Omega_\epsilon(t/L^6)$ and $\log(Fn)=O(L^2)$. At a fixed support and pair-label, the mean number of sampled blocks is at most $\epsilon d/8$. The chance of exceeding $\epsilon d$ is $\exp(-\Omega_\epsilon(d))$, and the log number of tests is $O_k(L^2)$. The residual integer and image tests hold by subtraction. Apply LATTICE with the sample banned. Almost every sample extends, and every solution has at most $\binom as$ preimages. Thus
$$
 \log Z\ge \log\binom Ns-\log\binom as+o(1)=NH_2(t/P)+o(a)
$$
by Stirling, since $\log P=O_k(L^2)$ and $(a-s)/a=O(L^{-3})$.

If $t>\epsilon P/8$, put $x=t/D$. Choose integral counts $a_S=nx+O_k(1)$ simultaneously on **all** supports. To justify this take the integer representation on the bounded family of LATTICE §1, extending it by zero, and retain its residues modulo $b=k(k-1)$. On every support start at its residue plus a suitable multiple of b within b of $nx$. Pair errors could now be of order D. To avoid that, round the real coefficients in their respective residue classes while keeping pair loads within $bh$ of nt. Subtract the residues and divide by b, then use the floating-variable argument of [ROBUST §6](ROBUST.md) with the h pair constraints per column and starting values $(nx-\text{residue})/b$. All discrepancies are still multiples of b. Correct using the isolated pair vectors in the bounded pieces. Only $O_k(1)$ changes affect each support.

Distribute each pair's t copies of every label cyclically in lengths $a_S$, correcting gradient sums by consecutive swaps. All entries are $x+O_k(1)$ since each list participates at most twice. On each support the conditional-mean inverse in FIXED yields fractional weights $x/d+O_k(1/d)$, bounded away from zero and one, realizing the lists. The entropy lower estimate of DM Theorem 3 summed on all supports gives $NH_2(t/P)-o(a)$. All errors are uniform per support, so summation does not restrict v here.

## 2. The sparse target and reserves

Let $1\le t\le L^{10}$. Write $D_*=d t^{h-1}$. The target becomes
$$
 a\big(\log(DD_*)-(h-1)\big)-Fn\log(t!)+o(a)
$$
by expanding the binomial and entropy terms, since $t/P=o(1)$. The upper bound is the clone exposure of SPARSE §5 with uniform mass $1/(DD_*)$. The mass degree is one, maximum codegree $O(1/m)$ by uniformity at a second pair, and the fraction of exceptional mass averaged over vertices is $O_k(1/m)$, independently of F.

For the lower bound make t clones of each pair-label. Let $\mathcal B$ be the bounded family from LATTICE §1. Only these supports require reserves. At pair e let $q_e$ be the number of incident members, between 1 and a constant. Build the reserves of SPARSE §1 on these supports, avoiding earlier reserved bases at each pair. Write $b_S$ for the size in each part and $B_e=\sum_{S\in\mathcal B:S\supset e}b_S=O_k(nL^{-5})$. The absorber accepts exactly T further clones per incidence, with $T=n/L^{O_k(1)}$ up to rounding, $T=o(nL^{-5})$. These deterministic choices work successively for any finite v.

The stopping fraction and the number of unparked final clones are chosen together. Put
$$
 u_0=T/(3m),\quad R=\lceil n^{0.9}\rceil,\quad
 z_e=\left\lfloor\frac{u_0(m-B_e-q_eT)-R}{1-u_0}\right\rfloor.
$$
Thus $z_e=(1+o(1))T/3$. Divide this integer into nonnegative $z_{eS}$ as evenly as possible over the $q_e$ incidences. Park $T-z_{eS}\ge T/2$ additional clones there. Use the simultaneous swap property of SPARSE §2 with the number of witnesses enlarged to exceed $2q_e$ on each pair. This is a separate existence argument for each e with at most constantly many colors. The active count on e satisfies
$$
 M_e=m-B_e-q_eT+z_e=m(1-O_k(L^{-5})),\qquad
 u_0 M_e=z_e+R+O(1).
$$
Only the designated clones are parked. Initially disallow projections meeting two or more reserved bases on their support, which prevents clashes with the absorber. Through any active clone the omitted fraction of lifts on any incident support is $O_k(L^{-5})$, by pairwise independence and the bounds on all reserves and parked sets.

## 3. Balancing the active host

We need real $p_S=(m/D)(1+O_k(L^{-5}))$ on **all** k-subsets with $\sum_{S\supset e}p_S=M_e$. Start from $m/D$. Distribute the discrepancy at each e equally over all $(k+2)$-sets containing it. Within each such set use the bounded isolated-pair representation from ROBUST §5 divided by b. For any fixed S the absolute correction is at most a constant times
$$
 mL^{-5}\binom{v-k}2/\binom{v-2}{k}=O_k(m L^{-5}/D).
$$
Indeed each $(k+2)$-set has only boundedly many pairs. Write $M=\sum_S p_S=\sum_e M_e/h$. This may be nonintegral.

On each support apply the conditional-mean adjustment of SPARSE §3 with these $p_S,M_e$. The proof uses only h and the uniform relative omission bound when adjusting relative to $p_S/m$, even if this number tends to zero. Each allowed lift gets weight
$$
 (1+O_k(L^{-5}))m/(DD_*).
$$
The combined degree is m and codegrees are $O_k(1)$ since a support containing a fixed pair contributes at most $O(1/D)$ to any codegree. The total weight on S is $mp_S$.

## 4. Greedy concentration on many pairs

Run weighted greedy as in SPARSE, removing all h vertices and all further lifts of the chosen projection at each step. Stop at $i_*=\lfloor(1-u_0)M\rfloor$. For time i put $B=M-i$, $u=B/M$, $d_i=m u^{h-1}$. Track the following variables against their targets.

| Variable | Target |
| --- | --- |
| weighted degree of every active clone, with error frozen just before removal | $d_i$ |
| surviving clone count on each pair e | $M_e u$ |
| surviving weight on each $S\in\mathcal B$, multiplied by $D/m$ | $D p_S u^h$ |

All targets start at the actual values. Stop early if the maximum absolute error $\Delta$ exceeds $n^{0.84}$. Until this stop, $B\ge u_0M$, $d_i=n^{1+o(1)}$, and $d_i/B=O_k(1)$. All constants are independent of v. The current total weight is $B(d_i+O(\Delta))$.

For clarity split each loss into the effect of vertex removals and the extra projection deletion. Conditional on the history the removal probability for any active vertex is $B^{-1}(1+O(\Delta/d_i))$ and for two is $O(1/(B d_i))$. For a tracked weighted degree the same first-loss calculation as SPARSE §4 gives error drift $O_k((1+\Delta)/B)$, with loss and target drop set to zero if the vertex itself is removed. For a pair the expected loss is its actual count times $B^{-1}(1+O(\Delta/d_i))$, as at most one clone is removed there. For a scaled support total Y the expected first loss is $hY/B+O_k(Y(1+\Delta)/(Bd_i))$ by the same two-hit bound. Comparing these to the targets, all first error drifts are bounded by
$$
 O_k((1+\Delta)/B)
$$
for the degrees and scaled support weights, since $D p_S u^h=O_k(d_i)$ and the one-step Taylor remainder is $O_k(d_i/B^2)$. For the **pair counts** this estimate would lose a factor $u^{2-h}$, so keep their drift separate. It is bounded by
$$
 O_k((\Delta+u^{2-h}\Delta_{\rm deg})/B)
$$
where $\Delta_{\rm deg}$ is the maximum degree error. Degree estimates below use only the degree errors, so this extra polylogarithmic factor appears only in an inhomogeneous term.

All these first losses are nonnegative and uniformly bounded. For a degree use the combined codegree bound, for a scaled support weight use the initial degree in that support times $hD/m=O_k(D/m)$, and for a pair use 1. At a surviving vertex the extra projection loss is $O_k(m/(Dd))$ each time another copy of the same tagged label is selected, at most t times, giving $O_k(t^2)$ in all. At a scaled support weight the extra loss is $O_k(t/d)$ per selection **on that support**, of which there are at most m by any one pair. The cumulative extra cost is again $O_k(t^2)$. Pair counts incur none.

The time horizon can be much larger than m. For each tracked variable the first-loss conditional second moments sum to at most $O_k(m\sum_{i<i_*}1/B)=O_k(m\log(2/u_0))$ using boundedness and the conditional means above, with all increments stopped. This also bounds the variance sum up to constants for centered first error increments. In the degree case include the random target drop at survival, of size $O_k(d_i/B)$ whose squared sum fits the same estimate. By the bounded-increment martingale inequality of Freedman each cumulative centered sum has maximum absolute value at most $n^{0.68}$ except with probability $\exp(-n^{0.36-o(1)})$ up to constants. Equivalently this follows by multiplying the conditional moment bounds $\mathbb E[\exp(\lambda X)\mid\text{past}]\le\exp(C\lambda^2\mathbb E[X^2\mid\text{past}])$ for bounded centered X and sufficiently small $\lambda$, and optimizing in either sign. The log number of variables and times is $O_k(L^2)$, so all estimates hold together with high probability.

The degree error satisfies the drift inequality with $\Delta_{\rm deg}$ alone in place of $\Delta$, exactly as in SPARSE. Iteration therefore gives $n^{0.68+o(1)}$ since $\sum 1/B=O_k(\log L)$. The same bound for scaled support weights follows using only those errors and degree errors. Finally the extra pair-count drift involving $\Delta_{\rm deg}$ accumulates to at most $n^{0.68+o(1)}$, since $u_0^{-1}$ is polylogarithmic. Another iteration gives that bound for pair errors too. These estimates apply through a first crossing, ruling it out.

## 5. Exact finish

After the prefix the surviving count on e is $z_e+R+O(n^{0.68+o(1)})$. The projected surplus over $z_e$ satisfies both integer tests of LATTICE. Indeed start with the full uniform totals, subtract the selected prefix and subtract $b_S+T$ copies of every support in $\mathcal B$, which accounts for all reserved, parked and still required clones. Consequently LATTICE §1 represents the surplus by positive quotas on $\mathcal B$ of size $O_k(R)$ each.

Each scaled support weight being tracked is $n^{1-o(1)}$ at this time. A subsequent selection can reduce it by at most $O_k(1)$, and affects it only if the selected support shares at least one pair. At most $O_k(R)$ selections can do so, by the bounded number of members of $\mathcal B$ through a pair. Complete the quotas greedily in any order. This leaves exactly $z_e$ active clones on e. Split them according to $z_{eS}$, giving T with the parked clones on every incidence.

By subtraction of all selected columns and reserve gradients, the remaining image vector passes the gradient test. By LATTICE §1 it decomposes on $\mathcal B$. Implement this decomposition with the parked swaps independently at every pair as in SPARSE §2. Each absorber completes its lists. No greedy projection can collide with an absorber column because the latter has at least two reserved positions. This finishes every good prefix.

## 6. Entropy of the lower bound

Each good ordered lifted prefix has log probability
$$
 -i_*\log(DD_*)-\sum_{0\le i<i_*}\log(M(1-i/M)^h)+o(a)
 =-a\log(DD_*)-a\log a+ha+o(a).
$$
For the first equality divide the weight of the selected lift by the current total weight, using the uniform estimates in §§3–4. For the second, $M=a(1-O_k(L^{-5}))$, $i_*=a(1-O_k(L^{-5}))$, and $\log(a DD_*)=O_k(L^2)$. The omitted tail of the sum of $\log(1-i/M)$ is negligible at this scale, by integral comparison or Stirling, also for nonintegral M. Good prefixes have total probability $1-o(1)$. Assign each prefix one lifted completion, with at most $a!$ prefixes per lifted solution. Divide also by $(t!)^{Fn}$ for the lifts, and use Stirling to obtain the target of §2.

