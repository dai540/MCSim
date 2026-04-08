# Forecast Report: X-TOLE2: Azetukalner in Focal Epilepsy

Xenon’s X-TOLE2 Phase 3 focal epilepsy trial of azetukalner.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                                 |
|:--------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-xene)                                                                                                  |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts10.pdf`                                                                                                                |
| Forecast title      | X-TOLE2: Azetukalner in Focal Epilepsy                                                                                                                                |
| Trial               | Xenon’s X-TOLE2 Phase 3 focal epilepsy trial of azetukalner.                                                                                                          |
| Validation evidence | [official/public validation source](https://investor.xenon-pharma.com/news-releases/news-release-details/xenon-announces-positive-topline-data-phase-3-x-tole2-study) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                    | Published value |
|:-----------------------------|:----------------|
| Treatment Effect Strength    | 1.00            |
| Trial-to-Trial Variability   | 6               |
| Patient Response Variability | 0.55            |
| Placebo Seizure Reduction    | 19              |
| Dropout Counting Rule        | Base            |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent endpoint effect as a truncated-normal
trial-level quantity.

Model equations:

``` text
theta_i  ~ TruncNormal(-19.680, 7.883; L, U)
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

The null value is 0.000 and the published 95% interval is \[-35.190,
-4.290\].

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**0.5 percentage points** (86.4% simulated versus 85.9% published).

Its simulated median for the primary metric is **-19.80**, a -0.12 shift
relative to the published headline value of **-19.68**.

That median sits **inside** the published 95% interval \[-35.19,
-4.29\], which is what we want from a lightweight reconstruction rather
than a byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                          |
|:----------------------------|:-------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 85.9%                                                                                                                          |
| Reconstructed PoS           | 86.4%                                                                                                                          |
| Published primary metric    | -19.68                                                                                                                         |
| Reconstructed median metric | -19.80                                                                                                                         |
| Reconstructed 95% interval  | -35.23 to -4.32                                                                                                                |
| Actual trial state          | topline_available                                                                                                              |
| Actual result summary       | X-TOLE2 met the primary endpoint in both dose groups. MPC was -53.2% for 25 mg and -34.5% for 15 mg versus -10.4% for placebo. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-xene_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-xene_files/figure-html/metric-comparison-1.png)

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

| Field                      | Value                                                                                                                                              |
|:---------------------------|:---------------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                         |
| Trial state                | topline_available                                                                                                                                  |
| Outcome                    | positive                                                                                                                                           |
| Actual/public result date  | 2026-03-09                                                                                                                                         |
| Actual/public metric       | Median percent change in monthly focal onset seizure frequency                                                                                     |
| Metric directly comparable | No                                                                                                                                                 |
| Source type                | official company press release                                                                                                                     |
| Source date                | 2026-03-09                                                                                                                                         |
| Source URL                 | [primary source](https://investor.xenon-pharma.com/news-releases/news-release-details/xenon-announces-positive-topline-data-phase-3-x-tole2-study) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                                                          |
|:----------------------------------------|:---------------------------------------------------------------|
| Published PoS                           | 85.9%                                                          |
| Reconstructed PoS                       | 86.4%                                                          |
| Published forecast metric               | HL Treatment Difference (15 mg vs Placebo): -19.68             |
| Reconstructed forecast metric           | HL Treatment Difference (15 mg vs Placebo): -19.80             |
| Actual public metric label              | Median percent change in monthly focal onset seizure frequency |
| Actual public metric value              | -53.2%                                                         |
| Directly comparable to emulator primary | No                                                             |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**85.9%**, implying that a favorable readout was more likely than not.

The latest public evidence in this article is dated **2026-03-09** and
classifies the trial outcome as **positive**.

The forecast called for a high probability of success and that was
directionally correct. The actual efficacy was stronger than the
emulator’s central treatment-difference framing.

Primary validation source: [official company press
release](https://investor.xenon-pharma.com/news-releases/news-release-details/xenon-announces-positive-topline-data-phase-3-x-tole2-study).
