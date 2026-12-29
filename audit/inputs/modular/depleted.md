# Depleted labels in ROBUST §1

The local task is to choose distinct allowed normalized columns with exactly the requested tagged degrees. Zero degrees force deletions, so a direct application of DM Theorem 3 can fail its deletion hypothesis. The key test is whether the restricted columns can still correct every compatible discrepancy.

Write $a=\varepsilon_k/8$, $\delta=\delta_k$ from DM results.tex 39–40. One simultaneous choice is $\tau=a/(100h)$, $\xi=\min(\delta/4,\tau^2/(100h^2))$, $M_k=2+\lceil4/\delta\rceil$, with $n$ sufficiently large. Line references below use ROBUST.md and the two DM sources.

| ID | Claim | Outcome | Evidence | Severity | Must-fix? |
|---|---|---|---|---|---|
| L01 | Small means, including the junction (21) | CONFIRMED | For $\lambda=\lfloor\mu\rfloor$, the deviation per label averaged over a part is at most $\xi\mu+1\le\delta\lambda$. Both $2\mu$ and $\xi d$ are at most $\varepsilon_k d/4$ when $\mu\le ad$. This meets results.tex 44–50 even at equality. | None | No |
| L02 | Greedy fill (23) | CONFIRMED | The deviation bound gives at most $n\xi/\tau$ exceptional labels per part. Two distinct edges form a forest, so conditioning on one quotient leaves the other uniform. Ban, exceptions and overload exclude a fraction at most $\xi+h\xi/\tau+h^2\xi/\tau^2<1/8$. Distinctness costs at most $3/4$ more. Ordinary load $\tau d+1<(a-\tau)d$ leaves slack. Zero requests incur no choices. | None | No |
| L03 | Residual compatibility (25) | CONFIRMED | Each chosen column removes one unit per part and a gradient in the abelianization (results.tex 2–6, 31–36). Every chosen column meets a dead label. Restricting to live columns thus prevents reuse, and the residual vanishes on all dead labels. | None | No |
| L04 | Inverse and slack (25–27) | CONFIRMED | Zero extension keeps the same mean over $n$ labels in each part. Conditioning gives $QRz=z$ on live entries. Masking before $Q$ preserves equal totals. Since $\zeta\le\tau$, the operator error is at most $2h\tau<1/2$, hence inverse norm at most 2. The correction is at most $4h(2\tau+1/d+\zeta)\le16h\tau<a/2$. This works through $\mu/d=3/4$. | None | No |
| L05 | Discard and concentration bounds (29–31) | CONFIRMED | Count discarded columns via one part to get at most $1/8$ globally. A two-column move loses at most $2/8$ and a live rectangle at most $4/16$. In trade.tex 5–30 the four columns remain distinct even for involutions. With $q=d^{-1/32}\le a/2$, expected success is at least $3q^4/4$, sum of squared influences at most $16/d$, and the exponential tail beats $2+nd+hn^3$. | None | No |
| L06 | Total, gradient and word closure (32) | CONFIRMED | Successful moves use retained columns only. The gradient permutation adds exactly the missing image after total correction. Each part then has zero signed image, so the ordered product of right multipliers lies in $G'$. The cancelling commutator pairs in trade.tex 32–40 do not change the discrepancy. | None | No |
| L07 | Avoid dead auxiliary vertices (32) | CONFIRMED | Splitting and triangulating the formal walk first leaves cycles of at most three positions. Left translation preserves each right multiplier, even for nonabelian groups. Per cycle the excluded fraction is at most $3/16+O(h\sqrt{d\log d}/d^{3/4})$ by trade.tex 38–43. No original arrow moves. | None | No |
| L08 | Load and reuse (33) | CONFIRMED | Trade.tex 35, 43–45 uses unconditional marginals before exclusions. Total changes are at most $nd^{0.60}$ eventually. At most $nd^{-0.15}$ labels per part overload, and fixed corners add only $O(d^{0.75})$ per label. Reuse thus costs $O(d^{-0.25})$. Both losses are $o(q^4)$ for fixed $k$. | None | No |
| L09 | Exact sample correction (35) | CONFIRMED | Hoeffding failure is at most $2hn d^{-18}$ since each label has at most $d$ independent bits. This tends to zero even at $k=3$, where $n=d$. The correction event holds simultaneously and the greedy and rounded sets are disjoint. | None | No |

Endpoint check on a nonprime order group. Take $k=3$, $G=(C_2)^m$, $m\ge3$, $d=n$. In each part set demand zero at the identity, $3d/4$ at two distinct nonidentity labels, and $d/2$ elsewhere. Each image sum is zero by evenness, the mean is $d/2$, and the deviation sum $d$ meets the bound for $n\ge2/\xi$. This tests a dead identity and the maximum cap together. For a nonintegral small mean, constant integer $L\ge M_k$ plus one extra copy at the identity in each part gives zero image, mean $L+1/n$ and deviation sum $2(1-1/n)$.

Scope covers the extension only. DM Theorem 2 and the commutator-width input cited at trade.tex 38 are used as given. Their proofs lie outside the supplied sources. No refuted claim or open local gate.

```
coverage 9/9
unchecked none
confirmed 9
must-fix 0
cosmetic 0
verdict PASS
```
