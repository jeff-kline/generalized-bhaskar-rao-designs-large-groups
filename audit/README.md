# Review record

All reviews listed here were made by AI systems. No independent human expert has examined the proofs. The paper was condensed from working notes. The copies in [inputs/notes](inputs/notes) omit the internal links described under Redaction. Some paths in the notes and reports refer to their original working folders and may not resolve here.

## Reading of the whole paper

A fresh Codex examiner, 29 December 2026, read the 18-page draft from start to finish without seeing the notes or the earlier reports: [report](reviews/end-to-end-reading.md). It found one local gap, in the avoidance clause of Lemma 4, and asked for clarifications in the reserve lemma, the rounding argument and the counting section. No theorem statement changed. The repairs are in commit f3e58a4, and the same examiner reread all of them and found no remaining issue: [recheck](reviews/end-to-end-recheck.md). The abstract, the introduction and the plan of the paper were rewritten after that reading. Codex, which also drafted the proofs, checked the revised opening. The linked recheck covers the repaired proof passages and a change of notation.

## Second reading of the hardest sections

A different fresh Codex examiner, 29 December 2026, read the sections on local realizations and greedy matching and on counting with arbitrarily many points, with the difference-matrix paper at hand, and tried to break them: [report](reviews/second-reading.md). It took the generator lemma and the arithmetic tests as given. It rederived the lower bound for the count when the number of points grows arbitrarily fast relative to the group order and found no obstruction under the stated assumptions. The general upper bound was outside its scope. Of the two sections it read, only the name of a local parameter in the reserve proof has changed since.

## Check of the imported results

Codex, which also drafted the proofs, 29 December 2026, compared the decomposition and difference-matrix inputs with their sources, checked where the paper verifies their hypotheses, and examined the formulation and credit of the conjecture: [report](reviews/inputs-check.md). It covers the decomposition theorem of Lamken, Wilson and Hartmann, Keevash's theorem, the difference-matrix paper and the statement and credit of the generalized Hall–Paige conjecture. It found no missing hypothesis.

## Overlap with an earlier general theorem

Codex, 29 December 2026, determined the range in which the theorems of Kuperberg, Lovett and Peled already give existence or counts for these designs, and verified their hypotheses there: [comparison](reviews/klp-overlap.md).

## Search of earlier work

Codex, 29 December 2026: [search record](P1-SEARCH-LOG.md). We search for and credit papers and preprints (journals, arXiv, Hexagon, aiXiv), and repositories or archives devoted to a result that the searches we log can find. When we find an earlier result anywhere else, such as a note inside a larger repository, we credit it, say where it appears and how we found it. We do not undertake to search for such results, and our novelty statements do not cover them. Claude also searched ten folders of other authors' papers and repositories kept from earlier projects for the terms Bhaskar Rao, GBRD and generalized Hall–Paige. There were two hits, a thesis that discusses these designs and a list of search queries, and neither overlaps with the theorems. This search is outside the logged public queries.

## Check of the public claims

A third fresh Codex examiner, 29 December 2026, tested each statement in the abstract, Sections 1 to 3, the README and the release records at commit 7a41e7d against the theorems, sources and reports, taking the proofs as given: [report](reviews/claims-check.md). It found imprecise sentences in the abstract, the introduction and the text of Section 2, two overstated sentences about earlier work in the README, one wrong sentence in the README's summary of the completion theorem, which omitted that the two sets of blocks must be disjoint, and wrong or overstated sentences in the records. The revisions address the findings, sometimes in different words. At that commit the citation file retained version 1.0.0 and identified it as a release candidate. The same examiner rechecked the changes at commit a32d687, including the shortened abstract, and passed all the mathematical passages; the recheck is at the end of the report.

## Checks of the working notes

Codex, 29 December 2026, one section at a time, each conditional on the interfaces it states. These are checks of the notes, not of the assembled paper. The reports are in [inputs/modular](inputs/modular): absorber, greedy, uniform, martingale, depleted, quotas, lattice, global, core and horizon. Five entries asked for clarification, and all five are resolved in the paper: [dispositions](reviews/dispositions.md), prepared by Codex, which also drafted the proofs.

## Spot checks

Claude answered nine single questions from Codex on steps of the argument, by hand, from the statement in each question alone. The questions and answers are in [inputs/exchange/spot-checks.md](inputs/exchange/spot-checks.md). Answer 006 asked whether the rounding argument in the difference-matrix paper ever routes a correction through a fixed intermediate label. The later [inputs check](reviews/inputs-check.md) and [second reading](reviews/second-reading.md) address this: the argument splits and triangulates the walk before translating each short cycle separately.

## Lean statements and the text about them

A fresh Claude (Sonnet) examiner, 29 December 2026 (UTC), compared the Lean definitions and theorems added in version 1.1.0 with the paper, and the text about Lean with the Lean source: [report](reviews/lean-fidelity-check.md), [dispositions](lean-prose-check.md). It found no defect in the Lean statements and several faults of wording, which were addressed. The [rescan of earlier work](P1-RESCAN-v1.1.md) for this version is separate.

## Not yet covered

- Theorem 9 and the case of a fixed group with many points are assumptions in the Lean files. Their proofs rest on the readings above.

- The reviews used the imported theorems as inputs. They checked selected constructions and adaptations from the difference-matrix paper but did not verify all the imported proofs.

## Redaction

Links to internal notes were removed from inputs/notes/README.md and inputs/notes/FIVE.md. The hashes of the originals are in [inputs/original-hashes-before-redaction.sha256](inputs/original-hashes-before-redaction.sha256).
