## Abstract

We measure the probability that faculty memberships drawn from two academic fields point to the same doctoral institution. The corrected AARC-derived placement network supplies 278,949 domestic field memberships across 107 fields, 361 employers and 930 origin IDs pooled over 2011–2020. The mean across distinct field pairs is **1.1612%**, essentially the **1.1596%** expected after fixing each employer’s field sizes and source totals. The location of those matches differs substantially. Same-domain pairs average **1.457%** and different-domain pairs **1.114%**. The observed gap of **0.344 percentage points** is **0.307 points above the employer-margin expectation**. Fixing each field’s source-region composition within its employers still leaves **0.245 points**. Pair structure recurs in disjoint employer groups, including after removing average field effects. The observed placement structure also changes which domains experience high modeled exposure together when the total system exposure is fixed. The estimand is a retrospective match probability for the observed professoriate.

## Scientific motivation and prior results

A field can depend on a short list of doctoral institutions. The rest of the system can share those sources, draw from other sources, or exhibit both patterns at different scales. A single field’s concentration is consistent with any of these structures. A simple example uses two fields with two equally weighted origins each. Each field has 50% match probability. With equally weighted fields, shared origin lists give 50% pooled match probability and disjoint lists give 25%. The example isolates the alignment question from marginal concentration.

Clauset, Arbesman and Larremore showed steep hiring hierarchies in three disciplines. Wapman, Zhang, Clauset and Larremore broadened the evidence to 107 fields. Their Fig. 2 and accompanying text quantify the concentration of faculty placements and the dominance of a few doctoral sources. Their Fig. 3 discussion explicitly identifies overlap among upper-tail producers and correlation in production across fields and domains as a possible explanation for increasing Gini with disciplinary aggregation. Our analysis measures that alignment across the full distributions, locates it relative to employers’ observed portfolios, tests which field interactions recur across employers, and evaluates its implications for simultaneous exposure. This is a reanalysis of their public network. [Clauset et al. 2015](https://doi.org/10.1126/sciadv.1400005) · [Wapman et al. 2022](https://doi.org/10.1038/s41586-022-05222-x)

The diagonal is Simpson concentration and its reciprocal is Hill diversity of order two. The Gram matrix and its quadratic form are classical. With hypothetical source shocks, the dependence calculation is the covariance of a portfolio or linear factor model. Overlapping portfolios also motivate more elaborate work on contagion in finance, and common suppliers motivate dynamic propagation in production networks. Here historical doctoral origins support the first-round exposure calculation. The data leave substitution, feedback and capacity unidentified. [Simpson 1949](https://doi.org/10.1038/163688a0) · [Jost 2006](https://doi.org/10.1111/j.2006.0030-1299.14714.x) · [Markowitz 1952](https://doi.org/10.1111/j.1540-6261.1952.tb01525.x) · [Caccioli et al. 2014](https://doi.org/10.1016/j.jbankfin.2014.09.041) · [Barrot and Sauvagnat 2016](https://doi.org/10.1093/qje/qjw018)

![Same concentration](../../h_figures/output/shared-origins/01_same_concentration.png)

## Data and design

The August 2026 corrected public release supplies pooled origin by employer edges at field, domain and academia scope. Its 215,171 field-level cells contain 317,009 recorded memberships with origin IDs. The primary analysis uses 278,949 U.S.-origin memberships. A faculty member can contribute through several field labels, so the total reflects memberships and cannot be converted to unique people. The source study reports 23% of faculty with multiple field memberships. Its public domain totals use the authors’ domain-level deduplication, which a sum of public field edges cannot reproduce. The computation keeps scope-specific counts separate. At academia scope 243,406 edge counts are U.S.-coded by the crosswalk, while the release’s separate domestic summary gives 242,693 and the paper’s Fig. 2 sample gives 238,676. The field analysis uses its measured edge denominator. [Corrected public data and changelog](https://zenodo.org/records/22099839) · [Wapman et al., Methods](https://doi.org/10.1038/s41586-022-05222-x)

The doctoral-origin and geographic attributes come from different sources. The authors’ country crosswalk marks domestic origins, with covered employers recognized as domestic sources when present as the same institutional ID. The 2020 IPEDS directory supplies regions and administrative-system codes. A combination of reviewed aliases and unique normalized campus matches covers 98.3% of domestic mass at source, 98.0% at destination and 96.6% at both. Campus IDs are primary. The linkage and table reconciliation are released with the analysis. No publication metadata are needed for the estimands. [IPEDS Institutional Characteristics](https://nces.ed.gov/ipeds/use-the-data/survey-components/1/institutional-characteristics) · [IPEDS HD2020](https://nces.ed.gov/ipeds/datacenter/data/HD2020.zip)

Of 107 fields, 99 have a single domain tag in the public taxonomy. The primary domain contrast compares the means of 699 same-domain and 4,152 different-domain pairs among those fields. The other eight fields remain in the full Gram, origin attribution and all-field analysis. A fractional-tag decomposition and an any-shared-tag sensitivity incorporate all 107 fields. Pairwise estimates describe a finite set of fields in a pooled frame. Neither the membership count nor the pair count gives the number of independent observations for inference.

## Measures and statistical references

For field $f$, define $p_{fj}=n_{fj}/n_f$ as the recorded domestic share by doctoral origin. With independent draws conditional on the field,

$$
H_f=\sum_jp_{fj}^2,\qquad O_{fg}=\sum_jp_{fj}p_{gj},\qquad O=PP^\top .
$$

Let $w$ be a specified field distribution. For $q=w^\top P$ the match probability is

$$
\|q\|^2=w^\top Ow
      =\sum_f w_f^2H_f+2\sum_{f<g}w_fw_gO_{fg}.
$$

The diagonal asks whether two memberships from the same field match. The off-diagonal asks how often a common source links different fields. For equal field weights, $w_f=1/F$. Membership weights draw a membership uniformly, while equal domain weights draw a domain uniformly and distribute its mass among its affiliated fields using fractional tags. The share of matches in a category can look large simply because that category accounts for most possible draws.

Coarse-graining also obeys $\sum_f w_f H_f-\|q\|^2=\tfrac12\sum_{fg}w_fw_g\|p_f-p_g\|^2$. The quadratic concentration of a mixture is bounded by the weighted mean field concentration on the same origin support. This result and Wapman et al.’s Gini comparisons concern different concentration measures and aggregations. The report’s technical notes derive the hierarchical, individual-source and perturbation identities.

### Conditional references

| Reference | What is held fixed |
|---|---|
| Uniform origin labels | Each field’s count multiset and concentration. Origin labels permute independently across the full 930-ID universe. |
| Origin prominence bands | The same field profiles and the field mass in each of six prominence bands reused from the pilot. Exact source labels mix only within a band. |
| National margins | The membership sizes of fields and the national origin totals. |
| Employer margins | Each employer’s field sizes and origin totals. This allows fields to differ in the employers where they are observed and employers to have distinct origin portfolios. |
| Employer × source region | Each employer’s field mix by source region and local origin counts in every region, including an unmatched category. |
| Employer × source tier | Each employer’s field mix by national source prominence and the individual origins’ counts within the tiers. |
| Employer × field domain | Each employer’s source mix within every employing domain, with a separate group for overlapping labels. This reference asks about remaining field structure after conditioning on the coarse disciplinary pattern. |

The margin sampler shuffles observed source labels over labeled field slots within independent blocks. It returns exact conditional multivariate hypergeometric count tables. The expectation of $PP^\top$ contains both the Gram of the expected profiles and a finite-slot term. A small exhaustive table verified the analytic mean and a label example verified the analytic variance. Every count-based reference fixes the membership-weighted $q$ and its concentration, so univariate inference under those references uses the redistribution across fields and domains. Range estimates use 10,993 whole-table simulations across the seven models. Pairwise diagnostics use the simulated maximum studentized deviation across the pair family. Fields and field pairs remain dependent, and departures are relative to the declared reference. Campus-block intervals resample employers and recompute the statistics and references. They address sensitivity to employer composition within this frame. [Patefield 1981](https://doi.org/10.2307/2346669)

## Results

### Employer composition predicts the mean and misses its disciplinary allocation

The all-pair mean of **1.1612%** lies near the middle of the employer reference of **1.1596%** (central 95% interval **1.155–1.165%**). National origin totals by themselves predict **1.138%**, which is close descriptively while outside a narrow conditional range. Pure relabeling predicts only **0.108%**, and the prominence-band reference predicts **0.823%**. These progressively change the baseline from exchangeable source labels to the observed field sizes and deployment of sources across employers.

The mean gap between same- and different-domain pairs is **0.344 points** (1.457% versus 1.114%). Employer margins predict **0.036 points** (95% reference **0.032–0.041**), leaving **0.307 points** (employer-block interval **0.288–0.339**). Holding each field and employer’s source-region mix fixed raises the expected gap to **0.099 points** and leaves **0.245 points**. Conditioning on source prominence tiers changes the expected gap from **0.036 to 0.040 points**. Adding the observed origin composition for each employer and field domain accounts for almost all of the domain gap by construction. The remaining gap at that resolution is **0.007 points** and near the upper edge of the reference. Several measures of residual structure still depart strongly from that reference within and between specific fields. Average within-field concentration is **2.130%** against **1.326%** expected under employer margins.

Same-domain residuals differ across domains. Humanities averages **+1.066 percentage points** and Engineering **+0.658**. Natural Sciences averages **+0.002**, close to its reference, and Medicine and Health **−0.178**. Removing Humanities reduces the overall residual gap to **+0.129 points**, while removing any one of the other domains leaves about **+0.291 to +0.416**. The result describes heterogeneous concentration and overlap across disciplines.

![Overlap matrices](../../h_figures/output/shared-origins/02_overlap_matrices.png)

![Null benchmarks](../../h_figures/output/shared-origins/03_null_benchmarks.png)

### Scale, field pairs and sources

Under equal field weights, **98.30%** of pooled matches involve different fields, and **81.17%** involve different domains. The draw probabilities for those categories are **99.07%** and **85.12%**, respectively. The high share of cross-field matches therefore follows in large part from the number of ways to choose distinct fields. Membership and equal domain weighting put between-domain shares at **83.01%** and **84.00%**. The choice of weight changes the experiment. Across the full fractional taxonomy, match rates decline from **1.661%** for field pairs sharing an area to **1.268%** for fields sharing a domain but differing in area and **1.116%** across domains. The equal-field mixture and the release’s direct domain network also differ. For Humanities the direct and equal-field-mixture within-domain overlaps differ by about **0.602 percentage points**. This comparison changes both field weighting and the way multi-field memberships are represented.

Within-field effective origin counts range from about **17 in Asian Studies** to **110 in Pathology**, with a median near **54**. Spanish Language and Literature and Theological Studies have similar within-field match probabilities (**2.471% and 2.447%**) while their overlaps with the other 106 fields average **1.449% and 0.596%**. Cosine similarity tables address alignment relative to each field’s concentration. Absolute overlap is what turns directly into covariance under common-rate independent shocks.

The leading observed eigenvalue accounts for **57.9%** of the raw Gram trace, compared with **88.4%** on average under employer margins and **72.9%** after additionally fixing the employer–domain origin mix. The trace includes the elevated diagonal, so its leading fraction reflects both cross-field geometry and within-field concentration. The residual spectral radius remains large under the domain-conditioned contrast (**0.191**, versus a central reference of **0.019–0.029**). Algebraic attribution of the main gap assigns about **0.208 percentage points** to alignment of centered origin profiles, **0.099** to their interactions with the mean profiles, and a small remainder to the finite-slot correction.

Disjoint employer groups support the field-pair pattern. The first size-balanced split used **181 and 180 employers**, with **141,326 and 137,623 memberships**. Cross-domain pair residuals had rank correlation **0.897**. Jointly removing the additive effects of each field and excluding high possible same-employer/origin overlaps yielded **0.882**, with a median of **0.886** across 48 splits. Asian Studies–International Affairs was the strongest positive cross-domain pair selected in the discovery half under the coincidence restriction. Its residual was **+2.306 points** in discovery and **+1.232** in evaluation. Its same-employer/source-cell ceiling is **10.1%** of the smaller field’s memberships. All 20 of the largest and smallest pairs selected from the first half retained their sign in the other half. These are exploratory pair discoveries with a geographic-institutional replication check. The splits share a historical period and public taxonomy.

With equal field weights, the top five sources account for **32.3%** of cross-domain matches. UC Berkeley leads in this contribution. Cross-domain contribution ranks correlate **0.933** with placement load ranks, so a new ranking adds limited broad information. Source attribution of the residual domain gap asks a different question. Yale and Harvard contribute about **+0.044 and +0.043 percentage points** to that gap after employer conditioning. Origins with broad placement and similar shares across domains can contribute strongly to total exposure with little contribution to the gap. The per-origin signed model comparisons are part of the analytical output.

![Employer replication](../../h_figures/output/shared-origins/05_employer_replication.png)

### Perturbations at identical aggregate exposure

The overlap matrix is the covariance multiplier for hypothetical independent, equal-rate disruptions, since $L=PZ$ and $\operatorname{Cov}(L)=P\Sigma_ZP^\top$. Uniform fixed-size source selections instead induce negative source covariances. Group-correlated disturbances mix a shared within-region or within-system outcome with independent outcomes at the same marginal disruption probability. The research run draws 12,000 scenarios per rule and applies the same draws to the observed and 160 reallocated networks. Membership weighting makes the aggregate exposed share identical for each matched shock vector.

Under independent 5% origin disruption, the modeled event that **all eight domains each exceed or reach 10% exposure** occurs in **0.43%** of draws for the observed network versus **1.62%** under employer-margin reallocation. The paired difference is **−1.19 percentage points** (Monte Carlo SE **0.09**). At least four domains reach the threshold in **3.61%** versus **3.27%**. Mean variance of differences between two domains is **13.4 times** the reference mean for independent shocks. With regional correlation 0.35, the all-domain event is **7.89%** versus **9.43%**, and average aggregate exposure stays 5%. Disruptions with equal marginal rates can have very different joint tails. Disciplinary alignment changes the distribution across domains at identical system-wide exposure.

Removing the ten largest-load sources exposes **23.20%** of membership-weighted mass. Removing the ten largest contributors to cross-domain exposure gives **23.03%** and shares nine origins with the load rule. Uniformly choosing ten out of 930 has expected exposure **1.08%**. The uniform experiment assigns the same selection chance to all institutions, including small contributors. It illustrates dependence on the selection rule. These shares describe stipulated disruptions to historical source portfolios. Present hiring capacity and adjustment are unmeasured.

![Joint shocks](../../h_figures/output/shared-origins/09_joint_shocks.png)

### One source at a time, with source geography held fixed

The [regional overlap figure](../../h_figures/output/empirical/13_regional_overlap.pdf) uses the same ordering and color scale for the observed and expected field matrices. Its difference panel localizes the excess overlap.

For the perturbation comparison, let $M$ average field profiles within each domain, weighted by memberships and allocating multiple labels fractionally. Removing origin $j$ gives domain exposure shares $(MP)_{cdot j}$. The shuffle preserves each origin's total membership count, so the membership-weighted system exposure $w^\top P_{\cdot j}$ is identical for every source and every shuffle. This also holds for any common set of removed sources.

Across all 930 possible one-source removals and all 28 unordered domain pairs, the root mean squared gap in domain exposure is **0.255 percentage points** in the observed network, **0.125** under the employer–source-region reference, and **0.069** under the employer-only reference. The observed gap is **2.03 times** the regional reference. The reference averages squared gaps over shuffled networks before taking the square root. It uses the exact domain second-moment matrix $M\,\mathbb{E}[PP^\top]M^\top$.

UC Berkeley is the largest recorded doctoral source by membership count. Its system exposure is **3.26%** in every network. In the observed placement data its share is **4.53%** in Engineering and **1.28%** in Medicine and Health, versus **3.98%** and **2.19%** expected under the regional shuffle. The [example figure](../../h_figures/output/empirical/14_single_source_exposure.pdf) shows all eight domains and pointwise 95% ranges from 999 one-source shuffles. This is an exposure calculation on historical doctoral-origin shares. Hiring responses and substitution after a disruption remain unmeasured.

[Exact comparison](../../f_perturbations/output/empirical/single_source_spread.csv) · [UC Berkeley example](../../f_perturbations/output/empirical/single_source_example.csv)

## Robustness and limitations

The employer-conditioned residual gap is **+0.237 points** across all recorded origin IDs and **+0.315** after excluding self-hires. The regional reference on the two-end matched geographic sample leaves **+0.251**, while fixing observed self-loop composition within every employer leaves **+0.300**. Excluding the five or twenty largest contributors and renormalizing the remaining probabilities gives **+0.368 or +0.351**. For origins omitted without renormalization, the proper calculation removes the original rank-one contribution. These analyses capture different changes in the population experiment. Merging positive administrative-system codes gives **+0.363**. Omitting one employer at a time gives little movement compared with the overall gap.

Two sensitivities qualify the scope. Excluding fields with fewer than 500 memberships leaves **+0.247 points**. Using a 1,000 cutoff leaves **+0.155 points** and 91 fields. Small, highly specialized fields contribute to the difference. Using any shared label gives **+0.270**, and excluding pairs with potential employer-origin cell coincidence above one-half gives **+0.264**. Neither resolves repeated membership of individuals. The 2020 geographic mapping conditions on broad region. It cannot control for historic geography within a region, changes in campus definitions or doctoral program availability. The most compelling alternative explanation is the combined availability of degree programs and persistence of discipline-specific placement routes.

The public release has no person identifiers, annual doctoral-origin edges, doctoral graduation years or department keys. AARC documents those variables in the restricted roster, but no authorized native observations were available for this execution. The private intake and analysis run on a synthetic roster and an emulated native CSV. Actual roster coverage, field stability, eligibility, duplicate memberships and cohort persistence are unresolved. Entry into covered observations after a washout is a roster transition measure. A cohort of doctorate holders found in a roster also conditions on survival and coverage. First hires would need independent appointment histories or an authorized definition with stronger evidence.

## Connection to Principles of Complex Systems

**Optimal Supply Networks III**, scheduled November 10 in the Fall 2026 syllabus, introduces networks with many sources and sinks. This project uses doctoral institutions and employing institution–field combinations as the two sides. The field Gram projects that many-to-many structure into a dependency among sinks. Supply Networks III explicitly derives a size-density relationship from facility allocation. Here the visible mathematical operation across scale is aggregation of distributions and decomposition of their quadratic concentration. No spatial optimization or scaling law for academic labor follows from the released placements. [Optimal Supply Networks III](https://pdodds.w3.uvm.edu/teaching/courses/2026-2027pocsverse/slides/supplynetworks-3/)

**Robustness, Fragility, and Scaling**, scheduled November 5, and Assignment 09 motivate comparing responses to differently structured disturbances at the same local event rate. The course’s HOT example has a mechanism for forest-fire extent. The empirical counterpart here is an exact calculation of shared portfolio exposure under explicitly stated disturbance covariance. Assignment 11 develops consequences of aggregation and geometric constraints in a supply setting. The network and random-network materials motivate building ensembles that preserve selected constraints and checking which structure survives. [Robustness slides and excerpts](https://pdodds.w3.uvm.edu/teaching/courses/2026-2027pocsverse/slides/robustness/) · [Random networks](https://pdodds.w3.uvm.edu/teaching/courses/2026-2027pocsverse/slides/random-networks/) · [Assignments](https://pdodds.w3.uvm.edu/teaching/courses/2026-2027pocsverse/assignments/) · [Carlson and Doyle 2002](https://doi.org/10.1073/pnas.012582499)

## Conclusion and next research step

The observed placements agree with a simple employer-conditioned reference on how often two random fields match on a source. They systematically differ in where those matches fall. This pattern survives coarse geography, multiple source definitions and selection of different employer groups. The result gives a reason to measure cross-field dependence directly when concentration summaries are already known. Relative to prior work, the defensible contribution is conditional localization, replication across employers and a comparison of joint exposure at fixed aggregate mass.

For PoCS, lead with the toy system, the evidence that average overlap conceals the domain gap, and the across-employer replication. Present the correlated-disturbance analysis as one mathematical consequence. For a paper, test that result on independently observed native entry cohorts and compare it with a reviewed measure of where relevant doctoral programs were actually available. Person-level deduplication, a time-specific institution crosswalk and a defined geographical denominator would resolve the major inferential limitations. The public analysis can serve as a reproducible benchmark for those extensions.

## Reproducibility

The companion repository contains the pinned data and crosswalks, code-only notebooks, analytical tables and eleven figure pairs. The public research run and interpretation are complete. Public computation took about four minutes on one CPU thread with peak resident memory around 1.2 GiB. The empirical native extension is blocked at source intake. It runs separately on approved storage if the documented roster, scope, country dictionary and coverage are available.
