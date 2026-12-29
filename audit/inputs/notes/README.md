> Research history. See [the current results and proof packages](STATUS.md) for the full investigation.

# Two reductions for generalized Bhaskar Rao designs

Private working proof, 29 December 2026. No independent review or priority claim. The earlier signed design proposal (internal note, link removed) used a separate random-list theorem. The reductions below use only the results of [Difference matrices of every index over large finite groups, v1.1](../../difference-matrices-large-groups_release/paper/main.pdf) (DM). Their scope is different from the full proposal.

Fix $v>k\ge3$. Write $h=\binom{k}{2}$, $D=\binom{v-2}{k-2}$, $n=|G|$, $d=n^{k-2}$ and $T=Dd$. A block has a k-subset as support and group labels modulo common right translation. On each pair $i<j$ every quotient $g_ig_j^{-1}$ is demanded t times. Simple means that normalized signed blocks are distinct, allowing repeated supports. The complete set of signed blocks has multiplicity T.

The arithmetic tests are
$$
 (k-1)\mid nt(v-1),\qquad h\mid nt\binom v2,
$$
and, for k odd, $n\equiv2\pmod4$ and t odd, also $v\equiv0,1\pmod4$.

**A. Completion using an ordinary design.** Fix also a positive t. Suppose an ordinary $2$-$(v,k,t)$ design exists, allowing repeated supports. Under the arithmetic tests, for sufficiently large n every simple partial prescription of at most $c n$ signed blocks respecting the pair-label capacities extends to a simple solution, with $c>0$ depending on $v,k,t$. No Hall–Paige assumption is needed. Even the case t=1 includes a group for which no support by itself can carry a full difference matrix.

**B. All but a bounded number of multiplicities at each end.** For sufficiently large n, at every $C(v,k)\le t\le T-C(v,k)$ the tests suffice for a simple solution. Here no underlying ordinary index-t design is assumed. In particular the statement holds for fixed v,k as both t and its distance from T tend to infinity. The cutoffs obtained from DM are ineffective for computations.

## Two compatibility facts

Write $A=G/G'$ additively, with projection $\pi$ and $\sigma=\sum_{x\in G}\pi(x)$. The constant vector $t\sigma$ on all edges is a sum of gradients supported on the k-subsets exactly when the parity test holds. In the quotient by these gradients, the sum of any $k-1$ outgoing copies of a given $a\in A$ at a vertex is zero. Exchange one neighbor, using $v>k$. All outgoing copies agree. Reversing the edge changes the sign, so a triangle kills twice this common class. The quotient is zero for even k, and for odd k is $A/2A$ as witnessed by the edge sum modulo two. Any map to $\mathbb Z/2$ has sum over G zero or $n/2$ modulo two. When n is twice an odd number, the sign of left multiplication by an involution gives a nontrivial map. These maps separate $A/2A$. Denote a resulting decomposition by $\gamma_S$, one gradient per support S.

Also the two divisibilities give integers $m_S=nt/D+O_{v,k}(1)$ summing to nt at every pair. Subtract $\lfloor nt/D\rfloor$ copies of every support and solve the bounded residue in the integer span of cliques. For clarity, when $v=k+1$ take $nt/(k-1)$ copies of each support. Otherwise quotient the free pair lattice by the clique vectors. Taking four cliques with a common $k-2$ set and two independently varied points gives the mixed difference relation, so $E_{ij}=b+u_i+u_j$. Indeed $E_{ij}-E_{1j}=u_i$ is independent of the third index and $E_{1j}-u_j=b$ by symmetry, with $u_1=0$. Swapping one point of a clique gives $(k-1)u_i=0$, then $hb=0$. This kills the required uniform vector. Only finitely many residues need fixed integer representations.

## A. A small correction before filling ordinary supports

Start with a prescription of size P. On each possible support S make the number of initial signed blocks the same multiple L of t, with $P+3\le L\le P+t+2$, and make their quotient sums in A equal $\gamma_S$. To do so, add arbitrary signings until three places remain, then use three whose gradient sum is the remaining target. Require all newly used pair labels to be fresh relative to the whole prescription and all earlier additions. These choices exist for small c and large n.

Indeed for the last three signings choose two independent uniform group elements at each point. Choose the third uniformly from the coset giving the desired sum of the three images at that point, independently between points. The three group elements at a point are pairwise independent and uniform. Hence at any fixed pair the three quotients are pairwise independent uniform. The probability of a collision or hitting an earlier label is at most $h(3/n+3DL/n)$ by a union bound. Earlier single signings require only the same elementary avoidance. The construction respects any concentrations already present in the prescription.

On each pair the remaining total is $t(n-DL/t)$, and its image sum is zero. Split the t copies of every label among the t ordinary blocks through the pair, deleting the $DL$ initial occurrences to leave exactly $M=n-DL/t$ labels per block. More explicitly, run the deleted occurrences cyclically through the t blocks with identical labels consecutive. At most t copies of any label are deleted, so each block starts with a set.

Pass the image sums to the last block as in [DM's layer proof](../../difference-matrices-large-groups_release/paper/layers.tex). At a step exchange an occurrence x in one list with gx in the next for a prescribed $\pi(g)$. Both supports exceed $n/2$ even after earlier exchanges. This makes every sum zero, since the last is forced. Repetitions within a list are allowed here. Each list differs in total absolute multiplicities from all ones by at most $DL/t+4$.

Now apply DM Theorem 2 with reference multiplicity one on each ordinary block separately. All its lists have size M and zero image sum, and $DL/t+4\le\delta_k n$ by taking c sufficiently small. Ban all initially selected and previously filled columns on that support. At most t such columns pass through any label by the allocation of the total demand. Individual list entries are at most t, so both the ban and simplicity conditions hold for large n. This proves A. It also bounds the number of blocks on supports absent from the ordinary design by a constant for the empty prescription.

## B. Near-uniform demands on every support

By complementing in the full set take $t\le T/2$. For each pair independently assign its nt copies to the D incident supports with prescribed sizes $m_S$. Cycle through the n labels t times and cut into consecutive pieces of these sizes. All multiplicities are $t/D+O_{v,k}(1)$. Pass the sums along the D pieces by the same exchanges, this time targeting the corresponding coordinates of $\gamma_S$. Each list participates at most twice and has all labels available for sufficiently large C. On each support, the demands y now have common size $m_S$, gradient image sum and pointwise error $O_{v,k}(1)$ from $t/D$.

Put $a=t/D$. For $a\le\varepsilon_k d/8$, DM Theorem 2 with reference $\lfloor a\rfloor$ gives simple columns once C is large. For $a>\varepsilon_k d/8$ give each normalized column c on S fractional weight
$$
 f(c)=\frac1d\left(\mu+\sum_{e\subset S,\ |e|=2}(y_e(c_e)-\mu)\right),
 \qquad \mu=m_S/n .
$$
Distinct pair labels are pairwise independent in a uniform column. Thus these weights realize y exactly, and are $a/d+O_{v,k}(1/d)$, bounded away from zero and one. DM Theorem 3 gives simple columns. Different supports cannot collide. This proves B.

## Scope and stress tests

* At v=13, k=4, t=1 use the lines of the projective plane over three elements. A applies even to large cyclic groups of even order. The ordinary blocks alone could not each carry an index-one difference matrix over such a group.
* At v=5, k=3, t=1 an ordinary design is impossible since ten pairs cannot be partitioned into triangles. A and B both miss this parameter. For large alternating groups all arithmetic tests hold. This remains a useful case for the random allocation proof (internal note, link removed).
* Neither argument is uniform in growing block size. These results have no currently identified consequence for complete real Hadamard orders.
