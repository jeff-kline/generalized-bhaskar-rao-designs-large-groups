# Verification

No result depends on a computer calculation. The mathematical evidence consists of the proofs in the paper and the cited results and constructions on which they rely. Two AI examiners working separately from the drafting context reviewed an earlier draft of the whole paper and its two hardest sections, respectively. The [review record](audit/README.md) distinguishes those readings from checks by the system that drafted the proofs and identifies the repairs. No independent human expert has examined the proofs.

## Files

`make verify` checks the digest of each file listed in `MANIFEST.sha256`, using `sha256sum` or `shasum -a 256`. The manifest covers every file of the release except itself.

## Rebuilding the paper

`make paper` replaces `paper/main.pdf` with a rebuilt copy. It needs `pdflatex` and the packages `amsmath`, `amssymb`, `amsthm`, `booktabs`, `microtype`, `fancyhdr`, `geometry`, `xcolor` and `hyperref`, and it loads `glyphtounicode.tex` if present. It runs three passes and fails if the last log reports an undefined reference, an overfull box or a request to run LaTeX again. The recorded compiler is pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2021/MacPorts).

SHA-256 of `paper/main.pdf`: `b01a2e46b8c2d49117de54d2b8088bb84bd38b2be6392d12899cb73919673009`

This living PDF differs from the tagged one only in its title block, which now shows the version, the DOI and the date of first release, in its running header ("Version 1.0.0" for "Release candidate 1.0.0"), and in its section "Release history". The tagged PDF has SHA-256 `79fbb0db3b8d711fde05faba6af6bf772cd9ae03105a8357b4ce9afce34ccdd1`, and `make paper` on the Zenodo archive reproduces it.
