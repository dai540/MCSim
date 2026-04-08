testthat::test_that("catalog loads all 15 forecasts", {
  catalog <- read_mcsim_catalog()
  testthat::expect_length(catalog, 15)
})

testthat::test_that("all emulators run and stay close to published PoS", {
  catalog <- read_mcsim_catalog()

  purrr::walk(catalog, function(spec) {
    result <- simulate_forecast(spec, n_draws = 2500, seed = 42)
    testthat::expect_s3_class(result$draws, "data.frame")
    testthat::expect_true(nrow(result$draws) == 2500)
    testthat::expect_true(abs(result$summary$simulated_pos - spec$headline$pos) < 0.16)
  })
})

testthat::test_that("catalog analysis returns expected columns", {
  results <- run_catalog_analysis(n_draws = 1000, seed = 99)
  summary_tbl <- summarise_catalog_analysis(results)

  testthat::expect_true(all(c("id", "title", "archetype", "published_pos", "simulated_pos", "abs_pos_gap") %in% names(results)))
  testthat::expect_true("overall" %in% summary_tbl$archetype)
})

testthat::test_that("trial validation helpers return report-ready objects", {
  spec <- get_forecast_spec("exp-goss")
  validation <- get_trial_validation("exp-goss")
  result <- simulate_forecast(spec, n_draws = 1000, seed = 101)

  testthat::expect_s3_class(trial_source_table(spec, validation), "data.frame")
  testthat::expect_s3_class(trial_validation_table(validation), "data.frame")
  testthat::expect_s3_class(trial_actual_comparison_table(spec, result, validation), "data.frame")
  testthat::expect_s3_class(plot_trial_primary_with_actual(result, validation), "ggplot")
  testthat::expect_s3_class(plot_trial_metric_comparison(result, validation), "ggplot")
  testthat::expect_match(trial_model_markdown(spec), "PoS", fixed = TRUE)
  testthat::expect_match(trial_reconstruction_markdown(spec, result), "probability of success")
  testthat::expect_match(trial_discussion_markdown(spec, result, validation), "Primary validation source")
})
