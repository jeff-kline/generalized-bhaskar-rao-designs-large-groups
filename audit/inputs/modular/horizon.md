# Unlimited-growth count audit

Scope covers ALL-COUNTS.md §§1 and 3–5. I assumed the §2 completion lemma and earlier notes, including their stated uniformity. I checked the use of those inputs here. The 17 checks below exclude the proofs of those inputs, priority and external references. Line references are to ALL-COUNTS.md.

| ID | Claim | Outcome | Evidence | Severity / must-fix? |
| --- | --- | --- | --- | --- |
| Y01 | 5–17, reductions | CONFIRMED | Complementation in all normalized blocks sends t to P−t and preserves admissibility by subtraction. Each endpoint is unique. GROWING covers v≤n. | None / no |
| Y02 | 15, sampling and completion | CONFIRMED | With L=log(nv), r≥t/L³>L⁷. Hypergeometric deviation exponent Ω(r²/t)≥Ω(L⁴) dominates log(Fn). Positive residuals force pair bans ≤nt. Ban plus demand at each tag equals t. GLOBAL applies with slack 1/4 and real r≤P/2, including the subtracted support counts at v=k+1. | None / no |
| Y03 | 15, large-t errors | CONFIRMED | The sample lower bound is log binom(N,s)−log binom(a,s)+o(1). The loss from log binom(N,a) is log binom(N−s,a−s)=O(aL⁻²) since a−s≈a/L³ and log P=O(L). Stirling costs O(Fn log(t+1))=o(a). In the dense case a≥εN/8, so uniform o(nd) per support sums to o(a). | None / no |
| Y04 | 17–24, sparse reduction | CONFIRMED | For v>n, t≤(2 log v)¹⁰, so m≤v^{1+o(1)} and t/P≤v^{-1+o(1)}. Expanding log binom(P,t) and binary entropy gives the displayed target with error O(at/P). | None / no |
| Y05 | 21, upper bound | CONFIRMED | With uniform lift mass 1/(Pt^{h−1}), second-clone mass is ≤1/m. Per matching the exceptional mass summed over all exposing vertices is ≤ha binom(h,2)/m. Dividing by ha before the SPARSE §5 integral gives o(a) total error independently of v and t. | None / no |
| Y06 | 64–69, initial host | CONFIRMED | A fixed clone leaves k−2 distinct additional petals with s choices each, d signings and t^{h−1} clone choices. The ratios to all supports are 1+O(1/ℓ). A different pair requires a specified extra point with probability O(1/v), then a specified clone with probability 1/m by pairwise independence. | None / no |
| Y07 | 76, degree drift | CONFIRMED | A surviving target has dᵢ≥Wv^{−1/8}. There are hB active vertices. For a clone of degree q, summing h−1 neighbor hits per lift gives (h−1)q/B with error O((1+Δd)/B), including double hits and hits removing the tracked clone. Freezing and Taylor expansion cost O(dᵢ/B²)=O(1/B). | None / no |
| Y08 | 76–80, point drift | CONFIRMED | Expected point loss is actual count divided by B times 1+O(Δd/dᵢ). The target drops by Mₓu/B. Since Mₓu/dᵢ≤u^{2−h}, the claimed extra term occurs only in the point inequality. At most k−1 incident clones disappear per step. | None / no |
| Y09 | 80, extra projection loss | IMPRECISE | At most t choices of the same tag each cost ≤Wt^{h−1}/D′. The cumulative bound is **at most** Wv^{-1+o(1)}. If k=3, n≈v/2 and t=1, even Wt/P is O(W/v²) and the extra loss is zero. Read the displayed order as an upper bound. | Cosmetic / no |
| Y10 | 82, concentration | CONFIRMED | Bounded nonnegative first losses have conditional second moments O(W/B). Squared target drops also fit as W/B=O(v^{α−1}). Summing gives O(W log v). At threshold Wv^{−2/5} the exponent is Ω(v^{1/5}/log v), beating the polynomial number of variables and times. | None / no |
| Y11 | 84, iteration and stopping | CONFIRMED | Σ1/B≤α log v+O(1). Iterating degrees first multiplies the noise bound by at most O(v^{Cα}), then points cost another O(v^{(h−2+C)α} log v). With combined exponent <1/10 the error is o(Wv^{−1/4}), ruling out a first crossing. Rounding time costs ≤W/M in the point target. | None / no |
| Y12 | 88–90, choice of core vertices | CONFIRMED | At most O(mv^{2−α}) steps exclude O(v^{1−α/2}) heavily used core vertices. Each eligible endpoint has O(v^{1−α/2}/ξ) forbidden neighbors by its total incident load. Both bounds are o(c). One-step overshoot is harmless since m≥n→∞. | None / no |
| Y13 | 92, saturated labels | CONFIRMED | On a passing support each reserved pair has ≤ξm/t=ξn saturated labels. Pairwise independence given the prescribed interpetal label bounds failure by hξ. Take ξ smaller if needed. | None / no |
| Y14 | 92, repeat probability | IMPRECISE | Specify that t/(binom(c,k−2)d) bounds repeats **over the joint uniform draw of core set and signing before rejection**. Each prior block forbids one outcome. Conditional on a fixed previously used support, k=3 and t=2 can give 1/n instead of ≤2/(cn). The joint bound is o(1) even for t≫d and combines by union bound with Y12–Y13. | Cosmetic / no |
| Y15 | 92, reservoir interface | CONFIRMED | Each closing block uses exactly one J pair. The remaining demands are supported on H, bounded by t, with losses ≤ξm per pair. All compatibility tests survive subtraction. Prefix, closing and reservoir supports are distinguished by their petals and core vertices. | None / no |
| Y16 | 96–104, prefix probability | CONFIRMED | Sum degrees over hB clones and divide by h and W/D′. Relative error ≤O(v^{−1/4+α(h−1)}) uniformly. The omitted log-integral tail costs O(Mv^{−α} log v), discretization O(log v). Replacing M and prefix length by a costs O(a(1/ℓ+v^{−α})log v)=o(a). | None / no |
| Y17 | 105, multiplicities and entropy | CONFIRMED | Fixed-length ordered prefixes of a lifted solution number at most a!/(a−i_*)!≤a!. Each simple solution has exactly (t!)^{Fn} lifts by independent clone permutations. Subtracting log(a!)=a log a−a+o(a) from negative prefix log probability leaves the constant −(h−1)a before the clone correction. | None / no |

No substantive gate remains on this axis conditional on the stated inputs. Y09 and Y14 identify stronger readings that fail. Neither stronger reading is needed.

```
coverage 17/17
unchecked IDs none
CONFIRMED 15
IMPRECISE 2
WRONG 0
OVERCLAIM 0
GAP 0
UNVERIFIABLE 0
must-fix 0
verdict PASS
```
