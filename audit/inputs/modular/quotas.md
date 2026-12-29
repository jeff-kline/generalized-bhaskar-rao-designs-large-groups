# Allocation audit of ROBUST §§2–6

For prescribed A, each pair e has residual multiplicities summing to nt minus its load. Each support must contribute one common count to its pairs and one gradient of image sums. The obstacle for large v is a positive count too small for local realization, since the average nt/D need not even reach one. I checked whether the construction keeps all used supports large while preserving the residual gradients and both capacity bounds.

| ID | Claim | Outcome | Evidence | Severity | Must-fix? |
|---|---|---|---|---|---|
| Q01 | Statement and complement | CONFIRMED | The full signing set contributes P at each tag. Subtracting exchanges required and forbidden sets and preserves the arithmetic tests. At index zero the pair bound forces the compulsory set empty. | None | No |
| Q02 | Scale and saturation, line 10 | CONFIRMED | For t positive, greedily take δFnt/h compulsory blocks with V empty, rounding down. At any earlier step the fractions of all blocks excluded by full pairs, full tags, full local tags and repeats are bounded respectively by 2hδ/η, hδ, 2hδt/(ηP) and δt/P by incidence counting, allowing integer floors. For t above half only local caps and repeats matter. Take δ sufficiently small. On the low side a tag can saturate when t ≤ D floor(ηd) by spreading its copies over D supports. This is an allowance for some indices. | None | No |
| Q03 | §2 integer margins | CONFIRMED | The fractional row and column sums are exactly the support size and residual demand. Integral margins force every nonisolated fractional vertex to have degree at least two. Alternating until a bound is reached removes at least one fractional entry. | None | No |
| Q04 | §2 deviation, transfers and caps | CONFIRMED | The sum of absolute deviations of residual counts from their mean is at most 2L_e. After scaling, rounding and two swaps, relative list error is at most 1/μ + 2bη/(1−bη) + 4/(nμ). The maximum is at most μ/(1−bη)+3, meeting both §1 caps for μ ≤ 3d/5 and large minimum μ. More than half the labels remain after one swap, so the translated intersections in FIXED §2 suffice. | None | No |
| Q05 | §2 depleted SPARSE interface | CONFIRMED | Delete L_e clones respecting deficits. At most bηn bases are lost. With u_S=0, the active count equals m_e minus the incident reserves and parked clones, exactly the sum of l_S+z_S. This is nt−O(ηnt)−o(n). The full host denominator stays d times t to the power h−1. The tag ban across a piece is at most D_w(χ+η)d. The remaining sums are gradients by subtraction. No counting estimate is invoked. | None | No |
| Q06 | §3 bounded counts and compatibility | CONFIRMED | For v=k+1 every pair belongs to k−1 supports. For larger v the four-clique difference in README gives the additive pair representation, killed on the uniform target by the two divisibilities. The neighbor exchange and triangle give the stated gradient criterion. Subtracting U changes each count by at most ηnt and subtracts a gradient on its own support. Finite v lists give a common positive lower fraction. | None | No |
| Q07 | §3 Wilson interface with UNIFORM §1 | CONFIRMED | Residues of n,t modulo 2b retain parity, n modulo 4 and both divisibility tests. Admissible w ≥ k+2 include 1 modulo 4b. Stabilizing both gcds on this truncated set ensures they divide v−1 and v(v−1) for every admissible v ≥ k+2. Only finitely many thresholds occur. | None | No |
| Q08 | §4 packets and simultaneous caps | CONFIRMED | Since b≥6, conditioning on one free potential leaves another uniform image in the coset equation. New potentials are pairwise independent, and independence across points transfers to quotients. At most bηn labels per pair are globally full, and at most 2bηn/χ are locally full for large d. A support holds at most (b+1)ηnd marked or forbidden blocks. Union over one packet suffices. Distinct new quotients prevent overshooting either cap. | None | No |
| Q09 | §4 residual invariants | CONFIRMED | All U were marked first. Each packet stays on its own support and has zero sum at each point in the abelianization, so each pair loses a multiple of b with zero image. This remains true across piece boundaries. | None | No |
| Q10 | §5 isolated pair correction | CONFIRMED | The three pair weights reduce to k(k−1), (k−1)(k−2)−(k−1)(k−2), and (k−2)[(k−3)−2(k−2)+(k−1)]. At k=3 the support coefficients are 2,−1,2 and pair weights 6,0,0. | None | No |
| Q11 | §5 small t | CONFIRMED | Each fixed piece suffers at most O_k(ηnt) correction per support, so counts stay above nt/(2D_w) for sufficiently small η and large n. For t above the logarithmic cutoff means grow uniformly and remain below 3d/5 since t≤d/10. At smaller t Q05 applies separately in each piece. | None | No |
| Q12 | §6 seed and remainder | CONFIRMED | Congruence modulo b preserves parity and ordinary divisibilities for the same n. Piece supports all have positive seed counts. For small ρ and large n, t′ ≤ t/2, so R_e ≥ nt(1/2−bη)>0 and b divides R_e. Assigning zero gradient to extra counts retains the seed decomposition. | None | No |
| Q13 | §6 simultaneous rounding | CONFIRMED | The ratio of incident K-set counts for a support and a pair is binom(v−k,2)/binom(v−2,k)=J/D. The number of preserved loads is at most Δ/(Δ+1) times the number of fractional variables. Once dropped, each load has at most Δ entries still moving within fixed unit intervals, for total final error at most Δ. | None | No |
| Q14 | §6 site fill and lower cap | CONFIRMED | The relative error in the site count at a pair is at most 2Δρ/c. The relative loss from L_e is at most 2bη. Integer splitting costs less than b per site. The fixed correction vectors therefore perturb nρd/J by relative O_k(η+ρ/c)+O_k(1/(nρd)). Every used site contributes a positive multiple of nρd in scale. | None | No |
| Q15 | §6 upper cap and uniformity | CONFIRMED | At most one piece contributes to a support. Bounding each site separately before summing gives mean at most 0.525d + (2+1.05Δ/J)ρd. Small ρ leaves strict slack below 0.6d independent of v. Combining before assigning labels prevents duplicate columns across sites. Local choices are existential for every input, so no probability bound over growing v is needed. | None | No |

As a nonprime order check, take k=3, v=5 and n=3^r for r≥2. The divisibilities hold for every t and the sign test is inactive. The balanced counts nt/3 are integral. On this five-point piece J=D=3 and every K-site is the entire piece, so the rounded pair and support loads agree even at t=(3n−1)/2. This checks identities only, without claiming an effective existence threshold.

The allocation gate is closed conditional on ROBUST §1, the DM and Wilson inputs and the underlying SPARSE proof. Their internal proofs and external citations were outside scope. No allocation claim was refuted.

```
coverage 15/15
unchecked IDs none
CONFIRMED 15
WRONG 0
OVERCLAIM 0
GAP 0
IMPRECISE 0
UNVERIFIABLE 0
must-fix 0
cosmetic 0
verdict PASS
```
