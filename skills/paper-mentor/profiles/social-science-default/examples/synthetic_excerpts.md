# Synthetic Excerpts — Empirical Social Science

These are convention-illustrating examples, not from real papers. Use them to recognize good empirical writing.

## Pattern: Hypothesis statement (Introduction)

```
Building on the social capital framework, we test two hypotheses:

H1: Higher community-level social capital is associated with greater
    individual civic engagement, controlling for income and education.

H2: This relationship is stronger in communities with weak formal
    institutions, suggesting that social capital substitutes for
    institutional trust.
```

Note: numbered, declarative, named-construct, with control variables specified.

## Pattern: Methods (sample paragraph)

```
We use panel data from the General Social Survey (GSS) waves 1972
through 2018 (N = 64,234 individual respondents, with 4,127 census
tracts identified). The GSS uses a multistage probability sample of
non-institutionalized adults in the United States, with face-to-face
interviews. The University of Chicago IRB approved this use of public
data (Protocol #2019-AB-1234).

We measure community social capital using Putnam's (2000) county-level
index, which combines (1) density of nonprofit organizations,
(2) voting turnout in off-cycle elections, and (3) volunteering hours
reported in the Bureau of Labor Statistics ATUS. Cronbach's α for the
three-item scale is .81 in our sample.
```

Note: sample size, sampling procedure, IRB statement, measurement detail with α.

## Pattern: Results (claim-evidence-stats)

```
We find strong support for H1. Higher county-level social capital was
positively associated with civic engagement, β = .27, p < .001,
95% CI [.19, .35] (Table 2, Model 3). Substantively, a one-standard-
deviation increase in social capital corresponded to a 12.4% increase
in reported civic engagement (d = .31). This effect was robust to
the inclusion of state fixed effects (β = .24, Model 4) and to
alternative measures of social capital (Online Appendix Table A2).

H2 was partially supported. The interaction between social capital and
weak institutions yielded β = .15, p < .01, 95% CI [.04, .26].
Among respondents in counties with below-median institutional trust
(n = 28,712), the social capital coefficient rose to β = .42, p < .001,
compared with β = .19, p < .01, in high-trust counties (n = 35,522).
```

Note: hypothesis tied back, CIs, robustness check mentioned, subgroup N reported.

## Pattern: Discussion theoretical anchor

```
These findings extend Putnam's (2000) social capital framework by
demonstrating that social capital effects on civic engagement are not
uniform — they are conditional on the institutional environment. This
nuance is consistent with Coleman's (1988) earlier emphasis on network
closure: where formal institutions fail to provide trust, dense informal
networks may step in. Our results suggest that policy interventions
targeting social capital should account for this heterogeneity, with
particular attention to communities where institutional trust is low.
```

Note: 2 named theorists, specific concepts (social capital framework, network closure), refinement of theory not just confirmation.

## Pattern: Limitations paragraph

```
Several limitations of this study should be noted. First, our sample
is limited to U.S. respondents, which may limit generalizability to
contexts with different institutional histories; replication in
European panel data (e.g., the European Social Survey) would help
establish whether these findings travel. Second, our county-level
social capital measure relies on aggregated proxies (organizations,
voting, volunteering); subjective trust measures could yield different
patterns. Third, while our DID design addresses many threats to causal
inference, we cannot rule out time-varying confounders such as
local economic shocks; future work should explore exogenous shocks
to social capital (e.g., disaster-induced community formation) for
sharper identification.
```

Note: 3 categories addressed (sampling, measurement, inference), each with specific future work suggestion.

## Pattern: Anti-AI rewrite example

❌ AI-flavored:
> Our research delves into the multifaceted relationship between social capital and civic engagement, leveraging a comprehensive dataset to underscore the pivotal role of community trust. The findings showcase a robust positive association.

✅ Field-tuned rewrite:
> We examine whether community social capital predicts civic engagement, using GSS panel data and a difference-in-differences design. Higher social capital was associated with greater civic engagement (β = .27, p < .001, 95% CI [.19, .35]), with stronger effects among lower-income respondents (interaction β = .15, p < .01).

Six AI-flavor words replaced with specific evidence.
