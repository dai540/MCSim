# Forecast Report: PROSERA: Seralutinib in Pulmonary Arterial Hypertension

Gossamer’s seralutinib in the Phase 3 PROSERA pulmonary arterial
hypertension trial.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                           |
|:--------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-goss)                                                                                            |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts13.pdf`                                                                                                          |
| Forecast title      | PROSERA: Seralutinib in Pulmonary Arterial Hypertension                                                                                                         |
| Trial               | Gossamer’s seralutinib in the Phase 3 PROSERA pulmonary arterial hypertension trial.                                                                            |
| Validation evidence | [official/public validation source](https://ir.gossamerbio.com/news-releases/news-release-details/gossamer-bio-announces-topline-results-phase-3-prosera-study) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                     | Published value |
|:------------------------------|:----------------|
| Walking Distance Class Effect | 11              |
| Biomarker Potency             | 26              |
| Biomarker–Walk Translation    | 1.00            |
| Trial Measurement Noise       | 74              |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent endpoint effect as a truncated-normal
trial-level quantity.

Model equations:

``` text
theta_i  ~ TruncNormal(10.230, 8.038; L, U)
z_i      = (theta_i - 0.000) / SE_eff
PoS_i    = 1[ 1 - Phi(z_i) < alpha ]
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

The null value is 0.000 and the published 95% interval is \[-5.460,
26.050\].

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**0.2 percentage points** (28.8% simulated versus 29.0% published).

Its simulated median for the primary metric is **10.15**, a -0.08 shift
relative to the published headline value of **10.23**.

That median sits **inside** the published 95% interval \[-5.46, 26.05\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                 |
|:----------------------------|:--------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 29.0%                                                                                                                                 |
| Reconstructed PoS           | 28.8%                                                                                                                                 |
| Published primary metric    | 10.23                                                                                                                                 |
| Reconstructed median metric | 10.15                                                                                                                                 |
| Reconstructed 95% interval  | -5.46 to 26.25                                                                                                                        |
| Actual trial state          | topline_available                                                                                                                     |
| Actual result summary       | PROSERA missed the prespecified alpha threshold. The placebo-adjusted 6MWD effect was +13.3 meters with p=0.0320 against alpha 0.025. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-goss_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-goss_files/figure-html/metric-comparison-1.png)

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

| Field                      | Value                                                                                                                                        |
|:---------------------------|:---------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                   |
| Trial state                | topline_available                                                                                                                            |
| Outcome                    | negative_primary_miss                                                                                                                        |
| Actual/public result date  | 2026-02-23                                                                                                                                   |
| Actual/public metric       | Placebo-adjusted 6MWD Hodges-Lehmann effect                                                                                                  |
| Metric directly comparable | Yes                                                                                                                                          |
| Source type                | official company press release                                                                                                               |
| Source date                | 2026-02-23                                                                                                                                   |
| Source URL                 | [primary source](https://ir.gossamerbio.com/news-releases/news-release-details/gossamer-bio-announces-topline-results-phase-3-prosera-study) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                                       |
|:----------------------------------------|:--------------------------------------------|
| Published PoS                           | 29.0%                                       |
| Reconstructed PoS                       | 28.8%                                       |
| Published forecast metric               | 6MWD Observed LSMD: 10.23                   |
| Reconstructed forecast metric           | 6MWD Observed LSMD: 10.15                   |
| Actual public metric label              | Placebo-adjusted 6MWD Hodges-Lehmann effect |
| Actual public metric value              | 13.30                                       |
| Directly comparable to emulator primary | Yes                                         |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**29.0%**, implying that failure or a non-readout was more likely than
success.

The latest public evidence in this article is dated **2026-02-23** and
classifies the trial outcome as **negative_primary_miss**.

This is the cleanest validation case in the set: the forecast expected a
low PoS and a modest treatment effect around 10 meters, and the actual
result was a near-threshold failure with a modest positive effect.

Primary validation source: [official company press
release](https://ir.gossamerbio.com/news-releases/news-release-details/gossamer-bio-announces-topline-results-phase-3-prosera-study).
