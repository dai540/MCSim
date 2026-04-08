# Validation Overview Across 15 Forecasts

## Reconstruction quality

``` r
summarise_catalog_analysis(analysis_tbl)
#> # A tibble: 4 × 6
#>   archetype     n mean_abs_gap max_abs_gap mean_published_pos mean_simulated_pos
#>   <chr>     <int>        <dbl>       <dbl>              <dbl>              <dbl>
#> 1 overall      15      0.0175       0.110               0.597              0.597
#> 2 binary        4      0.041        0.110               0.562              0.576
#> 3 continuo…     5      0.0094       0.0235              0.610              0.610
#> 4 tte           6      0.00867      0.0212              0.609              0.600
```

``` r
plot_catalog_calibration(analysis_tbl)
```

![](validation-overview_files/figure-html/unnamed-chunk-3-1.png)

``` r
plot_catalog_error(analysis_tbl)
```

![](validation-overview_files/figure-html/unnamed-chunk-4-1.png)

## Public validation status

``` r
validation_tbl |>
  dplyr::count(actual_outcome, sort = TRUE)
#> # A tibble: 5 × 2
#>   actual_outcome                      n
#>   <chr>                           <int>
#> 1 pending                            10
#> 2 positive                            2
#> 3 negative_primary_miss               1
#> 4 pending_design_changed              1
#> 5 positive_noncomparable_estimand     1
```

``` r
analysis_tbl |>
  dplyr::left_join(validation_tbl, by = "id") |>
  dplyr::select(id, title, archetype, published_pos, simulated_pos, abs_pos_gap, actual_outcome, actual_trial_state) |>
  dplyr::arrange(dplyr::desc(abs_pos_gap))
#> # A tibble: 15 × 8
#>    id     title archetype published_pos simulated_pos abs_pos_gap actual_outcome
#>    <chr>  <chr> <chr>             <dbl>         <dbl>       <dbl> <chr>         
#>  1 exp-a… APEX… binary            0.075         0.184    0.110    positive_nonc…
#>  2 exp-r… upLI… binary            0.72          0.671    0.0493   pending_desig…
#>  3 exp-t… APEX… continuo…         0.564         0.588    0.0235   pending       
#>  4 exp-n… HORI… tte               0.47          0.449    0.0212   pending       
#>  5 exp-c… VIKT… tte               0.522         0.507    0.0152   pending       
#>  6 exp-c… CYB0… continuo…         0.38          0.368    0.0117   pending       
#>  7 exp-n… PREV… tte               0.37          0.362    0.00850  pending       
#>  8 exp-r… RASo… tte               0.62          0.614    0.00575  pending       
#>  9 exp-a… Teba… binary            0.456         0.451    0.00475  pending       
#> 10 exp-v… RAIN… continuo…         0.955         0.950    0.00475  positive      
#> 11 exp-x… X-TO… continuo…         0.859         0.855    0.00400  positive      
#> 12 exp-g… PROS… continuo…         0.29          0.287    0.00300  negative_prim…
#> 13 exp-i… DAR-… tte               0.956         0.955    0.00100  pending       
#> 14 exp-m… IZAR… binary            0.999         0.998    0.000500 pending       
#> 15 exp-a… OCEA… tte               0.716         0.716    0.000250 pending       
#> # ℹ 1 more variable: actual_trial_state <chr>
```

## Interpretation

The package separates two questions:

- whether the compact emulator reproduces the published Warpspeed
  forecast page
- whether later public trial evidence supports or weakens that published
  forecast

Those are related but not identical. Several trials remain pending, and
several published readouts use a different estimand from the original
forecast page.
