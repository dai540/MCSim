.as_forecast_row <- function(forecast) {
  if (is.character(forecast) && length(forecast) == 1L) {
    return(get_forecast(forecast))
  }

  if (is.data.frame(forecast) && nrow(forecast) == 1L) {
    return(forecast)
  }

  stop("`forecast` must be a forecast id or a one-row data.frame.", call. = FALSE)
}

.working_transform <- function(metric_scale) {
  if (identical(metric_scale, "ratio")) {
    return(log)
  }

  identity
}

.working_inverse <- function(metric_scale) {
  if (identical(metric_scale, "ratio")) {
    return(exp)
  }

  identity
}

.interval_sd <- function(lower, upper, metric_scale) {
  transform <- .working_transform(metric_scale)
  width <- transform(upper) - transform(lower)
  width / (2 * stats::qnorm(0.975))
}

.success_threshold <- function(forecast, mu, sigma) {
  transform <- .working_transform(forecast$metric_scale[[1]])
  target_pos <- forecast$target_pos[[1]]
  direction <- forecast$direction[[1]]
  null_value <- forecast$null_value[[1]]

  if (!is.na(null_value)) {
    return(transform(null_value))
  }

  if (identical(direction, "upper")) {
    return(mu + sigma * stats::qnorm(1 - target_pos))
  }

  mu + sigma * stats::qnorm(target_pos)
}

#' Simulate one forecast
#'
#' Runs a compact Monte Carlo emulator using the published central estimate,
#' interval, direction of benefit, and target probability of success.
#'
#' @param forecast A forecast id or a one-row `data.frame` returned by
#'   [get_forecast()].
#' @param n_draws Number of Monte Carlo draws.
#' @param seed Optional integer seed.
#'
#' @return A list with `summary` and `draws`.
#' @export
simulate_forecast <- function(forecast, n_draws = 10000, seed = NULL) {
  forecast <- .as_forecast_row(forecast)

  if (!is.null(seed)) {
    set.seed(seed)
  }

  metric_scale <- forecast$metric_scale[[1]]
  direction <- forecast$direction[[1]]
  transform <- .working_transform(metric_scale)
  inverse <- .working_inverse(metric_scale)

  mu <- transform(forecast$primary_value[[1]])
  sigma <- .interval_sd(
    lower = forecast$primary_lower[[1]],
    upper = forecast$primary_upper[[1]],
    metric_scale = metric_scale
  )
  threshold <- .success_threshold(forecast, mu = mu, sigma = sigma)

  draws_working <- stats::rnorm(n_draws, mean = mu, sd = sigma)
  success <- if (identical(direction, "upper")) {
    draws_working >= threshold
  } else {
    draws_working <= threshold
  }

  draws <- data.frame(
    draw = seq_len(n_draws),
    estimate = inverse(draws_working),
    success = success
  )

  summary <- data.frame(
    id = forecast$id[[1]],
    title = forecast$title[[1]],
    archetype = forecast$archetype[[1]],
    target_pos = forecast$target_pos[[1]],
    simulated_pos = mean(success),
    abs_pos_gap = abs(mean(success) - forecast$target_pos[[1]]),
    primary_value = forecast$primary_value[[1]],
    simulated_median = stats::median(draws$estimate),
    simulated_lower = stats::quantile(draws$estimate, probs = 0.025, names = FALSE),
    simulated_upper = stats::quantile(draws$estimate, probs = 0.975, names = FALSE),
    threshold = inverse(threshold),
    threshold_source = if (is.na(forecast$null_value[[1]])) "implied" else "published_null",
    stringsAsFactors = FALSE
  )

  structure(
    list(summary = summary, draws = draws, forecast = forecast),
    class = "mcsim_fit"
  )
}

#' Plot one simulated forecast
#'
#' @param fit Object returned by [simulate_forecast()].
#' @param ... Additional arguments passed to [graphics::hist()].
#'
#' @return Invisibly returns `fit`.
#' @export
plot_forecast_simulation <- function(fit, ...) {
  stopifnot(inherits(fit, "mcsim_fit"))

  graphics::hist(
    fit$draws$estimate,
    main = fit$summary$title[[1]],
    xlab = fit$forecast$primary_label[[1]],
    col = "grey85",
    border = "white",
    ...
  )

  graphics::abline(v = fit$summary$primary_value[[1]], col = "#1f77b4", lwd = 2)
  graphics::abline(v = fit$summary$threshold[[1]], col = "#d62728", lwd = 2, lty = 2)

  invisible(fit)
}

#' Run the emulator across the full catalog
#'
#' @param n_draws Number of Monte Carlo draws per forecast.
#' @param seed Optional integer seed.
#'
#' @return A `data.frame` with one row per forecast.
#' @export
run_catalog_analysis <- function(n_draws = 5000, seed = NULL) {
  catalog <- read_mcsim_catalog()

  results <- lapply(seq_len(nrow(catalog)), function(i) {
    forecast <- catalog[i, , drop = FALSE]
    draw_seed <- if (is.null(seed)) NULL else seed + i - 1L
    simulate_forecast(forecast, n_draws = n_draws, seed = draw_seed)$summary
  })

  do.call(rbind, results)
}

#' Summarise catalog-wide reconstruction quality
#'
#' @param analysis Output from [run_catalog_analysis()].
#'
#' @return A one-row `data.frame`.
#' @export
summarise_catalog_analysis <- function(analysis) {
  data.frame(
    n_forecasts = nrow(analysis),
    mean_abs_pos_gap = mean(analysis$abs_pos_gap),
    median_abs_pos_gap = stats::median(analysis$abs_pos_gap),
    max_abs_pos_gap = max(analysis$abs_pos_gap),
    stringsAsFactors = FALSE
  )
}
