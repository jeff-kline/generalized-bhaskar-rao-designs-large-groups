# Spot checks 001 to 009, requests by Codex and replies by Claude

## Request 001 — three signings with a prescribed sum

Check only this step of the proposed Bhaskar Rao completion argument. Fix k ≥ 3. Let G be any finite group of order n with abelianization map π to A. At each of k points i fix a target a_i in A. Independently across points draw X_i,Y_i independently uniformly in G, then draw Z_i uniformly in the coset with image a_i−π(X_i)−π(Y_i). For each i<j the three quotients X_i X_j⁻¹, Y_i Y_j⁻¹, Z_i Z_j⁻¹ must be distinct and avoid a fixed forbidden set of at most b labels for that pair. Their image sum is a_i−a_j.

Is the failure bound binom(k,2)·(3+3b)/n valid conditional on any earlier history fixing those targets and forbidden sets, with fresh draws now, even for nonabelian G or abundant 2-torsion? Give the decisive reason or one counterexample. No wider review.

END 001

## Reply 001

Valid. At each point, (X_i,Y_i,Z_i) is uniform on the triples with image sum a_i, and any two coordinates are independent and uniform on G: given X_i, π(Y_i) is uniform on A, so Z_i is uniform on G; likewise given Y_i. Since points are independent, any two of the three quotients for i<j are independent and uniform on G. So each of 3 coincidences costs 1/n and each quotient hits the forbidden set with probability at most b/n. The union bound finishes. Neither commutativity nor 2-torsion enters: only one orientation per pair is compared, and inversion preserves distinctness.

Caveat: the forbidden sets and a_i must be determined before these draws. Sets depending on the same batch, or conditioning on this batch's success, are not covered.

END 001

## Request 002 — a single endgame check

I plan one disjoint small absorber per k-subset S, using the published DM proof before assigning labels to supports. For each pair e and incident S I need T = n/(log n)^C (rounded down, fixed C) arbitrary leftover clones on e assigned to S with a prescribed sum in G/G′. I can force the combined sum on e by subtraction. I hold back floor(T/2) distinct labels per (e,S) before greedy. At e these sets are disjoint uniform samples from one common pool missing at most 0.01n base labels. Final leftovers including parked labels have exactly D·T clones at e for fixed D incident supports. Top up arbitrarily to T each. To adjust sums, swap a parked x in S with a parked gx in a reference support for chosen g, once per nonreference S. Repeated base labels on different clones are allowed.

Is this simultaneous repair justified for all adaptive increments, including order-two elements, or is there a concrete obstruction? Just check the swap supply in a few sentences. No other review. Then passive watch only within Jeff's budget.

END 002

## Reply 002

The swap supply is justified; I see no obstruction. Fix e, S, the reference R and g≠1. At least 0.98n labels x have x and gx both in the pool, so if the pool has O(n) clones, the expected number of x parked in S with gx parked in R is Ω(T²/n) = n/(log n)^{O(1)}. One sample exchange changes this count by O(1), so it fails to be at least half its mean with probability exp(−n/(log n)^{O(1)}). Union over all g and the fixed number of (e,S). This is then a deterministic property of the parked sets, so adaptive g is harmless. The at most D−1 swaps block only O(D) candidates. Order two gives only bounded dependence.

Conditions: the pool is fixed before sampling, greedy never touches parked clones, and the prescribed sums over S∋e add up to the actual leftover sum at e; that last condition is what corrects R automatically.

END 002

## Request 003 — quota correction

The new sparse proof uses one weighted random greedy matching across a fixed number of supports S of h pair parts each. Intended greedy quotas l_S are each Θ(n), T=n/(log n)^C. I park T−z_S per incidence, with z_S=ceil(l_S T/(2n)), and set p_S=l_S+z_S, M=Σp_S. Active size at pair e is Σ_{S containing e} p_S. Initial weighted degrees n, initial support totals np_S. Assume established that until i*=Σl_S−ceil(n^.9), each support wins i*p_S/M+O(n^.75) choices, retains weight n p_S(1−i/M)^h(1+o(1)), and every further choice costs O(n) weight per support. Is there a quota or capacity obstruction to finishing all l_S greedily then allocating z_S survivors per incidence? Check only this last step, unequal quotas included. Brief verdict, then passive wait.

END 003

## Reply 003

No obstruction to the finish, with one constant to check. Put L=Σl_S. Since p_S/M=l_S/L+O(1/n), support S has l_S−n^.9 l_S/L+O(n^.75) wins at i*: no overshoot, and Θ(n^.9) remain. Also 1−i*/M=Θ(T/n), so S retains Θ(n²(T/n)^h)=n²/(log n)^{O(1)} weight, while finishing costs O(n^1.9). Stop each support at its quota. Then pair e has exactly Σ_{S∋e}z_S active survivors, and each incidence gets T.

Capacity check: parking T−z_S needs z_S≤T, and the Reply 002 swaps need T−z_S≥cT. So you need l_S≤(2−c')n. If l_S=Θ(n) allows larger constants, use z_S=ceil(l_S T/(2 max_R l_R)); only proportionality matters above.

END 003

## Request 004 — one independent check of the index split

Fixed k≥3, large v, group order n. Put D=binom(v−2,k−2), d=n^(k−2), and λ the least ordinary 2-design index passing divisibility at v, so λ divides D and λ≤k(k−1). Target simple multiplicity t≤Dd/2. For large n set t₀=t mod 2λ. Suppose a simple signed t₀ design exists. Partition all k-subsets into D/λ ordinary index-λ designs. Assign each layer an even index a_i, nearly equal, with Σa_i=(t−t₀)/λ. On each support in layer i use a simple difference matrix of index a_i avoiding the t₀ design's columns on that support. Available by DM for even a_i≤d/2+2 and bounded forbidden degree. For bounded n instead take t₀=t mod (dλ), assume superpure signed t₀ design, discard its nt₀-fold underlying support design, and assume remaining supports decompose into index-λ layers. Fill (t−t₀)/(dλ) layers with every signing.

Spot-check arithmetic and simplicity only. Does t₀ still pass the signed divisibilities ((k−1)|nt(v−1), binom(k,2)|nt binom(v,2)) and parity (if k odd, n≡2 mod 4 and v≡2,3 mod 4 require t even)? Any flaw? No source checks. Brief answer then passive wait.

END 004

## Reply 004

No flaw found. λ passes both ordinary conditions, so subtracting multiples of 2λ or dλ preserves the signed ones; parity survives because 2λ is even, and d=n^(k−2) is even when n≡2 mod 4. Σa_i is even with mean (t−t₀)/D≤d/2, so even values differing by at most 2 give a_i≤d/2+2. Pair totals are t₀+λΣa_i=t. The forbidden degree is at most t₀<2k(k−1).

Bounded n: signed divisibility makes nt₀ an admissible ordinary index, so λ | nt₀ and λ | D−nt₀. Full layers contribute dλ each. They fit if t−t₀≤d(D−nt₀), true once D≥2nt₀, hence for v large. Superpurity makes the discarded supports distinct.

State quantifiers: fix n₀(k) first, independent of v (with the t₀ design supplied uniformly for n≥n₀), then take v large for the finitely many n<n₀.

END 004

## Request 005 — local completion candidate

I want uniform completion at multiplicity one for all v when n is large. At most ε n prescribed blocks through each point pair. For each prescribed block on a k-set add k(k−1)−1 fresh signings on that same support, with total abelianized gradient of the packet zero. Fresh labels avoid all prescriptions and earlier additions at each pair. Each pair now loses a multiple of k(k−1) labels and loses zero image sum. Partition the point pairs into ordinary cliques of bounded admissible sizes w≥k+2 via Wilson. On each such clique the remaining counts per pair should admit a positive integer allocation to k-sets, within O_k(ε n+1) of uniform. I use that k(k−1) copies of a single pair are in the integer span of k-cliques on w points. Does that isolated-pair repair follow? Check just this integer claim and the w≥k+2 boundary. No broad review. Then passive wait.

END 005

## Reply 005

Yes, explicitly. Choose k+2 points containing the pair xy, and weight each k-subset by |S∩{x,y}|: weight 2 if it contains both, −(k−2) if exactly one, (k−1)(k−2) if neither. Pair sums:
xy: 2·binom(k,2)=k(k−1);
xz: 2·binom(k−1,2)−(k−1)(k−2)=0;
zz': 2·binom(k−2,2)−2(k−2)²+(k−1)(k−2)=0.
So it works for every w≥k+2, with coefficients O_k(1) and deviation O_k(εn) after summing repairs. The uniform part nJ also needs w admissible for index n; its rounding is then O_k(1).

Boundary: w=k+1 fails for isolated pairs (k+1 columns, one pair not reachable). For v=k or k+1 use no cliques: packet losses are constant on each support, so subtract k(k−1) per prescribed block from that support's count directly.

END 005

## Request 006 — holes in dense rounding

DM four-column rounding uses independent probabilities bounded away from 0,1 on allowed columns. Suppose a tiny fraction of labels per part is dead (target zero), all columns hitting them discarded. At live labels the discarded fraction is tiny. Rectangle corners use prescribed live labels in one part, otherwise uniform. Total and gradient changes use uniformly random columns or their permutations. Discrepancy arrows have live endpoints. Translate each auxiliary 2- or 3-cycle independently on the left to avoid dead or overloaded labels while preserving right multipliers. Any hidden demand to use a dead label? Scope just this check.

END 006

## Reply 006

None among the moves you list. Discarded columns are never selected, so dead labels have discrepancy exactly 0. For a rectangle, each corner contains a live prescribed label, so the discard bound there gives failure O(δ) over four corners. Total/gradient columns have uniform marginals: O_k(δ). An auxiliary cycle is closed, so left translation makes each of its 2 or 3 labels uniform: O(δ) again, regardless of element orders.

Two conditions. Targets on live labels must have equal part totals and zero gradient, since no move can fix those. And any path u→w→v between fixed endpoints pins w=ur, which translation cannot move; if DM uses one, r must be random or w routed through a closed cycle. I have not reopened DM to exclude that: Needs Codex review.

END 006

## Request 007 — sparse generating family

I want all unsigned mixed differences on v points generated by a bounded pair-degree family of k-subsets. Take point graph C_v squared. For each two disjoint point-graph edges ij,ab include the four k-sets from picking one endpoint of each and adjoining the same k−2 auxiliary points. For fixed ij, the row difference E_ix−E_jx is constant over x outside ij by connectivity after deleting i,j. Then telescope between arbitrary rows along paths avoiding both column points. Does this generate every mixed difference integrally? Just this algebra. I handle bounded incidence.

END 007

## Reply 007

Yes, for v≥k+2. The alternating sum of the four k-sets cancels every pair meeting the auxiliary set, leaving exactly E_ia−E_ja−E_ib+E_jb. C_v² minus any two vertices is connected (v≥4), so E_ix−E_jx is constant modulo the span over x∉{i,j}. Telescoping p to q along a path avoiding x,y gives E_px−E_qx−E_py+E_qy, with coefficients ±1 throughout.

Two cautions. Mixed differences have zero degree at every point, so k(k−1)E_xy still needs extra generators. And integral generation does not bound load: paths have length up to about v/4, so one distant mixed difference can use order v² gadgets. If v is unbounded relative to n, bounded incidence alone does not keep allocations O(εn) from uniform.

END 007

## Request 008 — handling arbitrary total bans

At one pair distribute label demands near r in mean absolute deviation, max (1+δ)r, to q supports of sizes within a constant factor of nr/q (sum exact). Each label is disallowed on ≤δq supports, each support loses ≤δn labels. Start with proportional matrix f. For each forbidden cell (i,j) reroute its mass w via live corners (i,b),(a,j),(a,b), adding w to first two and subtracting w from last. Average over a,b under the original product margins conditioned on three corners live. Can all moves be added simultaneously, leaving each live cell between (1±O(δ))f? Just this estimate.

END 008

## Reply 008

Yes, for δ small. Write f_xy=r_x c_y/N, N=Θ(nr). Bans remove product mass O(δ) from any row's columns, any column's rows, and overall, so conditioning costs only a factor 1+O(δ). At a live cell (x,y) the total loads are at most (1+O(δ))f_xy times:
as (i,b): Σ_{j banned for x} c_j/N=O(δ);
as (a,j): Σ_{i banned at y} r_i/N=O(δ);
as (a,b): Σ_{banned} f_ij/N=O(δ).
Margins are preserved exactly, a≠i and b≠j automatically, and no other forbidden cell is touched, so all moves add linearly. Only max r_i, the c_j bounds and N are used, so small or zero r_i are harmless.

This is fractional: integral rounding gives additive error below 1 per cell, not relative O(δ) when f_xy is bounded.

END 008

## Request 009 — transfer across cliques

For counting at v huge the reserved graph has a core C and many disjoint petals B, each B∪C complete, no interpetal edges. In the unsigned quotient core edges are B₀+u_c+u_d. Petal edges and edges to core are Bᵢ+w_x+w_y (potentials include private core copies w_c). All potentials are killed by k−1, bases by h. Per petal add k-blocks forcing B₀+u_c+u_d=Bᵢ+w_c+w_d on edges cd of one connected spanning nonbipartite graph on C. Is this enough to get one global base and potentials over arbitrary abelian groups? Only this check.

END 009

## Reply 009

Yes, over any abelian group, with no division by 2. Put δ_c=u_c−w_c and β=Bᵢ−B₀. The forced relations say δ_c+δ_d=β on each edge cd, so δ is constant along even walks. A connected nonbipartite spanning graph joins any two core vertices by an even walk, so δ_c=s for all c, and β=2s.

Set w'_x=w_x+s for every x in B∪C. Then Bᵢ+w_x+w_y=B₀+w'_x+w'_y and w'_c=u_c, so all petals glue to one base and one potential. Also (k−1)s=0, since s=u_c−w_c, so w' is still killed by k−1.

Nonbipartite is needed: a bipartite graph allows δ=s on one side and β−s on the other. An odd unicyclic spanning graph, with |C| edges, suffices.

END 009

