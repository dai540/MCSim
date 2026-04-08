# Forecast Report: APEX: TX45 in PH-HFpEF

Tectonic’s TX45 in the Phase 2 APEX PH-HFpEF program.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                                                                                          |
|:--------------------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-tecx)                                                                                                                                                           |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts11.pdf`                                                                                                                                                                         |
| Forecast title      | APEX: TX45 in PH-HFpEF                                                                                                                                                                                                         |
| Trial               | Tectonic’s TX45 in the Phase 2 APEX PH-HFpEF program.                                                                                                                                                                          |
| Validation evidence | [official/public validation source](https://www.globenewswire.com/news-release/2026/02/26/3246161/0/en/Tectonic-Therapeutic-Announces-Fourth-Quarter-and-Full-Year-2025-Financial-Results-and-Recent-Business-Highlights.html) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                 | Published value |
|:--------------------------|:----------------|
| PVR Treatment Effect      | 1.00            |
| PVR Measurement Noise     | 150             |
| Enrollment Scenario       | Base            |
| RXFP1 Congestion Severity | 50              |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent endpoint effect as a truncated-normal
trial-level quantity.

Model equations:

``` text
theta_i  ~ TruncNormal(-67.890, 34.327; L, U)
z_i      = (theta_i - 0.000) / SE_eff
PoS_i    = 1[ Phi(z_i) < alpha ]
alpha    = 0.025
info     = 1.00
```

Symbol guide:

| Symbol    | Meaning                                                                            |
|:----------|:-----------------------------------------------------------------------------------|
| `theta_i` | trial-level endpoint effect in Monte Carlo draw i                                  |
| `SE_eff`  | effective standard error after calibration to the published probability of success |
| `alpha`   | one-sided significance threshold used by the emulator                              |
| `info`    | information multiplier that scales the effective information level                 |

The null value is 0.000 and the published 95% interval is \[-135.400,
-0.840\].

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**1.3 percentage points** (57.7% simulated versus 56.4% published).

Its simulated median for the primary metric is **-67.66**, a +0.23 shift
relative to the published headline value of **-67.89**.

That median sits **inside** the published 95% interval \[-135.40,
-0.84\], which is what we want from a lightweight reconstruction rather
than a byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                    |
|:----------------------------|:-----------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 56.4%                                                                                                                                    |
| Reconstructed PoS           | 57.7%                                                                                                                                    |
| Published primary metric    | -67.89                                                                                                                                   |
| Reconstructed median metric | -67.66                                                                                                                                   |
| Reconstructed 95% interval  | -133.31 to -0.48                                                                                                                         |
| Actual trial state          | ongoing_readout_pending                                                                                                                  |
| Actual result summary       | Tectonic said the randomized placebo-controlled TX45 APEX Phase 2 trial remained ongoing and that topline results were expected in 2026. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-tecx_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-tecx_files/figure-html/metric-comparison-1.png)

``` r
component_plot <- MCSim:::plot_component_distribution(result)
if (!is.null(component_plot)) {
  print(component_plot)
} else {
  cat("No additional component-level plot is needed for this endpoint archetype.")
}
#> No additional component-level plot is needed for this endpoint archetype.
```

## Validation against the real-world trial

``` r
kable(trial_validation_table(validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field                      | Value                                                                                                                                                                                                       |
|:---------------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                                                                                  |
| Trial state                | ongoing_readout_pending                                                                                                                                                                                     |
| Outcome                    | pending                                                                                                                                                                                                     |
| Actual/public result date  | Not yet public                                                                                                                                                                                              |
| Actual/public metric       | No public metric captured                                                                                                                                                                                   |
| Metric directly comparable | No                                                                                                                                                                                                          |
| Source type                | official company update                                                                                                                                                                                     |
| Source date                | 2026-02-26                                                                                                                                                                                                  |
| Source URL                 | [primary source](https://www.globenewswire.com/news-release/2026/02/26/3246161/0/en/Tectonic-Therapeutic-Announces-Fourth-Quarter-and-Full-Year-2025-Financial-Results-and-Recent-Business-Highlights.html) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                                         |
|:----------------------------------------|:----------------------------------------------|
| Published PoS                           | 56.4%                                         |
| Reconstructed PoS                       | 57.7%                                         |
| Published forecast metric               | PVR Change (pooled active vs placebo): -67.89 |
| Reconstructed forecast metric           | PVR Change (pooled active vs placebo): -67.66 |
| Actual public metric label              | No public metric captured                     |
| Actual public metric value              | Not available                                 |
| Directly comparable to emulator primary | No                                            |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**56.4%**, implying that a favorable readout was more likely than not.

As of **2026-04-03**, the trial outcome is still **pending**.

No efficacy validation is available yet because no public topline
readout was found.

Primary validation source: [official company
update](https://www.globenewswire.com/news-release/2026/02/26/3246161/0/en/Tectonic-Therapeutic-Announces-Fourth-Quarter-and-Full-Year-2025-Financial-Results-and-Recent-Business-Highlights.html).
