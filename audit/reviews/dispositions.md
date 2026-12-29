# Disposition of findings from the ten working-note reviews

Codex, 29 December 2026. The system that drafted the proofs prepared this table. It records the treatment of the findings in the assembled paper at revision `a32d687`. It supplies no independent proof review.

The ten reports in `audit/inputs/modular/` have five entries requesting clarification. All five are resolved. The greedy, uniform, martingale, depleted, quotas, lattice and global reports contain no further requests for changes. Each report retains its own assumptions and limits. The later review of the assembled proof and the repair to the generator argument are recorded separately in the end-to-end reading and recheck.

| Report and ID | Issue | Disposition in the assembled paper |
|---|---|---|
| absorber A2 | Scope of the pool guarantee | Resolved in `paper/local.tex` line 44. Each merge excludes starting labels at new positions and controls earlier holes by image class in both size ranges. The paired holes lie in the retained pool, with at most $\lceil q^3\lvert G'\rvert\rceil$ per class and the prescribed number per part. |
| absorber A7 | Active count when several clones share a base | Resolved in `paper/local.tex` lines 48–50 and 88–92. Parking takes one clone per chosen base. Removing just those clones leaves $M_e=\sum_{S\supset e}p_S$ active at the pair. |
| core C09 | Constant in the mass bound on a fixed support | Resolved in `paper/core.tex` lines 5 and 31. Fixing $\tau=1/(8k)$ makes the comparison between core size and petal size depend only on $k$. |
| horizon Y09 | Order of the extra loss from repeated projections | Resolved in `paper/core.tex` line 44. The cumulative cost is bounded above by $Wv^{-1+o(1)}$. No lower bound is used. |
| horizon Y14 | Probability of a repeated block | Resolved in `paper/core.tex` lines 49–51. The probability bound uses the joint uniform draw of core set and signing before rejection. Fixing a previously used support first would change that probability. |

