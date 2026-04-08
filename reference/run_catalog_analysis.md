# Run the emulator across the full forecast catalog

Run the emulator across the full forecast catalog

## Usage

``` r
run_catalog_analysis(
  catalog = read_mcsim_catalog(),
  n_draws = 4000,
  seed = 123
)
```

## Arguments

- catalog:

  A catalog returned by
  [`read_mcsim_catalog()`](https://dai540.github.io/MCSim/reference/read_mcsim_catalog.md).

- n_draws:

  Number of Monte Carlo draws per forecast.

- seed:

  Base random seed.

## Value

A tibble summarizing published and simulated forecast metrics.
