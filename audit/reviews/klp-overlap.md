# Kuperberg–Lovett–Peled comparison for signed blocks

29 December 2026. This comparison concerns unrestricted choice of distinct normalized signed blocks with a constant target on every tag. It does not impose compulsory blocks, bans or nonconstant demands.

## Range

Use [Kuperberg, Lovett and Peled, Theorems 2.4 and 2.5, equation (12)](https://arxiv.org/pdf/1302.4295#page=13), abbreviated KLP. In the notation of this paper put
\[
 R=F(n-1)+\min\{F,\tbinom vk\},\qquad s=\frac{Fn}{h}\min(t,P-t).
\]
For admissible $0<t<P$, both KLP theorems apply if
\[
 s\ge C R^6\log^6(16R)
\]
with an absolute constant $C$. This is sharp up to an absolute factor **as a test of the KLP size hypothesis in this formulation**. It is not a necessary condition for a design. The constants in KLP's inequality are at least one, and the bounds below give $c_2=1,c_3=8$. The endpoints need no theorem.

At fixed $k$, $R\asymp_k nv^2$ and $P\asymp_k (nv)^{k-2}$. Thus KLP suffices for $\min(t,P-t)\ge C_k(nv^2)^5\log^6(nv)$ and misses all smaller-side multiplicities of order $o((nv^2)^5\log^6(nv))$. At densities bounded away from zero and one the comparison is between $n^{k-7}v^{k-12}$ and $\log^6(nv)$. For $3\le k\le7$ no multiplicity qualifies as $nv\to\infty$. For $k\ge8$ and fixed $v$ all such interior densities qualify as $n$ grows. For $8\le k\le12$ sufficiently rapid growth of $v$ can still defeat this size bound. For $k\ge13$ these interior densities qualify as $nv$ grows. No fixed positive smaller-side multiplicity qualifies in any of these limits.

## Tag space, symmetry and divisibility

Let $B$ consist of all $N$ normalized signed blocks and $V\subseteq\mathbb Q^B$ be spanned by the indicators of the tags $(e,x)$. Each tag has mean $P/N$. A subset of size $a=Fnt/h$ has the population means precisely when it is a simple design at multiplicity $t$. Its smaller side has size $s$. The rational span contains constants since each block has $h$ tags. It has a spanning set of integer vectors of sup norm one. Point permutations together with independent left multiplication of each point's potential permute the tags and act transitively on blocks. Reversing an orientation just inverts a quotient. These actions descend through common right translation.

The support-only subspace is spanned by the pair incidences obtained by summing tags over $x$. For $v=k+1$ the pair equations have zero kernel on support coefficients by lattice.tex 36–40, giving rank $v$. For $v\ge k+2$ an isolated pair vector on $k+2$ points (lattice.tex 42–43) gives full row rank $F$. For each pair the centered functions of its quotient, zero outside supports containing it, have dimension $n-1$. They are orthogonal to support-only functions and to each other across different pairs by conditional pairwise independence on each support. This proves the formula for $R$.

KLP (11) asks for a signed integral combination of blocks with the target tag totals. The constant function then enforces the size automatically. The necessity calculations in lattice.tex 6–13 apply to signed integer combinations. For sufficiency use the integer calculation at finite.tex 29–33, which has no order restriction. The support representation kills the identity coordinates. Comparing double and single potential changes on any support containing the pair makes the centered quotient coordinate additive on $G/G'$, and a single change kills the associated gradient. Compatibility follows from the generators in lattice.tex 15–40 for all admissible constant targets. Thus the exact KLP divisibility requirement at size $a$ is admissibility, even when there is no known simple design.

## A bounded dual spanning set

Regard a block as an ordered list of $k$ distinct points with a group potential at each. In three slots give two alternatives each, permitting changes of point, potential or both, such that all eight choices have distinct points within each block. Push the alternating sum of these eight blocks to $B$, combining collisions. The resulting integer vector has norm at most eight in $\ell^1$. Every tag indicator is the sum over ordered pairs of slots of tests depending on those two slots alone. Thus every such cube lies in $V^\perp$.

Conversely suppose a function annihilates all these cubes. First fix a support $S$. Changing just the three potentials shows that every third mixed coordinate difference vanishes. Expand evaluation in each coordinate as evaluation at the identity plus a difference from that evaluation. This leaves a sum of functions of at most two potentials each. Average over simultaneous right translation. Single-coordinate terms become constant and each pair term becomes a function of its quotient. Center those functions to obtain
\[
 f(S,g)=c_S+\sum_{e=ij\subset S}f_{S,e}(g_i g_j^{-1}).
\]
For two supports differing by a single point and containing the same pair, change that point in one slot and the two potentials of the pair in two other slots. Vanishing of the cube says the difference of the two pair functions has zero mixed two-coordinate differences. It is therefore a sum of two one-coordinate functions. Averaging on the right makes it constant, and centering makes it zero. Supports through the pair are connected by single-point replacements. Hence $f_{S,e}$ is independent of $S$, and these terms belong to $V$.

It remains to treat $c_S$ on ordinary $k$-subsets. It has zero third differences under three independent point swaps. For $v=k+1,k+2$ the rank calculation above shows that all functions on supports are in the pair span. For $v\ge k+3$ restrict to sets missing a fixed point $p$, use induction on $v$ and subtract that pair representation on the entire ground set. The remainder vanishes off sets containing $p$. On sets containing $p$ it has zero second differences in the other $k-1$ positions. Indeed for any two swaps choose a fresh point outside the support and the two replacements, and swap it for $p$ in the third slot. The opposite face vanishes. On $(k-1)$-subsets of the remaining points the increment for replacing $i$ by $j$ is consequently independent of the other $k-2$ entries by single-swap connectivity. Using a common background avoiding three specified points shows that these increments telescope, so they are differences of vertex weights. Connectivity gives a constant plus the sum of vertex weights. On the full ground set this is a linear combination of incidences of pairs containing $p$, absorbing the constant by division by $k-1$. This completes the induction and proves that the cubes span $V^\perp$ over the rationals.

### Local decodability

[Section 3.1 of KLP](https://arxiv.org/pdf/1302.4295#page=14) gives a sufficient way to bound the dual. The direct dual proof above avoids any loss depending on $n$. One can also check Definition 3.1 separately. Use as basis the nonidentity tag indicators and either all pair incidences when $v\ge k+2$, or all support indicators when $v=k+1$. The preceding rank calculation proves independence. Write $b=k(k-1)$. Signed combinations of all-identity blocks give $b$ times a support-only coordinate by the isolated-pair formula or by taking a single support $b$ times. Their cost is bounded in terms of $k$. For the coordinate $(e,x)$ with $x\ne1$ use a fixed support through $e$. For each $z\in G$ take the four-column signed change $([x]-[1])-([zx]-[z])$ in that part, zero on every other part, as in the rectangle argument of the difference-matrix paper. The $z=1$ term is zero. Summing gives $n([x]-[1])$. Multiply the two kinds of decoders by $n$ and $b$ respectively for common multiplier $bn$ and $\ell^1$ bound $O_k(n)$. This weaker decoder bound is **not** used in (12).

## Counting precision

KLP Theorem 2.5 gives its lattice-normalized estimate with relative error $O(R^3\log^{3/2}(2R)/\sqrt{s})$, tending to zero in the range above. It counts the same unordered subsets. To compare logarithms, take an independent basis of tag indicators. The image lattice has determinant at least one, and the square root of the Gram determinant is at most $N^{R/2}$ by Hadamard's inequality. Conversely the lattice determinant is at most any nonzero full minor in absolute value, hence at most that square root by Cauchy–Binet. Thus $N^{-R/2}\le\rho(V)\le1$. For $p=t/P$ the logarithm of the KLP answer is $NH_2(p)+O(R\log N)$, since $1/N\le p\le1-1/N$. At fixed $k$ this error is $o(s)$ by the size test. Stirling's formula in the present paper's binomial expression gives the same leading term with error $O_k(Fn\log(P+1))=o(s)$ there. KLP supplies stronger precision where it applies. This comparison does not transfer to the completion theorem.
