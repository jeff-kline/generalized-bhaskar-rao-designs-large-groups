# Verification

No result depends on a computer calculation. The mathematical evidence consists of the proofs in the paper and the cited results and constructions on which they rely. Two AI examiners working separately from the drafting context reviewed an earlier draft of the whole paper and its two hardest sections, respectively. The [review record](audit/README.md) distinguishes those readings from checks by the system that drafted the proofs and identifies the repairs. No independent human expert has examined the proofs.

## Files

`make verify` checks the digest of each file listed in `MANIFEST.sha256`, using `sha256sum` or `shasum -a 256`. The manifest covers every file of the release except itself.

## Rebuilding the paper

`make paper` replaces `paper/main.pdf` with a rebuilt copy. It needs `pdflatex` and the packages `amsmath`, `amssymb`, `amsthm`, `booktabs`, `microtype`, `fancyhdr`, `geometry`, `xcolor` and `hyperref`, and it loads `glyphtounicode.tex` if present. It runs three passes and fails if the last log reports an undefined reference, an overfull box or a request to run LaTeX again. The recorded compiler is pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2021/MacPorts).

SHA-256 of `paper/main.pdf`: `4c6e143242b7e26509b0d0701437ec91768568738b7407ff4af20401a472ea5b`
