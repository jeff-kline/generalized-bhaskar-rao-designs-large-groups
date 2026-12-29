# Review record

All reviews listed here were made by AI systems. No independent human expert has examined the proofs. The paper was condensed from working notes, which are kept unchanged in [inputs/notes](inputs/notes). Links inside the notes and reports point into the folder they came from.

## Reading of the whole paper

A fresh Codex examiner, 29 December 2026, read the 18-page draft from start to finish without seeing the notes or the earlier reports: [report](reviews/end-to-end-reading.md). It found one local gap, in the avoidance clause of Lemma 4, and asked for clarifications in the reserve lemma, the rounding argument and the counting section. No theorem statement changed. The repairs are in commit f3e58a4, and the same examiner reread all of them and found no remaining issue: [recheck](reviews/end-to-end-recheck.md). The abstract, the introduction and the plan of the paper were rewritten after that reading. Codex, the author of the draft, checked their mathematics and its corrections were applied.

## Checks of the working notes

Codex, 29 December 2026, one section at a time, each conditional on the interfaces it states. These are checks of the notes, not of the assembled paper. The reports are in [inputs/modular](inputs/modular): absorber, greedy, uniform, martingale, depleted, quotas, lattice, global, core and horizon. The disposition of each finding will be added here before the version becomes a candidate.

## Spot checks

Claude answered nine single questions from Codex on steps of the argument, by hand, from the statement in each question alone. The questions and answers are in [inputs/exchange/spot-checks.md](inputs/exchange/spot-checks.md). Answer 006 left one point open for Codex: whether the rounding argument in the difference-matrix paper ever routes a correction through a fixed intermediate label.

## Not yet covered

- The imported theorems have not been checked against their sources, hypothesis by hypothesis.
- No search of earlier work has been completed for this paper.
- The front matter, the README and the records have had no cold claims check.

## Redaction

Links to internal notes were removed from inputs/notes/README.md and inputs/notes/FIVE.md. The hashes of the originals are in [inputs/original-hashes-before-redaction.sha256](inputs/original-hashes-before-redaction.sha256).
