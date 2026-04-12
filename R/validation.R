#' Read the built-in validation table
#'
#' @return A `data.frame` with one row per forecast.
#' @export
read_mcsim_validation <- function() {
  data <- .mcsim_read_csv("validation.csv")
  data$actual_metric_value <- as.numeric(data$actual_metric_value)
  data
}

#' Get one validation record
#'
#' @param id Forecast identifier such as `"exp-goss"`.
#' @param validation Optional validation table returned by
#'   [read_mcsim_validation()].
#'
#' @return A one-row `data.frame`.
#' @export
get_mcsim_validation <- function(id, validation = NULL) {
  if (is.null(validation)) {
    validation <- read_mcsim_validation()
  }

  hit <- validation[validation$id == id, , drop = FALSE]
  if (nrow(hit) != 1L) {
    stop("Unknown validation id: ", id, call. = FALSE)
  }

  rownames(hit) <- NULL
  hit
}

#' Compare one forecast with its public trial update
#'
#' @param id Forecast identifier.
#' @param n_draws Number of Monte Carlo draws.
#' @param seed Optional integer seed.
#'
#' @return A one-row `data.frame`.
#' @export
compare_with_actual <- function(id, n_draws = 10000, seed = NULL) {
  fit <- simulate_forecast(id, n_draws = n_draws, seed = seed)
  validation <- get_mcsim_validation(id)

  data.frame(
    id = id,
    target_pos = fit$summary$target_pos[[1]],
    simulated_pos = fit$summary$simulated_pos[[1]],
    actual_outcome = validation$actual_outcome[[1]],
    comparable_to_primary = validation$comparable_to_primary[[1]],
    actual_date = validation$actual_date[[1]],
    actual_metric_label = validation$actual_metric_label[[1]],
    actual_metric_value = validation$actual_metric_value[[1]],
    source_url = validation$source_url[[1]],
    stringsAsFactors = FALSE
  )
}

#' Summarise validation states
#'
#' @param validation Optional validation table returned by
#'   [read_mcsim_validation()].
#'
#' @return A `data.frame` with counts by outcome.
#' @export
summarise_validation_status <- function(validation = NULL) {
  if (is.null(validation)) {
    validation <- read_mcsim_validation()
  }

  out <- as.data.frame(table(validation$actual_outcome), stringsAsFactors = FALSE)
  names(out) <- c("actual_outcome", "n")
  out[order(out$actual_outcome), , drop = FALSE]
}
