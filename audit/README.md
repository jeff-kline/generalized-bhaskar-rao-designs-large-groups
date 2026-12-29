# Review record

All reviews listed here were made by AI systems. No independent human expert has examined the proofs. The paper was condensed from working notes, which are kept unchanged in [inputs/notes](inputs/notes). Links inside the notes and reports point into the folder they came from.

## Reading of the whole paper

A fresh Codex examiner, 29 December 2026, read the 18-page draft from start to finish without seeing the notes or the earlier reports: [report](reviews/end-to-end-reading.md). It found one local gap, in the avoidance clause of Lemma 4, and asked for clarifications in the reserve lemma, the rounding argument and the counting section. No theorem statement changed. The repairs are in commit f3e58a4, and the same examiner reread all of them and found no remaining issue: [recheck](reviews/end-to-end-recheck.md). The abstract, the introduction and the plan of the paper were rewritten after that reading. Codex, which also drafted the proofs, checked their mathematics and its corrections were applied.

## Second reading of the hardest sections

A different fresh Codex examiner, 29 December 2026, read the sections on local realizations and greedy matching and on counting with arbitrarily many points, with the difference-matrix paper at hand, and tried to break them: [report](reviews/second-reading.md). It took the generator lemma and the arithmetic tests as given. It rederived the count for numbers of points that grow arbitrarily fast compared with the group and found no obstruction. The mathematical text has since changed only in the name of one local symbol.

## Check of the imported results

Codex, which also drafted the proofs, 29 December 2026, compared every imported theorem with its source and listed where the paper verifies each hypothesis: [report](reviews/inputs-check.md). It covers the decomposition theorem of Lamken, Wilson and Hartmann, Keevash's theorem, the difference-matrix paper and the statement and credit of the generalized Hall–Paige conjecture. It found no missing hypothesis.

## Overlap with an earlier general theorem

Codex, 29 December 2026, determined the range in which the theorems of Kuperberg, Lovett and Peled already give existence or counts for these designs, and verified their hypotheses there: [comparison](reviews/klp-overlap.md).

## Search of earlier work

Codex, 29 December 2026: [search record](P1-SEARCH-LOG.md). We search for and credit papers and preprints (journals, arXiv, Hexagon, aiXiv), and repositories or archives devoted to a result that the searches we log can find. When we find an earlier result anywhere else, such as a note inside a larger repository, we credit it, say where it appears and how we found it. We do not undertake to search for such results, and our novelty statements do not cover them. Claude also searched copies of other authors' papers and repositories kept from earlier projects for the terms Bhaskar Rao, GBRD and generalized Hall–Paige, and found nothing that overlaps with the theorems.

## Checks of the working notes

Codex, 29 December 2026, one section at a time, each conditional on the interfaces it states. These are checks of the notes, not of the assembled paper. The reports are in [inputs/modular](inputs/modular): absorber, greedy, uniform, martingale, depleted, quotas, lattice, global, core and horizon. The disposition of each finding will be added here before the version becomes a candidate.

## Spot checks

Claude answered nine single questions from Codex on steps of the argument, by hand, from the statement in each question alone. The questions and answers are in [inputs/exchange/spot-checks.md](inputs/exchange/spot-checks.md). Answer 006 left one point open for Codex: whether the rounding argument in the difference-matrix paper ever routes a correction through a fixed intermediate label.

## Not yet covered

- The proofs of the imported theorems themselves were not examined.
- The front matter, the README and the records have had no cold claims check.

## Redaction

Links to internal notes were removed from inputs/notes/README.md and inputs/notes/FIVE.md. The hashes of the originals are in [inputs/original-hashes-before-redaction.sha256](inputs/original-hashes-before-redaction.sha256).
