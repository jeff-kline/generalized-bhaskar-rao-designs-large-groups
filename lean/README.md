# Lean formalization

Lean 4 proofs for *The generalized Hall-Paige conjecture and Bhaskar Rao designs over large finite
groups* (Lean v4.36.0, Mathlib v4.36.0). No proof is left open: the files contain no `sorry`.

- `GBRD/Definitions.lean`: signed blocks, designs, admissible multiplicities, compatibility, and the
  two assumptions `Realization` (Theorem 9 of the paper) and `BoundedGroups` (a fixed group and many
  points). The theorems that need an assumption take it as a hypothesis.
- `GBRD/Necessity.lean`, `GBRD/Complement.lean`: necessary conditions; complements and endpoints.
- `GBRD/Core.lean`, `GBRD/Integral.lean`, `GBRD/Lattice.lean`: integer combinations of signed blocks.
- `GBRD/Eventual.lean`: large multiplicities with repeated blocks, for a fixed group and point set.
- `GBRD/Compatibility.lean`, `GBRD/Completion.lean`, `GBRD/Transport.lean`, `GBRD/Theorems.lean`:
  Theorems 3 and 1 from the assumptions.

`bash scripts/build.sh GBRD` builds the project and fails on any warning. `GBRDAudit.lean` prints the
axioms used by the listed declarations.
