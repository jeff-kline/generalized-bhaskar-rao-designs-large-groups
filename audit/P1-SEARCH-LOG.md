# Prior work on generalized Bhaskar Rao designs

Search date for every entry below is **29 December 2026 UTC**. This is a bounded search of public mathematics sources. A negative search result is evidence about that search only. The scope is the general paper with $k\ge3$, $v>k$, $n=|G|$, multiplicity $t$ and ordinary index $nt$. Historical papers often use $\lambda$ for $nt$. Simplicity here means distinct signed blocks after common right translation, even if underlying supports repeat.

## What the earlier work covers

**Fixed group.** For fixed $k,G,t$ and sufficiently large $v$, the superpure version of Lamken–Wilson due to Hartmann, as stated in [Chee et al., Theorem 3](https://arxiv.org/pdf/1401.3925#page=2), gives even distinct supports once the colour, degree and orbit calculations in finite.tex 8–17 are supplied. The colour set uses slots for multiplicity. Simply allowing its size to grow in this theorem would lose uniformity. Stacking a least admissible index covers arbitrary $t$ with repetitions at fixed $k,G$ because there are only finitely many possible least indices. The simple result over the full range at fixed $k,G$ follows by additionally using [Keevash, Theorem 7.10](https://arxiv.org/pdf/1802.05900#page=58) after taking a bounded residue and complementing as appropriate. The hypotheses are checked in the separate inputs report. For fixed $G,v$ and large $t$ the finite integer-span argument is a different step. We found no reason to claim priority for a general decomposition principle here.

**What to emphasize.** One threshold depending only on the block size handles every sufficiently large group, all $v>k$ simultaneously and the whole index range. This includes bounded $v$, many more points than group elements, and growing multiplicities up to capacity for simple designs. The all-but-finitely-many statement then incorporates the other two regimes. The search did not identify the same uniform theorem, uniform logarithmic enumeration or completion with compulsory and forbidden signed blocks. Avoid saying there were no prior results with growing order. Several earlier theorems already give infinite families with unbounded order.

**Conjecture and block size three.** [Ge, Greig, Seberry and Seberry, Theorem 38](https://documents.uow.edu.au/~jennie/WEBPDF/2007_02.pdf) settle the abelian case and their Theorem 18 is a pairwise balanced design construction. Their introduction explicitly describes regular development to a group divisible design. Credit this interpretation. [Abel, Combe, Price and Palmer](https://doi.org/10.1016/j.disc.2008.12.003) are credited with the conjecture by [Nelson, §4.3](https://secure.maths.usyd.edu.au/u/pubs/publist/preprints/2018/nelson-10.pdf#page=6). The attribution rests on Nelson, with the 2009 paper's metadata and abstract checked. Theorem 10 and Definition 12 in Nelson concern $v\ge4$. Theorem 10 collects broad group classes, including [supersolvable groups and solvable groups of order prime to three](https://doi.org/10.1007/s10623-012-9646-x), groups of odd order, and [orders of the form $2^a3^b$](https://doi.org/10.1016/j.disc.2017.07.023). His later results include $A_5$, $S_5$, $C_2\times A_5$ and certain groups with cyclic Sylow subgroups at 2 and 3. His summary theorem also covers four points. OpenAlex's citing-record query for Nelson returned zero and Crossref displayed zero references to that DOI. Neither service guarantees complete indexing. Follow-up searches below found no later full resolution of the stated conjecture.

**Other parameters and group actions.** [Abel, Chan, Combe and Palmer](https://doi.org/10.1007/s10623-010-9477-6) address block sizes four and five. [Saurabh and Sinha](https://doi.org/10.1016/j.exco.2022.100094) use signed designs over particular groups to build series of group divisible designs. [Rosin](https://arxiv.org/abs/2505.23881) uses search heuristics for instances of ordinary signed designs with entries $0,\pm1$, including a displayed example in Figure 3. These are relevant for context. The word “partial” is ambiguous. For instance [Palmer's abstract](https://citeseerx.ist.psu.edu/document?doi=2c80b69df270b57c92a4e128fa56b7c35a55a54d&repid=rep1&type=pdf) concerns existence for a structured parameter family over abelian groups, without the present universal quantifier over prescribed sets.

Development at multiplicity one gives a group divisible design of type $n^v$ with $G$ acting regularly within each class. A general existence result for this type need not preserve a prescribed action. Semicyclic results prescribe a cyclic action. The [semi-cyclic holey setting](https://arxiv.org/abs/1404.6800) imposes additional incidence restrictions. Relative difference families ordinarily develop on an ambient group with a specified forbidden subgroup and require differences outside that subgroup. A construction in that language would need to realize the required orbits for every $G,v,t$ to cover this range. No such result was identified. Likewise the [constant-weight code paper](https://arxiv.org/abs/1401.3925) supplies a decomposition theorem for fixed colours. It does not assert a threshold uniform in the growing colour family used here.

**Counting and completion.** [Keevash, Counting designs](https://arxiv.org/abs/1504.02909) covers ordinary design counts. Counting all underlying decompositions loses the prescribed group action. [Kuperberg, Lovett and Peled, Theorems 2.4–2.5](https://arxiv.org/pdf/1302.4295#page=13) give general existence and count results subject to lattice, boundedness, symmetry and size hypotheses. In the direct tag formulation the indicator functions for the labels on just one fixed pair are linearly independent, so the dimension is at least $n$. Their size requirement (12) already misses fixed $v,t$ as $n$ grows, since the number of chosen blocks then grows only linearly in $n$. This does not exclude overlap at high densities. [Difference matrices v1.1](https://doi.org/10.5281/zenodo.25737881) solves the one-support problem asymptotically and supplies the local tools. [Lu, Wang and Zhang, Theorem 1.3](https://arxiv.org/pdf/2612.44549#page=2), submitted December 28, gives a sharp dense *three-list* complete mapping result. Likewise [Sharp deletion thresholds for group multiplication tables](https://aixiv.online/abs/2612.11913) and [Vine on group tables](https://hexagonmath.org/abs/2612.08730) concern one multiplication table. [A simultaneous variant](https://arxiv.org/abs/2610.21600) requires a common permutation working for several automorphisms. None of these statements supplies the distribution across many supports and the completion/count at all admissible multiplicities in this paper.

## Bibliography additions suitable for the introduction

The 2009 paper and both decomposition sources are already cited. The following entries cover the earlier regular development, two of the major preceding classes and a later application. The year is the year of the journal issue where it differs from the online date.

```tex
\bibitem{ge} G. Ge, M. Greig, J. Seberry and R. Seberry,
\emph{Generalized Bhaskar Rao designs with block size 3 over finite abelian groups},
\href{https://doi.org/10.1007/s00373-007-0728-x}{Graphs and Combinatorics \textbf{23} (2007), 271--290}.
\bibitem{supersolvable} R. J. R. Abel, D. Combe, A. M. Nelson and W. D. Palmer,
\emph{GBRDs over supersolvable groups and solvable groups of order prime to 3},
\href{https://doi.org/10.1007/s10623-012-9646-x}{Designs, Codes and Cryptography \textbf{69} (2013), 189--201}.
\bibitem{twoThree} R. J. R. Abel, D. Combe, A. M. Nelson and W. D. Palmer,
\emph{Block designs signed over groups of order $2^n3^m$},
\href{https://doi.org/10.1016/j.disc.2017.07.023}{Discrete Mathematics \textbf{340} (2017), 2925--2940}.
\bibitem{saurabh} S. Saurabh and K. Sinha,
\emph{Algebraic constructions of group divisible designs},
\href{https://doi.org/10.1016/j.exco.2022.100094}{Examples and Counterexamples \textbf{3} (2023), 100094}.
```

## Search log for 29 December 2026 UTC

Counts refer to records or returned items, including duplicates unless indicated. They are not numbers of relevant theorems. An exact lookup is distinct from a keyword search. Metadata, abstracts and excerpts were used for screening. Full text was consulted for the named theorem comparisons above. Neither MathSciNet nor zbMATH nor unpublished work was systematically checked.

| Direct service and query | Result |
|---|---|
| [OpenAlex](https://api.openalex.org/works) search=generalized Bhaskar Rao designs | 969 total, first 10 inspected |
| OpenAlex filter=cites:W2903281624 and cites:W2146835342 | 0 and 11 respectively |
| OpenAlex title.search:Bhaskar Rao with from_publication_date:2019-01-01, then without date | 1 and 55 |
| OpenAlex title.search:GBRDs, semicyclic group divisible, labelled designs | 9, 3, 91 (first 50 of last query, much unrelated material) |
| Crossref DOI lookups for 10.1016/j.disc.2008.12.003, 10.1016/j.disc.2018.11.003, 10.1007/s00373-007-0728-x, 10.1016/j.exco.2022.100094, 10.1016/j.disc.2017.07.023, 10.1007/s10623-012-9646-x and 10.1007/s10623-010-9477-6 | 1 each. Nelson print volume 342 (2019), 697–714. |
| [arXiv](https://arxiv.org/search/) all fields, quoted phrases “Bhaskar Rao”, “Bhaskar Rao designs”, “generalized Hall-Paige” | 51 (50+1), 1, 0 respectively |
| arXiv title, quoted phrases “Hall-Paige”, “group divisible designs” | 8 and 25 |
| [Hexagon](https://hexagonmath.org/search) q=Bhaskar Rao, Hall-Paige, GBRD, Hall Paige, difference matrices, generalized Bhaskar, group divisible, group tables | 0, 0, 0, 0, 2, 0, 4, 2. The Hall-Paige query can miss papers found under other terms. |
| [aiXiv](https://aixiv.online/api/v1/papers) q=Bhaskar Rao, Hall-Paige, GBRD, group divisible, Bhaskar, semicyclic, limit 50 | 0, 3, 0, 50, 1, 0. These are counts returned, not total hits. |
| [AIRR](https://airr.science/archive/) 2026-10, 11, 12, first pages | 44, 100, 100 entries screened. No exact subject match on these pages. |
| AIRR web forms for Bhaskar Rao and Hall-Paige | NOT PERFORMED via static form pages (client-side search). [Public search index](https://airr.science/assets/search-index.json) retried directly. Among 4,734 records, case-insensitive title and abstract filters Bhaskar Rao, Hall.Paige, GBRD, group.divisible design, difference matrices returned 0 each. |
| [Zenodo](https://zenodo.org/api/records) title and metadata.title, quoted Bhaskar Rao and Hall-Paige, limit 25 | 0 for all four. The metadata.title controls for difference matrices and GBRD gave 2 and 0. |
| Direct service retrieval exceptions | Initial browser-index requests to aiXiv, AIRR archives, Hexagon, Zenodo, arXiv search and OpenAlex NOT PERFORMED there. Retrieved the service responses directly for the counts above. Sydney PDF download NOT PERFORMED by direct transfer (timeout and alternate host maintenance page). The indexed PDF was readable in the web viewer. |

### GitHub on 29 December 2026 UTC

Separate repository and code searches, each with the public-visibility qualifier and a limit of 40. The initial unqualified repository check for Bhaskar Rao designs returned one nonpublic result, excluded. The seven repository hits are unrelated names. The thirteen code hits arose in unrelated repositories.

| Query | Repositories | Code |
|---|---:|---:|
| Bhaskar Rao designs | 0 | 0 |
| generalized Hall Paige conjecture | 0 | 0 |
| GBRD designs | 0 | 0 |
| Nelson Bhaskar Rao | 0 | 0 |
| Abel Combe Bhaskar Rao | 0 | 0 |
| Palmer Bhaskar Rao | 0 | 0 |
| Seberry generalized Bhaskar | 0 | 0 |
| group divisible semiregular design | 0 | 0 |
| relative difference family designs | 0 | 13 |
| BhaskarRao | 7 | 0 |
| "generalized Bhaskar Rao" | 0 | 0 |
| "generalized Hall-Paige" | 0 | 0 |

### Indexed web and journal searches on 29 December 2026 UTC

Counts below are returned result cards per query, including mirrors. Quoted search strings and site restrictions are reproduced literally. A date restriction may still retrieve an older paper via a newly indexed copy. The searches overlap.

| No. | Search | Returned |
|---:|---|---:|
| 1 | `"generalized Bhaskar Rao" "Hall-Paige" Nelson 2019 2025 2026` | 9 |
| 2 | `"generalized Hall-Paige conjecture" "Nelson" after:2019-01-01` | 5 |
| 3 | `"generalized Bhaskar Rao" designs asymptotic existence large groups` | 16 |
| 4 | `"GBRDs" "multiplicity" groups after:2019-01-01` | 8 |
| 5 | `"generalised Bhaskar Rao" "designs" construction arxiv` | 16 |
| 6 | `"Bhaskar Rao designs" counting enumeration partial embedding completion existence` | 18 |
| 7 | `"Bhaskar Rao" designs difference families "group divisible" automorphism` | 17 |
| 8 | `"group divisible designs" "semiregular" group automorphism transversal designs asymptotic` | 17 |
| 9 | `"relative difference families" existence large nonabelian groups k designs` | 19 |
| 10 | `"group divisible designs" "prescribed" automorphism group counting existence asymptotic Wilson` | 13 |
| 11 | `"constant-weight codes" "Bhaskar Rao" coloured digraphs group design Lamken Wilson asymptotic` | 14 |
| 12 | `"asymptotic" existence "generalized Bhaskar Rao designs" Wilson decomposition` | 8 |
| 13 | `site:arxiv.org "Bhaskar Rao designs" OR "generalized Hall-Paige"` | 0 |
| 14 | `site:hexagonmath.org "Bhaskar Rao" OR "generalized Hall-Paige"` | 2 |
| 15 | `site:zenodo.org "generalized Bhaskar Rao" OR "generalized Hall-Paige"` | 0 |
| 16 | `site:aixiv.org "Bhaskar Rao" OR "generalized Hall-Paige"` | 0 |
| 17 | `site:airr.science "Bhaskar Rao" OR "generalized Hall-Paige"` | 0 |
| 18 | `site:github.com "Bhaskar Rao designs" OR "generalized Hall-Paige"` | 6 |
| 19 | `site:arxiv.org designs decomposition with symmetries counting group divisible designs Keevash` | 10 |
| 20 | `Lamken Wilson asymptotic decomposition edge colored digraphs Hartmann superpure Chee Kiah` | 16 |
| 21 | `"generalized Hall–Paige conjecture" finite groups "GBR" 2026 solvable A5` | 3 |
| 22 | `"Existence of generalized Bhaskar Rao designs with block size 3" Abel doi 4069` | 13 |
| 23 | `site:aixiv.online "Bhaskar Rao designs" OR "generalized Hall-Paige"` | 0 |
| 24 | `site:hexagonmath.org "Hall-Paige" "group" finite difference matrices` | 6 |
| 25 | `site:arxiv.org "group divisible designs" "automorphism group" constructions` | 2 |
| 26 | `site:arxiv.org "group divisible designs" "asymptotic" enumerating counting Keevash` | 6 |
| 27 | `"group divisible designs" "semiregular" difference families uniform relative semi-cyclic GDD` | 18 |
| 28 | `site:sciencedirect.com "generalized Bhaskar Rao" 2020 2021 2022 2023 2024 2025 Nelson induction` | 12 |
| 29 | `site:link.springer.com "GBRDs" "Bhaskar" Palmer Nelson 2024 2025` | 0 |
| 30 | `site:combinatorics.org "Bhaskar Rao" 2020 2021 2024 2025` | 5 |
| 31 | `"Generalized Bhaskar Rao" 2026 2025 "groups" 2024 Abel Din China 3` | 14 |
| 32 | `"Bhaskar Rao" "Hall-Paige" conjecture Abel Combe 2024 2025 complete mapping difference matrices theorem` | 14 |
| 33 | `"Bhaskar Rao" "asymptotic existence" large block designs constants` | 10 |
| 34 | `"Bhaskar Rao designs" asymptotic group divisible designs KLP Kuperberg Lovett Peled group tables` | 16 |
| 35 | `"partial" "generalized Bhaskar Rao designs" embedding nonabelian design completion` | 9 |
| 36 | `"Generalized Bhaskar Rao designs" "solvable groups" 2026 2025 after:2019-01-01` | 10 |
| 37 | `"difference families" "semiregular" group divisible designs prescribed group action relative difference sets` | 12 |
| 38 | `"group divisible designs" "prescribed automorphism group" asymptotic design theorem "group" automorphisms` | 11 |
| 39 | `site:arxiv.org "group divisible" "semi-cyclic" arbitrary index designs cyclic groups` | 5 |
| 40 | `site:zenodo.org "Bhaskar Rao designs"` | 0 |
| 41 | `site:arxiv.org "generalized Hall-Paige conjecture" designs GBRD` | 0 |
| 42 | `site:airr.science "Hall-Paige" groups` | 1 |
| 43 | `"partial generalized Bhaskar Rao designs" abelian groups matrix definition Gallant` | 14 |
| 44 | `"Algebraic constructions of group divisible designs" alternating symmetric generalized Bhaskar Rao groups theorem pdf` | 4 |
| 45 | `"Induction theorems for generalized Bhaskar Rao designs" Nelson "cited" 2025 solvable` | 4 |
| 46 | `"Generalized Bhaskar Rao designs with block size 3 over finite abelian groups" Ge Palmer Jiang title` | 18 |
| 47 | `"GBRDs" after:2019-01-01 signed groups Bhaskar Rao solvable "Nelson" Combe` | 13 |
| 48 | `"A dense Hall-Paige conjecture" Lu Zhang theorem source arxiv` | 7 |
| 49 | `"generalized Bhaskar Rao designs" "conjecture" 2009 "Conjecture" Combe 4069 Price theorem 3` | 12 |
| 50 | `"group divisible designs" asymptotic "semi-cyclic" existence 3-SCGDD v n cyclic index lambda` | 15 |
| 51 | `"Bhaskar" "Rao" 2505.23881 design problems heuristic construction` | 8 |
| 52 | `"generalized Bhaskar Rao" "asymptotic" colored directed graphs Kuperberg Lovett Peled lattice theorem` | 7 |
| 53 | `"generalised bhaskar rao designs" 2026 site:arxiv.org OR site:hexagonmath.org OR site:aixiv.online` | 0 |
| 54 | `"Bhaskar Rao" generalized counting signed designs asymptotic absorption Keevash 2026 large groups` | 15 |
| 55 | `site:arxiv.org "group divisible designs" "semiregular" relative difference families prescribed group` | 1 |
| 56 | `site:arxiv.org Kuperberg Lovett Peled counting regular combinatorial structures design conditions` | 9 |
| 57 | `site:arxiv.org Keevash counting designs theorem fixed lambda designs` | 10 |
| 58 | `site:arxiv.org generalized Bhaskar Rao "group divisible designs" difference matrices Hall-Paige group actions exact conjecture` | 6 |

