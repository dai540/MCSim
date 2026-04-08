# Forecast Report: HORIZON: Pelacarsen in Cardiovascular Disease with Elevated Lp(a)

Novartis/Ionis pelacarsen in the HORIZON cardiovascular outcomes trial.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                       |
|:--------------------|:------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-nvs)                                         |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts5.pdf`                                                       |
| Forecast title      | HORIZON: Pelacarsen in Cardiovascular Disease with Elevated Lp(a)                                           |
| Trial               | Novartis/Ionis pelacarsen in the HORIZON cardiovascular outcomes trial.                                     |
| Validation evidence | [official/public validation source](https://ir.ionis.com/static-files/66c5e90a-3651-480d-a596-1cf0d1a52991) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                 | Published value |
|:--------------------------|:----------------|
| Genetic Evidence Strength | Base            |
| Lp(a) Reduction           | 87              |
| Trial Capture Factor      | 22              |
| Operational Headwinds     | Base            |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent treatment effect as a log-normal
hazard-ratio process.

Model equations:

``` text
log(H_i) ~ Normal(log(0.890), 0.0751^2)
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

The published 95% interval \[0.760, 1.020\] is used to back out the
latent uncertainty scale.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**0.1 percentage points** (46.9% simulated versus 47.0% published).

Its simulated median for the primary metric is **0.89**, a -0.00 shift
relative to the published headline value of **0.89**.

That median sits **inside** the published 95% interval \[0.76, 1.02\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                                                                  |
|:----------------------------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 47.0%                                                                                                                                                                                  |
| Reconstructed PoS           | 46.9%                                                                                                                                                                                  |
| Published primary metric    | 0.89                                                                                                                                                                                   |
| Reconstructed median metric | 0.89                                                                                                                                                                                   |
| Reconstructed 95% interval  | 0.77 to 1.03                                                                                                                                                                           |
| Actual trial state          | event_driven_pending                                                                                                                                                                   |
| Actual result summary       | Ionis said Novartis had updated pelacarsen Phase 3 timing to the first half of 2026 based on blinded event accrual; no public HORIZON topline release was found through April 3, 2026. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-nvs_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-nvs_files/figure-html/metric-comparison-1.png)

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

| Field                      | Value                                                                                    |
|:---------------------------|:-----------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                               |
| Trial state                | event_driven_pending                                                                     |
| Outcome                    | pending                                                                                  |
| Actual/public result date  | Not yet public                                                                           |
| Actual/public metric       | No public metric captured                                                                |
| Metric directly comparable | No                                                                                       |
| Source type                | official partner statement                                                               |
| Source date                | 2025-01-31                                                                               |
| Source URL                 | [primary source](https://ir.ionis.com/static-files/66c5e90a-3651-480d-a596-1cf0d1a52991) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                             |
|:----------------------------------------|:----------------------------------|
| Published PoS                           | 47.0%                             |
| Reconstructed PoS                       | 46.9%                             |
| Published forecast metric               | HR Expanded MACE (Full Pop): 0.89 |
| Reconstructed forecast metric           | HR Expanded MACE (Full Pop): 0.89 |
| Actual public metric label              | No public metric captured         |
| Actual public metric value              | Not available                     |
| Directly comparable to emulator primary | No                                |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**47.0%**, implying that failure or a non-readout was more likely than
success.

As of **2026-04-03**, the trial outcome is still **pending**.

The trial is still awaiting public outcomes, so the forecast can only be
benchmarked against timing guidance.

Primary validation source: [official partner
statement](https://ir.ionis.com/static-files/66c5e90a-3651-480d-a596-1cf0d1a52991).
