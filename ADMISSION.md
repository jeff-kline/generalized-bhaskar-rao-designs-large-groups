# Release record

**Current verdict: ADMITTED.** Version 1.1.0, 29 December 2026 (UTC). Version 1.0.0 was admitted on the same day. Jeffery Kline. Independent expert review is pending. Admission under the [public research standard](https://jeff-kline.github.io/posts/research-program/index.html) is a release decision. It does not certify correctness or priority, and it is not peer review.

## Version 1.1.0

29 December 2026 (UTC). This version adds Lean 4 proofs of parts of the paper and a section on them in the paper and in the README. No theorem or proof in the paper changed. The title is unchanged, and the abstract has one new sentence, on Lean. The Lean code is the branch `lean` at commit f0b4568, merged into this version.

**Prose.** On 29 December 2026 (UTC) the author approved the coverage table, the text and bullets of the README section on formal verification, the new bullet in *What is new*, the paper's section on formal verification, its new sentences under Role of AI and Release history, and the new last sentence of the abstract. The dated entries are kept with the release workspace.

| Gate | Status | Evidence and limits |
|---|---|---|
| P1 · Prior work and credit | PASS, bounded | [Rescan](audit/P1-RESCAN-v1.1.md), 29 December 2026. It found no earlier Lean proof on generalized Bhaskar Rao designs. The version makes no new claim of priority. |
| A1 · Claims and evidence | PASS, AI-reviewed | A fresh AI examiner compared every Lean definition and every listed theorem, and the text about Lean, with the Lean source and the paper: [report](audit/reviews/lean-fidelity-check.md), [dispositions](audit/lean-prose-check.md). It found no defect in the Lean statements. All its findings on wording were addressed. It did not audit every formal proof line by line; the Lean kernel checks those. Theorem 9 and the case of a fixed group with many points enter the formal results as assumptions. |
| R1 · Reproduction and archive | PASS | CI run [52619860720](https://github.com/jeff-kline/generalized-bhaskar-rao-designs-large-groups/actions/runs/52619860720) on f0b4568 passed; its axiom report is [`evidence/lean-axioms.txt`](evidence/lean-axioms.txt). `lean/` and `.github/` are the same in this version. Run [52621451071](https://github.com/jeff-kline/generalized-bhaskar-rao-designs-large-groups/actions/runs/52621451071) built them on `main` before the tag and gave the same axiom report. `make verify` (72 files) and `make paper` pass on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one. `make lean` was not run on the author's laptop; the CI runs are the same build. |

**Publication.**
- GitHub published v1.1.0 on 29 December 2026 at 21:55 UTC. The annotated tag `v1.1.0` (tag object b655be6, tagger the author's GitHub noreply identity) points to commit 399dabfd952eb99e8406d1a6006bbada654bebbb. [Release](https://github.com/jeff-kline/generalized-bhaskar-rao-designs-large-groups/releases/tag/v1.1.0)
- Zenodo record 25770756: version DOI [10.5281/zenodo.25770756](https://doi.org/10.5281/zenodo.25770756), registered 21:55 UTC, all versions [10.5281/zenodo.25769143](https://doi.org/10.5281/zenodo.25769143). Title, creator, version v1.1.0, date, license GPL-3.0 and concept record match, and the version DOI resolves.
- The Zenodo file `jeff-kline/generalized-bhaskar-rao-designs-large-groups-v1.1.0.zip` (629973 bytes, MD5 a8e31464b99c8aba2906a911be18eb57, SHA-256 14a101023de9d235b59458b9760bdbc0c4208ed67b9430f110efd7d7e6d564b9) is byte-identical to the GitHub `zipball/v1.1.0`.
- `make verify` and `make paper` pass on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one (SHA-256 7debd7ce29714122f6083b6fd8f164ebec7590cd4b4ad1a7997a9a2f9b7044a4).
- Site entry: updated for version 1.1.0 on [jeff-kline.github.io](https://jeff-kline.github.io/#project-generalized-bhaskar-rao-designs-large-groups) on 29 December 2026, commit e08439a, with the author's approval.
- Hexagon deposit: [hexagon:2612.11610v1](https://hexagonmath.org/abs/2612.11610), submitted by the author on 29 December 2026 at 22:15 UTC and published at 22:28 UTC, CC BY 4.0, subject math.CO with cross-list math.GR, MSC 05B05, 05B15, 20D60. Hexagon compiled it from the seven `.tex` files in `paper/` at commit e6a2655, unchanged. Hexagon's source download is byte-identical to the upload, and its text is identical to the living PDF apart from Hexagon's identifier stamp. Version 1.0.0 was not deposited.

## Version 1.0.0: The generalized Hall–Paige conjecture and Bhaskar Rao designs over large finite groups

| Gate | Status | Evidence and limits |
|---|---|---|
| P1 · Prior work and credit | PASS, bounded | [Search record](audit/P1-SEARCH-LOG.md), 29 December 2026. In the sources searched we found no earlier existence theorem with one threshold depending only on $k$ for all $v>k$ and all admissible $t$, and no earlier completion theorem with these bounds on both prescribed and forbidden blocks. For $k\ge8$ a theorem of Kuperberg, Lovett and Peled covers part of the existence and counting range at high density ([comparison](audit/reviews/klp-overlap.md)). MathSciNet and zbMATH were not searched. The search was made on the day of the tag. |
| A1 · Claims and evidence | PASS, AI-reviewed | [Review record](audit/README.md). One reading of an earlier draft of the whole paper by a fresh AI examiner found one local gap, which was repaired and reread. Codex, which also drafted the proofs, compared the two decomposition inputs and the difference-matrix results with their sources and checked the conjecture's attribution and formulation. A separate comparison addresses Kuperberg, Lovett and Peled. A second fresh examiner read the two hardest sections and found no obstruction. A separate claims check covered the opening sections, README and release records at commit 7a41e7d; its findings were addressed and the changes rechecked. No independent human expert has examined the proofs. |
| R1 · Reproduction and archive | PASS | [Build and evidence](VERIFICATION.md), [citation](CITATION.cff), [correction policy](CORRECTIONS.md) and [license](LICENSE). [Manifest](MANIFEST.sha256). `make verify` and `make paper` were repeated on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one. Tag, archive and DOI: see Publication below. |

**Prose.** The author approved the title, the abstract, the introduction and the README on 29 December 2026, in dated entries kept with the release workspace. The last three were approved as they stand at commit 8d641e8.

The primary object is a proof. The release has no numerical experiment or computer certificate. The repository is a public GitHub repository, [jeff-kline/generalized-bhaskar-rao-designs-large-groups](https://github.com/jeff-kline/generalized-bhaskar-rao-designs-large-groups), controlled by the author; it was made public on 29 December 2026 (UTC), with the author's approval, before any tag. The archive route is the Zenodo GitHub integration.

**Publication.**
- GitHub published v1.0.0 on 29 December 2026 at 20:58 UTC. The annotated tag `v1.0.0` (tag object 461fea7, tagger the author's GitHub noreply identity) points to commit 4b1408b5c1ed8f2fea2b74605cbe5c8cd8c3c705. [Release](https://github.com/jeff-kline/generalized-bhaskar-rao-designs-large-groups/releases/tag/v1.0.0)
- Zenodo record 25769144: version DOI [10.5281/zenodo.25769144](https://doi.org/10.5281/zenodo.25769144), all versions [10.5281/zenodo.25769143](https://doi.org/10.5281/zenodo.25769143). Title, creator, version v1.0.0, date, license GPL-3.0 and status match, and both DOIs resolve. DataCite registered the version DOI at 20:59 UTC.
- The Zenodo file `jeff-kline/generalized-bhaskar-rao-designs-large-groups-v1.0.0.zip` (555740 bytes, MD5 3507f2f6f83b492e8a5c4bf828eca5a7, SHA-256 fd333ac65df1d62fb52cba84a86f15c731a09a65bf17b4debb2fccfabfa22ed4) is byte-identical to the GitHub `zipball/v1.0.0`, downloaded after the release.
- `make verify` and `make paper` pass on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one (SHA-256 79fbb0db3b8d711fde05faba6af6bf772cd9ae03105a8357b4ce9afce34ccdd1).
- Site entry: added to [jeff-kline.github.io](https://jeff-kline.github.io/#project-generalized-bhaskar-rao-designs-large-groups) on 29 December 2026, commit 8ef0175, with the author's approval of the text.
