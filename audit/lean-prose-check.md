# Check of the Lean statements and of the text about Lean

A fresh Claude (Sonnet) examiner, 29 December 2026 (UTC), which had taken no part in the formalization, compared the Lean definitions and the 36 listed declarations with the paper, and the text about Lean with the Lean source: [report](reviews/lean-fidelity-check.md). The first pass was at commit 2026be6 and the recheck at f0b4568, which differs from it only in four comments. The Lean proofs were written by Claude agents, one of which coordinated the work and read every statement beside the paper before the proofs began.

The report quotes a working draft of the text by line number. The dispositions, by the coordinating agent:

| Finding | Disposition |
|---|---|
| 1. Placeholder for the number of declarations; evidence file missing | The number is 36. The file is [`evidence/lean-axioms.txt`](../evidence/lean-axioms.txt). |
| 2. The symmetry between $t$ and $P-t$ is a step in the proof of Theorem 2, not part of its statement | Corrected in the table. |
| 3. Say that the case of a fixed group with many points is not proved in Lean | Added. |
| 4. State $k\ge3$ and $v>k$; "for every finite group" | Added. |
| 5, 6. Two wrong comments in the Lean files | Corrected in f0b4568. |
| 7–11. Optional wording | Adopted. |
| R1. The paper's section must say "of every admissible multiplicity $t\le P$" | Adopted. |
| R2–R5. Optional wording | Adopted. |
| R6. Two long comment lines | Left as they are. |

The examiner did not see the final wording of R1 to R5, which follows its suggestions. It did not check the proofs of the paper, and it did not read every formal proof line by line; the Lean kernel checks those.

The last sentence of the abstract, on Lean, was added after that report. The same examiner checked it against the Lean source on 29 December 2026 and passed it.

Verdict: PASS after the corrections above
