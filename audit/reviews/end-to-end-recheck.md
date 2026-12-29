# Mathematical recheck of patch 001

STAGE: PROOF-AUDIT, targeted recheck

VERDICT: VERIFIED for the changes in patch 001. The correction to Lemma 4 closes the gap recorded in the frozen proof. All other revised passages below meet the requirements of their uses. No additional issue was found in these changes.

## Scope and identity

I checked the five hunks of `patches/001.patch` against the three earlier inputs in `review-work/inputs.sha256`. I reconstructed the changed files in memory, checking context and hunk offsets, then compared their exact bytes with the revised files in `review-work/math/paper`. All three matched.

| Source | SHA-256 |
|---|---|
| `patches/001.patch` | `834d55d668e40e387e9bad90e7267a03169ab35de66c9aef3b10c83614798acb` |
| `count.tex` | `eb85c3bbde8ac0a1f355f5238ec9ef6b89c63177abe9d38cc26a9be8030b5cf0` |
| `lattice.tex` | `ab73c6e5668346a0582e8add5f0b887cf5d543eafa00d0dc5b4987f5b80a4981` |
| `local.tex` | `d3b5c9a4d1c78aeb7b6e93868b4cd854df626c840ff1a50daad3e5bd34a45e0e` |

## Findings by revised line

Line references in the first column refer to the revised sources. DM denotes the local difference-matrix source used in the original audit.

| Revised lines | Item | Disposition and evidence |
|---|---|---|
| `lattice.tex` 29–33 | Lemma 4 sampling law | **Gap closed.** For a fixed pair of selected endpoints there are C(v−4,k−2) legal auxiliary choices before rejection. At most ρ C(v−2,k−2) are bad. The displayed factor of four is a union bound, valid even though all four supports use the same auxiliaries. The ratio equals (v−2)(v−3)/((v−k)(v−k−1)), which tends to 1 at fixed k. The other two exclusion bounds can still be made small in the stated order. |
| `local.tex` 29 | Lemma 6 availability | **Verified.** The fixed positive lower bound from line 25 eventually exceeds α₀. One unconditional column loses at most 1/16+ζ, two at most 1/4, and the four live conditional corners at most 4ζ. Distinct proposal columns and independent bits give mean success at least 3α₀⁴/4. The squared bounded-difference constants sum to at most 16/d, so the downward gap α₀⁴/4 gives exponent of order dα₀⁸ = d^(3/4). This dominates the logarithm of the prescription count from DM trade lines 19–30. |
| `local.tex` 31 | Lemma 6 total and gradient steps | **Verified.** The common total error is at most 3n√(d log d), followed by at most one two-column gradient change. With A equal to this bound plus two, the fractions excluded by prior changes and large loads are bounded by A/(nd) and A/(n d^(3/4)) per relevant position. Their sum over a bounded number of positions is o(d^(−1/8)). This meets the simultaneous availability bound even for adaptive corrections, consistently with DM trade lines 32–35. |
| `local.tex` 41 | Lemma 7 scope | **Resolved.** The statement now fixes k, takes n sufficiently large, requires a clone at every available base and fixes the bans before reserving. Later repeated input labels remain allowed on separate clones. These conditions hold in Lemma 8 and the counting prefix. |
| `local.tex` 44 | Lemma 7 class exclusions | **Verified.** DM main lines 143–145 and 182–192 allow extra exclusions on new vertices and repeated inputs. For small D′, each earlier hole excludes at most 2J′/τ vertices and distinct new images prevent same-step collisions. For large D′, every excluded class contains more than τD′/2 earlier holes, and a retained class can take at most J′ new holes without exceeding its cap. Both costs are O_k(T/τ). Dividing by nq^H′/(40(H′)²) gives O_k(q⁵), tending to zero. The reserve and clone use agree with DM indices lines 13–16. |
| `count.tex` 26 | Entropy upper bound | **Resolved.** Availability ignores projection repetition and excludes exactly the vertices in earlier exposed lifts. A candidate meeting h−1 other distinct matched lifts therefore survives precisely when all h(h−1) corresponding independent priorities are below u. The first-in-own-lift event uses disjoint priorities. Enlarging the candidate set preserves the upper bound. |
| `count.tex` 48 | Successive reserves and parking | **Resolved.** Bounded incidence excludes O_k(n/(log n)⁵) bases per pair, so at least 0.98n remain for parking once n is large. Since T = o(n), the prescribed parking sizes in lines 50–67 fit, including v = k+1. Distinct bases imply disjoint clones even for t = 1. Thus the active counts subtract exactly B_e+q_eT−z_e and the parking argument in revised local lines 48–50 applies. |

**Coverage and limits.** This recheck concerns only these changes and the cited inputs to the repaired arguments. It leaves the wider external-source checks, other files and any newly compiled PDF outside its scope. The original report remains unchanged. The recheck used local text, hashes and an in-memory comparison, with no numerical search. It took under two minutes within a two-minute wall and ten-CPU-second allocation. Aggregate CPU time was not measured.

## Addendum, 29 December 2026 UTC

**VERIFIED for the revised passages at commit `f3e58a48dbed03af791f623bbb5abd9056d75329` and for the separate notation change in patch 007.** I read the passages in context directly from that commit using `git show` and hashed the complete committed file contents. All three hashes match the corresponding sources in the patch 001 recheck above.

| Committed source and lines | SHA-256 | Disposition |
|---|---|---|
| `paper/lattice.tex` 29–33 | `ab73c6e5668346a0582e8add5f0b887cf5d543eafa00d0dc5b4987f5b80a4981` | Lemma 4 conditions on the unused endpoints before rejection. The four-support union bound closes the earlier gap. |
| `paper/local.tex` 29, 31, 41, 44 | `d3b5c9a4d1c78aeb7b6e93868b4cd854df626c840ff1a50daad3e5bd34a45e0e` | Lemma 6 retains the concentration and load estimates. Lemma 7 states the large-order and clone assumptions and bounds the exclusions in both class-size regimes. |
| `paper/count.tex` 26, 48 | `eb85c3bbde8ac0a1f355f5238ec9ef6b89c63177abe9d38cc26a9be8030b5cf0` | The entropy candidate set allows repeated projections. The successive reservations and parking use disjoint bases, including at multiplicity one. Both clarifications stand. |

**Patch 007.** The committed line 44 uses τ. Replacing its four occurrences by ρ₀ in memory produced exactly `review-work/math2/paper/local.tex`, SHA-256 `7e5c7623810c34a1676998aaaf9b674f8cc1bcdcaec4f734a4ff468b89b76cc7`. The definition ρ₀ = q³, the class threshold, the hole cap and the exclusion bound all use the same value as before. The separate τ in Lemma 6 is untouched. This change in `patches/007.patch` (SHA-256 `0e323112eca4ced54e3606b735905ec0fe6795bdfb527428daca2f6c8f7012ff`) has no mathematical effect.
