# Department-level bunching conditional on prestige

Do faculty in the same employer and field share an exact doctoral university more often than expected given how institutions sort by prestige? Each pair consists of two distinct recorded memberships in the same employer–field group. The pooled match rate weights groups by the number of possible pairs. An employer–field group is the closest the released data can get to a department.

## Design

Join both ends of each domestic placement to the public field-specific SpringRank scores from Wapman et al. Compute percentiles among equally weighted institutions within each field, with tied scores at their average position. The primary tiers are top 10%, next 20%, next 30%, and bottom 40%. Evaluate all six references on the same doubly ranked records, treating the remainder as outside this comparison. [Corrected data release](https://zenodo.org/records/22099839) · [Rank methodology](https://larremorelab.github.io/us-faculty/university-ranks/)

Shuffle employer slots within field × source tier × employer tier blocks. This fixes how many graduates each doctoral university places at each employer tier and how many memberships each employer draws from each source tier. It redistributes the exact source–employer matches within those margins. The field-only reference fixes institution-level source and employer totals within a field. The geography checks also fix doctoral-source region, including the unmatched category. Terciles and deciles change the coarseness of the rank constraints. A block must have at least two sources and two employers for any assignments to change.

For a block with $N$ memberships, $s$ from a given source and $d$ at a given employer, the exact expected number of matches contributed by that cell is $\binom{d}{2}s(s-1)/[N(N-1)]$, with zero when $N<2$. This counts all employer–field pairs, including pairs from different source regions that could never match. Each source belongs to one region, so any pair involving the same exact source belongs to a single block within its employer and field. The external-source statistic retains the same pair denominator and counts only matched pairs trained at a university other than their employer. The shuffles can change own-university placement counts, so this is a decomposition of the matching statistic.

## Results

The comparison includes **220,914 of 278,949 domestic memberships (79.2%)** across all 107 fields, contributing **3,595,080** employer–field pair opportunities. The omitted memberships are mostly from unranked doctoral sources. The observed exact-source match rate is **8.374%**, of which **3.357 percentage points** come from universities other than the employer.

| Reference | Expected exact match | Excess over reference | Expected match to an external source | External-source excess |
| --- | ---: | ---: | ---: | ---: |
| Field only | 2.391% | +5.983 pp | 2.324% | +1.033 pp |
| Source region | 4.176% | +4.198 pp | 3.358% | −0.001 pp |
| Prestige tiers | 3.512% | +4.862 pp | 3.153% | +0.204 pp |
| Prestige terciles | 3.120% | +5.254 pp | 2.930% | +0.427 pp |
| Prestige deciles | 4.192% | +4.182 pp | 3.358% | −0.0005 pp |
| Prestige tiers + source region | 5.798% | +2.577 pp | 3.588% | −0.230 pp |

The four prestige tiers raise the expected overall match rate by **1.121 percentage points** over the field-only reference. Pairs trained at their employer account for **95.8%** of the remaining excess under these tiers. With source region held fixed as well, the overall excess is **+2.577 points**, while exact matches to external sources are **0.230 points below** the reference. Deciles also bring the external-source expectation essentially to the observed rate. The primary strata allow assignments to vary in blocks containing over 99.9% of ranked memberships. Adding region lowers that fraction to 90.1%.

The 999 draws per reference put the observed total above the central 95% shuffle range for every model. With prestige and region held fixed, that range is **5.769–5.826%** for all matches and **3.559–3.615%** for external-source matches. The external-source gap is positive in **50 of 107 fields** under this reference, so the pooled deficit allows for field-specific exceptions.

The field-wide overlap reported elsewhere in this project pools faculty across employers. This destination shuffle fixes the field-wide totals from each doctoral university, so that earlier statistic is constant under the shuffle. The results here concern concentration within employer–field groups.

The published ranks are estimated from the same underlying historical placement data. These are descriptive comparisons conditional on a fitted hierarchy. Within-tier score differences, program capacity, specialization, and long-standing placement relationships can contribute to any residual. The test concerns pooled faculty stocks. Causal path dependence would require dated hiring and roster data to establish which colleagues were already in a department when a hiring decision was made.

## Output tables

| Output | Contents |
| --- | --- |
| `prestige_summary.csv` | Exact pooled expectations, conditional simulation intervals and upper-tail probabilities |
| `prestige_fields.csv` | Field-level support, observed and expected matches, and pointwise simulation summaries |
| `prestige_blocks.csv.gz` | Stratum sizes and memberships in blocks with variable assignments |
| `prestige_rank_coverage.csv` | Field membership counts by rank coverage at the two endpoints |
| `prestige_links.csv.gz` | Observed and expected counts and matched pairs for named source–employer links |
| `prestige_null_draws.csv` | Pooled simulated match counts, including the comparison excluding own-university matches |
| `prestige_shuffle.pdf` | Observed and expected pooled match rates with 95% shuffle intervals |

The link table contains observed cells and absent cells with an expectation of at least two memberships under the primary null. Link and field extremes are exploratory. The link table gives unadjusted hypergeometric upper-tail probabilities for counts.
