# Tabulate published, reconstructed, and actual metrics

Tabulate published, reconstructed, and actual metrics

## Usage

``` r
trial_actual_comparison_table(spec, result, validation)
```

## Arguments

- spec:

  A forecast specification.

- result:

  Simulation result from
  [`simulate_forecast()`](https://dai540.github.io/MCSim/reference/simulate_forecast.md).

- validation:

  Validation record from
  [`get_trial_validation()`](https://dai540.github.io/MCSim/reference/get_trial_validation.md).

## Value

A tibble.
