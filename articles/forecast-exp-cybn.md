# Forecast Report: CYB004-002: CYB004 in Generalized Anxiety Disorder

Cybin’s CYB004-002 trial in generalized anxiety disorder.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                                                                |
|:--------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-cybn)                                                                                                                                 |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts12.pdf`                                                                                                                                               |
| Forecast title      | CYB004-002: CYB004 in Generalized Anxiety Disorder                                                                                                                                                   |
| Trial               | Cybin’s CYB004-002 trial in generalized anxiety disorder.                                                                                                                                            |
| Validation evidence | [official/public validation source](https://ir.helus.com/investors/news/news-details/2026/HELUS-Pharma-Propels-Therapeutic-Innovation-in-Mental-Health-and-Commences-Trading-on-Nasdaq/default.aspx) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                 | Published value |
|:--------------------------|:----------------|
| True Drug Effect          | 3.50            |
| Expectancy Bias           | 0.90            |
| Response Variability      | 6.50            |
| Low-Dose Control Activity | Base            |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent endpoint effect as a truncated-normal
trial-level quantity.

Model equations:

``` text
theta_i  ~ TruncNormal(4.030, 3.020; L, U)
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

The null value is 0.000 and the published 95% interval is \[-1.680,
10.160\].

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**1.6 percentage points** (39.6% simulated versus 38.0% published).

Its simulated median for the primary metric is **4.02**, a -0.01 shift
relative to the published headline value of **4.03**.

That median sits **inside** the published 95% interval \[-1.68, 10.16\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                                                        |
|:----------------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 38.0%                                                                                                                                                                        |
| Reconstructed PoS           | 39.6%                                                                                                                                                                        |
| Published primary metric    | 4.03                                                                                                                                                                         |
| Reconstructed median metric | 4.02                                                                                                                                                                         |
| Reconstructed 95% interval  | -1.89 to 9.79                                                                                                                                                                |
| Actual trial state          | no_public_topline_found                                                                                                                                                      |
| Actual result summary       | HELUS, the renamed company, said HLP004 (previously CYB004) still had Phase 2 topline data expected in Q1 2026. No public topline dataset was located through April 3, 2026. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-cybn_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-cybn_files/figure-html/metric-comparison-1.png)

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

| Field                      | Value                                                                                                                                                                             |
|:---------------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                                                        |
| Trial state                | no_public_topline_found                                                                                                                                                           |
| Outcome                    | pending                                                                                                                                                                           |
| Actual/public result date  | Not yet public                                                                                                                                                                    |
| Actual/public metric       | No public metric captured                                                                                                                                                         |
| Metric directly comparable | No                                                                                                                                                                                |
| Source type                | official company transition update                                                                                                                                                |
| Source date                | 2026-01-28                                                                                                                                                                        |
| Source URL                 | [primary source](https://ir.helus.com/investors/news/news-details/2026/HELUS-Pharma-Propels-Therapeutic-Innovation-in-Mental-Health-and-Commences-Trading-on-Nasdaq/default.aspx) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                         |
|:----------------------------------------|:------------------------------|
| Published PoS                           | 38.0%                         |
| Reconstructed PoS                       | 39.6%                         |
| Published forecast metric               | HAM-A Between-Arm Delta: 4.03 |
| Reconstructed forecast metric           | HAM-A Between-Arm Delta: 4.02 |
| Actual public metric label              | No public metric captured     |
| Actual public metric value              | Not available                 |
| Directly comparable to emulator primary | No                            |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**38.0%**, implying that failure or a non-readout was more likely than
success.

As of **2026-04-03**, the trial outcome is still **pending**.

The trial appears close to readout, but no official efficacy release was
found. This is an inference from the latest official milestone update
and the absence of a subsequent topline announcement.

Primary validation source: [official company transition
update](https://ir.helus.com/investors/news/news-details/2026/HELUS-Pharma-Propels-Therapeutic-Innovation-in-Mental-Health-and-Commences-Trading-on-Nasdaq/default.aspx).
