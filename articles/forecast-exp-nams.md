# Forecast Report: PREVAIL: Obicetrapib in Atherosclerotic Cardiovascular Disease

NewAmsterdam’s obicetrapib in the PREVAIL cardiovascular outcomes trial.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                                   |
|:--------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-nams)                                                                                                    |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts15.pdf`                                                                                                                  |
| Forecast title      | PREVAIL: Obicetrapib in Atherosclerotic Cardiovascular Disease                                                                                                          |
| Trial               | NewAmsterdam’s obicetrapib in the PREVAIL cardiovascular outcomes trial.                                                                                                |
| Validation evidence | [official/public validation source](https://ir.newamsterdampharma.com/news-releases/news-release-details/newamsterdam-pharma-highlights-2025-achievements-and-outlines) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter              | Published value |
|:-----------------------|:----------------|
| Drug Effect Strength   | 1.00            |
| Significance Threshold | Base            |
| Analytical Approach    | Base            |
| Benefit Timing Pattern | Base            |
| Placebo Event Rate     | 3.30            |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent treatment effect as a log-normal
hazard-ratio process.

Model equations:

``` text
log(H_i) ~ Normal(log(0.900), 0.0481^2)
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

The published 95% interval \[0.820, 0.990\] is used to back out the
latent uncertainty scale.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**1.1 percentage points** (38.1% simulated versus 37.0% published).

Its simulated median for the primary metric is **0.90**, a -0.00 shift
relative to the published headline value of **0.90**.

That median sits **inside** the published 95% interval \[0.82, 0.99\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                                                                                         |
|:----------------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 37.0%                                                                                                                                                                                                         |
| Reconstructed PoS           | 38.1%                                                                                                                                                                                                         |
| Published primary metric    | 0.90                                                                                                                                                                                                          |
| Reconstructed median metric | 0.90                                                                                                                                                                                                          |
| Reconstructed 95% interval  | 0.82 to 0.99                                                                                                                                                                                                  |
| Actual trial state          | ongoing_blinded_event_rate_update                                                                                                                                                                             |
| Actual result summary       | NewAmsterdam said the blinded PREVAIL MACE event rate appeared in line with expectations and that cash runway extended through the anticipated PREVAIL readout; no public topline efficacy release was found. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-nams_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-nams_files/figure-html/metric-comparison-1.png)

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

| Field                      | Value                                                                                                                                                |
|:---------------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                           |
| Trial state                | ongoing_blinded_event_rate_update                                                                                                                    |
| Outcome                    | pending                                                                                                                                              |
| Actual/public result date  | Not yet public                                                                                                                                       |
| Actual/public metric       | No public metric captured                                                                                                                            |
| Metric directly comparable | No                                                                                                                                                   |
| Source type                | official company update                                                                                                                              |
| Source date                | 2026-01-29                                                                                                                                           |
| Source URL                 | [primary source](https://ir.newamsterdampharma.com/news-releases/news-release-details/newamsterdam-pharma-highlights-2025-achievements-and-outlines) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                             |
|:----------------------------------------|:----------------------------------|
| Published PoS                           | 37.0%                             |
| Reconstructed PoS                       | 38.1%                             |
| Published forecast metric               | True Hazard Ratio (4P-MACE): 0.90 |
| Reconstructed forecast metric           | True Hazard Ratio (4P-MACE): 0.90 |
| Actual public metric label              | No public metric captured         |
| Actual public metric value              | Not available                     |
| Directly comparable to emulator primary | No                                |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**37.0%**, implying that failure or a non-readout was more likely than
success.

As of **2026-04-03**, the trial outcome is still **pending**.

The outcome trial remains pending, so only blinded operational
validation is available rather than a true efficacy comparison.

Primary validation source: [official company
update](https://ir.newamsterdampharma.com/news-releases/news-release-details/newamsterdam-pharma-highlights-2025-achievements-and-outlines).
