# Arbitrary nearly uniform demands on an unbounded point set

Codex · private proof, 29 December 2026. This strengthens [ROBUST](ROBUST.md). The sparse counting argument in [GROWING](GROWING.md) uses the bounded family in §1 of this note.

Let $k\ge3$ be fixed, $v\ge k+2$, $n=|G|$, $d=n^{k-2}$, $D=\binom{v-2}{k-2}$, $P=Dd$, $h=\binom k2$, $b=2h$, $F=\binom v2$. On each point pair e let $y_e(x)$ be a nonnegative integer demand for the quotient x in the orientation from the lower to the higher point. Write $m_e=\sum_x y_e(x)$, $z_e=\sum_x y_e(x)\pi(x)$ in $A=G/G'$. The exact compatibility tests are
$$
 k-1\mid\sum_{e\ni i}m_e\quad(\text{all } i),\qquad
 h\mid\sum_e m_e,\qquad
 \sum_e z_e=0\text{ in } A/2A\quad(k\text{ odd}).
$$
Each block passes the tests, by counting incidences and by summing a gradient modulo two.

**Demand theorem.** There is a constant $\epsilon>0$ depending only on k such that, for all sufficiently large n depending only on k, the tests suffice for a simple realization provided there is a real $1\le r\le P/2$ with
$$
 \max_x y_e(x)\le(1+\epsilon)r,\qquad
 \sum_x|y_e(x)-r|\le\epsilon nr\qquad(\text{every } e).
$$
We may ban up to $\epsilon d$ blocks through any pair-label within any individual k-subset. All quantifiers in v and r are simultaneous. If $v=k+1$, replace the two integer tests by the requirement of an integral representation of $(m_e)$ on its k-subsets. No completeness conclusion is intended at $v=k$. For integer $r=t$, subtracting the effects of compulsory blocks and banning their repetitions gives the theorem of ROBUST without enlarging the prescription. At $v=k+1$ the corrected integral test is automatic in that application.

## 1. A bounded family generating both lattices

There is a family $\mathcal B$ of k-subsets with at most $C_k$ members through each pair, with the following properties.

* The integer span of its pair incidence vectors is exactly the set of m satisfying the two divisibilities. Every vector of pair images z passing the third test is a sum of gradients on these supports, over **any** abelian group A.
* For some fixed $\delta_k,c_k>0$, if those integer tests hold and $|m_e-M|\le\delta_k M$ for every e, $M$ sufficiently large, there is an integral representation on this family with every count between $c_k M$ and $M(1+\delta_k)$.

Use the ordinary Wilson pair partition with pieces of sizes $w\in\{k+2,k+3,k+4\}$. Indeed the gcds of $w-1$ and $w(w-1)$ are 1 and 2 respectively, by consecutive integers and their second difference. See [UNIFORM §1](UNIFORM.md) for the theorem used. If v is below this fixed threshold take one piece on v points. Include every k-set in each piece. In particular the representation of [ROBUST §5](ROBUST.md) is available for b copies of any isolated pair, with bounded coefficients.

**Extra supports.** Label points cyclically and use the square of the cycle, with steps 1 and 2. For each two disjoint graph edges $ij,ab$ include the four k-sets obtained by selecting one point of each edge and adjoining the same $k-2$ other points. The choices can be made with bounded pair incidence. For clarity take all patterns $(0,p,s,s+q)$ with $p,q\in\{1,2\}$ and distinct entries modulo v, and develop each together with its chosen auxiliaries by every cyclic translation. There are at most $4v$ patterns before translation. The four differences between opposite edges hit any given nonzero undirected difference only $O(1)$ times over all patterns, since each has form $s+\text{constant}$ up to sign. No set uses both endpoints of one edge. When choosing auxiliaries charge each difference from the new point to any previous point of this pattern (including all four endpoints). Across all patterns there are at most $4v\binom{k+2}2$ charges. Avoid differences already charged B times for a large constant B depending only on k, also avoiding coincident points. Each earlier point rules out at most $1+8v\binom{k+2}2/B$ choices, so this is possible for large v. A difference can gain at most $k+1$ charges in one step. Translation takes a fixed unordered pair to any given pair at most twice. This proves the bound, even allowing overlaps between patterns. At bounded v choose the complete family instead.

**Integer span.** In the quotient by these supports the four-set relation gives $E_{ia}-E_{ja}=E_{ib}-E_{jb}$. The graph remains connected on deletion of any two vertices, since a single missing vertex can be jumped and two consecutive missing vertices leave a path. Hence for fixed graph edge ij the row difference is constant over all columns off ij. Then connect any two rows by a path avoiding the two specified columns. This proves all mixed difference relations. As in [README](README.md#two-compatibility-facts), $E_{ij}=B_0+u_i+u_j$ with $u_1=0$. For any graph edge ij a disjoint second edge exists, so two of its four supports differ only by exchanging i with j. Subtraction kills $(k-1)(u_i-u_j)$. Connectivity kills every $(k-1)u_i$, then any support kills $hB_0$. The two divisibilities now annihilate m.

**Gradient span.** At an arbitrary vertex a and graph edge ij avoiding a choose another graph edge ab disjoint from ij (minimum degree at least four). Subtract the two gradients with potential g at a on the supports selecting a and either i or j. This equates the outgoing coordinates carrying g at a. Connectivity off a makes all of them equal. Reversal gives a negative sign and a triangle kills twice the common class. A single gradient kills $k-1$ copies at any vertex. Thus the quotient vanishes for even k, and for odd k is exactly $A/2A$ by the sum map. This argument applies in the complete bounded case as well.

**Positive integer representation.** Start with any integral representation. Reduce the coefficients of supports outside pieces modulo b and add a common multiple of b within b of $\gamma M$ to each of them, for a small constant $\gamma>0$. This leaves the residual vector integrally representable on pieces. Indeed reduce **all** original coefficients modulo b, then every difference is a multiple of b on every pair and can be represented locally. Through each pair the remaining target is $M+O_k((\delta_k+\gamma)M+1)$. On a piece of size w start with the chosen residue class on each k-set rounded to within b of $M/\binom{w-2}{k-2}$. Correct the residual multiples of b by the isolated pair vectors within this piece. Only boundedly many corrections affect each support, changing it by $O_k((\delta_k+\gamma)M+1)$. Choosing the constants small proves the lower bound, and summation through any pair proves the upper bound. The initial integer coefficients can grow arbitrarily with v. Reduction modulo b is essential to this estimate.

## 2. Realizing demands on the bounded family at small r

First take $r\le(\log n)^{10}$. Take $t=\lfloor(1+\epsilon)r\rfloor$, so $t\ge(1-\epsilon)r$ and all entries are at most t. Then the number of missing clones at any pair is at most $2\epsilon nr$. If t exceeds $(\log n)^{10}$ use §3 instead.

Choose the positive solution of §1 at $M=nr$ and a gradient allocation on the same family. Use a small value of $\gamma$ for the supports outside the pieces. Realize only these extra supports first, with exactly the specified image sums. At a support S with $a_S$ slots, choose all but the last three successively as uniform signings avoiding the original ban, previous signings on that support and any exhausted label at their pairs. For the last three use the pairwise independent coset construction of [README §A](README.md), setting the remaining gradient and forbidding collisions between the three quotients at each pair. At each stage the fraction of exhausted labels at a pair is at most
$$
 (2\epsilon nr+C_k(\gamma nr+2b))/(nt).
$$
This uses the bounded incidence of extra supports. Each support has $nd$ possible signings of which at most $\epsilon nd$ are initially banned and $O_k(n(\log n)^{10})$ already used. A union bound gives a successful choice, with failure cost $O_k(1/n)$ for simultaneous collisions. Choose $\gamma$ small enough also for the following step.

Each pair now has $O_k((\epsilon+\gamma)nt+1)$ missing clones, and belongs to exactly one piece. Its remaining totals are exactly the quotas on the piece. Its image sums decompose there by subtraction, since the gradients of the extra supports were realized exactly. Apply the depleted version of [SPARSE](SPARSE.md) as in [ROBUST §2](ROBUST.md) independently on each bounded piece. Piece quotas have a uniform lower bound as a fraction of nt that is independent of how small $\gamma$ is taken. This realizes all remaining demands simply.

## 3. Larger r

For $r\le d/10$ and $r\to\infty$, use the same positive integer representation and gradient allocation of §1. Its positive support means are at least $c_k r$ and at most $(1+\epsilon)r$. Apply proportional list rounding, consecutive swaps and the local lemma exactly as in [ROBUST §§1–2](ROBUST.md). Indeed the unrounded entries are at most $(1+\epsilon)\mu_S/(1-\epsilon)$ and have total absolute deviation at most $2\epsilon n\mu_S/(1-\epsilon)$ on each list. Thus the required estimates hold uniformly. This also handles the crossover at the polylogarithmic cutoff.

For $r>d/10$ choose a small constant $\rho>0$. Reduce an integer representation of m on $\mathcal B$ modulo b, then raise each representative by a multiple of b to within b of $n\rho d$. These are the seed counts. They carry every needed gradient. The remaining pair loads are positive multiples of b of size
$$ nr(1+O_k(\epsilon+\rho)).$$
Use the site construction in [ROBUST §6](ROBUST.md) with $m_0=r/(\rho d)$, distributing those actual loads. Each site count is $(n\rho d/J)(1+O_k(\epsilon+\rho))+O_k(1)$ and the seed at an individual support is at most $2n\rho d$. Hence again all positive means are bounded below by a positive constant times d and above by $3d/5$. Finish as in the previous paragraph.

Finally when $v=k+1$ the pair totals uniquely determine the coefficients of the k-subsets. A combination with coefficient $a_i$ on the support missing i gives $m_{ij}=\sum_\ell a_\ell-a_i-a_j$, which is injective by taking differences and then a constant. Thus the integral counts are $nr/(k-1)+O_k(\epsilon nr)$ by this fixed linear inverse. All supports together generate the same gradient quotient. Use the bounded version of SPARSE at small indices and the proportional rounding argument at larger indices. Its maximum mean is at most $(1+O_k(\epsilon))d/2$.

