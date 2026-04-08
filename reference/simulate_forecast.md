# Simulate a single forecast

Simulate a single forecast

## Usage

``` r
simulate_forecast(spec, n_draws = 4000, seed = 123, overrides = list())
```

## Arguments

- spec:

  A forecast specification from
  [`get_forecast_spec()`](https://dai540.github.io/MCSim/reference/get_forecast_spec.md).

- n_draws:

  Number of Monte Carlo draws.

- seed:

  Random seed.

- overrides:

  Named list of emulator parameter overrides.

## Value

A list containing draw-level output, summary metrics, and plotting
components.
