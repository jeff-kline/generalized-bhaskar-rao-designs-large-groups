# Completing partial generalized Bhaskar Rao designs uniformly in the number of points

Private proof, 29 December 2026. This strengthens the large-group part of [UNIFORM](UNIFORM.md). It gives a separate route to that part without large sets of ordinary designs. The fixed-group part of UNIFORM is unchanged. See [FIXED](FIXED.md) for conventions, in particular $d=n^{k-2}$, $D=\binom{v-2}{k-2}$, $h=\binom k2$, $P=Dd$. Put $b=2h=k(k-1)$.

**Claim.** For each fixed $k\ge3$ there are positive $\eta$ and $n_0$ depending only on k with the following property. Let $n=|G|\ge n_0$, $v>k$ and $0\le t\le P/2$ be admissible. Let U and V be disjoint sets of compulsory and forbidden normalized signed blocks. Suppose

* through every point pair e there are at most $\eta nt$ compulsory blocks, and through every pair-label $(e,x)$ there are at most t compulsory blocks,
* within **each** k-subset S there are at most $\eta d$ members of $U\cup V$ through each of its pair-labels.

There is a simple index-t solution containing U and disjoint from V. For $P/2<t\le P$ impose these conditions after interchanging U,V and replacing t by $P-t$. This follows by complementation. At t=0 take the empty solution. In particular one may prescribe on the order of $v^2nt$ blocks when the local conditions hold. The theorem allows saturation of individual labels. It does not authorize an entire k-subset to be banned.

## 1. A local list lemma including depleted labels

On k points let y be a compatible nonnegative integer demand in the sense of [DM, Theorems 2 and 3](../../difference-matrices-large-groups_release/paper/results.tex). Write $\mu$ for the common total divided by n. For some $\xi>0$ depending only on k it suffices, for all sufficiently large n, that
$$
 \max_{e,x}y_e(x)\le 3d/4,\quad
 \max_e\sum_x|y_e(x)-\mu|\le \xi n\mu,\quad
 \mu\ge M_k,\quad
 \max_{e,x}y_e(x)\le 2\mu.
$$
One can realize y simply while avoiding a ban of maximum tagged degree $\xi d$. Here $M_k$ is a sufficiently large constant. The last bound is convenient at small means. At $\mu\le\varepsilon_k d/8$ use DM Theorem 2 with reference $\lfloor\mu\rfloor$, taking $M_k$ large and $\xi$ small compared with its error tolerance.

Here are the details at $\varepsilon_k d/8\le\mu\le3d/4$. Fix $\alpha=\varepsilon_k/8$. Choose a small constant $\tau$ depending on h and $\alpha$, then $\xi$ sufficiently small depending also on $\tau$. Mark labels with $|y_e(x)-\mu|>\tau d$ as exceptional. Each part has at most $(\xi/\tau)n$ such labels. Fill each exceptional label completely in turn, using only allowed columns with no other exceptional label. Avoid ordinary labels with current load at least $\tau d$. At most $h(\xi/\tau)nd$ columns will be used, so each part has at most $h(\xi/\tau^2)n$ overloaded labels. Conditional on the chosen exceptional label, each other label is uniform in its part. Thus fewer than $d/8$ choices are excluded by these restrictions and the original ban, and at most $3d/4$ have already been used at that label. This greedy step respects all capacities, since an ordinary label needs at least $(\alpha-\tau)d$ copies and incurs at most $\tau d+1$ load.

The residual demand is compatible by subtraction. It is zero on exceptional labels (now dead), and within $2\tau d+1$ of $\mu$ elsewhere. Keep only unbanned columns entirely on live labels. This also excludes the previously used columns. At any live label the discarded fraction is at most $\zeta=\xi+h\xi/\tau$. On the space of equal-total vectors supported on live labels, let Q take the sum of column values through a live label divided by d and let I denote the retained mask. The right inverse R of the full conditional means, with targets extended by zero, is
$$Rz(C)=\sum_{i\in C}z_i-(h-1)\bar z,$$
where $\bar z$ is the common mean over all n labels. Pairwise independence gives $QRz=z$. The operator QIR maps the space into itself and differs from the identity in sup norm by at most $2h\zeta$. Starting from constant $\mu/d$ on retained columns the error in the target degrees divided by d is at most $2\tau+1/d+\zeta$. Correct it by $IR(QIR)^{-1}$ applied to this error. For small enough constants the resulting probabilities lie in $[\alpha/2,1-\alpha/2]$ on all retained columns.

We use the following extension of [DM, four-column rounding lemma](../../difference-matrices-large-groups_release/paper/trade.tex). The lemma's correction works for a target and sample supported on live labels, when in each part at most $n/16$ are dead and at each live label at most $d/16$ columns are discarded. Here every column hitting a dead label is discarded. These are the changes needed to the proof.

1. Only require the rectangle event when its four designated entries $x,xt,z,zt$ are live. Each corner is uniform through the corresponding live entry. For the other two proposal types each column is marginally uniform, and the total discarded fraction is at most $1/16+1/16$. The probability lost to discards for a proposal of any type is at most $1/4$. The bounded differences estimates, including the union over prescriptions, apply unchanged. Only retained columns have random bits.
2. Total corrections and the gradient correction automatically stay live on successful proposals. Pair the remaining discrepancies to get arrows with live endpoints. Their multipliers multiply into the commutator subgroup. Append the cancelling two-cycles of the DM proof to close the word and triangulate the closed walk there. Its intermediate vertices may be dead as formal group elements. They never have to be used as labels. All auxiliary cycles in both lists have length two or three and can be separately left-translated, preserving right multipliers. Exclude dead labels as well as those with at least $d^{3/4}$ assigned cycle positions. A uniform translation then fails with probability at most $3/16+o(1)$ for each successive cycle. The original discrepancy arrows stay fixed.
3. Match equal multipliers and use the rectangles now covered by the event. The bounds on loads and previously changed columns are unchanged, as every successful proposal is already live. In particular the two subsequent rejection costs $O(hd^{-0.15})$ and $O(d^{-0.25})$ are $o(d^{-1/8})$.

Independent sampling with the displayed probabilities has discrepancies at most $3\sqrt{d\log d}$ with high probability by Hoeffding and a union bound over $hn$ labels. The extended correction therefore gives the required exact solution. This is an adaptation of the proof of DM, not a direct instance of its interior theorem.

## 2. From support sizes to labels

For $t>0$ we may replace the prescribed U by a larger compulsory set A. Write $L_e$ for its number of blocks through e, $r_e(x)=t-\deg_A(e,x)$ and $m_e=nt-L_e$. We will have $0\le r_e(x)\le t$, $0\le L_e\le b\eta nt$ and a small enough local ban $A\cup V$. Seek nonnegative integers $a_S$ with
$$ \sum_{S\supset e} a_S=m_e .$$
Require that the vector of image sums of the residual lists is a sum of gradients on the **positive** supports. Assume first that all positive means $\mu_S=a_S/n$ are sufficiently large constants or larger, and $\mu_S\le 3d/5$.

At each pair split its demand fractionally, giving support S entry $a_S r_e(x)/m_e$ at x. Round to floors or ceilings preserving all margins by alternating cycles of nonintegral entries. Each entry is at most $\mu_S/(1-b\eta)+1$. The total absolute deviation of a list from $\mu_S$ is at most
$$
 n+2a_S L_e/m_e .
$$
In particular every list contains more than $3n/4$ distinct labels, for small enough $\eta$ and sufficiently large minimum mean. Transfer image sums between consecutive lists as in [FIXED §2](FIXED.md). Each list participates at most twice regardless of how many supports there are. This adds at most 2 to any entry and 4 to its total absolute deviation. The bounds of §1 follow for $\eta$ small and the minimum mean large. Apply §1 on each support with the ban $A\cup V$. Since the mean lower bound and local tolerance are independent of v, arbitrarily many separate choices cause no loss.

For $t\le(\log n)^{10}$ we will instead have a fixed bounded point set with every support size at least a fixed fraction of $nt$. Use [SPARSE](SPARSE.md) directly with the residual lists and quotas. More explicitly, start with t clones at each pair-label and delete any $L_e$ clones realizing the deficits there. No compulsory columns remain to be added inside the lemma. The proof only needs $L_e\le b\eta nt$, the displayed quota equations and the residual gradient condition. At most $b\eta n$ bases can be entirely absent in a part. Thus the reserve, parking, initial weights and greedy bounds apply with $u_S=0$, $m=nt$ and the residual $a_S$. The active counts now use $m_e$ before reserve and parking. Each part is still missing just $O(\eta m)+o(n)$ clones from m. The final gradient decomposition is by subtraction from the assumed residual one. The counting conclusion of SPARSE is not used for these depleted lists.


## 3. Bounded point counts and a partition

For any fixed $v>k$ take $A=U$. Start from the balanced integer counts of [FIXED](FIXED.md) and subtract $|U_S|$ on each support. Each such number subtracted is at most $\eta nt$. The residual sizes are thus comparable to $nt$ and the residual sums are a sum of gradients by subtraction. For large t the means are at most $d/2+O(1/n)$, and for small t we can apply the last paragraph of §2. Shrink $\eta$ to accommodate the fixed number of supports in the local ban tests. This works uniformly over any given finite list of v.

For larger v apply the partition from [UNIFORM §1](UNIFORM.md), choosing the sizes $w\ge k+2$ admissible for n and t. The same periodicity argument works for unbounded t, since the arithmetic tests depend only on residues modulo $2b$ (a period $4b$ in v suffices). Omitting $k+1$ from the allowable sizes does not affect the eventual conclusion. Take gcds directly over the truncated set, which still contains every sufficiently large admissible v. Hence the partition pieces have sizes in a fixed finite list depending only on k. Every pair belongs to exactly one piece. Write $D_w=\binom{w-2}{k-2}$.

## 4. Packaging the prescription

On each prescribed block's own support add $b-1$ distinct new blocks, so the packet of b blocks has zero image sum on every pair. Begin with all U marked, then add the packets sequentially. At each point of the support take $b-2$ independent uniform potentials, then one uniform in the coset making the sum of the b images zero (including the prescribed one). Use independent draws between points. Any two new potentials at that point are independent uniform since at least one further uniform image is available in the coset equation. Each new signed block is uniform. At any pair, any two new quotients are independent uniform.

Fix a tiny constant $\chi$ controlling the local ban in §2, then take $\eta$ still smaller. Avoid the following events in each packet.

* A new quotient coincides with another new quotient at that pair, or hits a pair-label already at global load t. The respective probabilities over the whole packet are $O_k(1/n)$ and $O_k(b\eta)$ since so far at most $b\eta nt$ blocks through the pair have been marked.
* A new quotient hits a label with marked load at least $\lfloor\chi d\rfloor$ on this support. At most $b\eta nd$ marked blocks have this support, by summing the initial local bound and allowing for packet sizes. The probability is $O_k(b\eta/\chi)$.
* A new block is already marked or belongs to V. This has probability $O_k((b+1)\eta)$ by the same support size bound and the $nd$ possible blocks.

Thus there is a successful choice. The initial local load is below the cap, and internal distinctness at each pair prevents crossing either cap. For the resulting A, $L_e=b|U[e]|$ is a multiple of b, every pair image sum of A is zero, and the local ban $A\cup V$ is at most $(\chi+\eta)d$. The residual image vector is the constant $t\sigma_G$.

## 5. Small t for unbounded v

Fix a small constant $c>0$, say $c=1/10$. If $t\le cd$, use only supports within partition pieces. On a piece of size w choose balanced integer counts $nt/D_w+O_k(1)$ through the ordinary clique calculation. For each pair e subtract $L_e/b$ times an integral vector giving b copies of e alone. To obtain this vector choose $k+2$ points in the piece containing e. Weight each of their k-subsets by $2,-(k-2),(k-1)(k-2)$ according as it contains two, one or zero endpoints of e. The resulting pair weights are $2\binom k2=b$ at e,
$$2\binom{k-1}2-(k-1)(k-2)=0$$
at a pair sharing one endpoint, and
$$2\binom{k-2}2-2(k-2)^2+(k-1)(k-2)=0$$
at a disjoint pair within the chosen points. Elsewhere they are zero.

After corrections every support in a piece has count $nt/D_w+O_k(1+\eta nt)$. Each piece is admissible, so its gradient calculation supplies $t\sigma_G$. Apply §2 piece by piece using these residual targets, even when original prescribed blocks crossed pieces. Their effects are fully represented by the pair deficits and the ban. For unbounded t in this range all positive means tend to infinity and are below $3d/5$. For polylogarithmic t the bounded-family version applies.

## 6. Large t for unbounded v

Now $cd<t\le Dd/2$. We need support counts with no tiny positive means and none reaching $3d/5$. Obtain a small compulsory contribution from every support within a partition piece. Choose a constant $\rho>0$ sufficiently small depending only on k. Choose $t'\equiv t\bmod b$ within b of $\rho d$. It passes the same tests on each piece since b is even and handles both ordinary divisibilities. Put balanced integer counts $nt'/D_w+O_k(1)$ on all its supports. This supplies all the necessary gradients. It remains to provide pair totals
$$R_e=n(t-t')-L_e,$$
positive multiples of b. We assign zero additional gradient.

**Rounding the number of sites.** Put $K=k+2$, $J=\binom{K-2}{k-2}$, $\Delta=\binom K2+\binom Kk$, $m_0=(t-t')/(\rho d)$. Give each K-subset weight $m_0/\binom{v-2}{K-2}$. The incident mass is $m_0$ on each pair and $m_0J/D$ on each k-subset. Round the weights to nonnegative integers, changing each of these loads by at most $\Delta$. To see this keep the original floor and ceiling as bounds. At every step preserve exactly those loads involving more than $\Delta$ still fractional variables. There are fewer such equations than variables, since each column has $\Delta$ incidences. Move in a nonzero kernel direction until another variable is integral. A dropped load thereafter changes by at most $\Delta$, and the fractional set only shrinks. This argument also applies to loads dropped initially.

Realize the rounded numbers as copies of K-subsets, called sites. For pair e there are $m_e^*=m_0+O(\Delta)$ incident sites, and for k-subset S at most $m_0J/D+\Delta$. Since $m_0\ge c/(2\rho)$ for large n, every pair is covered. Distribute $R_e/b$ as evenly as possible in integers over its incident sites, multiplying the results back by b. Within each site the resulting pair totals are
$$
 n\rho d\left(1+O_k(\eta+\rho/c)\right)+O_k(1)
$$
because $L_e\le b\eta nt$ and $t-t'\ge t/2$.

**Filling a site.** Start each k-subset of the site at the same multiple of b within b of $n\rho d/J$. Each remaining pair discrepancy is a multiple of b and is corrected using the explicit vector of §5 on that site, with either sign. Since K is fixed, the resulting k-subset counts on a site are
$$ (n\rho d/J)(1+O_k(\eta+\rho/c))+O_k(1). $$
They are positive. Add over sites and include the piece contributions. Every positive mean is bounded below by a positive constant times $\rho d$. For the upper bound fix a small constant $\gamma$, say $1/20$. Choose $\rho$, then $\eta$, small enough and n large enough that each site count is at most $(1+\gamma)n\rho d/J$. The mean at any support is at most
$$
 2\rho d+(1+\gamma)(m_0J/D+\Delta)\rho d/J
 \le (1+\gamma)d/2 + (2+(1+\gamma)\Delta/J)\rho d < 3d/5 .
$$
We combine all counts on a given support **before** assigning labels. No disjointness between sites is required. The pair totals and the image condition now hold on the positive supports. Section 2 gives the solution after restoring A.

All thresholds are independent of v. Choose the finite size lists and their Wilson thresholds first. Fix the local lemma constants, the tolerance for bounded families and $c,\gamma$, then $\rho$ for the rounding estimates, $\chi$ for local bans, $\eta$ sufficiently small for all requirements and finally $n_0$. All choices may depend on k. No union bound is taken over an unbounded set of points.

