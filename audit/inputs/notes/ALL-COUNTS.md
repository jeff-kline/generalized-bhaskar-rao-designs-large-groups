# The counting formula with no restriction on the number of points

Private proof under review, 29 December 2026. Symbols as in [GROWING](GROWING.md), in particular $a=Fnt/h$, $P=Dn^{k-2}$, $m=nt$ and $N=FPn/h$.

**Theorem.** Fix $k\ge3$. Uniformly as $n\to\infty$, over all finite groups of order n, all $v>k$ and all admissible $0<t<P$, the number of simple solutions satisfies
$$
 \log Z=Fn\log\binom Pt-(h-1)N H_2(t/P)+o\!\left(Fn\min(t,P-t)\right).
$$
The objects counted have named points and group elements and unordered normalized signed blocks. The endpoint counts are one. This statement only takes n to infinity.

The new ingredient is to reserve **whole pairs** when v is large. This makes the fraction set aside small compared with $1/\log v$ even if v grows arbitrarily fast compared with n.

## 1. Reductions

Work at $1\le t\le P/2$. The argument of [GROWING §1](GROWING.md) works for every v and $t>(\log(nv))^{10}$ by replacing L there with $\log(nv)$ and using [GLOBAL](GLOBAL.md) in the sampling range. In detail, every residual count is within $\epsilon r/2$ of its target mean $r=t(1-s/a)$, simultaneously, with failure probability at most $2Fn\exp(-\Omega_\epsilon(L^4))$. At a tag the banned degree is at most t and its sum with residual demand equals t. The ban through any pair is at most $nt\le\epsilon nP/8$ in the sampling range. Thus GLOBAL applies **without** a union bound over local support bans. Here $\epsilon$ can be taken below its tolerance at slack $1/4$. The compatibility conditions hold by subtraction. For $v=k+1$ the integral support count requirement follows by subtracting the sample support counts. The sample loss is $O_k(a/L^2)$ by $\log P=O_k(L)$. The dense argument there is already uniform in v, using FIXED for $v=k+1$.

For $v\le n$ use GROWING directly for all t. It remains to consider
$$
 v>n,\qquad 1\le t\le (\log(nv))^{10}\le(2\log v)^{10}.
$$
In what follows v tends to infinity at least as fast as n. Thus $t/P=o(1)$, $m=nt\le v^{1+o(1)}$ and $\log(a P t^{h-1})=O_k(\log v)$. The sparse target and the upper bound of GROWING §2 apply unchanged. We need the lower bound
$$
 \log Z\ \ge\ a\left(\log(Pt^{h-1})-(h-1)\right)-Fn\log(t!)-o(a).
$$

## 2. The reserved graph

Put $\ell=\lceil(\log v)^3\rceil$, fix $\tau=1/(8k)$, and split the points into $\ell$ equal petals of size $s=\lfloor v/(\ell+\tau)\rfloor$ and a core C of size $c=v-\ell s=(\tau+o(1))s$. The reserved graph H contains all pairs except those joining different petals. Its edges are the pairs in the core, in each petal and between each petal and the core. The complementary graph J is complete multipartite on the petals, with isolated core. We have $|E(H)|=O_k(F/\ell)$.

We first prove an exact completion fact on H. For sufficiently small constant $\xi>0$, suppose each of its pairs requests at most t copies of any label, and is missing at most $\xi nt$ occurrences from t copies of all labels. Assume the two integer divisibilities and the image condition of [LATTICE](LATTICE.md), setting all entries outside H to zero. Then these demands have a simple realization using supports inside H. This uses the displayed sparse range, including t larger than any given power of n when v is extremely large.

### 2a. Generators for the quotient

Choose a family of k-sets inside H with bounded incidence at every pair as follows. Include the four-set generators of LATTICE §1 separately within the core and within each petal. In the unsigned quotient this gives, on core pairs, $E_{cd}=B_0+u_c+u_d$ and, on a petal i, $E_{xy}=B_i+w_x+w_y$. Here indices c,d also denote core vertices, and w is private to the petal. All potentials are killed by $k-1$ and bases by h. Only the four-set generators are needed for these conclusions.

For each core vertex c and each edge ab of the squared cycle in the petal, choose a further petal point x and $k-2$ more petal points. Adjoin those $k-2$ points to the four choices of one of $c,x$ and one of $a,b$. Subtracting gives $E_{ca}-E_{cb}=w_a-w_b$. By connectivity $E_{ca}=B_i+w_c+w_a$ for a private copy $w_c$. Exchanging c and x in a single k-set gives $(k-1)(w_c-w_x)=0$.

For each petal choose a connected nonbipartite spanning graph of bounded degree on C, with these graphs pairwise edge-disjoint. For example successively take Hamilton cycles, using minimum degree at least $c/2$ in the unused graph. If the cycle is even add an unused chord joining two vertices of the same parity on it. Fewer than $3\ell=o(c)$ neighbors at any vertex have been used. For each edge cd of that graph include one k-set on those two core points and $k-2$ petal points. Its relation gives
$$
 B_0+u_c+u_d= B_i+w_c+w_d.
$$
Indeed if every pair had the right-hand expression in the petal coordinates, the whole sum would be $hB_i+(k-1)\sum w=0$. Hence $w_c-u_c$ is constant, say $z_i$, along every even-length walk and therefore on all core points. We have $2z_i=B_0-B_i$ and $(k-1)z_i=0$. Replacing $w_x$ on petal points by $w_x-z_i$ now puts every edge in the same form with base $B_0$. This proves the integer span statement by the two divisibilities.

For gradients, the core and each isolated petal already each have one common class of outgoing coordinates for any given image, killed by 2 and by $k-1$. The comparison exchanging c and x at a identifies the cross-pair class with the petal class, up to orientation. For odd k an outgoing potential at c on the set with two core points identifies the core class with the petal class, since $k-2$ is odd. For even k both were already zero. This proves the gradient span statement.

The auxiliary choices can be made with bounded incidence. For each petal independently there are $O_k(s^2)$ patterns, each vertex fixed in $O_k(s)$ of them. Among fixed pairs that appear together in an included support, only ca, cb and cd occur in the two new types, with bounded multiplicity. For new points selected from the petal prohibit a point already chosen as an auxiliary $B s$ times and a pair involving a new point already used $B'$ times with at least one auxiliary. As in [GLOBAL §2](GLOBAL.md), the cost in probability is $O_k(1/B+(B+1)/B')$ for uniformly sampled distinct auxiliaries. Choose B large and then $B'$ large. Fixed pairs ab never appear together in that four-set pattern. Across petals only core-core pairs could accumulate, and the only new supports with two core points use the disjoint spanning graphs. Thus incidence remains bounded over all of H.

### 2b. Positive support counts

Set $K=k+2$, $J_0=\binom{K-2}{k-2}$, $m_0=C_0\max(1,t/d)$, where $C_0$ is a sufficiently large constant. We use the rounding of GLOBAL §2 but need a fractional collection of K-sites of pair load $m_0$ inside H. Take uniform weights on sites internal to C giving this load on its pairs. In each petal use uniform weights on sites with one core point and $K-1$ petal points giving cross pairs the prescribed load. The induced load on any internal petal pair is
$$
 m_0\,c(K-2)/(s-1)<m_0/2
$$
for v large. Supply the remainder by uniform sites entirely within that petal. All pair loads are now exact. A fixed k-support sees mass $O_k(m_0/s^{k-2})=o(1)$, since $c\asymp_k s$ and $t\le(2\log v)^{10}$. This estimate uses that no site meets two petals and a site meeting a petal has at most one core point.

Round as in [ROBUST §6](ROBUST.md) with error at most $\Delta=\binom K2+\binom Kk$ per pair and per k-subset. Include all k-sets on all resulting sites along with the bounded generators above. The multiplicity of any support in sites is bounded, and the number of distinct supports through each edge is comparable to $m_0$. Perform the residue, seed and isolated-pair corrections of GLOBAL §4, with r=t and target totals between $(1-\xi)nt$ and nt. Each edge lies in a site. The residue and seed load estimates use only the bounded multiplicities, generator degree and the number of sites through that pair. In particular each positive mean is comparable to $t/m_0$ and at most $3d/5$ by taking $C_0$ sufficiently large: the upper bound on any site multiplicity is now $\Delta+1$. This gives the required quotas and the same family carries every gradient allowed by the tests.

### 2c. Realization

If $t>(\log n)^{10}/2$ the positive means all tend to infinity with n, since $t/m_0=\min(t,d)/C_0$. Apply proportional rounding, swaps and the local list lemma of ROBUST §§1–2 with no bans. The argument requires only the quotas and gradient condition, not a complete graph. Otherwise the pair incidence of the family is bounded and the quotas are a positive fraction of m. Use the deterministic bounded-incidence partition and independent greedy construction of GLOBAL §6 with t clones and the indicated deletions. Again every hypothesis is local to these supports or follows from the two span conclusions. Take $\xi$ sufficiently small after the constants of the construction have been fixed. This proves the exact completion fact.

## 3. Random greedy in the complement

Work on the clones at the pairs of J, using k-sets meeting k different petals. Each clone has the same degree
$$
 D'=\binom{\ell-2}{k-2}s^{k-2}d t^{h-1}
 =(1+O_k(1/\ell))Pt^{h-1}.
$$
The codegree of two distinct clones is at most $O_k(D'/(mv))$. Indeed at the same pair it is zero. Otherwise at least one extra point is required, at cost $O_k(1/v)$, and the second clone is uniform on its pair given the first one. Give each lift weight $W/D'$ where $W=mv$. The degree is W and weighted codegrees are bounded.

Write $M=m|E(J)|/h$. This need not be integral. Choose uniformly from available lifts, deleting its vertices and all lifts of its projection each step. Put $u=1-i/M$ and stop at $i_*=\lfloor(1-v^{-\alpha})M\rfloor$ for a sufficiently small fixed $\alpha>0$ depending only on k. We claim with probability tending to one

1. every still-active clone has weighted degree $Wu^{h-1}+O(Wv^{-1/4})$ at every step through the stop,
2. each petal point has at most $2Wv^{-\alpha}$ surviving clones incident with it at the end.

Here are the error estimates. Track degrees, freezing errors immediately before removal, and track the number of surviving clones incident with a given point x against $M_x u$, where $M_x=m(\ell-1)s\le W$. Stop also when an error exceeds $Wv^{-1/4}$. Put $B=M-i$, $d_i=Wu^{h-1}$ and take $\alpha(h-1)<1/8$. Up to the stopping time the total weight is $B(d_i+O(\Delta_d))$, with $\Delta_d$ the maximum degree error. Removal probabilities for one vertex are $B^{-1}(1+O(\Delta_d/d_i))$ and joint probabilities $O_k(1/(Bd_i))$. As in GROWING §4, for the **first** losses due to vertex deletions the degree error drift is at most $C_k(1+\Delta_d)/B$. The point-count error drift is at most
$$
 C_k(\Delta_p+u^{2-h}\Delta_d)/B
$$
with $\Delta_p$ the maximum point error, by summing the individual probabilities over incident clones. In the last bound use $M_x u\le Wu$ and absorb the relative error times $\Delta_p$ into its own term. The per-step losses are bounded by the weighted codegrees times h, or by $k-1$ for a point. The extra projection deletion costs a surviving clone at most $t^{h-1}W/D'$ when another copy of its tag is chosen, thus $O_k(Wt/P)$ cumulatively, which is at most $Wv^{-1+o(1)}$. It never affects point counts.

The conditional variance sums of centered first error increments are $O_k(W\log v)$ by the same bounded-loss estimate as GROWING §4. The frozen degree target drop is bounded by $O_k(W/B)$ and its squared sum also fits this estimate, since $M\asymp_k Wv$ and $\alpha<1$. The bounded-increment exponential estimate gives all cumulative martingale errors at most $W v^{-2/5}$ with high probability: the exponent is at least of order $Wv^{-4/5}/\log v$, and W is at least v. There are only polynomially many variables and times since $n<v$.

Iteration of the separate degree inequality costs at most $\exp(C_k\sum 1/B)=O_k(v^{C_k\alpha})$. Thus the degree error is at most $O_k(Wv^{-2/5+C_k\alpha})$. Insert this bound in the point inequality, using $u^{2-h}\le v^{(h-2)\alpha}$, and iterate again. With an increased constant the bound for both is $O_k(W v^{-2/5+C'_k\alpha}\log v)$. Choose $\alpha$ so that $C'_k\alpha<1/10$, in addition to the earlier restriction. These estimates hold through the first crossing, which is therefore impossible on the high-probability event. The assertions follow.

## 4. Closing all remaining interpetal pairs

Each leftover clone belongs to a pair xy joining two petals. Add a block containing only x,y and $k-2$ core points with the required quotient at xy. This uses just that one interpetal pair. Choose the core points and signing so every other pair loses at most $\xi m$ clones in all and no tag is overused.

To verify feasibility, target the leftovers successively. The total number of steps is $O_k(mv^{2-\alpha})$, and a petal point is used at most $2mv^{1-\alpha}$ times. Avoid core points already used $mv^{1-\alpha/2}$ times. The excluded fraction in C is $O_k(v^{-\alpha/2}\ell)=o(1)$. Forbid every reserved pair already used at least $\xi m/2$ times. At any chosen endpoint the number of such neighbors is $O_k(v^{1-\alpha/2}/\xi)=o(c)$, by the point bounds, including the bound on previously selected core vertices. Thus a uniform choice of distinct core points passes these tests with probability $1-o(1)$. The overshoot by one still leaves every pair load at most $\xi m$ since $m\ge n$ grows.

Conditional on the support, choose a uniform signing with the prescribed quotient. Each other label is uniform, so avoiding saturated tags on reserved pairs costs at most $h\xi$. Over the joint uniform draw of core set and signing, before rejection, the probability of repeating an earlier block at this interpetal tag is at most at most $t/(\binom c{k-2}d)=o(1)$. Earlier greedy projections had no core points. Thus a suitable block exists, and one unused clone can be assigned at every further pair. Every remaining demand now lies on H and meets the hypotheses of §2 by subtracting actual signed blocks. Complete there and lift the completion to the remaining clones. The three stages cannot repeat a projection across stages by their supports.

## 5. Counting good prefixes

Every good prefix extends. At time i along it the number of available lifts is
$$
 B D' u^{h-1}(1+o(1))= M D' u^h(1+o(1))
$$
uniformly by §3. Since $M=a(1-O_k(1/\ell))$ and $i_*/M=1-v^{-\alpha}+O(1/M)$, both relative losses are $o(1/\log v)$. The prefix log probability is
$$
 -i_*\log D'-\sum_{i<i_*}\log(M(1-i/M)^h)+o(a)
 =-a\log(Pt^{h-1})-a\log a+ha+o(a)
$$
by the same integral comparison as GROWING §6. Good prefixes have total probability tending to one. Each completed lifted solution gives at most $a!$ ordered prefixes and each simple solution has exactly $(t!)^{Fn}$ lifts, including the reserved pairs. Stirling gives the required lower bound. This establishes the uniform count.

