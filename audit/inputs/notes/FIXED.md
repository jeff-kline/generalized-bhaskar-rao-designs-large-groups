# All multiplicities at a fixed number of points

Codex · 29 December 2026. Working argument. The external mathematical inputs are the [difference-matrix release](../../difference-matrices-large-groups_release/paper/main.pdf) (DM) and the auxiliary results derived from it in [SPARSE](SPARSE.md).

Fix $v>k\ge3$. Put $F=\binom v2$, $s=\binom vk$, $h=\binom k2$, $D=\binom{v-2}{k-2}$ so $sh=FD$. For G of order n, put $d=n^{k-2}$, $P=Dd$, $N=snd$. There are N signed blocks modulo right translation, P through each tagged pair-label. A simple solution uses each signed block at most once. Write $a=Fnt/h$ for the required number of blocks. Call t admissible if
$$
(k-1)\mid nt(v-1),\qquad h\mid nt F,\qquad
[k\text{ odd},\ n\equiv2\pmod4,\ t\text{ odd}]\Longrightarrow v\equiv0,1\pmod4.
$$
The two counts and a sign character show necessity. For odd k every vertex in a k-clique has even degree, so a map to the group of order two sums to zero on each signed block. For n twice odd use the sign of the regular action.

**Theorem for review.** For all sufficiently large n depending only on v,k and every $0\le t\le P$, there is a simple solution exactly for admissible t. In addition:

1. Given disjoint compulsory and forbidden sets U,V, require $|U|\le\eta nt$, $|V|\le\eta n(P-t)$, $\deg_U(x)\le t$, $\deg_V(x)\le P-t$ and $\deg_{U\cup V}(x)\le\eta P$ at each tagged pair-label x. For a sufficiently small constant $\eta=\eta(v,k)>0$ every admissible problem still has a solution.
2. Without restrictions, the number $Z_t$ of simple solutions on named points and group elements, with unordered blocks, satisfies uniformly for admissible $0<t<P$
$$
\log Z_t=Fn\log\binom Pt-(h-1)N H_2(t/P)+o(n\min(t,P-t)),
$$
where $H_2(p)=-p\log p-(1-p)\log(1-p)$ with natural logarithms. Both endpoints have one solution.

## 1. Integer and gradient allocations

Use the [two compatibility calculations](README.md#two-compatibility-facts). They supply integers $a_S=nt/D+O_{v,k}(1)$ on the k-subsets S summing to nt at each pair, and gradients on the k-subsets summing to the constant vector of pair sums $t\sigma$. In particular for all large n the support counts are at least $nt/(2D)$. The gradients are algebraic targets, not a preliminary selection of actual columns. Complementing in the whole set preserves the tests and exchanges U,V. It suffices to work at $1\le t\le P/2$.

## 2. Completion

For $t\le L^{10}$, $L=\log n$, apply SPARSE to the full family with these counts. Shrink $\eta$ by a constant factor to allow for its local ban normalization d instead of P. This already proves all bounded multiplicities including t=1.

For larger t put $x=t/D$ and let $b_S=a_S-|U_S|$ be the remaining sizes required on S. At a pair e the residual demand is
$$r_e(g)=t-\deg_U(e,g).$$
It totals $\sum_{S\supset e}b_S$. Split the occurrences into lists for these supports of sizes $b_S$. We require every list on S to have the corresponding coordinate of a prescribed gradient as its image sum. Such targets exist by subtracting the compulsory blocks from the preceding gradient allocation. The two ranges use different initial splits.

**Low density.** Take $t\le \varepsilon_k d/8$ with $\varepsilon_k$ from DM. To start, distribute the full nt occurrences by cycling through the labels t times and cutting consecutive lists of lengths $a_S$. Each count differs from x by $O(1)$ uniformly. Delete each compulsory occurrence wherever available in its pair, without requiring the provisional list to be its own support. Move individual occurrences from lists with surplus size to those with a deficit to obtain $b_S$. The number of such moves at e is at most the number of deletions there. Thus each list differs in total absolute multiplicity from $\lfloor x\rfloor$ by $O(n+\eta nt)$. All constants in this proof can depend on k,v. For $\eta$ sufficiently small, each list still has more than $3n/4$ distinct elements because a missing element costs $\lfloor x\rfloor$.

Pass the image sums between consecutive lists at that pair. To add $\pi(g)$ to one list and subtract it from the next, exchange one occurrence of y with one of gy. The two supports have sizes above half even after a previous swap. Each list is changed at most twice. All prescribed sizes and sums now hold. All counts remain bounded by t since the combined demand was preserved. Each support satisfies DM Theorem 2 with reference $\lfloor x\rfloor$: the total deviation is at most $\delta_k n\lfloor x\rfloor$ for small enough $\eta$ and large n. Ban $U\cup V$ on that support. Its local degree is at most $\eta Dd$. The maximum count and ban bounds give simple realizations on each support.

**Positive density.** For $t>\varepsilon_k d/8$ the same total deviation estimate would not control a single badly depleted label. Instead distribute $r_e(g)$ fractionally in proportions $b_S/\sum_{R\supset e}b_R$ and round each entry to floor or ceiling preserving both margins. This follows by alternating along cycles of nonintegral entries in the bipartite matrix of labels versus supports. Every nonisolated vertex of this graph has degree at least two by the integral margins. Here $\deg_U(e,g)\le\eta Dd$ pointwise and $|U|\le\eta nt$. Hence the entries are $x+O(1+\eta d)$, before and after the same image-sum repair. All labels are present for sufficiently small $\eta$.

For a fixed support let y be the demands, let I remove $U\cup V$, and let Q denote full conditional means at its labels. On equal-total vectors z the function $Rz(C)=\sum_{i\in C}z_i-(h-1)\bar z$ over the h labels of C gives $QRz=z$ by pairwise independence, with common mean $\bar z$. Since omitted fractions are at most $\eta D$, $QIR$ has inverse of norm at most $(1-2h\eta D)^{-1}$. Start on allowed columns with constant $x/d$. The remaining error in the conditional means is $z=y/d-QI(x/d)$ of size $O(\eta+1/d)$ and equal part totals. Add $IR(QIR)^{-1}z$. The adjusted weights realize y and lie in a fixed closed subinterval of $(0,1)$, since $x/d\in(\varepsilon_k/(8D),1/2]$. DM Theorem 3 therefore gives a simple realization on each support. In both ranges restore U.

## 3. Counting

For small t, use [SPARSE §5](SPARSE.md) with the balanced support counts. Its lower bound becomes
$$a(\log(Pt^{h-1})-(h-1))-Fn\log(t!)+o(nt).$$
Indeed $w_S=1/D+O(1/(nt))$. For the unrestricted upper bound apply the same entropy exposure to the clone graph with constant mass $1/(Pt^{h-1})$ per lift. No support counts need be fixed for that bound. The mass sums to one at each clone and the codegrees are $O(1/(nt))$. Expanding $\log\binom Pt=t\log P-\log(t!)+O(t^2/P)$ and $H_2(t/P)$ gives the stated answer.

For $t>L^{10}$ the proposed main term is $NH_2(t/P)+O(n\log(t+1))=NH_2(t/P)+o(nt)$ by Stirling. The trivial upper bound is $\binom Na$.

Without prescriptions, allocate demands y on supports by cutting the cyclic lists as in §2 and repairing sums. Thus $y_e(g)=x+O(1)$ on each support. For $t>\varepsilon_k d/8$, the fractional solution just constructed with no discards is $x/d+O(1/d)$ per column. Applying the entropy estimate in DM Theorem 3 on each support gives the matching lower bound after summation, since $x/d=t/P$ is bounded away from zero and one, and the total error $O(Nd^{-1/64})$ is $o(nt)$.

In the interval $L^{10}<t\le\varepsilon_k d/8$, let $r=\lceil x/L^2\rceil$. On each support sample a uniform set of $a_S-nr$ columns. With probability tending to one simultaneously at every label the residual demand is $r+O(1+\sqrt{x}L)$ by the hypergeometric tail bound, since the sampled degree has mean $a_S/n-r$. This deviation is $o(r)$. Compatibility holds by subtraction. Ban the sampled columns on that support and apply DM Theorem 2 with reference r. The sample degree and maximum residual are below $\varepsilon_k d/4$. Thus almost all samples extend to simple solutions. Each completed solution has at most $\prod_S\binom{a_S}{nr}$ preimages. The lower bound is
$$
 \sum_S\left(\log\binom{nd}{a_S-nr}-\log\binom{a_S}{nr}\right)+o(1).
$$
The preimage cost is $O(nr\log(ex/r))$ per support and the loss from shrinking the first argument's selected size relative to $nx$ is $O(nr\log(2d/x)+\log(nd))$. Both are $o(nt)$ since $k,v$ are fixed. This completes the count.

