# Forecast Report: OCEAN(a)-PreEvent: Olpasiran in Primary Prevention of Cardiovascular Disease

Amgen’s olpasiran in the OCEAN(a)-PreEvent Phase 3 primary-prevention
cardiovascular outcomes trial.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                         |
|:--------------------|:----------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-amgn)                                                                          |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts.pdf`                                                                                          |
| Forecast title      | OCEAN(a)-PreEvent: Olpasiran in Primary Prevention of Cardiovascular Disease                                                                  |
| Trial               | Amgen’s olpasiran in the OCEAN(a)-PreEvent Phase 3 primary-prevention cardiovascular outcomes trial.                                          |
| Validation evidence | [official/public validation source](https://www.amgen.com/newsroom/press-releases/2025/11/amgen-reports-third-quarter-2025-financial-results) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter          | Published value |
|:-------------------|:----------------|
| Treatment Benefit  | 28              |
| Placebo Event Rate | 1.45            |
| Signal Attenuation | Base            |
| Trial Size         | 11000           |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent treatment effect as a log-normal
hazard-ratio process.

Model equations:

``` text
log(H_i) ~ Normal(log(0.800), 0.1286^2)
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

The published 95% interval \[0.610, 1.010\] is used to back out the
latent uncertainty scale.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**1.2 percentage points** (72.8% simulated versus 71.6% published).

Its simulated median for the primary metric is **0.80**, a -0.00 shift
relative to the published headline value of **0.80**.

That median sits **inside** the published 95% interval \[0.61, 1.01\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                  |
|:----------------------------|:---------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 71.6%                                                                                                                                  |
| Reconstructed PoS           | 72.8%                                                                                                                                  |
| Published primary metric    | 0.80                                                                                                                                   |
| Reconstructed median metric | 0.80                                                                                                                                   |
| Reconstructed 95% interval  | 0.62 to 1.03                                                                                                                           |
| Actual trial state          | enrolling                                                                                                                              |
| Actual result summary       | Amgen said the Phase 3 OCEAN(a)-PreEvent study had been initiated and was enrolling patients; no topline efficacy readout was located. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-amgn_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-amgn_files/figure-html/metric-comparison-1.png)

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

| Field                      | Value                                                                                                                      |
|:---------------------------|:---------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                 |
| Trial state                | enrolling                                                                                                                  |
| Outcome                    | pending                                                                                                                    |
| Actual/public result date  | Not yet public                                                                                                             |
| Actual/public metric       | No public metric captured                                                                                                  |
| Metric directly comparable | No                                                                                                                         |
| Source type                | official company update and trial registry                                                                                 |
| Source date                | 2025-11-05                                                                                                                 |
| Source URL                 | [primary source](https://www.amgen.com/newsroom/press-releases/2025/11/amgen-reports-third-quarter-2025-financial-results) |
| Secondary source           | [secondary source](https://clinicaltrials.gov/study/NCT07136012)                                                           |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                     |
|:----------------------------------------|:--------------------------|
| Published PoS                           | 71.6%                     |
| Reconstructed PoS                       | 72.8%                     |
| Published forecast metric               | Primary Endpoint HR: 0.80 |
| Reconstructed forecast metric           | Primary Endpoint HR: 0.80 |
| Actual public metric label              | No public metric captured |
| Actual public metric value              | Not available             |
| Directly comparable to emulator primary | No                        |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**71.6%**, implying that a favorable readout was more likely than not.

As of **2026-04-03**, the trial outcome is still **pending**.

No direct efficacy validation is possible yet because the trial is still
enrolling.

Primary validation source: [official company update and trial
registry](https://www.amgen.com/newsroom/press-releases/2025/11/amgen-reports-third-quarter-2025-financial-results).
Secondary source:
[2026-02-05](https://clinicaltrials.gov/study/NCT07136012).
