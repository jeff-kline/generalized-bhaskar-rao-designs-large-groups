# Reservoir completion audit

Scope is ALL-COUNTS §2, lines 26–60. I checked the proof on H for fixed k, v > n tending to infinity and integer t between 1 and $(2\log v)^{10}$. The lattice, rounding, list and sparse matching lemmas in the companion notes are inputs. This checks their application only. The random prefix, closing stage, final enumeration and external references are outside scope.

| ID | Claim | Outcome | Evidence | Must-fix? |
| --- | --- | --- | --- | --- |
| C01 | H size, line 28 | CONFIRMED | $0\le c-\tau s<\ell+\tau=o(s)$ and $\binom c2+\ell cs+\ell\binom s2=O(v^2/\ell)$. | No |
| C02 | Internal quotient, line 34 | CONFIRMED | The mixed differences in LATTICE §1 use only four supports at a time. Each squared cycle edge participates in an exchange killing $(k-1)$ times its potential difference. Connectivity and one clique give the stated torsion. | No |
| C03 | Cross edges, line 36 | CONFIRMED | The signed sum of the four incidence vectors gives $E_{ca}-E_{cb}=E_{xa}-E_{xb}$. Thus $E_{ca}-w_a-B_i$ is independent of a. One exchange then sums $k-1$ copies of $w_c-w_x$. | No |
| C04 | Disjoint core graphs, line 38 | CONFIRMED | Each previous graph costs at most three neighbors per vertex. The remaining minimum degree exceeds $c/2$ for large v, giving a Hamilton cycle. In even order any vertex has $c/2-1$ same-parity alternatives and only $o(c)$ used. | No |
| C05 | Global unsigned quotient, lines 38–42 | CONFIRMED | Writing $q_c=w_c-u_c$ gives $q_c+q_d=B_0-B_i$ on each chosen edge. Even walks equate q values and odd cycles ensure such walks between all vertices. With $q_c=z_i$, substitution of $w_x-z_i$ gives both the internal and cross formulas without division by 2. The total and vertex divisibilities annihilate the base and potentials respectively. | No |
| C06 | Gradient span, line 44 | CONFIRMED | At a, subtract gradients on supports selecting c and x. The two outgoing coordinates agree. At c, the two-core support gives $Q_C(g)+(k-2)Q_i(g)=0$. Both classes have order dividing 2 and $k-1$, so odd k identifies them even at k = 3 and even k kills them. The sum modulo $2A$ witnesses necessity for odd k. | No |
| C07 | Bounded incidence, line 46 | CONFIRMED | Each cross pair is fixed in at most four squared cycle patterns and each core pair in at most one new two-core pattern. Auxiliary uses exclude $O_k(s/B)$ points globally per petal and $O_k((B+1)s/B')$ neighbors per earlier point. Charge x as an auxiliary too. Each pattern costs at most four incidences. | No |
| C08 | Exact fractional loads, lines 50–54 | CONFIRMED | One-core sites have weight $m_0/\binom{s-1}{K-2}$. Multiplication by $c\binom{s-2}{K-3}$ gives the stated internal load, below half since $K-2=k$. Pure sites supply the remainder. | No |
| C09 | Uniform constant in support mass, line 54 | IMPRECISE | The pure core mass through a k-set is $m_0\binom{K-2}{k-2}/\binom{c-2}{k-2}$. The bound in terms of s depends on the freely fixed $\tau$ through $\tau^{2-k}$. Fixing $\tau=1/(8k)$ at line 28 suffices for the k-only notation. For every fixed allowed $\tau$ the mass still tends to zero. | No, cosmetic |
| C10 | Site rounding and coverage, lines 54–56 | CONFIRMED | A petal or cross k-set has $O_k(s^{K-k})$ possible sites of weight $O_k(m_0/s^{K-2})$. Other mixed k-sets have none. With C09 and polylogarithmic $m_0$, rounding gives multiplicity at most $\Delta+1$. Distinct incident supports number at least $J_0(m_0-\Delta)/(\Delta+1)$ and at most $J_0(m_0+\Delta)+O_k(1)$. | No |
| C11 | Residues and positivity, line 56 | CONFIRMED | Put $A_*=nt/m_0\ge n/C_0$. GLOBAL §4 residues cost $O_k(m_0)$ per pair. Non-site seeds cost $O_k(\gamma A_*+1)$. The remaining multiples of b split to $A_*(1+O_k(\xi+\gamma+\Delta/C_0+1/A_*))$ per site pair. The bounded isolated-pair corrections preserve positivity around $A_*/J_0$ for large $C_0$, small $\gamma,\xi$, then large n. | No |
| C12 | Quota cap and gradients, line 56 | CONFIRMED | On site supports the combined mean is at most $b/n+1.05(\Delta+1)d/(C_0J_0)$, below $3d/5$ for large $C_0$. Seed-only means are at most $b/n+\gamma d/C_0$. All generator supports receive positive counts, so the gradient span survives. | No |
| C13 | Large t, line 60 | CONFIRMED | The minimum mean grows as $\min(t,d)/C_0$ up to constants. After rounding and swaps ROBUST §2 gives maximum entry $\mu/(1-\xi)+3$ and absolute deviation at most $n+2n\mu\xi/(1-\xi)+4$. These meet ROBUST §1 with small enough $\xi$ and large n. Combining site counts first ensures simplicity. | No |
| C14 | Small t, line 60 | CONFIRMED | Here $m_0=C_0$, quotas are $\Omega_k(nt)$ and each pair loses at most $\xi nt$ clones, hence at most $\xi n$ whole labels. GLOBAL §6 uses only bounded incidence, the quotas, local deletions and gradient span. Each exposed partition affects $O_k(nt)$ monitors. Separate greedy choices use disjoint clone allocations and distinct supports, with no union bound over v. | No |

No refutation or open mathematical gate within this conditional scope. The sole wording issue concerns an auxiliary constant.

```
claims=14 checked=14 unchecked=none
CONFIRMED=13 IMPRECISE=1 WRONG=0 OVERCLAIM=0 GAP=0 UNVERIFIABLE=0
must_fix=0 cosmetic=1
verdict=PASS
```
