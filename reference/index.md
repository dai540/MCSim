# Package index

## Core workflows

- [`read_mcsim_catalog()`](https://dai540.github.io/MCSim/reference/read_mcsim_catalog.md)
  : Read the Warpspeed forecast catalog
- [`get_forecast_spec()`](https://dai540.github.io/MCSim/reference/get_forecast_spec.md)
  : Get one forecast specification by id
- [`list_forecasts()`](https://dai540.github.io/MCSim/reference/list_forecasts.md)
  : List forecasts in tabular form
- [`simulate_forecast()`](https://dai540.github.io/MCSim/reference/simulate_forecast.md)
  : Simulate a single forecast
- [`run_catalog_analysis()`](https://dai540.github.io/MCSim/reference/run_catalog_analysis.md)
  : Run the emulator across the full forecast catalog
- [`summarise_catalog_analysis()`](https://dai540.github.io/MCSim/reference/summarise_catalog_analysis.md)
  : Summarise catalog-level reconstruction accuracy

## Plotting

- [`plot_catalog_calibration()`](https://dai540.github.io/MCSim/reference/plot_catalog_calibration.md)
  : Plot published versus simulated probability of success
- [`plot_catalog_error()`](https://dai540.github.io/MCSim/reference/plot_catalog_error.md)
  : Plot the absolute probability-of-success gap by forecast
- [`plot_trial_primary_with_actual()`](https://dai540.github.io/MCSim/reference/plot_trial_primary_with_actual.md)
  : Plot the primary forecast distribution with any comparable actual
  metric
- [`plot_trial_metric_comparison()`](https://dai540.github.io/MCSim/reference/plot_trial_metric_comparison.md)
  : Plot published, simulated, and actual metrics on one axis

## Trial validation helpers

- [`read_trial_validation()`](https://dai540.github.io/MCSim/reference/read_trial_validation.md)
  : Read trial validation metadata
- [`get_trial_validation()`](https://dai540.github.io/MCSim/reference/get_trial_validation.md)
  : Get validation metadata for one forecast
- [`trial_source_table()`](https://dai540.github.io/MCSim/reference/trial_source_table.md)
  : Tabulate Warpspeed and validation provenance for one forecast
- [`trial_published_parameter_table()`](https://dai540.github.io/MCSim/reference/trial_published_parameter_table.md)
  : Tabulate published Warpspeed parameters for one forecast
- [`trial_validation_table()`](https://dai540.github.io/MCSim/reference/trial_validation_table.md)
  : Tabulate trial validation fields
- [`trial_forecast_summary_table()`](https://dai540.github.io/MCSim/reference/trial_forecast_summary_table.md)
  : Summarise forecast versus validation status
- [`trial_actual_comparison_table()`](https://dai540.github.io/MCSim/reference/trial_actual_comparison_table.md)
  : Tabulate published, reconstructed, and actual metrics
- [`trial_model_markdown()`](https://dai540.github.io/MCSim/reference/trial_model_markdown.md)
  : Produce a mathematical-model section for one forecast
- [`trial_reconstruction_markdown()`](https://dai540.github.io/MCSim/reference/trial_reconstruction_markdown.md)
  : Produce a reconstruction-quality narrative for one forecast
- [`trial_discussion_markdown()`](https://dai540.github.io/MCSim/reference/trial_discussion_markdown.md)
  : Render a narrative validation section
