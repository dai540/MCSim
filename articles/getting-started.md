# Getting Started with MCSim

## Scope

`MCSim` reconstructs public Warpspeed forecast pages from bundled
PDF-derived specifications. It is designed for sensitivity analysis,
validation, and article generation around those public forecast
artifacts.

## Catalog

The catalog contains 15 trial forecasts across three endpoint families.

``` r
list_forecasts() |>
  dplyr::count(archetype)
#> # A tibble: 3 × 2
#>   archetype      n
#>   <chr>      <int>
#> 1 binary         4
#> 2 continuous     5
#> 3 tte            6
```

## Run one forecast

``` r
spec <- get_forecast_spec("exp-amgn")
result <- simulate_forecast(spec, n_draws = 4000, seed = 42)

result$summary
#> $target_pos
#> [1] 0.716
#> 
#> $simulated_pos
#> [1] 0.71875
#> 
#> $metric_center
#> [1] 0.7984941
#> 
#> $metric_interval
#> [1] 0.618440 1.026013
#> 
#> $metric_scale
#> [1] "ratio"
```

## Run the full catalog audit

``` r
analysis_tbl <- run_catalog_analysis(n_draws = 2000, seed = 123)
summarise_catalog_analysis(analysis_tbl)
#> # A tibble: 4 × 6
#>   archetype     n mean_abs_gap max_abs_gap mean_published_pos mean_simulated_pos
#>   <chr>     <int>        <dbl>       <dbl>              <dbl>              <dbl>
#> 1 overall      15       0.0215      0.115               0.597              0.603
#> 2 binary        4       0.0457      0.115               0.562              0.574
#> 3 continuo…     5       0.0129      0.0325              0.610              0.615
#> 4 tte           6       0.0124      0.0340              0.609              0.612
```

## Calibration plots

``` r
plot_catalog_calibration(analysis_tbl)
```

![](getting-started_files/figure-html/unnamed-chunk-5-1.png)

``` r
plot_catalog_error(analysis_tbl)
```

![](getting-started_files/figure-html/unnamed-chunk-6-1.png)

## Trial-level validation

``` r
spec <- get_forecast_spec("exp-goss")
validation <- get_trial_validation("exp-goss")
result <- simulate_forecast(spec, n_draws = 5000, seed = 123)

trial_forecast_summary_table(spec, result, validation)
#> # A tibble: 7 × 2
#>   item                        value                                             
#>   <chr>                       <chr>                                             
#> 1 Published PoS               29.0%                                             
#> 2 Reconstructed PoS           29.5%                                             
#> 3 Published primary metric    10.23                                             
#> 4 Reconstructed median metric 10.17                                             
#> 5 Reconstructed 95% interval  -5.72 to 25.81                                    
#> 6 Actual trial state          topline_available                                 
#> 7 Actual result summary       PROSERA missed the prespecified alpha threshold. …
trial_validation_table(validation)
#> # A tibble: 9 × 2
#>   field                      value                                              
#>   <chr>                      <chr>                                              
#> 1 As of                      2026-04-03                                         
#> 2 Trial state                topline_available                                  
#> 3 Outcome                    negative_primary_miss                              
#> 4 Actual/public result date  2026-02-23                                         
#> 5 Actual/public metric       Placebo-adjusted 6MWD Hodges-Lehmann effect        
#> 6 Metric directly comparable Yes                                                
#> 7 Source type                official company press release                     
#> 8 Source date                2026-02-23                                         
#> 9 Source URL                 [primary source](https://ir.gossamerbio.com/news-r…
```

``` r
plot_trial_metric_comparison(result, validation)
```

![](getting-started_files/figure-html/unnamed-chunk-8-1.png)

## Trial reports

The pkgdown site includes one article per forecast. Those articles
bundle:

- forecast provenance
- published forecast parameters
- a compact mathematical model
- reconstruction diagnostics
- public-trial validation tables and figures
