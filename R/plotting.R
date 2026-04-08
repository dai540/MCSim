plot_primary_distribution <- function(result) {
  spec <- result$spec
  scale_type <- result$summary$metric_scale
  df <- result$draws

  p <- ggplot2::ggplot(df, ggplot2::aes(x = .data$metric)) +
    ggplot2::geom_density(fill = "#1f77b4", alpha = 0.35, color = "#1f77b4", linewidth = 0.8) +
    ggplot2::geom_vline(xintercept = spec$headline$primary_value, color = "#111111", linewidth = 0.8) +
    ggplot2::theme_minimal(base_size = 12) +
    ggplot2::labs(
      title = spec$title,
      subtitle = paste0(
        "Simulated PoS: ", scales::percent(result$summary$simulated_pos, accuracy = 0.1),
        " | Published PoS: ", scales::percent(result$summary$target_pos, accuracy = 0.1)
      ),
      x = spec$headline$primary_label,
      y = "Density"
    )

  if (!is.null(result$references) && nrow(result$references) == 1 && result$spec$archetype != "binary") {
    p <- p + ggplot2::geom_vline(
      xintercept = result$references$value[[1]],
      linetype = "dashed",
      color = "#d62728",
      linewidth = 0.8
    )
  }

  if (identical(scale_type, "rate")) {
    p <- p + ggplot2::scale_x_continuous(labels = scales::percent_format(accuracy = 1))
  }

  p
}

plot_component_distribution <- function(result) {
  if (is.null(result$components) || !nrow(result$components)) {
    return(NULL)
  }

  p <- ggplot2::ggplot(result$components, ggplot2::aes(x = .data$value, fill = .data$group, color = .data$group)) +
    ggplot2::geom_density(alpha = 0.2, linewidth = 0.8) +
    ggplot2::theme_minimal(base_size = 12) +
    ggplot2::labs(
      title = "Component view",
      x = NULL,
      y = "Density"
    ) +
    ggplot2::guides(fill = ggplot2::guide_legend(title = NULL), color = "none")

  if (!is.null(result$references) && nrow(result$references)) {
    p <- p + ggplot2::geom_vline(
      data = result$references,
      ggplot2::aes(xintercept = .data$value),
      inherit.aes = FALSE,
      linetype = "dashed",
      color = "#444444",
      linewidth = 0.8
    )
  }

  if (identical(result$summary$metric_scale, "rate")) {
    p <- p + ggplot2::scale_x_continuous(labels = scales::percent_format(accuracy = 1))
  }

  p
}
