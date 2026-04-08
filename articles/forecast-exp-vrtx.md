# Forecast Report: RAINIER: Povetacicept in IgA Nephropathy

Vertex’s povetacicept in the Phase 3 RAINIER IgA nephropathy trial.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                 |
|:--------------------|:--------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-vrtx)                  |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts8.pdf`                                 |
| Forecast title      | RAINIER: Povetacicept in IgA Nephropathy                                              |
| Trial               | Vertex’s povetacicept in the Phase 3 RAINIER IgA nephropathy trial.                   |
| Validation evidence | [official/public validation source](https://www.ono-pharma.com/en/news/20260311.html) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                           | Published value |
|:------------------------------------|:----------------|
| Proteinuria → Kidney Coupling       | 0.65            |
| Treatment Effect (UPCR Reduction %) | 43              |
| Effect Durability (Week 36 → 104)   | 1.00            |
| Trial Conduct Environment           | Base            |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the latent endpoint effect as a truncated-normal
trial-level quantity.

Model equations:

``` text
theta_i  ~ TruncNormal(2.720, 1.138; L, U)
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

The null value is 0.000 and the published 95% interval is \[0.720,
5.180\].

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**0.4 percentage points** (95.1% simulated versus 95.5% published).

Its simulated median for the primary metric is **2.72**, a -0.00 shift
relative to the published headline value of **2.72**.

That median sits **inside** the published 95% interval \[0.72, 5.18\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                                                                                            |
|:----------------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 95.5%                                                                                                                                                                                                            |
| Reconstructed PoS           | 95.1%                                                                                                                                                                                                            |
| Published primary metric    | 2.72                                                                                                                                                                                                             |
| Reconstructed median metric | 2.72                                                                                                                                                                                                             |
| Reconstructed 95% interval  | 0.47 to 4.94                                                                                                                                                                                                     |
| Actual trial state          | positive_interim_topline                                                                                                                                                                                         |
| Actual result summary       | Vertex reported that RAINIER met the Week 36 interim primary endpoint with a 49.8% placebo-adjusted UPCR reduction (P\<0.0001) and met secondary endpoints including Gd-IgA1 reduction and hematuria resolution. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-vrtx_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-vrtx_files/figure-html/metric-comparison-1.png)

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

| Field                      | Value                                                              |
|:---------------------------|:-------------------------------------------------------------------|
| As of                      | 2026-04-03                                                         |
| Trial state                | positive_interim_topline                                           |
| Outcome                    | positive                                                           |
| Actual/public result date  | 2026-03-09                                                         |
| Actual/public metric       | UPCR reduction versus placebo                                      |
| Metric directly comparable | No                                                                 |
| Source type                | official partner press release relaying Vertex announcement        |
| Source date                | 2026-03-11                                                         |
| Source URL                 | [primary source](https://www.ono-pharma.com/en/news/20260311.html) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                                          |
|:----------------------------------------|:-----------------------------------------------|
| Published PoS                           | 95.5%                                          |
| Reconstructed PoS                       | 95.1%                                          |
| Published forecast metric               | eGFR Slope Difference (mL/min/1.73m2/yr): 2.72 |
| Reconstructed forecast metric           | eGFR Slope Difference (mL/min/1.73m2/yr): 2.72 |
| Actual public metric label              | UPCR reduction versus placebo                  |
| Actual public metric value              | 49.8%                                          |
| Directly comparable to emulator primary | No                                             |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**95.5%**, implying that a favorable readout was more likely than not.

The latest public evidence in this article is dated **2026-03-09** and
classifies the trial outcome as **positive**.

The real trial produced a strong positive interim readout, consistent
with the very high PoS forecast. The direct metric is UPCR rather than
the emulator’s eGFR-slope quantity, so this is directional rather than
one-to-one validation.

Primary validation source: [official partner press release relaying
Vertex announcement](https://www.ono-pharma.com/en/news/20260311.html).
