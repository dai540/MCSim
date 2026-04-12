# MCSim

[![pkgdown](https://img.shields.io/badge/docs-pkgdown-315c86)](https://dai540.github.io/MCSim/)
[![R-CMD-check](https://github.com/dai540/MCSim/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/dai540/MCSim/actions/workflows/R-CMD-check.yaml)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

`MCSim` is a minimal R package for reconstructing the public-facing outputs of
Warpspeed clinical trial forecast pages from compact built-in metadata. The
package is intentionally narrow. It does not attempt to recover private
Warpspeed internals, scrape dynamic web state, or ship large derived assets.
Instead, it stores only a small catalog of forecast summaries and a matching
validation table, then exposes a lightweight Monte Carlo workflow that can be
reproduced from those inputs.

<https://dai540.github.io/MCSim/>

## Why this package exists

The package is built around a simple constraint: keep the repository small while
still making the forecast reconstruction workflow usable and inspectable.

That leads to four design choices:

1. Only compact metadata is bundled.
2. The simulation engine is generic and interval-based.
3. Validation uses public trial updates only.
4. Documentation is written as pkgdown articles instead of shipping bulky
   rendered artifacts in the repository.

## What is included

`MCSim` includes two built-in tables under `inst/extdata/`.

- `forecasts.csv`: 15 forecast records reconstructed from the supplied PDF
  copies, with identifiers, titles, endpoint labels, headline estimates,
  intervals, direction of benefit, and target probability of success.
- `validation.csv`: 15 validation records summarizing later public trial
  milestones, including public readouts where available and operational status
  notes where no efficacy dataset has yet been released.

No external data download is required. The package ships only the compact data
needed to reproduce the examples in the documentation.

## Core workflow

The package exposes a small set of functions.

- `read_mcsim_catalog()` loads the forecast catalog.
- `list_forecasts()` returns the compact forecast index.
- `get_forecast()` retrieves one forecast record by ID.
- `simulate_forecast()` runs the generic Monte Carlo emulator for one record.
- `run_catalog_analysis()` evaluates the full catalog.
- `read_mcsim_validation()` loads the trial validation table.
- `compare_with_actual()` combines one simulated forecast with its public trial
  update when available.

The generic simulation model is deliberately simple:

1. Read the published central estimate and 95% interval.
2. Convert the metric to the working scale.
   Ratio metrics use the log scale.
   Identity, rate, and count metrics stay on the raw scale.
3. Back-calculate a standard deviation from the published interval width.
4. Simulate trial-level draws from a normal distribution on the working scale.
5. Apply a success rule using the published null when available, or an implied
   threshold calibrated from the published probability of success when no common
   null exists in the compact data.

This gives a reproducible emulator with very little code and without storing
large intermediate objects.

## Installation

Install from GitHub:

```r
install.packages("pak")
pak::pak("dai540/MCSim")
```

Or:

```r
install.packages("remotes")
remotes::install_github("dai540/MCSim")
```

Then load the package:

```r
library(MCSim)
```

## Quick example

```r
library(MCSim)

forecast <- get_forecast("exp-goss")
fit <- simulate_forecast(forecast, n_draws = 4000, seed = 123)
comparison <- compare_with_actual("exp-goss", n_draws = 4000, seed = 123)

fit$summary
comparison
```

To scan the whole catalog:

```r
analysis <- run_catalog_analysis(n_draws = 2000, seed = 1)
summarise_catalog_analysis(analysis)
```

## Documentation structure

The pkgdown site is organized into four sections and keeps the repository free
of committed rendered site files.

- `Getting Started`
  - package installation and first simulation
- `Guides`
  - data contract and modeling assumptions
- `Tutorials`
  - a complete single-trial walkthrough
- `Reference`
  - function reference plus a compact return-object guide

## Validation scope

The package does not claim that every public readout is directly comparable to
the forecasted estimand. Each validation record therefore distinguishes among:

- direct primary-comparable outcomes
- positive or negative but non-comparable outcomes
- pending trials
- materially redesigned programs

This distinction matters. A forecast can be directionally reasonable while still
not matching the eventual endpoint, analysis population, or operational design.

## Repository policy

This repository is kept intentionally small.

- No `docs/` directory is committed.
- No `.Rcheck` directory is retained.
- No `.tar.gz` build artifact is retained.
- No temporary `tmp_*` directory is retained.
- No large downloaded dataset is bundled.

If site or check artifacts are created locally for verification, they should be
deleted before commit.

## Package layout

- `R/catalog.R`: catalog readers and forecast lookup helpers
- `R/simulate.R`: generic Monte Carlo emulator and catalog analysis helpers
- `R/validation.R`: validation readers and comparison helpers
- `R/mcsim-package.R`: package-level documentation and internal file helpers
- `inst/extdata/`: compact built-in CSV metadata
- `vignettes/`: pkgdown articles for getting started, guides, tutorials, and
  reference-oriented usage
- `.github/workflows/`: CI and pkgdown deployment

## Limitations

`MCSim` is a compact emulator, not a reproduction of private Warpspeed code.
That means:

- it uses only the bundled headline metadata
- it does not reconstruct every slider-level latent variable
- it does not infer unpublished priors
- it does not replace protocol-level statistical analysis

The package is therefore best treated as a transparent, minimal reconstruction
tool for public-facing forecast summaries.
