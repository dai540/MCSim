# Forecast Report: RASolute 302: Daraxonrasib in Second-Line Metastatic PDAC

Revolution Medicines’ daraxonrasib versus investigator’s-choice
chemotherapy in second-line metastatic PDAC.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                         |
|:--------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-rvmd)                                                                                          |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts2.pdf`                                                                                                         |
| Forecast title      | RASolute 302: Daraxonrasib in Second-Line Metastatic PDAC                                                                                                     |
| Trial               | Revolution Medicines’ daraxonrasib versus investigator’s-choice chemotherapy in second-line metastatic PDAC.                                                  |
| Validation evidence | [official/public validation source](https://ir.revmed.com/news-releases/news-release-details/revolution-medicines-reports-fourth-quarter-and-full-year-2025/) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                       | Published value     |
|:--------------------------------|:--------------------|
| Treatment Efficacy              | 0.64                |
| PFS→OS Benefit Dilution         | 0.04                |
| Confidence in Efficacy Estimate | Base                |
| Alpha Allocation Strategy       | OS-Heavy Co-Primary |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent treatment effect as a log-normal
hazard-ratio process.

Model equations:

``` text
log(H_i) ~ Normal(log(0.660), 0.2502^2)
z_i      = (log(H_i) - log(1.00)) / SE_eff
PoS_i    = 1[ Phi(z_i) < alpha ]
alpha    = 0.025
info     = 1.00
```

Symbol guide:

| Symbol   | Meaning                                                                                |
|:---------|:---------------------------------------------------------------------------------------|
| `H_i`    | trial-level hazard ratio in Monte Carlo draw i                                         |
| `SE_eff` | effective standard error after calibration to the published probability of success     |
| `alpha`  | one-sided significance threshold used by the emulator                                  |
| `info`   | information multiplier that scales the effective sample-size / event-information level |

The published 95% interval \[0.390, 1.040\] is used to back out the
latent uncertainty scale.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**0.4 percentage points** (61.6% simulated versus 62.0% published).

Its simulated median for the primary metric is **0.66**, a -0.00 shift
relative to the published headline value of **0.66**.

That median sits **inside** the published 95% interval \[0.39, 1.04\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                      |
|:----------------------------|:-------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 62.0%                                                                                                                                      |
| Reconstructed PoS           | 61.6%                                                                                                                                      |
| Published primary metric    | 0.66                                                                                                                                       |
| Reconstructed median metric | 0.66                                                                                                                                       |
| Reconstructed 95% interval  | 0.40 to 1.09                                                                                                                               |
| Actual trial state          | ongoing_readout_pending                                                                                                                    |
| Actual result summary       | Revolution Medicines said RASolute 302 remained on track for readout in the first half of 2026, but no public topline dataset was located. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-rvmd_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-rvmd_files/figure-html/metric-comparison-1.png)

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

| Field                      | Value                                                                                                                                      |
|:---------------------------|:-------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                 |
| Trial state                | ongoing_readout_pending                                                                                                                    |
| Outcome                    | pending                                                                                                                                    |
| Actual/public result date  | Not yet public                                                                                                                             |
| Actual/public metric       | No public metric captured                                                                                                                  |
| Metric directly comparable | No                                                                                                                                         |
| Source type                | official company update                                                                                                                    |
| Source date                | 2026-02-25                                                                                                                                 |
| Source URL                 | [primary source](https://ir.revmed.com/news-releases/news-release-details/revolution-medicines-reports-fourth-quarter-and-full-year-2025/) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                     |
|:----------------------------------------|:--------------------------|
| Published PoS                           | 62.0%                     |
| Reconstructed PoS                       | 61.6%                     |
| Published forecast metric               | PFS HR (G12): 0.66        |
| Reconstructed forecast metric           | PFS HR (G12): 0.66        |
| Actual public metric label              | No public metric captured |
| Actual public metric value              | Not available             |
| Directly comparable to emulator primary | No                        |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**62.0%**, implying that a favorable readout was more likely than not.

As of **2026-04-03**, the trial outcome is still **pending**.

The forecast remains unvalidated against efficacy data as of April 3,
2026.

Primary validation source: [official company
update](https://ir.revmed.com/news-releases/news-release-details/revolution-medicines-reports-fourth-quarter-and-full-year-2025/).
