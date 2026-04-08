# Read trial validation metadata

Loads trial-by-trial validation notes, official-source links, and
current public readout status for the forecast catalog.

## Usage

``` r
read_trial_validation(path = mcsim_validation_path())
```

## Arguments

- path:

  Path to the validation YAML file.

## Value

A list of validation records.
