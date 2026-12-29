# Absorbing across supports without random-list matching

29 December 2026 · Codex · working proof pending audit

The central point is to build one absorber per support **before** partitioning the bulk labels. The last labels, not the entire group, are then divided among supports. A small number of labels held back in advance corrects their sums. The earlier random-list assumption in [FIVE](FIVE.md) is unnecessary if this proof holds.

## Setting and statement

Fix $k\ge3$ and a finite family $\mathcal S$ of distinct k-subsets of a fixed point set. Let E consist of the pairs in their union, meaning the union of the pair sets of the supports. Put $h=\binom k2$, $d=n^{k-2}$ and $L=\log n$, for a finite group G of order n. A signed column on S has labels $g_i g_j^{-1}$ on its pairs $e=ij$ ($i<j$). Potentials are identified up to common right translation, so there are $nd$ columns per support. Put $A=G/G'$ with projection $\pi$. A gradient on S is a vector $(a_i-a_j)_{ij\subset S}$ extended by zero.

Give every tagged pair-label $(e,x)$ exactly t copies, $1\le t\le L^{10}$. Write $m=nt$. Prescribe positive integer support counts $a_S$ summing to m through every pair, with $a_S\ge c m$ for fixed $c>0$. Assume the constant vector of pair sums $t\sum_x\pi(x)$ belongs to the sum of the support gradient groups. All these tests are necessary. For existence the positive lower bound on each $a_S$ is a hypothesis.

**Claim.** For n sufficiently large there is a simple solution with those support counts. Here U and V consist of normalized columns on the specified supports. The solution can contain any set U of at most $\eta m$ compulsory signed columns respecting pair-label capacities and avoid a disjoint set V if at most $\eta d$ columns of $U\cup V$ pass through any tagged label. Here $\eta>0$ is sufficiently small depending only on the fixed family and c. Simplicity concerns normalized signed columns. Individual point supports can repeat.

## 1. What the difference-matrix proof supplies

Use [DM v1.1](../../difference-matrices-large-groups_release/paper/main.pdf), specifically [the sections on merging and the auxiliary set](../../difference-matrices-large-groups_release/paper/main.tex) and [the reserved-clone argument](../../difference-matrices-large-groups_release/paper/indices.tex). This uses an intermediate construction of that proof, beyond the statements of its existence theorems.

For one k-subset, with a sufficiently small constant fraction of unavailable base labels per part and a sufficiently small constant local fraction of banned columns, one can reserve sets B of available base labels, equally many $b=O_k(nL^{-5})$ per part, with gradient image sums. Set
$$q=L^{-6},\quad J=3+6h(2k-1),\quad H=hJ,\quad T=\lfloor n q^{H+8}\rfloor.$$
For arbitrary further lists of T clones per part with gradient sums, the lists together with one reserved clone per label in B can be perfectly matched. The extra clones may repeat base labels, including labels in B, but must be distinct from the reserved clones. There is such a matching in which each column uses at least $h-1$ reserved positions, and the projection is simple. All columns avoid the given bans.

Here is the interface check. The merger supply in DM allows arbitrary input tuples, including repeats and labels outside the working lists. The working lists restrict new holes only. Compatible lists of T clones are partitioned arbitrarily into T tuples of total defect zero. The binary mergers followed by a final triple use a fixed number of paired holes in each part, avoiding the initial base labels at newly chosen positions. Their image sums are a common multiple of the chosen gradient. At every merge impose the exclusions of DM, so the paired holes lie in its set P and no class supplies more than $\kappa$ holes. The pool accepts every such paired family of the prescribed size within these caps. Existence of a dummy hole family proves the equal sizes and gradient sums of B by adding the holes back to a matched remainder. No compatibility of the original large lists enters. Each prescribed input position has a separate post-column. All other entries, including consumed intermediate outputs, are reserved. Two equal projections would share at least $h-2$ reserved base labels, impossible since each is reserved only once. The ban estimates of the merger and pool are made at construction time, with no ban chosen after seeing the sample.

## 2. Reservations and label sums

Assign U arbitrary distinct clones at each pair-label it uses. Let $u_S$ count the compulsory columns on S. Ban $U\cup V$ in the rest of the proof. For each pair, delete from consideration for reservations any base label with no unused clone. At most $\eta n$ are lost, since a deletion costs t compulsory occurrences. Build the preceding B sets successively for the fixed number of supports, excluding all base labels reserved earlier in the same pair. This excludes only $o(n)$ further labels. For each S reserve one available clone of each chosen label. Write $b_S$ for its per-part size. Matchings ultimately made inside a support cannot clash with a column on another support.

For every incidence $e\subset S$ put $l_S=a_S-u_S-b_S-T$, the intended number of greedy choices on S. Thus $cm/2\le l_S\le m$. Set $z_S=\lceil l_S T/(2m)\rceil$ and park $r_S=T-z_S\ge r=\lfloor T/2\rfloor$ additional clones on e assigned to S. This makes the unparked remainder proportional to the intended support count up to rounding. At fixed e choose their base labels disjointly from a common available pool excluding all B labels, of size at least $0.98n$. We require that for each nonreference S at e and every $g\ne1$ there are more than $2|\mathcal S|$ disjoint choices of x parked for S with gx parked for the fixed reference support at e.

To see this, first independently color each available label by one of the incident supports with probability $r/(2n)$ each, leaving the rest uncolored. At least $n/3-0.02n$ disjoint directed pairs $(x,gx)$ lie in the pool by taking alternate edges in nontrivial cycles, skipping one vertex in odd cycles, then deleting pairs meeting the excluded set. A given color request succeeds independently on these pairs with probability $(r/(2n))^2$. The mean is $\Omega(r^2/n)=n^{1-o(1)}$. Chernoff and a union bound over $O(n)$ requests suffice and every color has at most r labels with high probability. Top up disjointly to the respective $r_S$. At degree-one pairs no swaps are needed.

The number of columns still to choose greedily on S is
$$l_S=a_S-u_S-b_S-T \ge cm/2.$$
The number of active clones on pair e is
$$M_e=\sum_{S\supset e}(l_S+z_S)=m-O(\eta m)-o(n).$$
These counts do not assume equal $M_e$. Only the selected parked clones are excluded by parking. Other copies of the same base label can remain active. After exactly $l_S$ greedy choices per support, arbitrarily allocate the remaining active clones so each incidence receives $z_S$. The combined sums of the T-clone lists at each pair form a vector in the sum of the gradient groups by subtraction of U, the reserved sets, and the greedy columns. Decompose it into one gradient per support. To achieve these sums on each pair, swap parked clones x and gx with the reference for the desired increment $\pi(g)$, once per nonreference support with nonzero increment. The disjoint choices outnumber earlier changes, so both clones can still be taken from their original parked sets. The final sum is forced. This produces the needed T-clone lists even if some labels occur more than once.

In the greedy stage exclude any column with two or more reserved base labels. This guarantees disjointness from the eventual absorber columns, since $h-1\ge2$. Also forbid a projection as soon as it is used. These are the only new restrictions.

## 3. Initial weights with unequal part sizes

Write $p_S=l_S+z_S$, $M=\sum_S p_S$ and $D_*=d t^{h-1}$. The active parts have sizes $M_e=\sum_{S\supset e}p_S$, so there are hM active vertices. On S consider lifted columns with one clone per pair-label. In the full host each vertex is in $D_*$ lifts, and fixing it leaves each other part individually uniform on its m clones. The initial omission fraction through any active vertex is $O_{k,\mathcal S}(\eta)+o(1)$ by union bounding inactive clones in other parts, the bans and the possibility of another B label.

On each support separately give the initially allowed lifts weights making the weighted degree at an active vertex of e equal to
$$m p_S/M_e.$$
The equal-total requirement holds, with total $mp_S$ per part. Here is the adjustment explicitly. Use conditional means P over full columns through an active clone without changing the denominator, and an indicator I of allowed lifts. For an equal-total demand z on active vertices extended by zero, put $Rz(c)=\sum_{x\in c}z_x-(h-1)\bar z$ with common full-part mean $\bar z$. Then $PRz=z$, $\|R\|_\infty\le2h$ and $1-PIR$ on this space has norm at most $2h$ times the omission fraction. Starting with constant $p_S/m$, correct the error $z=(p_S/M_e)_{e,x}-PI(p_S/m)$ by $IR(PIR)^{-1}z$ on the allowed columns. This has size $(O(\eta)+o(1))p_S/m$ since $M_e/m=1-O(\eta)-o(1)$. Multiply the corrected weights by $m/D_*$. Thus each allowed lift on S has weight
$$w(C)=(1+O(\eta)+o(1))p_S/D_*.$$
All constants depend only on the fixed family and c. Taking $\eta$ small, the combined weighted degrees are m, the combined codegrees of distinct vertices are bounded by a constant (pairwise independence on each support), and the total weight on S is $mp_S$. In the unprescribed, unbanned case the relative error is $o(1)$.

## 4. Greedy choice and the last quotas

Sample an available lift proportionally to its weight, delete its h vertices, then remove all remaining lifts of its projection. We first run
$$i_*=\sum_S l_S-\lceil n^{0.9}\rceil$$
steps. Write $b=M-i$, $u=b/M$, $d_i=m u^{h-1}$. Until this time $b\ge\sum_S z_S=\Omega(T)$ and $M/b$ is polylogarithmic. Track each active weighted degree against $d_i$ and each total support weight $W_S/m$ against $p_S u^h$. Freeze degree errors as of the step **before** removal of that vertex. Let $\Delta$ be the maximum absolute error over all these quantities and stop at $\Delta>n^{0.84}$ or time $i_*$.

Before the stop there are hb vertices, total weight $b(d_i+O(\Delta))$, vertex removal probability $b^{-1}(1+O(\Delta/d_i))$ and joint removal probability for two distinct vertices $O(1/(b d_i))$ by the bounded codegrees. Here $b,d_i=n^{1+o(1)}$ and $d_i/b=O(1)$.

First consider only the vertex deletions in a step. For an active vertex of degree $d_x$, count the $h-1$ other vertices of each incident lift. Correct double hits and hits also deleting x using the joint bound. The mean degree loss, counted as zero when x is removed, is
$$(h-1)d_x/b+O((1+\Delta)/b).$$
The target drops by $(h-1)d_i/b+O(d_i/b^2)$ and freezing on removal changes its expected drop by $O(d_i/b^2)$. For a whole support count all h vertices of each lift. The mean loss of $W_S/m$ is
$$hW_S/(mb)+O((1+\Delta)/b),$$
since $W_S/m=O(d_i)$ by summing over one part. The target drops by $hp_S u^h/b+O(d_i/b^2)$. Thus each first error increment has conditional drift $O((1+\Delta)/b)$ and bounded size by the codegree bound for vertices and by $h\max_x d_x/m$ for scaled support weights.

The extra projection deletion at a surviving vertex can matter only when another clone of that base label is selected. Each such loss is $O(m/d)$, as there are at most $t^{h-1}$ lifts through it. Over the whole process the loss there is $O(mt/d)=O(t^2)$. For scaled totals the extra loss per step is $O(t/d)$ by counting all $t^h$ lifts. This likewise costs $O(t^2)$ cumulatively, since $M=O(m)$ and $d\ge n$.

Apply Azuma to centered first increments, stopped as above, and union bound over vertices, supports and times. With high probability every cumulative centered sum is at most $n^{0.68}$ in modulus, since there are $O(nL^{10})$ steps. Therefore up to and including the first crossing the maximum error plus one is bounded by
$$
 (1+n^{0.68}+O(t^2))\exp\left(O\left(\sum_{j<i}1/(M-j)\right)\right)=n^{0.68+o(1)}.
$$
This follows by iterating the drift inequality. It prevents a crossing and the total weight stays positive.

The conditional probability of choosing S is now $p_S/M+O(n^{0.68+o(1)}/d_i)$ on this good history. More formally, apply stopped Azuma also to the support indicators minus their actual conditional probabilities, then use the error estimate on the intersection of the two good events. The number chosen on S is $i_*p_S/M+O(n^{0.68+o(1)})$. Since $p_S=l_S(1+T/(2m))+O(1)$ and there are constantly many supports, writing $l=\sum l_S$ gives
$$l_S-i_*p_S/M=\lceil n^{0.9}\rceil\,l_S/l+O(1).$$
Thus every support still needs a positive number of columns and only $\lceil n^{0.9}\rceil$ are needed in total. This proportional adjustment is important for unequal support counts. At stopping each support has weight $m p_S u^h(1+o(1))=n^{2+o(1)}$. Each further choice costs $O(m)$ weight in any support by monotonicity and the same deletion bounds. Complete the exact quotas greedily in any order. Section 2 now finishes the proof.

## 5. Counting with prescribed supports

Suppose U and V are empty. Put $a=\sum a_S=|E|m/h$, $w_S=a_S/m$. Let Z count unordered simple collections of normalized signed columns on named points with exactly the given support counts. Uniformly in the indicated range,
$$
 \log Z=a(\log D_*-(h-1))-\sum_S a_S\log w_S-|E|n\log(t!)+o(m).
$$

For the upper bound lift to clones. Each solution has exactly $(t!)^{|E|n}$ lifts. Each lifted column on S is assigned mass $w_S/D_*$. Degrees in mass are one, codegrees $O(1/m)$, and all matchings with the specified support counts have the same product of masses. For clarity, expose a uniform such matching by decreasing independent continuous uniform vertex priorities. If a vertex is first in its matched column, charge the log of the available incident mass minus the log mass of the actual choice in expectation, by the entropy inequality. These sequential choices determine the matching. The negative log terms sum to $a\log D_*-\sum a_S\log w_S$. Given the matching and priority u, conditional on being first, candidates meeting $h-1$ distinct other matched columns survive with probability $u^{h(h-1)}$. Exceptions contain two vertices of one matched column, and their mass summed over exposing vertices is at most $h a\binom h2 O(1/m)$. Jensen across histories and vertices bounds the log-availability contribution by
$$
 ha\int_0^1 u^{h-1}\log(u^{h(h-1)}+O(1/m))\,du=-(h-1)a+o(m).
$$
The integral limit follows by domination by a constant plus $O(|\log u|)$.

For the lower bound retain only the random prefix to $i_*$. Every good prefix extends. Its log probability is
$$
 \sum_S a_S\log w_S-i_*\log D_*-\sum_{i<i_*}\log(M(1-i/M)^h)+o(m)
 =\sum_S a_S\log w_S-a\log D_*-a\log a+ha+o(m).
$$
Indeed the weight estimates hold uniformly at all prefix steps. The bounds $b_S=O(nL^{-5})$, $T=o(n/L^2)$ and the last $\lceil n^{0.9}\rceil$ arbitrary choices cost $o(m)$ even at $O(\log n)$ per step. Thus $M=a+o(m/\log n)$, $p_S/m=w_S+o(1)$, and Stirling gives the displayed equality. Good prefixes have probability tending to one. Assign each to one lifted completion. Each completion accounts for at most $a!$ prefixes, giving the lower bound after subtracting the clone factor. This argument relies on fixed h, fixed support family and the positive constant lower bound on $w_S$.

