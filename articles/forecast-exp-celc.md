# Forecast Report: VIKTORIA-1 (PIK3CA-Mutant Cohort): Gedatolisib in HR+/HER2- mBC

Celcuity’s VIKTORIA-1 PIK3CA-mutant cohort testing gedatolisib triplet
versus alpelisib control.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                         |
|:--------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-celc)                                                                                          |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts4.pdf`                                                                                                         |
| Forecast title      | VIKTORIA-1 (PIK3CA-Mutant Cohort): Gedatolisib in HR+/HER2- mBC                                                                                               |
| Trial               | Celcuity’s VIKTORIA-1 PIK3CA-mutant cohort testing gedatolisib triplet versus alpelisib control.                                                              |
| Validation evidence | [official/public validation source](https://ir.celcuity.com/news-releases/news-release-details/celcuity-inc-reports-third-quarter-2025-financial-results-and) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                       | Published value       |
|:--------------------------------|:----------------------|
| Treatment Effect (Hazard Ratio) | 0.73                  |
| Palbociclib’s Added Benefit     | Base                  |
| Control Arm PFS (months)        | 7.70                  |
| Analysis Timing                 | Expected (185 events) |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent treatment effect as a log-normal
hazard-ratio process.

Model equations:

``` text
log(H_i) ~ Normal(log(0.730), 0.2581^2)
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

The published 95% interval \[0.440, 1.210\] is used to back out the
latent uncertainty scale.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**2.4 percentage points** (49.8% simulated versus 52.2% published).

Its simulated median for the primary metric is **0.74**, a +0.01 shift
relative to the published headline value of **0.73**.

That median sits **inside** the published 95% interval \[0.44, 1.21\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                                                                                                          |
|:----------------------------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 52.2%                                                                                                                                                                                                                          |
| Reconstructed PoS           | 49.8%                                                                                                                                                                                                                          |
| Published primary metric    | 0.73                                                                                                                                                                                                                           |
| Reconstructed median metric | 0.74                                                                                                                                                                                                                           |
| Reconstructed 95% interval  | 0.45 to 1.20                                                                                                                                                                                                                   |
| Actual trial state          | mutant_cohort_pending                                                                                                                                                                                                          |
| Actual result summary       | Celcuity said the PIK3CA-mutant cohort was fully enrolled and expected topline data in late Q1 2026 or Q2 2026; no mutant-cohort topline release was found. A separate wild-type cohort had already reported positive results. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-celc_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-celc_files/figure-html/metric-comparison-1.png)

``` r
component_plot <- MCSim:::plot_component_distribution(result)
if (!is.null(component_plot)) {
  print(component_plot)
} else {
  cat("No additional component-level plot is needed for this endpoint archetype.")
}
```

![](forecast-exp-celc_files/figure-html/component-distribution-1.png)

## Validation against the real-world trial

``` r
kable(trial_validation_table(validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field                      | Value                                                                                                                                      |
|:---------------------------|:-------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                 |
| Trial state                | mutant_cohort_pending                                                                                                                      |
| Outcome                    | pending                                                                                                                                    |
| Actual/public result date  | Not yet public                                                                                                                             |
| Actual/public metric       | No public metric captured                                                                                                                  |
| Metric directly comparable | No                                                                                                                                         |
| Source type                | official company update                                                                                                                    |
| Source date                | 2025-11-12                                                                                                                                 |
| Source URL                 | [primary source](https://ir.celcuity.com/news-releases/news-release-details/celcuity-inc-reports-third-quarter-2025-financial-results-and) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                     |
|:----------------------------------------|:--------------------------|
| Published PoS                           | 52.2%                     |
| Reconstructed PoS                       | 49.8%                     |
| Published forecast metric               | PFS HR (D vs E): 0.73     |
| Reconstructed forecast metric           | PFS HR (D vs E): 0.74     |
| Actual public metric label              | No public metric captured |
| Actual public metric value              | Not available             |
| Directly comparable to emulator primary | No                        |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**52.2%**, implying that a favorable readout was more likely than not.

As of **2026-04-03**, the trial outcome is still **pending**.

The exact cohort forecasted by Warpspeed remains pending, so only
indirect context from the positive wild-type cohort is available.

Primary validation source: [official company
update](https://ir.celcuity.com/news-releases/news-release-details/celcuity-inc-reports-third-quarter-2025-financial-results-and).
