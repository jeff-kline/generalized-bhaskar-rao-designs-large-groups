# Verification

No result depends on a computer calculation. The mathematical evidence consists of the proofs in the paper and the cited results and constructions on which they rely. Parts of the proofs are also checked in Lean, as described below. Two AI examiners working separately from the drafting context reviewed an earlier draft of the whole paper and its two hardest sections, respectively. The [review record](audit/README.md) distinguishes those readings from checks by the system that drafted the proofs and identifies the repairs. No independent human expert has examined the proofs.

## Files

`make verify` checks the digest of each file listed in `MANIFEST.sha256`, using `sha256sum` or `shasum -a 256`. The manifest covers every file of the release except itself.

## Rebuilding the paper

`make paper` replaces `paper/main.pdf` with a rebuilt copy. It needs `pdflatex` and the packages `amsmath`, `amssymb`, `amsthm`, `booktabs`, `microtype`, `fancyhdr`, `geometry`, `xcolor` and `hyperref`, and it loads `glyphtounicode.tex` if present. It runs three passes and fails if the last log reports an undefined reference, an overfull box or a request to run LaTeX again. The recorded compiler is pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2021/MacPorts).

SHA-256 of `paper/main.pdf`: `78cb4d529567135a55d3f03f0b6fa183d3c07765a08b462ac1cd5ecaff017324`

This living PDF differs from the tagged one of version 1.1.0 only in its title block, which now shows the DOI, and in its section "Release history". The tagged PDF has SHA-256 `7debd7ce29714122f6083b6fd8f164ebec7590cd4b4ad1a7997a9a2f9b7044a4`, and `make paper` on the Zenodo archive reproduces it. For version 1.0.0, the tagged PDF has SHA-256 `79fbb0db3b8d711fde05faba6af6bf772cd9ae03105a8357b4ce9afce34ccdd1`, and `make paper` on the Zenodo archive reproduces it.

## Formal proofs in Lean

The Lean 4 files are in [`lean/`](lean/), with Lean and Mathlib v4.36.0. The [README](README.md#formal-verification) says which results they cover and what they assume. GitHub Actions builds them on every push to `main`, `lean` or a `lean-*` branch that touches `lean/` or the workflow ([workflow](.github/workflows/lean.yml)). The run fails if Lean gives any warning while building the target `GBRD`, if `lean/GBRD.lean` or a file in `lean/GBRD/` contains `sorry`, `admit`, `native_decide` or a line beginning with `axiom `, or if a declaration listed in `lean/GBRDAudit.lean` uses an axiom other than `propext`, `Classical.choice` and `Quot.sound`. Warnings of the GitHub runner itself do not count.

[`evidence/lean-axioms.txt`](evidence/lean-axioms.txt) is the axiom report of CI run [52619860720](https://github.com/jeff-kline/generalized-bhaskar-rao-designs-large-groups/actions/runs/52619860720) on commit f0b4568, the tip of the branch `lean` that this version merges. `lean/` and the workflow are unchanged since that commit. Run [52621451071](https://github.com/jeff-kline/generalized-bhaskar-rao-designs-large-groups/actions/runs/52621451071) built the same files on `main` at commit 828369a and gave the same report. `make lean` repeats the build and compares the report. It was not run on the author's laptop.
