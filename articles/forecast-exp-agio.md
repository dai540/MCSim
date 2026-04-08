# Forecast Report: Tebapivat Phase 2b: Tebapivat (AG-946) in Lower-Risk MDS Anemia

Agios tebapivat in a Phase 2b open-label trial for transfusion-dependent
lower-risk MDS anemia.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                          |
|:--------------------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-agio)                                                                                           |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts9.pdf`                                                                                                          |
| Forecast title      | Tebapivat Phase 2b: Tebapivat (AG-946) in Lower-Risk MDS Anemia                                                                                                |
| Trial               | Agios tebapivat in a Phase 2b open-label trial for transfusion-dependent lower-risk MDS anemia.                                                                |
| Validation evidence | [official/public validation source](https://investor.agios.com/news-releases/news-release-details/agios-outlines-2026-strategic-priorities-and-key-milestones) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                     | Published value |
|:------------------------------|:----------------|
| Drug Efficacy (Odds Ratio)    | 1.30            |
| Patient Population            | Base            |
| Thrombocytopenia Severity (%) | 13              |
| Open-Label Bias (pp)          | 0               |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats treatment and control response rates as independent
beta-distributed trial-level quantities.

Model equations:

``` text
p_T,i    ~ Beta(2.87, 11.49)
p_C,i    ~ Beta(9.98, 61.29)
Delta_i  = p_T,i - p_C,i
z_i      = Delta_i / SE_eff
PoS_i    = 1[ 1 - Phi(z_i) < 0.025 ]
```

Symbol guide:

| Symbol    | Meaning                                                                     |
|:----------|:----------------------------------------------------------------------------|
| `p_T,i`   | trial-level treatment response rate in draw i                               |
| `p_C,i`   | trial-level control response rate in draw i                                 |
| `Delta_i` | between-arm treatment effect on the response-rate scale                     |
| `SE_eff`  | effective standard error calibrated to the published probability of success |

The published treatment rate center is 0.200 and the control rate center
is 0.140.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**1.0 percentage points** (44.6% simulated versus 45.6% published).

Its simulated median for the primary metric is **18.4%**, a -1.6 pp
shift relative to the published headline value of **20.0%**.

That median sits **inside** the published 95% interval \[5.0%, 45.0%\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                                                                                                        |
|:----------------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 45.6%                                                                                                                                                                                                                        |
| Reconstructed PoS           | 44.6%                                                                                                                                                                                                                        |
| Published primary metric    | 20.0%                                                                                                                                                                                                                        |
| Reconstructed median metric | 18.4%                                                                                                                                                                                                                        |
| Reconstructed 95% interval  | 4.5% to 43.5%                                                                                                                                                                                                                |
| Actual trial state          | ongoing_no_public_topline                                                                                                                                                                                                    |
| Actual result summary       | Agios said enrollment in the Phase 2b LR-MDS trial of tebapivat had been completed in 2025 and guided to topline results in the first half of 2026. The registry remained active without posted results as of March 2, 2026. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-agio_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-agio_files/figure-html/metric-comparison-1.png)

``` r
component_plot <- MCSim:::plot_component_distribution(result)
if (!is.null(component_plot)) {
  print(component_plot)
} else {
  cat("No additional component-level plot is needed for this endpoint archetype.")
}
```

![](forecast-exp-agio_files/figure-html/component-distribution-1.png)

## Validation against the real-world trial

``` r
kable(trial_validation_table(validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field                      | Value                                                                                                                                       |
|:---------------------------|:--------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                  |
| Trial state                | ongoing_no_public_topline                                                                                                                   |
| Outcome                    | pending                                                                                                                                     |
| Actual/public result date  | Not yet public                                                                                                                              |
| Actual/public metric       | No public metric captured                                                                                                                   |
| Metric directly comparable | No                                                                                                                                          |
| Source type                | official company update                                                                                                                     |
| Source date                | 2026-01-12                                                                                                                                  |
| Source URL                 | [primary source](https://investor.agios.com/news-releases/news-release-details/agios-outlines-2026-strategic-priorities-and-key-milestones) |
| Secondary source           | [secondary source](https://clinicaltrials.gov/study/NCT05490446)                                                                            |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                     |
|:----------------------------------------|:--------------------------|
| Published PoS                           | 45.6%                     |
| Reconstructed PoS                       | 44.6%                     |
| Published forecast metric               | TI8 Rate: 20.0%           |
| Reconstructed forecast metric           | TI8 Rate: 18.4%           |
| Actual public metric label              | No public metric captured |
| Actual public metric value              | Not available             |
| Directly comparable to emulator primary | No                        |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**45.6%**, implying that failure or a non-readout was more likely than
success.

As of **2026-04-03**, the trial outcome is still **pending**.

No direct validation is possible yet because no official topline
efficacy dataset was located. The strongest validation available is that
trial timing remained broadly consistent with the forecast window.

Primary validation source: [official company
update](https://investor.agios.com/news-releases/news-release-details/agios-outlines-2026-strategic-priorities-and-key-milestones).
Secondary source:
[2026-03-02](https://clinicaltrials.gov/study/NCT05490446).
