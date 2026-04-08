#' Run the emulator across the full forecast catalog
#'
#' @param catalog A catalog returned by [read_mcsim_catalog()].
#' @param n_draws Number of Monte Carlo draws per forecast.
#' @param seed Base random seed.
#'
#' @return A tibble summarizing published and simulated forecast metrics.
#' @export
run_catalog_analysis <- function(catalog = read_mcsim_catalog(), n_draws = 4000, seed = 123) {
  purrr::imap_dfr(catalog, function(spec, idx) {
    result <- simulate_forecast(spec, n_draws = n_draws, seed = seed + idx - 1)
    pos_gap <- result$summary$simulated_pos - result$summary$target_pos

    tibble::tibble(
      id = spec$id,
      title = spec$title,
      archetype = spec$archetype,
      primary_metric = spec$headline$primary_label,
      published_pos = result$summary$target_pos,
      simulated_pos = result$summary$simulated_pos,
      pos_gap = pos_gap,
      abs_pos_gap = abs(pos_gap),
      metric_center = result$summary$metric_center,
      metric_lower = result$summary$metric_interval[[1]],
      metric_upper = result$summary$metric_interval[[2]],
      metric_scale = result$summary$metric_scale
    )
  })
}

#' Summarise catalog-level reconstruction accuracy
#'
#' @param results A tibble returned by [run_catalog_analysis()].
#'
#' @return A tibble with overall and per-archetype accuracy summaries.
#' @export
summarise_catalog_analysis <- function(results) {
  by_arch <- results |>
    dplyr::group_by(.data$archetype) |>
    dplyr::summarise(
      n = dplyr::n(),
      mean_abs_gap = mean(.data$abs_pos_gap),
      max_abs_gap = max(.data$abs_pos_gap),
      mean_published_pos = mean(.data$published_pos),
      mean_simulated_pos = mean(.data$simulated_pos),
      .groups = "drop"
    )

  overall <- results |>
    dplyr::summarise(
      archetype = "overall",
      n = dplyr::n(),
      mean_abs_gap = mean(.data$abs_pos_gap),
      max_abs_gap = max(.data$abs_pos_gap),
      mean_published_pos = mean(.data$published_pos),
      mean_simulated_pos = mean(.data$simulated_pos)
    )

  dplyr::bind_rows(overall, by_arch)
}

#' Plot published versus simulated probability of success
#'
#' @param results A tibble returned by [run_catalog_analysis()].
#'
#' @return A ggplot object.
#' @export
plot_catalog_calibration <- function(results) {
  ggplot2::ggplot(
    results,
    ggplot2::aes(x = .data$published_pos, y = .data$simulated_pos, color = .data$archetype)
  ) +
    ggplot2::geom_abline(intercept = 0, slope = 1, linetype = "dashed", color = "#666666") +
    ggplot2::geom_point(size = 2.6, alpha = 0.9) +
    ggplot2::scale_x_continuous(labels = scales::percent_format(accuracy = 1)) +
    ggplot2::scale_y_continuous(labels = scales::percent_format(accuracy = 1)) +
    ggplot2::theme_minimal(base_size = 12) +
    ggplot2::labs(
      title = "Catalog calibration",
      subtitle = "Published probability of success versus emulator probability of success",
      x = "Published PoS",
      y = "Simulated PoS",
      color = "Archetype"
    )
}

#' Plot the absolute probability-of-success gap by forecast
#'
#' @param results A tibble returned by [run_catalog_analysis()].
#'
#' @return A ggplot object.
#' @export
plot_catalog_error <- function(results) {
  ordered <- results |>
    dplyr::arrange(dplyr::desc(.data$abs_pos_gap)) |>
    dplyr::mutate(title = factor(.data$title, levels = .data$title))

  ggplot2::ggplot(
    ordered,
    ggplot2::aes(x = .data$abs_pos_gap, y = .data$title, fill = .data$archetype)
  ) +
    ggplot2::geom_col(width = 0.7) +
    ggplot2::scale_x_continuous(labels = scales::percent_format(accuracy = 1)) +
    ggplot2::theme_minimal(base_size = 12) +
    ggplot2::labs(
      title = "Absolute PoS gap by forecast",
      x = "|Simulated PoS - Published PoS|",
      y = NULL,
      fill = "Archetype"
    )
}
