# Forecast Report: upLIFT: Ersodetug in Tumor Hyperinsulinism

Rezolute’s ersodetug in the Phase 3 upLIFT trial for tumor-associated
hyperinsulinism.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                                                                       |
|:--------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-rzlt)                                                                                                                                        |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts7.pdf`                                                                                                                                                       |
| Forecast title      | upLIFT: Ersodetug in Tumor Hyperinsulinism                                                                                                                                                                  |
| Trial               | Rezolute’s ersodetug in the Phase 3 upLIFT trial for tumor-associated hyperinsulinism.                                                                                                                      |
| Validation evidence | [official/public validation source](https://ir.rezolutebio.com/news/detail/361/rezolute-announces-alignment-with-fda-on-streamlined-design-for-ongoing-phase-3-trial-of-ersodetug-in-tumor-hyperinsulinism) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                | Published value |
|:-------------------------|:----------------|
| Treatment Efficacy       | 70              |
| Patient Attrition        | Central         |
| NICTH Patient Share      | 19              |
| Analysis Plan Stringency | Balanced        |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator models the trial as a responder-count problem.

Model equations:

``` text
R_i      ~ Round(TruncNormal(9.54, 2.30; 0, 16))
PoS_i    = 1[ R_i >= 9 ]
```

Symbol guide:

| Symbol | Meaning                                           |
|:-------|:--------------------------------------------------|
| `R_i`  | trial-level responder count in Monte Carlo draw i |

The threshold corresponds to the published success rule of at least 9
responders among 16 participants.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**5.1 percentage points** (66.9% simulated versus 72.0% published).

Its simulated median for the primary metric is **10.00**, a +0.46 shift
relative to the published headline value of **9.54**.

That median sits **inside** the published 95% interval \[5.00, 14.00\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                                                                     |
|:----------------------------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 72.0%                                                                                                                                                                                     |
| Reconstructed PoS           | 66.9%                                                                                                                                                                                     |
| Published primary metric    | 9.54                                                                                                                                                                                      |
| Reconstructed median metric | 10.00                                                                                                                                                                                     |
| Reconstructed 95% interval  | 5.00 to 14.00                                                                                                                                                                             |
| Actual trial state          | redesigned_ongoing                                                                                                                                                                        |
| Actual result summary       | Rezolute announced that FDA agreed to streamline upLIFT into a single-arm open-label study with as few as 16 participants and said topline data were expected in the second half of 2026. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-rzlt_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-rzlt_files/figure-html/metric-comparison-1.png)

``` r
component_plot <- MCSim:::plot_component_distribution(result)
if (!is.null(component_plot)) {
  print(component_plot)
} else {
  cat("No additional component-level plot is needed for this endpoint archetype.")
}
```

![](forecast-exp-rzlt_files/figure-html/component-distribution-1.png)

## Validation against the real-world trial

``` r
kable(trial_validation_table(validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field                      | Value                                                                                                                                                                                    |
|:---------------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                                                               |
| Trial state                | redesigned_ongoing                                                                                                                                                                       |
| Outcome                    | pending_design_changed                                                                                                                                                                   |
| Actual/public result date  | Not yet public                                                                                                                                                                           |
| Actual/public metric       | No public metric captured                                                                                                                                                                |
| Metric directly comparable | No                                                                                                                                                                                       |
| Source type                | official company press release                                                                                                                                                           |
| Source date                | 2025-09-02                                                                                                                                                                               |
| Source URL                 | [primary source](https://ir.rezolutebio.com/news/detail/361/rezolute-announces-alignment-with-fda-on-streamlined-design-for-ongoing-phase-3-trial-of-ersodetug-in-tumor-hyperinsulinism) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                           |
|:----------------------------------------|:--------------------------------|
| Published PoS                           | 72.0%                           |
| Reconstructed PoS                       | 66.9%                           |
| Published forecast metric               | N Responders (Composite): 9.54  |
| Reconstructed forecast metric           | N Responders (Composite): 10.00 |
| Actual public metric label              | No public metric captured       |
| Actual public metric value              | Not available                   |
| Directly comparable to emulator primary | No                              |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**72.0%**, implying that a favorable readout was more likely than not.

As of **2026-04-03**, the trial outcome is still
**pending_design_changed**.

The registrational design changed materially after the forecast. That
means the original Warpspeed probability is best interpreted as a
forecast for the earlier design, not the final regulatory path.

Primary validation source: [official company press
release](https://ir.rezolutebio.com/news/detail/361/rezolute-announces-alignment-with-fda-on-streamlined-design-for-ongoing-phase-3-trial-of-ersodetug-in-tumor-hyperinsulinism).
