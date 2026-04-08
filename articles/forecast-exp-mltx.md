# Forecast Report: IZAR-1: Sonelokimab in Psoriatic Arthritis

MoonLake’s sonelokimab in the Phase 3 IZAR-1 psoriatic arthritis trial.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                            |
|:--------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-mltx)                                                                                             |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts3.pdf`                                                                                                            |
| Forecast title      | IZAR-1: Sonelokimab in Psoriatic Arthritis                                                                                                                       |
| Trial               | MoonLake’s sonelokimab in the Phase 3 IZAR-1 psoriatic arthritis trial.                                                                                          |
| Validation evidence | [official/public validation source](https://ir.moonlaketx.com/news-releases/news-release-details/moonlake-immunotherapeutics-announces-positive-outcome-type-b/) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter                      | Published value |
|:-------------------------------|:----------------|
| Drug Potency vs. Benchmark     | 1.00            |
| Placebo ACR50 Rate (%)         | 10.50           |
| IZAR-2 Companion Trial PoS (%) | 89              |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats treatment and control response rates as independent
beta-distributed trial-level quantities.

Model equations:

``` text
p_T,i    ~ Beta(35.39, 45.06)
p_C,i    ~ Beta(16.33, 137.75)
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

The published treatment rate center is 0.440 and the control rate center
is 0.106.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**0.1 percentage points** (100.0% simulated versus 99.9% published).

Its simulated median for the primary metric is **44.1%**, a +0.1 pp
shift relative to the published headline value of **44.0%**.

That median sits **inside** the published 95% interval \[33.4%, 55.0%\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                         |
|:----------------------------|:----------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 99.9%                                                                                                                                         |
| Reconstructed PoS           | 100.0%                                                                                                                                        |
| Published primary metric    | 44.0%                                                                                                                                         |
| Reconstructed median metric | 44.1%                                                                                                                                         |
| Reconstructed 95% interval  | 33.3% to 54.8%                                                                                                                                |
| Actual trial state          | ongoing_readout_pending                                                                                                                       |
| Actual result summary       | MoonLake described the Phase 3 IZAR-1 primary endpoint readout as a mid-2026 catalyst; no public IZAR-1 topline efficacy release was located. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-mltx_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-mltx_files/figure-html/metric-comparison-1.png)

``` r
component_plot <- MCSim:::plot_component_distribution(result)
if (!is.null(component_plot)) {
  print(component_plot)
} else {
  cat("No additional component-level plot is needed for this endpoint archetype.")
}
```

![](forecast-exp-mltx_files/figure-html/component-distribution-1.png)

## Validation against the real-world trial

``` r
kable(trial_validation_table(validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field                      | Value                                                                                                                                         |
|:---------------------------|:----------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                    |
| Trial state                | ongoing_readout_pending                                                                                                                       |
| Outcome                    | pending                                                                                                                                       |
| Actual/public result date  | Not yet public                                                                                                                                |
| Actual/public metric       | No public metric captured                                                                                                                     |
| Metric directly comparable | No                                                                                                                                            |
| Source type                | official company update                                                                                                                       |
| Source date                | 2026-02-02                                                                                                                                    |
| Source URL                 | [primary source](https://ir.moonlaketx.com/news-releases/news-release-details/moonlake-immunotherapeutics-announces-positive-outcome-type-b/) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                     |
|:----------------------------------------|:--------------------------|
| Published PoS                           | 99.9%                     |
| Reconstructed PoS                       | 100.0%                    |
| Published forecast metric               | ACR50 Rate: 44.0%         |
| Reconstructed forecast metric           | ACR50 Rate: 44.1%         |
| Actual public metric label              | No public metric captured |
| Actual public metric value              | Not available             |
| Directly comparable to emulator primary | No                        |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**99.9%**, implying that a favorable readout was more likely than not.

As of **2026-04-03**, the trial outcome is still **pending**.

No direct validation is possible yet because the trial has not publicly
read out.

Primary validation source: [official company
update](https://ir.moonlaketx.com/news-releases/news-release-details/moonlake-immunotherapeutics-announces-positive-outcome-type-b/).
