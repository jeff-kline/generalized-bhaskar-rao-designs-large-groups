# Global avoidance audit

Scope covers GLOBAL.md and its interfaces with LATTICE.md, ROBUST.md and SPARSE.md. Earlier results are assumed as stated. This check excludes their underlying proofs and external sources. Line references are to GLOBAL.md.

| ID | Claim | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| X01 | 16–21, prescribed systems | CONFIRMED | After subtraction the absolute error sums to the U load. The combined ban has pair load at most 1.5εnP and ban plus demand at a tag is at most (1/2+ε)P. At v=k+1 the star test forces k−1 to divide nt. Complement at t=P uses the empty residual system. | No |
| X02 | 25–39, load bounds | CONFIRMED | Each point has at most 2νvnr targeted steps. Each pair has at most 2νnr. Other steps can cross a cap only once, giving the three stated overshoot bounds. A depleted tag costs at least r in deviation plus load. | No |
| X03 | 35–39, finding a block | CONFIRMED | Point, neighbor and label failure costs are bounded by constants times ν/p, (p+ν+1/(vnr))/q and ν+q+(q+2ν+1/(nr))/s. Fixing one quotient leaves every other quotient uniform. At least 3βP/4 choices remain before these exclusions. | No |
| X04 | 41, first cleaning and bounded v | CONFIRMED | Markov gives 3ηn/ε₀ marks per pair. Every selected column touches an exhausted tag. Removing all such bans is safe. At positive tags the resulting combined fraction is at most ε₀+(1+ε₀)/2. For bounded v, ε₀D can be below the LATTICE tolerance. | No |
| X05 | 45–51, usable sites | CONFIRMED | Each bad support contributes more than λζnd banned blocks to every pair on it. Averaging the pair bound over neighbors gives the vertex bound and then the unrestricted bound. Conditioning away up to two vertices costs a bounded factor for large v. Union over the fixed number of subsets suffices. | No |
| X06 | 53–57, incidence rounding | CONFIRMED | Uniform mass on all sites gives m₀J/D at each support by double counting. Restriction only decreases it. Each variable touches Δ constraints, so ROBUST §6 applies unchanged. The multiplicity cap is CJ/2+Δ. | No |
| X07 | 59–61, generators and span | CONFIRMED | Fixed opposite endpoints occur in at most 4² edge choices. The auxiliary use cap bounds the sum of pair charges at each point by Oₖ((B+1)v), so only Oₖ((B+1)v/B′) partners are excluded. Each of the four support choices conditions away just two endpoints. The exchanges of LATTICE §1 survive. The site multiplicity cap gives qₑ ≥ Jmₑ*/(CJ/2+Δ). | No |
| X08 | 65–73, second cleaning | CONFIRMED | Double counting gives λn/δ marks. One mark forces c₂m₀ < c₂ε₀D/(δc₁ζ), at most D/12. Thus cleaning can avoid the family at every pair. For r≤d, δqₑ<1, so a surviving positive tag has no dead cell. | No |
| X09 | 77–92, integral quotas and images | CONFIRMED | Residues cost ≤bqₑ and leave multiples of b. Dividing by the rounded incidence counts gives a per-site target a with the stated relative errors. ROBUST §5 corrects each discrepancy using a bounded vector on k+2 points. Summing the multiplicity cap gives the displayed upper bound using r/m₀≤d/C. All generators retain positive counts, so every compatible image remains available. | No |
| X10 | 96–98, simultaneous corrections | CONFIRMED | Let α,σ bound dead column mass per row and dead row mass per column as fractions of M. Then α≤δc₄/c₃ and σ≤λ(1+ω)/(1−ω). Acceptance is at least A=1−α−σ−min(α,σ). The two relative gains are ≤α/A and ≤σ/A. Relative loss is ≤Σ_dead f/(MA)≤min(α,σ)/A. Each rectangle preserves both margins. | No |
| X11 | 100–104, list and image conditions | CONFIRMED | Before cell moves the list deviation is ≤2ωcⱼ/(1−ω). Dead mass and live perturbations add Oₖ(δ+λ)cⱼ. Rounding adds ≤n. Two swaps change a list by ≤4 in total and ≤2 per entry. The common positive set intersects every translate of itself, so swaps keep dead cells zero. The minimum mean grows as at least c₃ min(r,d)/C. ROBUST §1 applies. | No |
| X12 | 109–111, depleted clones and parking | CONFIRMED | Integrality gives t≥Mₑ/n≥(1−ω)r. At most 2ωnr clones per pair are missing. Reservation and parking cost Oₖ(n/log⁵n+T) per pair. In SPARSE §2 the number of disjoint swap choices required is local, twice the number of incident supports suffices because earlier swaps at that pair touched at most two labels each. | No |
| X13 | 111–113, weights | CONFIRMED | Conditional omissions are bounded by summing inactive fractions, the tagged ban and the fractions of reserved bases in other parts. SPARSE §3 therefore works separately on S. Scaling multiplies the degree mfₑₛ by the reciprocal product of all fractions. Retention in the other parts cancels every factor except 1/fₑₛ. | No |
| X14 | 115, partition choices | CONFIRMED | A transposition changes a tracked sum by at most two scaled codegrees, each bounded since at most D*/m lifts contain the two fixed clones and each weighs Oₖ(m/D*). Previously fixed partitions restrict these sums. A single exposure affects Oₖ(m) tests, with total failure probability Oₖ(m) exp(−Ωₖ(n^1.36/m))=o(1). Choosing a passing partition and averaging over fresh future choices gives at most h−1 deviations per test. | No |
| X15 | 117, independent greedy steps | CONFIRMED | On one support pₛ is comparable to m and z/pₛ is inverse polylogarithmic. The target divided by survivors per part is ≤m/pₛ. Thus the SPARSE §4 drift bound still applies. Initial error Oₖ(n^0.68) and cumulative projection loss Oₖ(mt/d) stay below n^0.84 after the polylogarithmic drift factor. | No |
| X16 | 119, final matching | CONFIRMED | Each incidence has z+(T−z)=T clones left. Subtracting reserved gradients and greedy columns preserves aggregate compatibility. Parked swaps use only present tags, all live on all incident supports. An absorber column has at least two reserved positions, ruling out a greedy duplicate. Distinct supports cannot clash. | No |
| X17 | 5–14, 123, uniform conclusion | CONFIRMED | Rough site bounds and generator caps fix the comparison constants before choosing δ and λ. The two cleanings use successively smaller input errors. All choices over potentially unbounded v are deterministic or separate finite existence arguments. No threshold from a union over v remains. | No |

No refuted claim or open gate within scope. The result is conditional on the stated earlier inputs, including the absorber interface in SPARSE §1.

```
coverage 17/17
unchecked none
CONFIRMED 17
WRONG 0
OVERCLAIM 0
GAP 0
IMPRECISE 0
UNVERIFIABLE 0
must-fix 0
verdict PASS
```
