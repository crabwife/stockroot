# Mathematical notes

## Probabilities and concentration

A row $p_f=n_f^{-1}(n_{f1},\ldots,n_{fJ})$ is an origin distribution among the recorded memberships of field $f$. Draw independently from fields $f,g$. The match probability $O_{fg}=\sum_j p_{fj}p_{gj}$ is a dot product and $O=PP^\top=\sum_j P_{\cdot j}P_{\cdot j}^\top$ is symmetric positive semidefinite. The diagonal is the Simpson concentration $H_f$. Its reciprocal is the order-two Hill diversity. The order-one Hill diversity is $\exp[-\sum_j p_{fj}\log p_{fj}]$. The observed number of origins counts any occupied source regardless of its mass. [Simpson 1949](https://doi.org/10.1038/163688a0) · [Jost 2006](https://doi.org/10.1111/j.2006.0030-1299.14714.x)

Drawing two distinct field memberships instead yields $(n_f H_f-1)/(n_f-1)$. The difference is $(1-H_f)/(n_f-1)$. This is an exact finite-roster comparison and is an unbiased estimate of $\sum_j p_{fj}^2$ under conditionally independent multinomial sampling. Repeated individuals across distinct fields remain a different measurement issue. The cross-field normalized quantity $C_{fg}=O_{fg}/\sqrt{H_fH_g}$ compares profile direction. For a pair, $H_f+H_g-2O_{fg}$ is squared Euclidean distance. A high cosine between diffuse profiles can accompany a low absolute match probability.

Let $w_f$ be the marginal probability of selecting a field. The pooled origin share is $q=w^\top P$. Then $q q^\top=w^\top O w$ and decomposes into $\sum_f w_f^2H_f+2\sum_{f<g} w_fw_gO_{fg}$. Let $V_{df}$ be the joint probability of selecting domain tag $d$ and field $f$. The three matrices of pair-selection probabilities are

$$
W_0=\operatorname{diag}(w^2),\quad
W_1=V^\top V-\operatorname{diag}(\operatorname{diag}(V^\top V)),\quad
W_2=ww^\top-W_0-W_1.
$$

Their entries sum to one over the three categories and all ordered pairs. Contraction with $O$ gives matching mass within a field, between fields with the same domain, and between domains. Dividing by the respective component’s total pair mass gives a conditional match probability. Contraction with the rank-one matrix $p_{\cdot j}p_{\cdot j}^\top$ allocates every component to its source.

For equal-field and membership weights, the conditional tag distribution is uniform over the labels of each field. For equal-domain weights, draw a tag uniformly then draw among its fields in proportion to their fractional label share. The direct public domain counts come from the source release at that scope. They need their own probability denominators.

## Conditional references

### Source labels

For a label group $G$ of size $m$, independently permute the entries of each participating field across the labels in $G$. Place zeros in the permutation pool. Denote row masses $h_f=\sum_{j\in G}p_{fj}$ and centered squared norms $a_f=\sum_{j\in G}(p_{fj}-h_f/m)^2$. For $f\ne g$,

$$
\mathbb E\,O_{fg}^{(G)}=\frac{h_fh_g}{m},\qquad
\operatorname{Var}(O_{fg}^{(G)})=\frac{a_fa_g}{m-1}\quad(m>1).
$$

The variance follows by marginal label symmetry, variance $a_g/m$ in any coordinate, and covariance $-a_g/[m(m-1)]$ since the centered entries sum to zero. A size-one group contributes a fixed term. Independent groups add means and variances. Any two distinct pairs have zero covariance under this reference, because the conditional expected overlap given the one shared row is fixed. Higher-order dependence remains, so system and joint tests use entire matrices. The diagonal and every field’s origin-count multiset are fixed. With one group covering all $J$ origins, the off-diagonal expectation is $1/J$. The within-prominence reference uses prereused bins from the pilot, derived from fixed observed origin totals and treated as exposure scenarios. Origin identities in the actual university system are not exchangeable outside this conditional thought experiment.

### Counts with fixed margins

For block $b$ (national, employer, employer by source region, employer by source tier or employer by field domain) fix field counts $r$ and doctoral-origin counts $c$ with $N=\sum_f r_f=\sum_j c_j$. Distribute the multiset of source labels uniformly over labeled field slots. This induces the multivariate hypergeometric law for the whole table with probability proportional to $\prod_{fj}1/n_{fj}!$ on feasible tables. Every draw is independent across blocks and draws. The observed zero cells inside a block are eligible if both margins are positive.

For a single source $j$, put $a=r/N$ and $M_j=(N c_j-c_j^2)/(N-1)$ if $N>1$. Then

$$
\mu_{\cdot j}=a\,c_j,\quad
\operatorname{Cov}(n_{\cdot j})=M_j(\operatorname{diag}(a)-aa^\top).
$$

To see the covariance, use indicators for labeled slots that received origin $j$. A slot has success probability $c_j/N$. Any two distinct slots have covariance $-(c_j/N)(1-c_j/N)/(N-1)$. The trace-factor sum over origins is $(N^2-\sum_j c_j^2)/(N-1)$. Degenerate blocks have zero variance.

Sum block means and covariance before normalizing by fixed field totals and the outer product of these totals. With $\bar P=\mathbb E P$ and $V$ the normalized sum of the variance terms above, $\mathbb E O=\bar P\bar P^\top+V$. Source-specific terms use the same factor for the corresponding $j$ and sum to the exact total. Under membership weights $q$ is fixed across every draw, making aggregate concentration, and exposure to any fixed future shock vector, invariant. Within-field and across-field contributions can move in opposite directions at fixed sum.

Null-exact expectation uses finite-slot moments. Reference intervals and nonlinear ratios use simulated full tables. Reported pairwise adjusted values compare each absolute studentized residual to the simulated maximum over all off-diagonal pairs. The fixed-margin scale includes the empirical table and all draws symmetrically. Domain-block analyses use their own maximum reference. These values describe departure from a joint conditional reference. Strong error control for a partially true family of pairwise alternatives would require extra assumptions and is outside their interpretation. [Patefield 1981](https://doi.org/10.2307/2346669)

## Residual geometry and replication

Let $D=P-\bar P$. The signed Gram residual is

$$
O-\mathbb E O=\bar P D^\top+D\bar P^\top+DD^\top-V.
$$

The residual may have negative eigenvalues. A second geometrical output, $DD^\top$, is positive semidefinite and has centered origin profiles for coordinates. Report trace shares of the raw Gram and compare signed spectral radii to joint references. The trace includes within-field concentrations.

For a complete off-diagonal matrix $R$ on $F>2$ fields, the least-squares projection on $b_f+b_g$ is $b_f=(s_f-B)/(F-2)$, where $s_f=\sum_{g\ne f}R_{fg}$ and $B=\sum_f s_f/[2(F-1)]$. Removing that projection leaves zero off-diagonal row sums. It asks whether pair-specific structure replicates across employer splits beyond each field’s average residual. All splits use the same historical period. A Pearson or Spearman correlation across dependent field pairs describes reproducibility. Employer resampling bounds address employer-composition variation and keep sites' internal edges together.

The coincident employer-origin-cell bound for two fields is $\sum_{uj}\min(n_{fuj},n_{guj})/\min(n_f,n_g)$. It is an upper bound on possible duplicated memberships of the same person at the same employer when the same origin ID is present. It cannot detect a person at multiple employers or an origin ID discrepancy. It is an exclusion sensitivity, not a person-level deduplication procedure.

## Shock covariance and simultaneous exposure

Let $Z_j$ indicate a hypothetical disruption, with mean $r_j$ and covariance $\Sigma_Z$. For $L=PZ$,

$$
\mathbb E L=P r,\qquad \operatorname{Cov}(L)=P\Sigma_ZP^\top .
$$

For independent common-rate Bernoulli draws, the covariance is $r(1-r)O$. Under a uniformly chosen fixed-size $k$ subset of $J$ origins, put $r=k/J$. For normalized rows the covariance is

$$
\frac{r(1-r)}{J-1}\left(JO-\boldsymbol{1}\boldsymbol{1}^{\top}\right).
$$

Negative source covariances under a fixed budget allow negative pair contributions for sufficiently disjoint rows. For independent heterogeneous rates, replace $O$ by the Gram weighted by $r_j(1-r_j)$. For the correlated scenario, a geographic or system group independently draws which mechanism to use. With probability $\rho$ all members share a common Bernoulli outcome, otherwise the sources draw independent outcomes with the same $r$. If $G$ sums source mass by group, covariance is $r(1-r)((1-\rho)PP^\top+\rho GG^\top)$. Unmatched origins have individual groups. The same formulas apply to domain rows or the aggregate row.

Modeled exceedances use paired shocks across observed and reference placement networks. This reduces Monte Carlo variation in differences. Every fixed-margin realization has the same aggregate observed share at each shock vector under membership weighting, so joint threshold differences isolate changes in where that fixed total lands. A fixed aggregate can coexist with altered pairwise variance and all-domain versus majority-domain exceedance rates. Omission subtracts $p_{\cdot j}p_{\cdot j}^\top$ from the original Gram. Recomputing distributions conditional on other origins additionally divides entry $fg$ by $(1-p_{fj})(1-p_{gj})$. Only the first represents lost match mass in the original system.
