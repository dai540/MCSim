test_that("catalog has the expected number of forecasts", {
  catalog <- read_mcsim_catalog()
  expect_equal(nrow(catalog), 15L)
  expect_true(all(c("id", "title", "target_pos") %in% names(catalog)))
})

test_that("single-forecast simulation returns stable columns", {
  fit <- simulate_forecast("exp-goss", n_draws = 1000, seed = 123)

  expect_s3_class(fit$summary, "data.frame")
  expect_equal(fit$summary$id[[1]], "exp-goss")
  expect_true(is.finite(fit$summary$simulated_pos[[1]]))
  expect_true(nrow(fit$draws) == 1000L)
})

test_that("catalog analysis and validation helpers work", {
  analysis <- run_catalog_analysis(n_draws = 500, seed = 1)
  summary <- summarise_catalog_analysis(analysis)
  comparison <- compare_with_actual("exp-goss", n_draws = 500, seed = 1)

  expect_equal(nrow(analysis), 15L)
  expect_true(summary$n_forecasts[[1]] == 15L)
  expect_equal(comparison$actual_outcome[[1]], "negative_primary_miss")
})
