# Forecast Report: APEX Part A: Zumilokibart (APG777) in Atopic Dermatitis

Apogee’s APG777 in the Week 52 APEX Part A maintenance readout for
atopic dermatitis.

This article treats the local PDF copy as the preserved Warpspeed
forecast page for this trial and compares that page-level forecast with
the reconstructed emulator and the latest public trial evidence.

## Provenance

``` r
kable(trial_source_table(spec, validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field               | Value                                                                                                                                                                             |
|:--------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Warpspeed route     | [warpspeed.sh forecast page](https://warpspeed.sh/forecast/exp-apge)                                                                                                              |
| Local PDF copy      | `C:/Users/daiki/Downloads/Warpspeed — Forecasts6.pdf`                                                                                                                             |
| Forecast title      | APEX Part A: Zumilokibart (APG777) in Atopic Dermatitis                                                                                                                           |
| Trial               | Apogee’s APG777 in the Week 52 APEX Part A maintenance readout for atopic dermatitis.                                                                                             |
| Validation evidence | [official/public validation source](https://investors.apogeetherapeutics.com/news-releases/news-release-details/apogee-therapeutics-announces-positive-phase-2-part-52-week-data) |

## Published forecast inputs

``` r
kable(trial_published_parameter_table(spec), col.names = c("Parameter", "Published value"))
```

| Parameter              | Published value   |
|:-----------------------|:------------------|
| Biological Durability  | 68                |
| Rescue Medication Rate | 13                |
| Benchmark Comparison   | Published Numbers |
| Q6M Dosing Penalty     | Base              |

## Mathematical model

``` r
cat(trial_model_markdown(spec))
```

This emulator treats the trial-level response rate as a beta-distributed
quantity and scores success against a practical threshold.

Model equations:

``` text
p_i      ~ Beta(9.00, 5.97)
PoS_i    = 1[ p_i >= 0.720 ]
```

Symbol guide:

| Symbol | Meaning                                          |
|:-------|:-------------------------------------------------|
| `p_i`  | trial-level responder rate in Monte Carlo draw i |

The threshold 0.720 is taken from the published competitive benchmark
used on the forecast page.

## Reconstruction

``` r
cat(trial_reconstruction_markdown(spec, result))
```

The emulator reconstructs the published probability of success within
**9.7 percentage points** (17.2% simulated versus 7.5% published).

Its simulated median for the primary metric is **60.7%**, a +0.6 pp
shift relative to the published headline value of **60.1%**.

That median sits **inside** the published 95% interval \[35.3%, 83.3%\],
which is what we want from a lightweight reconstruction rather than a
byte-for-byte copy of Warpspeed’s internal engine.

``` r
kable(trial_forecast_summary_table(spec, result, validation), col.names = c("Item", "Value"))
```

| Item                        | Value                                                                                                                                                                                                  |
|:----------------------------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Published PoS               | 7.5%                                                                                                                                                                                                   |
| Reconstructed PoS           | 17.2%                                                                                                                                                                                                  |
| Published primary metric    | 60.1%                                                                                                                                                                                                  |
| Reconstructed median metric | 60.7%                                                                                                                                                                                                  |
| Reconstructed 95% interval  | 35.4% to 82.4%                                                                                                                                                                                         |
| Actual trial state          | topline_available                                                                                                                                                                                      |
| Actual result summary       | Apogee reported positive 52-week maintenance data. Among Week 16 responders, 75% and 85% maintained EASI-75 with every 3-month and 6-month dosing, respectively; vIGA 0/1 maintenance was 86% and 78%. |

``` r
plot_trial_primary_with_actual(result, validation)
```

![](forecast-exp-apge_files/figure-html/primary-distribution-1.png)

``` r
plot_trial_metric_comparison(result, validation)
```

![](forecast-exp-apge_files/figure-html/metric-comparison-1.png)

``` r
component_plot <- MCSim:::plot_component_distribution(result)
if (!is.null(component_plot)) {
  print(component_plot)
} else {
  cat("No additional component-level plot is needed for this endpoint archetype.")
}
```

![](forecast-exp-apge_files/figure-html/component-distribution-1.png)

## Validation against the real-world trial

``` r
kable(trial_validation_table(validation), col.names = c("Field", "Value"), escape = FALSE)
```

| Field                      | Value                                                                                                                                                          |
|:---------------------------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------|
| As of                      | 2026-04-03                                                                                                                                                     |
| Trial state                | topline_available                                                                                                                                              |
| Outcome                    | positive_noncomparable_estimand                                                                                                                                |
| Actual/public result date  | 2026-03-23                                                                                                                                                     |
| Actual/public metric       | Week 52 EASI-75 maintenance among Week 16 responders                                                                                                           |
| Metric directly comparable | No                                                                                                                                                             |
| Source type                | official company press release                                                                                                                                 |
| Source date                | 2026-03-23                                                                                                                                                     |
| Source URL                 | [primary source](https://investors.apogeetherapeutics.com/news-releases/news-release-details/apogee-therapeutics-announces-positive-phase-2-part-52-week-data) |

``` r
kable(trial_actual_comparison_table(spec, result, validation), col.names = c("Field", "Value"))
```

| Field                                   | Value                                                |
|:----------------------------------------|:-----------------------------------------------------|
| Published PoS                           | 7.5%                                                 |
| Reconstructed PoS                       | 17.2%                                                |
| Published forecast metric               | EASI-75 Responder Observed (Q3M): 60.1%              |
| Reconstructed forecast metric           | EASI-75 Responder Observed (Q3M): 60.7%              |
| Actual public metric label              | Week 52 EASI-75 maintenance among Week 16 responders |
| Actual public metric value              | 75.0%                                                |
| Directly comparable to emulator primary | No                                                   |

``` r
cat(trial_discussion_markdown(spec, result, validation))
```

Warpspeed’s published probability of success for this forecast was
**7.5%**, implying that failure or a non-readout was more likely than
success.

The latest public evidence in this article is dated **2026-03-23** and
classifies the trial outcome as **positive_noncomparable_estimand**.

The result was clearly positive, but it is not directly comparable to
the emulator’s all-comer observed Q3M EASI-75 forecast. Warpspeed itself
emphasized the estimand mismatch, and the real readout reinforces that
point.

Primary validation source: [official company press
release](https://investors.apogeetherapeutics.com/news-releases/news-release-details/apogee-therapeutics-announces-positive-phase-2-part-52-week-data).
