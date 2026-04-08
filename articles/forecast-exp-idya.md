# Forecast Report: DAR-UM-2: Darovasertib + Crizotinib in Metastatic Uveal Melanoma

IDEAYA’s darovasertib plus crizotinib in metastatic uveal melanoma.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                                                                            |
|:--------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-idya)                                                                                                                                             |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts14.pdf`                                                                                                                                                           |
| Forecast title      | DAR-UM-2: Darovasertib + Crizotinib in Metastatic Uveal Melanoma                                                                                                                                                 |
| Trial               | IDEAYA’s darovasertib plus crizotinib in metastatic uveal melanoma.                                                                                                                                              |
| Validation evidence | [official/public validation source](https://ir.ideayabio.com/2026-03-22-IDEAYA-Biosciences-Upcoming-Investor-Relations-Events-and-Updated-Darovasertib-Topline-Results-Guidance-from-Phase-2-3-OptimUM-02-Trial) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                             | Published value |
|:--------------------------------------|:----------------|
| Treatment Effect Strength             | 1.00            |
| Post-Progression Survival Advantage   | 1.00            |
| Control Arm Strength                  | Base            |
| Post-Progression Survival (Both Arms) | 1.00            |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent treatment effect as a log-normal
hazard-ratio process.

Model equations:

``` text
log(H_i) ~ Normal(log(0.430), 0.1893^2)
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

The published 95% interval \[0.300, 0.630\] is used to back out the
latent uncertainty scale.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**0.3 percentage points** (95.3% simulated versus 95.6% published).

Its simulated median for the primary metric is **0.43**, a -0.00 shift
relative to the published headline value of **0.43**.

That median sits **inside** the published 95% interval \[0.30, 0.63\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                           |
|:----------------------------|:------------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 95.6%                                                                                                                                           |
| Reconstructed PoS           | 95.3%                                                                                                                                           |
| Published primary metric    | 0.43                                                                                                                                            |
| Reconstructed median metric | 0.43                                                                                                                                            |
| Reconstructed 95% interval  | 0.30 to 0.63                                                                                                                                    |
| Actual trial state          | readout_delayed                                                                                                                                 |
| Actual result summary       | IDEAYA pushed OptimUM-02 timing, saying database lock was projected in the first half of April 2026 with topline analysis to follow thereafter. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-idya_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-idya_files/figure-html/metric-comparison-1.png)

``` r
component_plot <- MCSim:::plot_component_distribution(result)
if (!is.null(component_plot)) {
  print(component_plot)
} else {
  cat("No additional component-level plot is needed for this endpoint archetype.")
}
```

![](forecast-exp-idya_files/figure-html/component-distribution-1.png)

## Validation against the real-world trial

``` r
kable(trial_validation_table(validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field                      | Value                                                                                                                                                                                         |
|:---------------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                                                                    |
| Trial state                | readout_delayed                                                                                                                                                                               |
| Outcome                    | pending                                                                                                                                                                                       |
| Actual/public result date  | Not yet public                                                                                                                                                                                |
| Actual/public metric       | No public metric captured                                                                                                                                                                     |
| Metric directly comparable | No                                                                                                                                                                                            |
| Source type                | official company timing update                                                                                                                                                                |
| Source date                | 2026-03-22                                                                                                                                                                                    |
| Source URL                 | [primary source](https://ir.ideayabio.com/2026-03-22-IDEAYA-Biosciences-Upcoming-Investor-Relations-Events-and-Updated-Darovasertib-Topline-Results-Guidance-from-Phase-2-3-OptimUM-02-Trial) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                     |
|:----------------------------------------|:--------------------------|
| Published PoS                           | 95.6%                     |
| Reconstructed PoS                       | 95.3%                     |
| Published forecast metric               | PFS Hazard Ratio: 0.43    |
| Reconstructed forecast metric           | PFS Hazard Ratio: 0.43    |
| Actual public metric label              | No public metric captured |
| Actual public metric value              | Not available             |
| Directly comparable to emulator primary | No                        |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**95.6%**, implying that a favorable readout was more likely than not.

As of **2026-04-03**, the trial outcome is still **pending**.

The trial had not publicly read out by April 3, 2026, so the forecast
cannot yet be scored on efficacy. The timing itself slipped beyond the
forecast’s implied late-March expectation.

Primary validation source: [official company timing
update](https://ir.ideayabio.com/2026-03-22-IDEAYA-Biosciences-Upcoming-Investor-Relations-Events-and-Updated-Darovasertib-Topline-Results-Guidance-from-Phase-2-3-OptimUM-02-Trial).
