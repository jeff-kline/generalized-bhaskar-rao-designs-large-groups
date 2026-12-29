# Global avoidance and completion

Private research proof · 29 December 2026. This note strengthens [LATTICE](LATTICE.md) and replaces the local ban hypothesis of [ROBUST](ROBUST.md). It uses the same notation and compatibility tests as LATTICE. In particular $P=\binom{v-2}{k-2}n^{k-2}=Dd$ counts the normalized blocks available at each tagged label $(e,x)$ before bans. Write $V[e]$ for the banned blocks through point pair e, regardless of their label.

**Theorem.** Fix $k\ge3$ and $0<\beta<1/2$. For all sufficiently large n, uniformly in $v>k$ and the group G of order n, the following holds for a sufficiently small $\eta>0$ depending only on $k,\beta$. For $1\le r\le P/2$ suppose the compatible nonnegative integer demands y satisfy
$$
 \sum_x |y_e(x)-r|\le\eta nr,\qquad \max_x y_e(x)\le(1+\eta)r
$$
on each pair. Suppose the forbidden blocks V satisfy
$$
 |V[e]|\le\eta nP,\qquad \deg_V(e,x)+y_e(x)\le(1-\beta)P
 \quad\text{whenever }y_e(x)>0.
$$
Then there is a simple realization avoiding V. Compatibility for $v=k+1$ includes integral support sizes, as in LATTICE.

**In particular**, at any admissible $1\le t\le P/2$ one may require a simple partial system U and forbid V, disjoint from U, under just
$$
 |U[e]|\le\epsilon nt,\qquad \deg_U(e,x)\le t,\qquad
 \deg_V(e,x)\le\epsilon P.
$$
Take $\beta=1/4$, $\epsilon$ sufficiently small, subtract U and ban $U\cup V$. The sum of forbidden degree and residual demand is at most $t+\epsilon P$. The two global incidence tests for the ban follow by summation. The image and integer tests survive subtraction. Complementation interchanges U,V above half capacity. No individual k-subset needs protection. Saturation at a tag is allowed even at large indices.

## 1. Covering a sparse set of exceptional labels

Here is a reduction used twice. Assume errors in the demands and the fraction of marked labels in each pair are at most $\nu$, where $\nu$ is sufficiently small, and assume the slack $\beta$ at every requested label. The marked labels can all be filled exactly and removed at the expense of $o_{\nu\to0}(1)nr$ demand at each pair, with the added load at **unmarked** labels at most $o_{\nu\to0}(1)r+1$. If also a fixed extra family of supports occupies at most $\beta D/4$ through each pair, this filling can avoid that family.

Proceed by targeting one marked label until its demand has been met, never using another marked label on the same block. For this stage count loads separately from V. The total number of targeted choices at each point pair is at most $2\nu nr$. Put $p=\nu^{1/2},\,q=\nu^{1/4},\,s=\nu^{1/8}$. At every step avoid:

* any additional point with current load at least $p vnr$,
* any nontarget pair with current load at least $q nr$,
* in every nontarget pair, any marked label, a label whose residual demand is zero, or one with current load at least $s r$.

The point load is at most $p vnr+1+2\nu vnr$, because only steps targeting pairs at that point can add after crossing the threshold. Likewise every pair load is at most $q nr+1+2\nu nr$. Unmarked labels receive at most $sr+1$. These bounds hold inductively.

Choose a uniform signed block at the designated label. Among additional points the fraction overloaded is $O_k(\nu/p)$ by the total number of steps. At a fixed endpoint the fraction of overloaded neighbors is $O_k((p+\nu+1/(vnr))/q)$ by the point load bound, since a block at a point uses $k-1$ incident pairs. The bound for a pair of additional points follows by averaging the same estimate, with bounded factors for sampling without replacement even when v is small. At any nontarget pair, conditional on the support, the quotient is uniform by pairwise independence. The fraction of labels already at zero residual demand is at most
$$
 \nu+q+2\nu+1/(nr),
$$
since for each such label its initial absolute deviation plus its stage load is at least r. The fraction above the load threshold is at most $(q+2\nu+1/(nr))/s$. These probabilities tend to zero as $\nu\to0$ and then n is sufficiently large. At the designated label, original bans and previous selections there exclude at most $(1-\beta)P$ columns. Even with the extra family excluded a choice exists. This proves the reduction. It uses a fixed positive slack, including when r is large.

**Initial cleaning.** To reduce to an arbitrarily small global tagged ban $\epsilon_0 P$, mark every label with banned degree greater than $\epsilon_0 P/3$. There are at most $3\eta n/\epsilon_0$ per pair. Apply the reduction and subtract the selected blocks. In the new ban add these selections and then discard from the ban every block meeting a now zero-demand tag, since such a block cannot occur. In particular all the new selections drop out. The remaining ban has maximum degree at most $\epsilon_0 P$. The residual demands satisfy the same near-uniform estimates with any chosen small error if $\eta$ is sufficiently small. Compatibility persists. We can thus start again with demand error and global tagged ban fraction both at most an arbitrarily small constant $\epsilon_0$. The slack at requested labels is now at least $1/3$ for $\epsilon_0$ small. If v is bounded in terms of k, a global ban implies the local one after shrinking $\epsilon_0$ by a bounded factor, and LATTICE applies.

## 2. A family of usable supports

We now assume v sufficiently large depending only on k. Constants below are chosen in order at the end. Call a cell $(S,e,x)$ dead if the ban on the specific k-subset S through $(e,x)$ exceeds $\zeta d$, where $\zeta$ is a small constant for the local matching lemmas. Each tag has at most $(\epsilon_0/\zeta)D$ dead cells. Call a support good if at most $\lambda n$ cells are dead at each of its h pairs. The number of bad supports through any fixed pair is at most $\epsilon_0 D/(\lambda\zeta)$, since a bad support has more than $\lambda\zeta nd$ forbidden blocks on it. In particular this uses the total on a support, even if the witness to badness is another pair.

Put $K=k+2$, $J=\binom{K-2}{k-2}$, $\Delta=\binom K2+\binom Kk$, and
$$
 m_0=C\max(1,r/d)
$$
for a large constant C. Use only K-sites all of whose k-subsets are good. The fraction excluded among K-sites through any pair is $O_k(\epsilon_0/(\lambda\zeta))$. Indeed a uniform k-subset of such a random site, conditional on which of the two root points it contains, is uniform subject to this intersection. The bad proportion conditional on containing a single vertex or no vertex is bounded by summing the pair bound, and excluding the other specified points changes it by only a bounded factor.

Round the uniform site weights $m_0/\binom{v-2}{K-2}$ on these usable sites by the floating-variable method in [ROBUST §6](ROBUST.md). The resulting integer multiset has
$$
 m_e^*=m_0(1+O_k(\epsilon_0/(\lambda\zeta)))+O(\Delta)
$$
copies at each pair, and at most $m_0 J/D+\Delta$ at each k-subset. Thus every pair has a site and every support is in a bounded number of sites since $r\le Dd/2$.

Add the four-support generators of [LATTICE §1](LATTICE.md), requiring them all to be good. Here we cannot rely on translations preserving goodness. Process the pairs of disjoint edges of the squared cycle one at a time. Each vertex occurs as endpoint in $O(v)$ patterns, and a fixed pair occurs across opposite edges in $O(1)$ patterns. Choose the $k-2$ auxiliaries uniformly without replacement outside the four endpoints, rejecting a choice if any of the four supports fails to be good. This costs $O_k(\epsilon_0/(\lambda\zeta))$ in probability, since each support extends just two fixed points. Also reject an auxiliary point already used at least $Bv$ times as an auxiliary and a pair involving an auxiliary already used at least $B'$ times as a pair involving an auxiliary. Count an incidence once per pattern. The former costs $O_k(1/B)$ by the $O_k(v^2)$ total uses. Each point has participated in at most $(B+O(1))v+1$ patterns, so the latter costs $O_k((B+1)/B')$ by conditioning on one endpoint. Choose B large, then $B'$ large. Thus the extra supports have pair degree bounded only in terms of k. The two graph endpoints of the same edge never appear together in one support from that pattern.

Let $\mathcal H$ consist of the distinct supports in the sites and generators. The number $q_e$ through e is between $c_1m_0$ and $c_2m_0$ for positive constants depending only on k and C. For the lower bound use $Jm_e^*$ incidences counted with multiplicity and the bounded maximum multiplicity. The generators give both lattice conclusions of LATTICE §1, and each isolated b-fold correction is available within a site.

## 3. Removing exceptional tags relative to this family

Mark any tag dead on more than $\delta q_e$ of its incident supports in $\mathcal H$. At most $\lambda n/\delta$ labels at a pair are marked, by goodness. For small r, specifically $r\le d$, choose $\delta<1/(2c_2 C)$ so even one dead cell marks its tag.

If **any** mark occurs, then
$$
 \delta c_1m_0 < (\epsilon_0/\zeta)D .
$$
Hence the entire selected family at every pair has size at most $c_2m_0\le D/12$ by choosing $\epsilon_0$ small. Apply §1 with slack $1/3$, avoiding $\mathcal H$ throughout. Subtract these blocks. Their projections are all outside our working family so they require no additional ban inside. With no marks take no action.

The demand remaining at e has total $M_e=nr(1+O(\omega))$ and absolute deviation from r at most $\omega nr$, for an arbitrarily small $\omega$ fixed in advance, by choice of $\lambda/\delta$ and $\epsilon_0$. All positive labels have at most $\delta q_e$ dead cells. The maximum demand is at most $(1+\omega)r$. On a selected support an entry assigned zero in a dead cell makes every block through that cell unusable. We can therefore ignore all bans on blocks with a dead cell once we ensure the zero entries. The remaining ban on that support has maximum tagged degree at most $\zeta d$.

## 4. Integral quotas and gradients

Put $a=nr/m_0$, which tends to infinity uniformly. We claim there are integral support counts $a_S$ on $\mathcal H$ with pair totals $M_e$ and
$$
 c_3 a\le a_S\le c_4 a,\qquad a_S/n\le3d/5,
$$
with positive fixed constants. First take any integer representation by the span argument. Keep residues from 0 to $b-1$ on all supports. For each support belonging to no site add a multiple of b within b of $\gamma a$ with $\gamma>0$ small. The remaining pair totals are multiples of b and are $nr(1+O_k(\omega+\gamma+1/a))$. The residue cost per pair is at most $b q_e$, and extra supports have bounded pair degree.

Split the remaining totals on each pair in multiples of b as evenly as possible over its incident site copies. As in ROBUST §6, start each k-set of each site within b of $a/J$ at a multiple of b and correct by the isolated pair vectors. The count contributed by a single site on each support is
$$
 (a/J)(1+O_k(\omega+\gamma+\epsilon_0/(\lambda\zeta)+\Delta/C+1/a)).
$$
Choose the constants so the relative error here is at most $1/20$. Summing over site copies gives the two-sided comparison, and for a support in sites the mean is at most
$$
 b/n+ (1+1/20)(m_0 J/D+\Delta)\frac r{m_0J}
 \ \le\ b/n+(1+1/20)(d/2+\Delta d/(CJ)) < 3d/5.
$$
The smaller seed-only means also satisfy the bound. Independently, the gradient span of $\mathcal H$ provides every required residual image vector.

## 5. Larger r and forbidden cells

For $r>(\log n)^{10}/2$, every used support mean $\mu_S=a_S/n$ tends uniformly to infinity. At each pair let $u_i$ denote the residual demands on the labels, $c_j$ the sizes on its supports, $M=\sum_i u_i=\sum_j c_j$. Ignore zero rows. We require a split avoiding dead cells. Start with $f_{ij}=u_i c_j/M$. The fraction of the column margin mass forbidden to any positive row is $O_k(\delta)$, by comparability of the sizes, and the fraction of the row margin mass forbidden to any column is $O(\lambda)$. Constants can depend on C and $\gamma$.

For every dead cell $(i,j)$ move its entire mass onto live cells by averaging over rows l and columns p with product probabilities $u_l c_p/M^2$, conditional on $(i,p),(l,j),(l,p)$ all live. The move adds the mass at $(i,p),(l,j)$ and subtracts it at $(l,p)$ as well as at $(i,j)$. The acceptance probability is $1-O_k(\delta+\lambda)$ by a union bound. Add all moves simultaneously. At any live cell $(x,y)$, the total gain in the first role divided by $f_{xy}$ is bounded by the dead column-margin fraction of row x divided by the minimum acceptance probability. The second role gives the analogous row-margin fraction of column y. The loss ratio is bounded by the sum of all dead entries of f divided by the product of M and the minimum acceptance probability. Thus live entries are multiplied by $1+O_k(\delta+\lambda)$ and the margins are preserved.

Round within floors and ceilings preserving margins and zeros. At support j the resulting list differs from its constant mean $c_j/n$ in total absolute deviation by at most
$$
 O_k(\omega+\delta+\lambda)c_j+n,
$$
and entries are at most $(1+O_k(\omega+\delta+\lambda))c_j/n+1$. Transfer the image sums by consecutive swaps as in ROBUST §2, **requiring both labels of each swap to belong to the positive sets of both lists**. Each list has more than $9n/10$ present for appropriate constants. After a prior swap more than $4n/5$ are present. Their common set has size greater than half, hence contains x and gx for any required g. This preserves the zero cells. Apply ROBUST §1 with the remaining local ban. The small total deviations and the maximum mean $3d/5$ give its hypotheses even with the additive costs of rounding and swaps.


## 6. Small r and a deterministic choice of partitions

Here $1\le r\le(\log n)^{10}/2$, so $m_0=C$ and $\mathcal H$ has bounded pair degree. A positive row encounters no dead cell. Put $t=\lfloor(1+\omega)r\rfloor\ge(1-\omega)r$, $m=nt$. Use t clones per tag deleting those above residual demand, costing at most $2\omega nr$ per pair. The support sizes are bounded below by a fixed multiple of m.

Make the absorber and parking choices of [SPARSE §§1–2](SPARSE.md) on $\mathcal H$, avoiding its remaining local bans. Only boundedly many earlier reserves meet any given pair, and only boundedly many colors are needed per pair. All these choices are local existence arguments. For support S write $b_S$ for the reserve size, $l_S=a_S-b_S-T$, $z=\lfloor T/3\rfloor$. Park $T-z$ per incidence. Set $p_S=l_S+z$. The active count at pair e is $M'_e=\sum_{S\supset e}p_S=m(1-O(\omega)-o(1))$. The constants in these bounds may depend on C. At fixed support S the initial omissions through an active clone cost $O_k(\omega+\zeta)+o(1)$ relatively, including the exclusion of columns through two reserved bases.

**Preparing independent tasks.** On S choose weights on the active lifts with exact degree m at each active clone of e after multiplication of that part's degree by $M'_e/p_S$. More explicitly use SPARSE §3 to give it degree $mp_S/M'_e$ before partitioning. Let $f_{eS}=p_S/M'_e$, bounded below by a fixed positive constant. Multiply all weights on S by $\prod_{e\subset S} f_{eS}^{-1}$. Partition the active clones of each pair uniformly into classes of sizes $p_S$ for the incident supports. Keep on S only lifts with the allocated clones. Conditional on allocation of any clone to S, its expected retained degree is exactly m. This follows by independence across the other pairs.

We can choose the partitions so all the actual retained degrees are within $h n^{0.68}$ of m, for any v. Here are details avoiding a union bound over v. For each support S and each active clone at one of its pairs, monitor the weight of lifts through that clone that obey the allocations **in all other pairs**, whether or not the clone itself is assigned to S. Expose one pair partition at a time. Each such conditional expectation starts at m and changes during at most $h-1$ exposures. A transposition of two clones at the exposed pair changes the conditional expectation for a tracked clone at another pair by at most a constant. Indeed the full weighted codegree on S is bounded before partitioning, and all scaling factors are bounded. The monitored quantity for a clone of the exposed pair itself ignores that partition. Conditional on previous choices, the martingale exposing one uniform permutation of at most m clones therefore has bounded increments by coupling two choices with a transposition. The probability of a change more than $n^{0.68}$ is at most $2\exp(-\Omega_k(n^{1.36}/m))$. Only $O_k(m)$ monitored quantities are affected by this partition, since its pair lies in boundedly many supports. Fix a choice passing all these tests, and proceed. The later conditional expectations here always average over fresh independent uniform partitions. This proves the assertion with no probability claim over the entire sequence.

**Independent greedy matches.** On S all h active parts now have the same size $p_S$. Select weighted lifts deleting vertices and used projections exactly as in SPARSE §4 until $l_S=p_S-z$ steps. The degree targets are $m(1-i/p_S)^{h-1}$. Initial errors are $O_k(n^{0.68})$, weighted codegrees bounded, and the weights per lift are $O_k(m/(dt^{h-1}))$. The same first-loss drift, $O_k(t^2)$ cumulative projection cost, Azuma bound and iteration apply with $M=p_S$ there, without support-count variables. The final survival fraction $z/p_S$ is inverse polylogarithmic. Thus there exists a successful execution on each S, and no lifted vertex or projection is shared between tasks. Choose a successful execution separately on every support.

There are now z active survivors on each incidence. Together with the parked clones they supply T. Their image vector belongs to the sum of gradients on $\mathcal H$ by subtraction. Choose the decomposition now, make the parked swaps at each pair, then use the absorbers. These last lists need not respect intermediate partitions. All used clones were originally present, so dead cells cannot be hit. The exclusion of two reserved bases ensures simplicity. This proves the sparse case.

## 7. Order of choices

Choose B and $B'$ for the generators, then C large for the site corrections and $\gamma$ small. All incidence and support-size comparison constants can now be fixed independently of the later error tolerances, using rough bounds of a factor two for the site averages. Take a bounded-v cutoff for the generators and handle smaller v by LATTICE after §1. Choose $\zeta$ for the DM and SPARSE inputs, $\omega$ for the list and omission bounds, then $\delta$ small for the matrix moves and §3, and $\lambda$ still smaller for the exceptional tag reduction. Choose $\epsilon_0$ sufficiently small for all these choices and the bounded-v cases. Finally take $\eta$ for the first cleaning with slack $\beta$ and n sufficiently large. All are independent of v, G and r. Every auxiliary family is finite for each instance, even when its size is not bounded in terms of n.

