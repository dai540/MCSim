# Render a narrative validation section

Render a narrative validation section

## Usage

``` r
trial_discussion_markdown(spec, result, validation)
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

A length-one markdown string.
