# Verification

No result depends on a computer calculation. The evidence for the theorems is the proofs in the paper and the published theorems it cites. The review of the assembled paper is not complete; [audit/README.md](audit/README.md) gives the state. No independent human expert has examined the proofs.

## Files

`make verify` compares every file with `MANIFEST.sha256`, using `sha256sum` or `shasum -a 256`. The manifest covers every file of the release except itself.

## Rebuilding the paper

`make paper` replaces `paper/main.pdf` with a rebuilt copy. It needs `pdflatex`, `glyphtounicode.tex` and the packages `amsmath`, `amssymb`, `amsthm`, `booktabs`, `microtype`, `fancyhdr`, `geometry`, `xcolor` and `hyperref`. It runs three passes and fails if the last log reports an undefined reference, an overfull box or a request to run LaTeX again. The recorded compiler is pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2021/MacPorts).

SHA-256 of `paper/main.pdf`: `bce34fc3168502dbbd6e448b5233a515f36936945b56ed66cea684105f21814b`
