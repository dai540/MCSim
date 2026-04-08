# MCSim

[![pkgdown](https://img.shields.io/badge/docs-pkgdown-315c86)](https://dai540.github.io/MCSim/)
[![R-CMD-check](https://github.com/dai540/MCSim/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/dai540/MCSim/actions/workflows/R-CMD-check.yaml)
[![License:
MIT](https://img.shields.io/badge/license-MIT-green.svg)](https://dai540.github.io/MCSim/LICENSE)

`MCSim` is an R package for reconstructing public Warpspeed clinical
trial forecast pages from supplied PDF reports. It standardizes three
core tasks:

<https://dai540.github.io/MCSim/>

- [`simulate_forecast()`](https://dai540.github.io/MCSim/reference/simulate_forecast.md)
  for running a compact Monte Carlo emulator for one trial
- [`run_catalog_analysis()`](https://dai540.github.io/MCSim/reference/run_catalog_analysis.md)
  for checking reconstruction accuracy across the full catalog
- trial-level validation helpers for comparing each forecast with later
  public readouts

The package is intentionally narrow. It does not claim access to
`warpspeed.sh` internals. Instead, it rebuilds the public-facing logic
that is visible from the forecast PDF pages: published probability of
success, headline metric, interval, and slider-level modeling
assumptions.

## Installation

Install from GitHub:

``` r
install.packages("pak")
pak::pak("dai540/MCSim")
```

Or:

``` r
install.packages("remotes")
remotes::install_github("dai540/MCSim")
```

Or install from a source tarball:

``` r
install.packages("path/to/MCSim_<version>.tar.gz", repos = NULL, type = "source")
```

Then load the package:

``` r
library(MCSim)
```

## Citation

If you use `MCSim`, cite the package as:

> Dai (2026). *MCSim: Monte Carlo Reconstruction of Warpspeed
> Forecasts*. R package. <https://dai540.github.io/MCSim/>

You can also retrieve the citation from R:

``` r
citation("MCSim")
```

## What MCSim does

`MCSim` does three things.

- Stores a trial catalog extracted from 15 Warpspeed forecast PDFs
- Reconstructs compact Monte Carlo emulators for time-to-event, binary,
  and continuous endpoints
- Benchmarks those reconstructions against public readouts when later
  trial evidence is available

In practice, the package is doing this:

- [`read_mcsim_catalog()`](https://dai540.github.io/MCSim/reference/read_mcsim_catalog.md)
  loads the forecast catalog
- [`get_forecast_spec()`](https://dai540.github.io/MCSim/reference/get_forecast_spec.md)
  retrieves one trial specification
- [`simulate_forecast()`](https://dai540.github.io/MCSim/reference/simulate_forecast.md)
  runs the emulator for that trial
- [`run_catalog_analysis()`](https://dai540.github.io/MCSim/reference/run_catalog_analysis.md)
  and
  [`summarise_catalog_analysis()`](https://dai540.github.io/MCSim/reference/summarise_catalog_analysis.md)
  measure reconstruction quality across the catalog
- [`get_trial_validation()`](https://dai540.github.io/MCSim/reference/get_trial_validation.md)
  and related helpers assemble trial-level validation tables, plots, and
  narrative summaries

## Main functions

- [`read_mcsim_catalog()`](https://dai540.github.io/MCSim/reference/read_mcsim_catalog.md)
- [`get_forecast_spec()`](https://dai540.github.io/MCSim/reference/get_forecast_spec.md)
- [`list_forecasts()`](https://dai540.github.io/MCSim/reference/list_forecasts.md)
- [`simulate_forecast()`](https://dai540.github.io/MCSim/reference/simulate_forecast.md)
- [`run_catalog_analysis()`](https://dai540.github.io/MCSim/reference/run_catalog_analysis.md)
- [`summarise_catalog_analysis()`](https://dai540.github.io/MCSim/reference/summarise_catalog_analysis.md)
- [`plot_catalog_calibration()`](https://dai540.github.io/MCSim/reference/plot_catalog_calibration.md)
- [`plot_catalog_error()`](https://dai540.github.io/MCSim/reference/plot_catalog_error.md)
- [`get_trial_validation()`](https://dai540.github.io/MCSim/reference/get_trial_validation.md)
- [`plot_trial_primary_with_actual()`](https://dai540.github.io/MCSim/reference/plot_trial_primary_with_actual.md)
- [`plot_trial_metric_comparison()`](https://dai540.github.io/MCSim/reference/plot_trial_metric_comparison.md)

## Forecast families

The package covers three recurring Warpspeed forecast families:

- `tte`: time-to-event models driven by hazard-ratio uncertainty
- `binary`: arm-vs-arm, threshold-rate, and threshold-count response
  models
- `continuous`: mean-difference style endpoint models such as PVR,
  HAM-A, 6MWD, or eGFR slope

## Example

``` r
library(MCSim)

spec <- get_forecast_spec("exp-goss")
result <- simulate_forecast(spec, n_draws = 5000, seed = 123)
validation <- get_trial_validation("exp-goss")

result$summary
trial_forecast_summary_table(spec, result, validation)
plot_trial_metric_comparison(result, validation)
```

## Validation status

As of the current bundled validation snapshot, the package includes:

- 15 forecast-page reconstructions
- 15 trial-level report articles
- 4 public topline readouts with direct or directional validation notes
- official-source timing or status notes for the remaining pending
  trials

## Tutorials

The pkgdown site is organized around:

- `Getting Started`
- `Validation Overview`
- 15 trial-level forecast reports
- function reference

## What MCSim does not do

- It does not reproduce hidden Warpspeed code or unpublished priors
- It does not scrape dynamic client-side state from `warpspeed.sh`
- It does not replace protocol-level statistical analysis plans
- It does not claim exact endpoint estimand parity where public readouts
  changed design or reported a different metric

## Package layout

- `R/catalog.R`: catalog loading and forecast metadata
- `R/engine_*.R`: core emulator engines for each endpoint family
- `R/analysis.R`: catalog-level reconstruction summaries
- `R/plotting.R`: distribution and calibration plots
- `R/validation.R`: trial-level validation tables, plots, and article
  text helpers
- `vignettes/`: package overview and trial-report articles
- `inst/extdata/`: bundled forecast catalog and validation metadata
