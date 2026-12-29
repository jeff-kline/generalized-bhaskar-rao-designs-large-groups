# From fixed point sets to a finite-exception classification

29 December 2026 · Codex · private proof under review. This note assumes the [fixed-point-count theorem](FIXED.md) including its completion clause. It uses three decomposition results identified below. The parameter n always denotes the group order, v the number of points. Signed blocks are identified modulo simultaneous right translation on their support.

## Claim

For each fixed $k\ge3$ there is $C_k$ such that for every finite group G of order n, every $v>k$, and every integer $t\ge0$ with $\max(v,n,t)\ge C_k$, generalized Bhaskar Rao designs exist exactly under the tests
$$
 k-1\mid nt(v-1),\qquad \binom k2\mid nt\binom v2,\qquad
 (k\text{ odd},\ n\equiv2\bmod4,\ t\text{ odd})\ \Rightarrow\ v\equiv0,1\bmod4.
$$
A solution without repeated normalized signed blocks exists under the same tests and the additional necessary bound
$$ t\le P=\binom{v-2}{k-2}n^{k-2}.$$
No explicit cutoff follows. In particular at k=3 this would give [Nelson's generalized Hall–Paige conjecture, Definition 12](https://www.maths.usyd.edu.au/u/pubs/publist/preprints/2018/nelson-10.pdf#page=6) for every sufficiently large finite group simultaneously for every v and t, and leave only finitely many parameter triples even over the remaining groups.

Write $h=\binom k2$, $F=\binom v2$, $D=\binom{v-2}{k-2}$, $d=n^{k-2}$. The least ordinary admissible multiplicity is
$$
 \lambda=\operatorname{lcm}\left(\frac{k-1}{\gcd(k-1,v-1)},\frac h{\gcd(h,F)}\right).
$$
It divides $2h$ and D (the complete k-graph has index D). By ordinary admissibility of an index b we mean $\lambda\mid b$. Signed divisibility means $\lambda\mid nt$. The parity test adds at most a factor two in t. The least positive signed admissible t divides $2\lambda$. As the complete set of all signings has multiplicity Dd, complementing a simple solution preserves admissibility.

## 1. A bounded signed multiplicity for all v, when n is large

First restrict to $0\le u<2\lambda$. We construct simple designs for all admissible such u once $n\ge n_0(k)$, with no dependence on v. The case u=0 is empty.

For fixed n,u the set of admissible point counts $w>k$ is periodic with period $4k(k-1)$ by the three tests. For fixed k only finitely many different sets occur. Each is infinite as it includes all $w\equiv1$ modulo that period. For each set choose a finite subset K with the same two gcds of $w-1$ and $w(w-1)$ as the entire set. Taking successive gcds stabilizes at the respective gcds.

For all sufficiently large v in that set, Wilson's pairwise balanced design theorem partitions its pairs by cliques of sizes in K. For a direct reference apply the one-color case of [Chee et al. Theorem 3](https://arxiv.org/pdf/1401.3925#page=2) with complete bidirected cliques. Outdegree and indegree equal $w-1$ and arc count is $w(w-1)$. The required gcds divide $v-1$ and $v(v-1)$ by construction. The all-ones condition follows by positive rational weighting. Take a maximum of these thresholds over the finitely many sets.

Use [FIXED](FIXED.md) at every point count in those K and every remaining smaller admissible count, increasing $n_0$ so $u\le D_w n^{k-2}$ for all positive $u<4h$. This is a finite list independent of v and n. Fill the cliques separately. They share no pair, hence there is no repeated signed block. This proves the bounded-multiplicity assertion.

## 2. All simple multiplicities when n is large

Take $0\le t\le P/2$ by complementation. Put $u=t\bmod 2\lambda$, with least nonnegative remainder. It passes the tests. Take a solution of index u from §1.

By [Keevash, The existence of designs II, Theorem 1.2](https://arxiv.org/pdf/1802.05900#page=3), for sufficiently large v all k-subsets partition into $D/\lambda$ ordinary $2$-$(v,k,\lambda)$ designs. Indeed $\lambda\mid D$ and the two ordinary tests hold. Only finitely many $\lambda$ occur. For smaller v increase $n_0$ and apply FIXED directly for every t.

Assign an even nonnegative integer $a_i$ to each ordinary design so that $\sum_i a_i=(t-u)/\lambda$ and the $a_i$ differ by at most two, possible since the desired sum is even. Each is at most $d/2+2$ by the mean. For each support in design i use a simple difference matrix of index $a_i$ over G, avoiding every signed block on that support used in the index-u solution.

Here is why [DM's completion corollary](../../difference-matrices-large-groups_release/paper/indices.tex) applies, uniformly in v. Zero requires no action. Every positive $a_i$ is even and at most $d/2+2$. Each tagged label sees at most $u<4h$ forbidden columns on this support, and the forbidden set on it has at most $nu$ columns by summing at any one pair. These satisfy all local and total bounds of DM for $n_0(k)$ large enough. No compulsory columns are needed. The partition gives each support exactly one such task, so these local choices do not conflict. The index accumulated at each pair-label is $u+\lambda\sum_i a_i=t$.

## 3. Fixed G at large v, with every simple multiplicity allowed

There are now only finitely many n below $n_0$, hence finitely many isomorphism types of G to consider. Fix one. Again reduce to $0\le t\le P/2$. This time put $u=t\bmod(d\lambda)$. It is admissible since $d\lambda$ gives the divisibilities and d is even whenever the extra parity test matters. There are finitely many u.

### 3a. Distinct ordinary supports for the small remainder

For $u>0$ apply the superpure conclusion of the Lamken–Wilson–Hartmann theorem as stated in [Chee et al. Theorem 3](https://arxiv.org/pdf/1401.3925#page=2). Use the fixed palette $G\times[u]$. Take the family of all bidirected k-cliques with a signing and color $(g_i g_j^{-1},s_{ij})$ on each directed edge, with slots chosen independently by arc. Superpurity here means any two chosen copies share at most two points. The following checks give its hypotheses.

* With independent uniform potentials and slots every color has the same positive expected number of arcs. The distribution has full support on the family, so scaling gives a strictly positive rational combination for the all-ones vector.
* For the required degree vector take $v-1$ copies of every outgoing color and partition into groups of $k-1$, possible by the first test. Fix a central potential and assign arbitrary outgoing labels and slots, then take the same slots on the reverse arcs. The incoming colors are obtained by inversion, so their totals also equal $v-1$.
* Ignore the slots for the total arc vector. Let $e_{[x]}$ record one undirected pair with inverse orbit $[x]=\{x,x^{-1}\}$, mapping to one directed arc of each label x and $x^{-1}$ (two if they coincide). The desired vector is the image of $uF\sum_{x\in G}e_{[x]}$. Work modulo the integer span of all signed clique orbit-count vectors. Then $he_{[1]}=0$. Set $f(x)=e_{[x]}-e_{[1]}$. One changed potential gives $(k-1)f(x)=0$. Two changed potentials, after subtracting the two single changes, give $f(xy^{-1})=f(x)+f(y)$. In particular $2f=0$ and f is additive. It vanishes for k even, and otherwise factors through $A/2A$ with $A=G/G'$. The same parity test as in [FIXED](FIXED.md) annihilates the sum of the f terms. The identity contribution vanishes since $h\mid nuF$.
* Restore slots arbitrarily on the signed integer combination. The total for each base label is $v(v-1)u$. Differences of patterns changing just one arc provide any transfer between slots of the same label, since that label appears in some pattern. Make every slot count $v(v-1)$. To pass from the integer span to the theorem's gcd convention, add enough copies of the strictly positive integral uniform combination obtained by clearing denominators in the first bullet. The resulting nonnegative uniform target and the added uniform target are both divisible by the gcd, so their difference is too.

The decomposition on v points now supplies a signed index-u system, by forgetting slots and reading either orientation. Its ordinary supports are all distinct because $k\ge3$. They form an ordinary design of index $nu$. For $u=0$ take the empty family.

### 3b. Partitioning the unused supports

Remove those supports from the complete k-graph, leaving a simple 2-design of index $D-nu$. Apply [Keevash Theorem 7.10](https://arxiv.org/pdf/1802.05900#page=58) to this remaining k-graph with parameters $q=k,r=2$ and target index $\lambda$. Use the complex of all injections on [k]. The required $Z_i=\lambda\binom{v-i}{2-i}/\binom{k-i}{2-i}$ are integral for $0\le i\le2$. Each i-set has remaining degree $(D-nu)Z_i/\lambda$, a multiple of $Z_i$ by $\lambda\mid D,nu$.

For [extendability, Definitions 2.9–2.10](https://arxiv.org/pdf/1802.05900#page=11), every additional required k-face has at least one free vertex. Each $(k-1)$-set lies in at most $nu$ removed supports, since $k-1\ge2$. Given an injection on the roots, among all extensions on b free vertices the failures at a specified new face are $O_{k,n,u}(v^{b-1})$ by exposing one free vertex last. The number of vertices and faces is bounded in terms of the fixed rank in Theorem 7.10. Thus $(1-o(1))v^b$ injections work, also when some further faces have no additional restriction. For no free vertices the conclusion is immediate. This verifies the condition for a sufficiently small fixed positive $\omega$ as v grows. Edge multiplicities are at most one. This argument requires n and u bounded before v increases.

We obtain $(D-nu)/\lambda$ ordinary index-$\lambda$ layers. Select $(t-u)/(d\lambda)$ layers and use every signing on every support in them. These layers exist in sufficient number as soon as $D\ge2nu$, since $t\le Dd/2$. The added index is $t-u$. Their supports avoid all the remainder's supports, so the combined solution is simple.

## 4. Repeated blocks and the last bounded parameters

When v or n is sufficiently large, the least positive admissible signed index is at most $2\lambda\le4h$ and below P. Stack a simple solution of that index to reach every admissible t with repetitions. There remain finitely many pairs (G,v) up to isomorphism.

For such a pair take the free abelian group with generators $E_{ij}(x)$ for $i<j$, $x\in G$ and quotient by all signed block incidence vectors. The identity-label part $nt\sum E_{ij}(1)$ vanishes by the integer clique calculation in [README](README.md). Set $f_{ij}(x)=E_{ij}(x)-E_{ij}(1)$, with opposite orientation $f_{ji}(x)=f_{ij}(x^{-1})$. Comparing two changed potentials against the single changes on any support containing both gives $f_{ij}(xy^{-1})=f_{ij}(x)+f_{ij}(y^{-1})$. Hence each coordinate factors additively through A. Single changes now kill all support gradients. The gradient calculation in README annihilates the centered portion of the demand. Thus admissibility implies a signed integer representation of the desired counts.

For each admissible residue modulo P choose an integer representation at its least nonnegative representative, possible since P passes the tests. Adding one of every signed block increases the index by P and adds one to every coefficient. Hence sufficiently large admissible indices admit nonnegative representations. For these finitely many pairs simple designs need only be considered at $t\le P$, a bounded set. Taking the maximum of the finitely many thresholds yields the claim.

