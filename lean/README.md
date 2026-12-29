# Lean formalization

Statements for *The generalized Hall-Paige conjecture and Bhaskar Rao designs over large finite
groups* (Lean v4.36.0, Mathlib v4.36.0). In development: theorems still carry `sorry`, marked by the
file `ALLOW_SORRY`. Definitions are in `GBRD/Definitions.lean`; `GBRDAudit.lean` prints the axioms of
each stated theorem.

`bash scripts/build.sh GBRD` builds the project and fails on any warning other than `sorry`.
