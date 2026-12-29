# Second reading of the local matching and interpetal counting arguments

**Finding.** I found no mathematical obstruction in the two sections examined, subject to the interfaces specified below. The error estimates for the interpetal construction remain sufficient when $v$ grows arbitrarily rapidly relative to $n$. The two points most sensitive to the order of the choices are the simultaneous supply of reserved vertices and the use of probabilities of individual greedy histories.

## Scope and notation

The references L and C give line numbers in *local.tex* and *core.tex* at commit **9c039d9514a6b75ad1aae650f99dd0bdaf43b89a**. References to DM are to *Difference matrices of every index over large finite groups*, version 1.1.0. I checked its relevant constructions in *main.tex* 61–213, *indices.tex* 13–16 and *trade.tex* 4–46. I use the statement of DM Theorem 2 (*results.tex* 44–50) for low demands. I take as given the complete-graph generator lemma invoked at C12 and the ambient divisibility and image tests invoked at C8. I check the uses of rounding, quotas and list splitting on the particular graph in C by direct arguments below. The remaining sections of the design paper, including the general counting upper bound, are outside this reading.

Throughout, $k\ge3$ is fixed, $h=\binom{k}{2}$, $n=|G|$, $d=n^{k-2}$, $t$ is the number of clones per label, $m=nt$ and $\pi$ maps $G$ to its abelianization $A$. A tag specifies a pair and a group label. On a $k$-point support a column has entries $g_i g_j^{-1}$ for $i<j$, determined by row potentials modulo common right translation. A lift chooses a clone at each entry. Its projection forgets those choices. A gradient has coordinates $a_i-a_j$ in $A$.

## Depleted labels and rounding

**L2–9, L13–25.** The two-edge forest calculation gives independent uniform entries in any two parts, also after independent uniform choices of clones. Let $Q$ average over full columns through a retained tag or clone and let $I$ mask unavailable columns. For an equal-total vector $z$ extended by zero put $Rz(C)=\sum_{i\in C}z_i-(h-1)\bar z$, with $\bar z$ the common full-part mean. With the full denominator, $QRz=z$. Each retained column contributes the same amount to every part total, so $QIR$ preserves this space even for unequal retained sizes. If at most a fraction $\theta$ is lost at each retained vertex, its distance from the identity is at most $2h\theta$ in the maximum norm. The geometric series gives $\|IR(QIR)^{-1}\|\le2h/(1-2h\theta)$ for $2h\theta<1$.

Let the demand in each part have total $n\mu$, maximum $\min(2\mu,3d/4)$ or less and total absolute deviation from $\mu$ at most $\xi_k n\mu$. Assume the image sums form a gradient and at most $\xi_k d$ columns are banned per tag. Write $\epsilon,\delta$ for the constants of DM Theorem 2. In the low-demand range, $2\mu\le\epsilon d/4$. Taking $\xi_k\le\min(\delta/2,\epsilon/4)$ and $M_k$ large gives $\xi_k\mu+1\le\delta\lfloor\mu\rfloor$, with room for the bans. In the other range, $\alpha=\epsilon/8<\mu/d\le3/4$. With threshold $\tau d$, at most $\xi_k n/\tau$ labels per part are marked. At most $h\xi_k nd/\tau$ columns are needed to fill them. The union bound through a prescribed marked label, before checking repeats, costs at most
$$
\xi_k+h\xi_k/\tau+h^2\xi_k/\tau^2.
$$
This is below $1/8$ for the indicated order of choices. Repeats cost at most $3/4$. An ordinary label receives at most $\tau d+1<\mu-\tau d$ copies. Every chosen column contains a marked label, so removing those labels eliminates all earlier choices.

The residual divided by $d$ and the conditional means of the constant $\mu/d$ on retained columns have equal part totals separately. Their difference has norm at most $2\tau+1/d+\zeta$, where $\zeta=\xi_k+h\xi_k/\tau$. Choose $\tau$ and then $\xi_k$ so that the inverse multiplies this bound to at most $\alpha/2$ for large $n$. This gives the stated slack at both ends of the probability interval.

**L27–31, DM *trade.tex* 4–46.** For $R=3\sqrt{d\log d}$ the Hoeffding failure probability at one tag is at most $2d^{-18}$, and $hn\le hd$. A uniform column is lost with probability at most $1/16+\zeta$ by conditioning on one part. Rowwise left multiplication acts bijectively on columns and a nonzero gradient change has no fixed column. Thus a two-column proposal loses at most $1/4$. In a rectangle each corner is uniform through its designated live entry, giving loss at most $4\zeta$. Fixing a third row distinguishes the four columns even if some designated labels coincide. The signed change in the designated part is
$$
([xt]-[x])-([zt]-[z]).
$$
All other parts cancel.

For $\alpha_0=d^{-1/32}$ the initial success probability averaged over the sampled bits is at least $3\alpha_0^4/4$. Each influence bound is at most $4/d$ and their sum is at most four, so their squares sum to at most $16/d$. Bounded differences therefore gives failure at most $\exp(-\Omega(d^{3/4}))$ for the lower bound $\alpha_0^4/2$, uniformly over $O_k(nd+n^3)$ prescriptions. This event holds for the original bits. Subsequent proposals can use it by excluding every previously edited column.

The total and gradient steps change at most $nR+2$ columns. The cost of avoiding prior edits and labels already charged $d^{3/4}$ times is $O_k(d^{-1/4}\sqrt{\log d})$. The remaining arrows have live endpoints and their ordered multiplier product lies in $G'$. The commutator calculation in DM *main.tex* 95 supplies $O(\log n)$ extra letters to close the word. Indeed the nonlinear character contribution after $j$ commutators is bounded by $n4^{-j}$, while every linear character contributes one on $G'$. The inverse pairs used for commutators and triangulation have zero net change.

The first arrow list consists of the discrepancy arrows and the added cancelling pairs. The second follows the closed word. One may split this walk and triangulate before using any intermediate vertices as actual entries. Translate each resulting short cycle independently on the left. This preserves its right multipliers. At most $3/16+o(1)$ of translations meet dead or heavily assigned labels, since the total number of positions is $O_k(nR+\log n)$. The fixed discrepancy endpoints at one tag number at most $R+d^{3/4}+2$. The added translated cycles contribute $O(d^{3/4})$ endpoints there. Pair equal multipliers between lists and omit pairs with the same start. Summing the rectangle changes subtracts the zero discrepancy of the second list from the desired discrepancy of the first.

The total number of edits is at most $nd^{0.60}$ eventually. At most $nd^{-0.15}$ tags per part have load at least $d^{3/4}$. At random positions outside the designated part the cost of avoiding them is $O_k(d^{-0.15})$. After a load crosses the threshold, only the current rectangle and subsequent designated entries can increase it. The resulting maximum load $O(d^{3/4})$ makes the cost of reusing an edited column $O(d^{-1/4})$ by uniformity through the designated tag. Both costs are $o(d^{-1/8})$. All these rejection estimates use the original proposal distributions, before conditioning on availability. This verifies the change needed at dead labels.

## Reserves and later inputs

**L34–45, DM *main.tex* 135–175 and *indices.tex* 13–16.** Set $J'=3+6h(2k-1)$, $H'=hJ'$, $q=(\log n)^{-6}$, $T=\lfloor nq^{H'+8}\rfloor$. The available lists and bans are fixed before sampling. Only fresh positions must lie in the available lists. Removing classes with at least a quarter missing and their partners costs at most nine times the initial omitted fraction, including original omissions. The gradient used to pair holes can be chosen with at most $4h$ halves per coordinate and a group representative with at most $4h$ square roots there, by averaging.

In the binary merge the artificial tuple has images $b_3=L_0-b_1-b_2$ for a uniform gradient $L_0$. The unconsumed output has images $d_{\rm pair}-b_3$, where $d_{\rm pair}$ is the pairing gradient. It carries the sum of the two input defects modulo gradients. The last triple has zero total defect. Each actual input entry occurs in its own post-column. Comparisons involving a fresh position are sufficient even when two fixed inputs have the same base label.

The order of conditioning in DM is important here. For three tuples with gradient sum $L_0$ at the image level, the scaffolds have images $C_1,C_2,L_0-C_1-C_2$ for independent uniform gradients $C_1,C_2$. Scaffold columns are uniform before fixing their images. In a padded copy at most one coordinate is active, and the other star coordinates have independent uniform shifts given the increments. After lifting, a column is uniform conditional on at most one actual star entry, or a mixture of such distributions. Thus the local ban bound suffices. For collision tests in one part, distinct copies sharing a padding cycle have an unshared shift at another endpoint in the off-star comparison. On the same short cycle the difference is a signed increment, uniform before fixing the scaffolds, and independent of the translated starting point. This also handles exponent two. Distinct free entries in one part lift independently given images, with an extra factor $1/|G'|$ for actual equality. The actual collision cost is $O_k(1/n)$. With sufficiently small fixed omission and ban fractions the total probability of a valid choice exceeds $1/2$ without compatibility of the available lists.

For each prescription one can extract $\lfloor n/(4(H')^2)\rfloor$ choices disjoint on fresh vertices. Earlier choices cost at most $(H')^2/n$ each by the unconditional marginals. Independent sampling retains each choice with probability at least $q^{H'}$. The lower tail has exponent $\Omega_k(nq^{H'})$, sufficient simultaneously for at most $2n^{3h}$ prescriptions. Each additional excluded vertex spoils at most one of these choices. This is why the extra exclusions may be adaptive.

**L44, DM *main.tex* 179–213.** With $D_c=|G'|$, $\tau=q^3$ and $\kappa=\lceil\tau D_c\rceil$, the number of holes per part is
$$
r=(T-3)(J'-1)+(J'-3)=(T-2)J'-T.
$$
It is even. An intermediate output is counted when created and consumed once later. For $D_c\le2J'/\tau$, distinct new images and exclusion of all earlier hole classes give at most one hole per class. Here $|A|\ge n\tau/(2J')$ makes the additional image collision cost negligible. Otherwise a class with more than $\kappa-J'$ holes already has at least $\tau D_c/2$ holes. Excluding those classes leaves room for the entire next move. In both cases the cost including all starting labels and earlier holes is $O_k(T/\tau)$. Relative to the allowance $nq^{H'}/(40(H')^2)$ this is $O_k(q^5)$.

The paired holes survive the thinning to classes with represented partners. For $D_c\le1/(12\tau)$ all needed partners are distinct and $\kappa=1$, so a path omitting one singleton per class suffices. In the larger range every surviving class has at least $qD_c/2$ sampled vertices and $6\kappa=o(qD_c)$. Singleton spares are available outside the sample. Between distinct partners equal hole counts block at most $2\kappa$ pool pairs. The single-pair case needs its pair only at zero load. Within a self-partnered class the hole count is even and blocks at most $\kappa$ pairs. Supplementing to $\kappa$ positions per distinct partner and $2\kappa$ per self-partner therefore uses a fixed number of pool pairs in each part.

I also checked the selectors behind this step (DM *main.tex* 86–132). Padding assigns at most one original arrow to a copy, so each packet admits the local ban test with fresh shifts. The path omits any one unit. In the slot construction the two Hall failure bounds have geometric ratios $2e^2 2^{-38}$ and $2e^2(3/4)^{38}$, whose series from index one sum to less than one. Spare pairs come from the cycles of $x\mapsto x^{-1}w$ for the chosen group representative $w$ in that part. At most $4h$ points are fixed, leaving at least $(n-4h)/3$ disjoint pairs before exclusions. Spares and terminals are reserved before switch interiors. The total cost $O_k(nq\log n)$ is $o(n)$, within the extra exclusions allowed in those switches. Pair and singleton menus cover disjoint positions in the selected matching.

Dummy disjoint full columns exist since $hT/n=o(1)$. Their resulting holes have common size $r$ and image sums $(r/2)d_{\rm pair}$. Adding them back to the matched remainder proves the required reserve invariants. Each merger column uses at least $h-1$ reserved clones, and the remainder uses only reserved clones. Equal projections would share at least $h-2\ge1$ reserved labels. There is just one reserved clone at each such tag. This also covers a later input whose base label was reserved.

## Greedy estimates and bounded incidence

**L53–81.** Condition on the graph just before the current step, including every previous projection deletion. Start with $hM$ vertices, degrees near $W=O_k(M)$ and bounded weighted codegrees. Write $B=M-i$, $u=B/M$, $d_i=Wu^{h-1}$ after $i$ steps, and let $E_d$ bound the absolute degree errors relative to this target. The following estimates hold before the stopping threshold, where $E_d=o(d_i)$. Summing active degrees and dividing by $h$ gives total weight $B(d_i+O(E_d))$. The single and joint hit estimates at L63 follow, including when $M$ is nonintegral. For a fixed active vertex $x$ sum the hit probabilities of the other $h-1$ vertices in each incident lift. Double hits and simultaneous removal of $x$ cost $O_k(d_x/(Bd_i))=O_k(1/B)$. The first expected loss is consequently
$$
(h-1)d_x/B+O_k((1+E_d)/B).
$$
Freezing the old error when $x$ is removed changes the expected target drop by $O_k(d_i/B^2)$. This fits the drift bound since $d_i/B=(W/M)u^{h-2}=O_k(1)$.

For scaled family weight $Y=Y_0u^h+E_y$ and set count $s_0u+E_s$ assume $Y_0,s_0=O_k(W)$ and bounded scaled degrees. For the family count all $h$ hit positions. While $|E_y|=o(d_i)$ one has $Y=O_k(d_i)$, giving drift $O_k((1+E_d+|E_y|)/B)$. For a set of survivors substitute $s_0u+E_s$ into the single-hit estimate. The term $|E_s|E_d/d_i$ is absorbed into $O(|E_s|)$ and $s_0u/d_i=O_k(u^{2-h})$. Thus the factor $u^{2-h}$ multiplies only the already bounded degree error.

Each first loss is bounded and nonnegative with conditional expectation $O_k(W/B)$. Squaring the bounded target drop on survival also costs $O_k(W/B)$. Center only these first increments, setting them to zero after stopping. The predictable variance is at most $C_k W\sum 1/B$. The exponential-moment bound at L75 applies at each deterministic time. Sum the separate projection losses on each history, once, before iterating the drift. The resulting degree bound is $(1+A)\exp(C_k\sum 1/B)$ with $A$ as in L77. The crossing step is included because its estimates use the state before crossing. Positive total weight rules out failure to move earlier.

**L47–50, L83–104.** Here $t\le(\log n)^{10}$ and each pair belongs to boundedly many supports with quotas $a_S\ge cm$ for a fixed $c>0$. At most $\eta m$ deletions eliminate at most $\eta n$ bases at a pair. Earlier reserves exclude only $o(n)$ further bases by bounded incidence. Parking uses one categorical choice per available label. For fixed $g\ne1$ the cycles of left multiplication yield at least $n/3-0.02n$ disjoint directed pairs in the pool. Their independent successes have mean $\Omega(T^2/n)=n^{1-o(1)}$. A union bound at this pair suffices. Each earlier swap spoils at most two witnesses for a later request, and $\pi(gx)-\pi(x)=\pi(g)$.

Reserve $b_S$ clones per incidence on support $S$ and park $T-z$ more. The active count is $\sum_{S\supset e}p_S=M_e$, with $p_S=a_S-b_S-T+z$ and $z=\lfloor T/3\rfloor$. The target $p_S/M_e$ sums to $p_S$ in each part. The inverse at L9 gives the relative correction in L94, hence bounded codegrees by the full two-clone codegree $dt^{h-1}/m$. Since $p_S\ge cm/2$ eventually, the partition scaling is bounded. In a monitored degree the probabilities for the other parts cancel their scaling factors, leaving expectation $m$. A transposition costs at most two scaled codegrees. Conditional on earlier partitions the failure exponent per monitored quantity is $\Omega(n^{1.36}/m)=n^{0.36-o(1)}$. Only $O_k(m)$ quantities change at one partition. Choosing each successful partition successively avoids any dependence on the total number of pairs.

On one support $\log(p_S/z)=O_k(\log\log n)$ and the minimum target is $n^{1-o(1)}$. Deleting a projection affects a surviving clone only on selection of another clone of its tag, at most $t$ times with cost $O_k(m/d)$ each. The lifetime cost is $O_k(t^2)$. For centered sums at threshold $n^{0.68}$ the variance bound gives exponent $n^{0.36-o(1)}$. Iteration gives $n^{0.68+o(1)}=o(n^{0.84})$. The supports now use disjoint clones, so each may choose a successful history separately. The parked swaps restore the required individual gradients by conservation at each pair. The two-reserved-base exclusion separates the greedy projections from the reserve matching, including at $k=3$.

## The reservoir graph

**C3–24.** For $v>n$ and $1\le t\le(\log(nv))^{10}$ take $\ell=\lceil(\log v)^3\rceil$ petals of size $s=\lfloor v/(\ell+\tau)\rfloor$ with $\tau=1/(8k)$. The core has size $c=v-\ell s=\tau s+O(\ell)$. Reserve the graph $H$ of all pairs except those between different petals, which form $J$. Thus $\ell=o(c)$ and the reserved graph has $O_k(v^2/\ell)$ edges. In the unsigned quotient, alternating the four support relations gives $E_{ax}-E_{ay}=E_{zx}-E_{zy}$. Connectivity gives the private core potentials in a petal, killed by $k-1$ by exchanging $a,z$. Put $r_a=w_a-u_a$. On the selected core graph $r_a+r_b=B_0-B_i$ on each edge. Even walks preserve $r_a$, so connectedness and an odd cycle give a common value $z_i$. Substitution of $w_x-z_i$ at petal points gives the claimed global expression since $2z_i=B_0-B_i$. This argument works in the presence of 2-torsion.

Successive Hamilton cycles are available by the minimum degree bound. For even $c$ an unused same-parity chord exists because only $O(\ell)$ neighbors per vertex have been used. In the gradient quotient the exchange at $x$ identifies the cross class with its petal class up to sign. For odd $k$ the two-core support identifies the two classes since $k-2$ is odd and the classes are killed by two. For even $k$ annihilation by both two and $k-1$ already suffices. For auxiliary choices, a bound $B_1s$ on prior appearances excludes $O_k(s/B_1)$ petal points. A bound $B_2$ on prior pair uses excludes $O_k((B_1+1)s/B_2)$ further neighbors per specified point. Choose $B_1$ large and then $B_2$ large. The fixed co-occurring pairs have bounded multiplicity and the two-core edges are disjoint across petals.

**C26–33.** A site is a $K$-set with $K=k+2$. Put $m_0=L_0\max(1,t/d)$ for a large constant $L_0$. The allowed shortfall per reserved pair is $\xi m$. Giving each core-to-petal pair load $m_0$ by uniform sites with one core point induces the following load at each internal petal pair.
$$
m_0 c\binom{s-2}{K-3}/\binom{s-1}{K-2}
=m_0 c(K-2)/(s-1)=(1/8+o(1))m_0.
$$
Uniform sites internal to the petal supply the balance, and internal core sites supply the core pairs. The fixed-support mass is $O_k(m_0/s^{k-2})=o(1)$ throughout $t\le(2\log v)^{10}$. For clarity, the following direct verification of the quota interface allows two-core generating supports outside all sites.

* Round the site weights tracking individual pair loads and individual $k$-support loads. Each variable occurs in at most $\Delta=\binom{K}{2}+\binom{K}{k}$ such rows. Preserving rows with more than $\Delta$ fractional entries leaves fewer equations than fractional variables. Move in a null direction to a boundary and repeat. Each row changes by at most $\Delta$ after it ceases to be preserved. Each pair thus receives $m_0+O_k(1)$ sites and each support at most $\Delta+1$.
* A site's pair-by-support matrix is square and nonsingular. Index columns by the complementary pairs. For a kernel vector with sum $U$ and incident sums $s_a$, the equations are $U-s_a-s_b+x_{ab}=0$. Summing gives $U=0$, then $s_a=(K-2)s_a$ and $x=0$. Write $\lambda$ for the absolute determinant and $b=\binom{K-2}{k-2}$ for the row sum.
* Use an integer solution on the generators modulo $\lambda$. For generators in sites retain the least nonnegative residue as a preliminary quota. For outside generators choose a preliminary quota in its residue class within $\lambda$ of $m/(bm_0)$. The remaining pair demands are multiples of $\lambda$. Divide those multiples as evenly as possible among the incident sites in units of $\lambda$. Each resulting site pair load is $(m/m_0)(1+O_k(\xi+1/L_0+m_0/m))$ by bounded generator incidence. Inverting the fixed site matrix gives integral quotas near $m/(bm_0)$ with the same order of relative error. Adding the preliminary quotas and using the support multiplicity bound proves the positive-mean estimates in C33 for large $L_0$, small $\xi$ and large $n$. In particular $m_0/m=L_0/(n\min(t,d))$ tends to zero uniformly.

For $t>(\log n)^{10}/2$ split the demands at a pair proportionally to its support quotas, rounding each cell within one while preserving margins by integral bipartite flow. For support mean $\mu$ the maximum is at most $\mu/(1-\xi)+1$ and the total absolute deviation is at most $2\xi n\mu/(1-\xi)+n$. Prescribe gradients using the generator span. Pass the required image corrections along a path through the incident supports, fixing one support at a time by swapping $x$ with $gx$ in the next. The final sum is forced. Both lists have more than half the labels present by the deviation bound. Each list participates at most twice, increasing the maximum by at most two and total deviation by at most four. Since $\mu\to\infty$ uniformly here and $\mu\le3d/5$, the bounds in L15–16 follow for sufficiently small $\xi$. This avoids accumulating an error proportional to the number of incident supports. In the small-$t$ case $m_0=L_0$ eventually and the bounded-incidence argument applies.

## Interpetal histories, closure and count

**C36–46.** Write $F=\binom{v}{2}$, $D=\binom{v-2}{k-2}$, $P=Dd$, $D_*=dt^{h-1}$ and $a=mF/h$. The degree $D'$ at C39 follows by choosing the other petals, their points, a column through the tag and its other clones. It equals $(1+O_k(1/\ell))DD_*$. A further specified point in a compatible petal costs $(k-2)/((\ell-2)s)=O_k(1/v)$. Conditional on the support, the second clone costs $1/m$. Weight $W/D'$ with $W=mv$ gives bounded codegrees.

With $M=m|J|/h$ and $I=\lfloor(1-v^{-\alpha})M\rfloor$, one has $u_i\ge v^{-\alpha}$ and $\sum_{i<I}1/(M-i)\le\alpha\log v$. The threshold $Wv^{-1/4}$ is at most $v^{-1/8}d_i$ if $\alpha(h-1)<1/8$. The lifetime projection cost is at most
$$
(t-1)t^{h-1}W/D'=O_k(Wt/P)\le Wv^{-1+o(1)}.
$$
At threshold $Wv^{-2/5}$ for the centered sums the exponent is $\Omega_k(Wv^{-4/5}/\log v)\ge\Omega_k(v^{1/5}/\log v)$. The variables and times are polynomial in $v$ since $n<v$ and $t\le(2\log v)^{10}$.

Write $C_d,C_s$ for constants in the degree and set iterations. The degree error is $O_k(Wv^{-2/5+C_d\alpha})$. In the set iteration $u^{2-h}\le v^{(h-2)\alpha}$, giving the joint bound
$$
O_k\left(Wv^{-2/5+(C_d+C_s+h-2)\alpha}\log v\right).
$$
Choose $(C_d+C_s+h-2)\alpha<1/10$ as well. This is $o(Wv^{-1/4})$ through the crossing step. At the horizon $u_I\le v^{-\alpha}+1/M$, so every petal point has at most $2Wv^{-\alpha}$ surviving incident clones.

**C48–53.** The $O_k(mv^{2-\alpha})$ remaining interpetal clones can saturate at most $O_k(v^{1-\alpha/2})$ core points at the prescribed cap. The number of forbidden neighbors at any endpoint is $O_k(v^{1-\alpha/2}/\xi)$ by the same point bounds. Both quantities are $o(c)$. A final increment by one fits the $\xi m$ budget. At a permitted pair at most $\xi n$ labels are exhausted. Conditional on the interpetal tag every other label is uniform. Under the joint draw, before any rejection, repetition costs at most $t/(\binom c{k-2}d)=o(1)$. The union bound for core choices, exhaustion and repetition is at most $h\xi+o(1)<1$. Subtraction preserves the tests, and the three types of support are disjoint.

Finally consider a specified good ordered prefix. At each step its conditional probability given the past is
$$
\frac{1+O_k(v^{-1/8})}{M D' u_i^h}.
$$
No conditioning on future success is used. The sum of the logarithmic errors is $O_k(Mv^{-1/8})=o(a)$. Monotone integration, valid for nonintegral $M$, gives
$$
-\sum_{i<I}\log u_i
=M(1-u_I+u_I\log u_I)+O(\log v)
=M+O(Mv^{-\alpha}\log v+\log v).
$$
Since $M/a=1-O_k(1/\ell)$ and $\log(aDD_*)=O_k(\log v)$, replacing $I,M,D'$ in the resulting main terms costs $O_k(a(\ell^{-1}+v^{-\alpha})\log v+\log v)=o(a)$. Thus the log probability of each good ordered prefix is $-a\log(aDD_*)+ha+o(a)$ uniformly. Good prefixes have total probability tending to one and each extends. One completed simple design accounts for at most $(t!)^{nF}a!$ such prefixes by assigning clones and ordering blocks. Stirling's formula yields
$$
\log Z\ \ge\ a\big(\log(DD_*)-(h-1)\big)-nF\log(t!)+o(a).
$$
Here $Z$ counts unordered simple designs with the points and labels fixed. Expanding $\log\binom{P}{t}=t\log P-\log(t!)+O(t^2/P)$ and the binary entropy $H_2(t/P)=(t/P)(\log(P/t)+1)+O((t/P)^2)$ identifies the main term with $nF\log\binom{P}{t}-(h-1)(nFP/h)H_2(t/P)$ up to $O_k(at/P)=o(a)$. All error estimates here use $\log(nv)\le2\log v$ and fixed $k$. None requires an upper bound on $v$ in terms of $n$.
