# Growing point count and adaptive matching audit

Scope covers GROWING.md with the stated supporting lemmas assumed. All line references below are to GROWING.md. The target counts unordered normalized sets on named points and group elements. With $t$ replaced by the smaller complementary multiplicity, $ha=Fnt$ and $a=Nt/P$, the required absolute log error is $o(a)$.

| ID | Claim and lines | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| W01 | Reduction and dense target, 5–15 | CONFIRMED | Complementing in the full host is involutive and both entropy terms are symmetric. For $t>L^{10}$ the Stirling error divided by $a$ is $O_k(\log(t+1)/t)$. The $a$-subset bound is at most $\exp(NH_2(t/P))$. | No |
| W02 | Sample completion, 17–21 | CONFIRMED | The residual mean is at least $t/L^3$. The two tail exponents exceed constants times $L^4$ and $d$ respectively against log test counts $O_k(L^2)$. Subtraction preserves compatibility. Writing $j=a-s$, the ratio of binomials is exactly $\binom Na/\binom{N-s}j$. Its penalty is at most $j\log(eN/j)=O_k(a/L)$. | No |
| W03 | Dense lists and entropy, 23–25 | CONFIRMED | Rounding within residue classes gives errors divisible by $b$ and at most $bh$. Local corrections affect each support only boundedly. Since $x>\epsilon d/8$, two swaps preserve full availability. Interior weights differ from $t/P$ by $O_k(1/d)$. The summed DM Theorem 3 and entropy variation errors are $O_k(Nd^{-1/64}+N/d)=o(a)$. | No |
| W04 | Sparse target, 29–33 | CONFIRMED | Expansion yields $ha\log P-Fn\log(t!)-(h-1)a(\log(P/t)+1)$ with error $O_k(at/P)=o(a)$. This equals the displayed main term. | No |
| W05 | Exposure upper bound, 33 | CONFIRMED | The mass through two distinct clones is at most $1/m$. Summing candidates containing two clones of a matched block over all exposing vertices costs at most $ha\binom h2/m$. Conditional on being first at priority $u$, ordinary candidates survive with probability $u^{h(h-1)}$. Jensen and integration give $ha\int_0^1 u^{h-1}h(h-1)\log u\,du=-(h-1)a$ with $o(a)$ perturbation independent of $F$. | No |
| W06 | Parking and initial omission, 35–47 | CONFIRMED | $R=o(T)$ and $0\le u_0M_e-z_e-R<1-u_0$. Each pair has boundedly many colors. Even if the fixed clone has a reserved base, a prohibited lift must meet at least one other reserved base. The conditional union bound over other positions is $O_k(L^{-5})$. | No |
| W07 | Balancing and degrees, 51–61 | CONFIRMED | The binomial ratio is exactly $h/D$. Relative correction in the conditional inverse scales with $p_S/m$, giving initial degree $mp_S/M_e=O_k(m/D)$ on each incident support. A second clone contributes a factor at most $1/m$ before adjustment. Summing over at most $D$ supports bounds the codegree by $O_k(1)$. | No |
| W08 | Nonintegral clock and hazards, 65–75 | CONFIRMED | The active vertex count is exactly $hB$ even for fractional $B$. Dividing the degree sum by $h$ yields total weight $B(d_i+O(\Delta_{\rm deg}))$. Codegrees only decrease. Also $d_i/B=(m/M)u^{h-2}=O_k(1)$. | No |
| W09 | Frozen degree, 75–79 | CONFIRMED | In an incident lift the first loss probability with the vertex retained is $(h-1)/B+O_k((1+\Delta_{\rm deg})/(Bd_i))$ by subtracting double hits including hits on the vertex. Multiplication by degree gives the drift after subtracting the target drop. Freezing changes the expected target drop by $O_k(d_i/B^2)=O_k(1/B)$. | No |
| W10 | Scaled supports and pairs, 75–83 | CONFIRMED | The support target is $O_k(mu^h)=O_k(d_i)$. A pair count $C_e$ has mean loss $C_e/B+O(C_e\Delta_{\rm deg}/(Bd_i))$. Up to stopping $C_e=O(mu)$, so the larger drift factor $u^{2-h}$ multiplies degree errors alone. | No |
| W11 | Adaptive extra deletions, 85 | CONFIRMED | First losses are bounded using codegrees, $h(D/m)O_k(m/D)$, or one. At a surviving clone, at most $t$ selected projections can remove extra lifts, each costing at most $O_k(t^{h-1}m/(DD_*))$. On a scaled support at most $m$ selections cost $O_k(t^h/D_*)$ each. Both cumulative bounds are $O_k(t^2)$ pathwise, including at a crossing. | No |
| W12 | Stopped variance and union, 87 | CONFIRMED | A bounded nonnegative first loss has second moment at most a constant times its conditional mean $O_k(m/B)$. The random frozen target contributes $O_k((d_i/B)^2)=O_k(m/B)$. Predictable variance is $O_k(m\log(2/u_0))=n^{1+o(1)}$. The exponential tail at $n^{0.68}$ has exponent $n^{0.36-o(1)}$ against $O_k(L^2)$ log tests. | No |
| W13 | Error propagation, 89 | CONFIRMED | Each diagonal drift contributes at most $\exp(O_k(\sum_i1/B))=L^{O_k(1)}$. First control degrees, then feed that bound to support and pair recurrences. The extra forcing costs at most $u_0^{2-h}O_k(\log L)n^{0.68+o(1)}=n^{0.68+o(1)}$. This is below the crossing threshold. | No |
| W14 | Surplus and quota completion, 93–95 | CONFIRMED | Flooring the stopping time adds less than $M_e/M=O_k(1)$ to the target. Surplus equals $m$ minus the prefix pair count and all incident $b_S+T$, hence passes the integer tests. Uniform deviation from $R$ is $o(R)$. Only $O_k(R)$ subsequent choices can touch a given tracked support, costing $o(mu_0^h)$ even at the longest horizon. | No |
| W15 | Final gradient and simplicity, 95–97 | CONFIRMED | The final $T$-lists have the gradient test by subtraction. Each swap preserves combined pair totals and changes two sums oppositely. Reserved clones are distinct, and absorber projections use at least two reserved bases while greedy projections use at most one. | No |
| W16 | Prefix likelihood, 101–106 | CONFIRMED | One step has probability $(DD_* M u^h)^{-1}(1+O_k(L^{-5})+O_k(n^{0.68+o(1)}/d_i))$. For $w=1-i_*/M\in[u_0,u_0+1/M)$, monotonicity gives $\sum_{i<i_*}\log(1-i/M)=-M+Mw(1-\log w)+O(\log(1/w))=-a+o(a)$. Replacing $M,i_*$ by $a$ in the other terms costs $O_k(aL^{-3})$. No integer factorial of $M$ is needed. | No |
| W17 | Overcount and final target, 106 | CONFIRMED | Each fixed lifted completion has at most $a!/(a-i_*)!$ ordered prefixes. Every simple set has exactly $(t!)^{Fn}$ lifts. Subtracting $\log(a!)=a\log a-a+o(a)$ and $Fn\log(t!)$ from the negative log prefix probability recovers W04. | No |

The concentration and counting checks pass conditional on the supporting results. No counterexample emerged. A variance estimate proportional to total steps would fail to give the required uniform guarantee. W12 uses the smaller conditional loss estimate. Proofs of the external inputs and supporting lemmas were outside scope.

```
coverage 17/17
unchecked IDs none
CONFIRMED 17
WRONG 0
OVERCLAIM 0
GAP 0
IMPRECISE 0
UNVERIFIABLE 0
must-fix 0
verdict PASS
```
