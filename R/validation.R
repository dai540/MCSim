mcsim_validation_path <- function() {
  mcsim_extdata_path("trial_validation.yml")
}

mc_markdown_link <- function(label, url) {
  if (is.null(url) || length(url) == 0 || is.na(url) || !nzchar(url)) {
    return(NA_character_)
  }

  sprintf("[%s](%s)", label, url)
}

mc_format_actual_metric <- function(value, label = NULL) {
  if (is.null(value) || length(value) == 0 || is.na(value)) {
    return(NA_character_)
  }

  ratio_like <- !is.null(label) && grepl("hazard ratio|\\bhr\\b|ratio", label, ignore.case = TRUE)

  if (!ratio_like && abs(value) <= 1) {
    return(scales::percent(value, accuracy = 0.1))
  }

  sprintf("%.2f", value)
}

mc_metric_gap_text <- function(delta, scale = c("identity", "ratio", "rate", "count")) {
  scale <- match.arg(scale)

  if (scale == "rate") {
    return(sprintf("%+.1f pp", 100 * delta))
  }

  sprintf("%+.2f", delta)
}

#' Read trial validation metadata
#'
#' Loads trial-by-trial validation notes, official-source links, and current
#' public readout status for the forecast catalog.
#'
#' @param path Path to the validation YAML file.
#'
#' @return A list of validation records.
#' @export
read_trial_validation <- function(path = mcsim_validation_path()) {
  suppressWarnings(yaml::read_yaml(path)$validations)
}

#' Get validation metadata for one forecast
#'
#' @param id Forecast id.
#' @param validations Validation records from [read_trial_validation()].
#'
#' @return A single validation record.
#' @export
get_trial_validation <- function(id, validations = read_trial_validation()) {
  hit <- purrr::detect(validations, function(x) identical(x$id, id))

  if (is.null(hit)) {
    stop("Unknown validation id: ", id, call. = FALSE)
  }

  hit
}

#' Tabulate Warpspeed and validation provenance for one forecast
#'
#' @param spec A forecast specification.
#' @param validation Validation record from [get_trial_validation()].
#'
#' @return A tibble.
#' @export
trial_source_table <- function(spec, validation) {
  tibble::tibble(
    field = c(
      "Warpspeed route",
      "Local PDF copy",
      "Forecast title",
      "Trial",
      "Validation evidence"
    ),
    value = c(
      mc_markdown_link("warpspeed.sh forecast page", spec$source_url %||% NA_character_),
      sprintf("<code>%s</code>", spec$file %||% NA_character_),
      spec$title %||% NA_character_,
      spec$trial %||% NA_character_,
      mc_markdown_link("official/public validation source", validation$source_url %||% NA_character_)
    )
  )
}

#' Tabulate published Warpspeed parameters for one forecast
#'
#' @param spec A forecast specification.
#'
#' @return A tibble.
#' @export
trial_published_parameter_table <- function(spec) {
  mc_published_parameters(spec)
}

#' Tabulate trial validation fields
#'
#' @param validation A validation record from [get_trial_validation()].
#'
#' @return A tibble.
#' @export
trial_validation_table <- function(validation) {
  fields <- c(
    "As of",
    "Trial state",
    "Outcome",
    "Actual/public result date",
    "Actual/public metric",
    "Metric directly comparable",
    "Source type",
    "Source date",
    "Source URL"
  )

  values <- c(
    validation$as_of %||% NA_character_,
    validation$actual_trial_state %||% NA_character_,
    validation$actual_outcome %||% NA_character_,
    validation$actual_date %||% "Not yet public",
    validation$actual_metric_label %||% "No public metric captured",
    if (isTRUE(validation$comparable_to_emulator_primary)) "Yes" else "No",
    validation$source_type %||% NA_character_,
    validation$source_date %||% NA_character_,
    mc_markdown_link("primary source", validation$source_url %||% NA_character_)
  )

  if (!is.null(validation$secondary_source_url)) {
    fields <- c(fields, "Secondary source")
    values <- c(
      values,
      mc_markdown_link("secondary source", validation$secondary_source_url)
    )
  }

  tibble::tibble(field = fields, value = values)
}

#' Summarise forecast versus validation status
#'
#' @param spec A forecast specification.
#' @param result Simulation result from [simulate_forecast()].
#' @param validation Validation record from [get_trial_validation()].
#'
#' @return A tibble.
#' @export
trial_forecast_summary_table <- function(spec, result, validation) {
  tibble::tibble(
    item = c(
      "Published PoS",
      "Reconstructed PoS",
      "Published primary metric",
      "Reconstructed median metric",
      "Reconstructed 95% interval",
      "Actual trial state",
      "Actual result summary"
    ),
    value = c(
      scales::percent(spec$headline$pos, accuracy = 0.1),
      scales::percent(result$summary$simulated_pos, accuracy = 0.1),
      mc_format_metric(spec$headline$primary_value, result$summary$metric_scale),
      mc_format_metric(result$summary$metric_center, result$summary$metric_scale),
      mc_format_interval(result$summary$metric_interval, result$summary$metric_scale),
      validation$actual_trial_state %||% NA_character_,
      validation$actual_result_summary %||% NA_character_
    )
  )
}

#' Tabulate published, reconstructed, and actual metrics
#'
#' @param spec A forecast specification.
#' @param result Simulation result from [simulate_forecast()].
#' @param validation Validation record from [get_trial_validation()].
#'
#' @return A tibble.
#' @export
trial_actual_comparison_table <- function(spec, result, validation) {
  actual_value <- if (!is.null(validation$actual_metric_value)) {
    mc_format_actual_metric(validation$actual_metric_value, validation$actual_metric_label)
  } else {
    "Not available"
  }

  tibble::tibble(
    field = c(
      "Published PoS",
      "Reconstructed PoS",
      "Published forecast metric",
      "Reconstructed forecast metric",
      "Actual public metric label",
      "Actual public metric value",
      "Directly comparable to emulator primary"
    ),
    value = c(
      scales::percent(spec$headline$pos, accuracy = 0.1),
      scales::percent(result$summary$simulated_pos, accuracy = 0.1),
      paste0(spec$headline$primary_label, ": ", mc_format_metric(spec$headline$primary_value, result$summary$metric_scale)),
      paste0(spec$headline$primary_label, ": ", mc_format_metric(result$summary$metric_center, result$summary$metric_scale)),
      validation$actual_metric_label %||% "No public metric captured",
      actual_value,
      if (isTRUE(validation$comparable_to_emulator_primary)) "Yes" else "No"
    )
  )
}

#' Produce a mathematical-model section for one forecast
#'
#' @param intro Introductory sentence.
#' @param equations Character vector of plain-text equations.
#' @param symbols Optional tibble with `symbol` and `meaning` columns.
#' @param notes Optional character vector of explanatory notes.
#'
#' @return A length-one character string containing markdown and equations.
#' @keywords internal
#' @noRd
mc_model_markdown <- function(intro, equations, symbols = NULL, notes = NULL) {
  out <- c(
    intro,
    "",
    "Model equations:",
    "",
    "```text",
    equations,
    "```"
  )

  if (!is.null(symbols) && nrow(symbols)) {
    out <- c(
      out,
      "",
      "Symbol guide:",
      "",
      "| Symbol | Meaning |",
      "|:--|:--|",
      purrr::pmap_chr(symbols, function(symbol, meaning) {
        sprintf("| `%s` | %s |", symbol, meaning)
      })
    )
  }

  if (!is.null(notes) && length(notes)) {
    out <- c(out, "", notes)
  }

  paste(out, collapse = "\n")
}

mc_pos_rule_line <- function(direction = c("higher", "lower")) {
  direction <- match.arg(direction)

  if (identical(direction, "higher")) {
    return("PoS_i    = 1[ 1 - Phi(z_i) < alpha ]")
  }

  "PoS_i    = 1[ Phi(z_i) < alpha ]"
}

#' Produce a mathematical-model section for one forecast
#'
#' @param spec A forecast specification.
#'
#' @return A length-one character string containing markdown and equations.
#' @export
trial_model_markdown <- function(spec) {
  em <- spec$emulator

  if (identical(spec$archetype, "tte")) {
    sigma <- mc_sd_from_interval(em$effect_lower, em$effect_upper, scale = "log") * (em$uncertainty_scale %||% 1)
    return(mc_model_markdown(
      intro = "This emulator treats the latent treatment effect as a log-normal hazard-ratio process.",
      equations = c(
        sprintf("log(H_i) ~ Normal(log(%.3f), %.4f^2)", em$effect_center, sigma),
        sprintf("z_i      = (log(H_i) - log(%.2f)) / SE_eff", em$null_value %||% 1),
        mc_pos_rule_line(em$direction %||% "lower"),
        sprintf("alpha    = %.3f", em$alpha %||% 0.025),
        sprintf("info     = %.2f", em$information_scale %||% 1)
      ),
      symbols = tibble::tibble(
        symbol = c("H_i", "SE_eff", "alpha", "info"),
        meaning = c(
          "trial-level hazard ratio in Monte Carlo draw i",
          "effective standard error after calibration to the published probability of success",
          "one-sided significance threshold used by the emulator",
          "information multiplier that scales the effective sample-size / event-information level"
        )
      ),
      notes = c(
        sprintf(
          "The published 95%% interval [%.3f, %.3f] is used to back out the latent uncertainty scale.",
          em$effect_lower,
          em$effect_upper
        )
      )
    ))
  }

  if (identical(spec$archetype, "binary") && identical(em$mode, "arm_vs_arm")) {
    tx_shapes <- mc_beta_shapes_from_interval(
      em$treatment_center,
      em$treatment_lower,
      em$treatment_upper,
      em$uncertainty_scale %||% 1
    )
    ct_shapes <- mc_beta_shapes_from_interval(
      em$control_center,
      em$control_lower,
      em$control_upper,
      em$uncertainty_scale %||% 1
    )

    return(mc_model_markdown(
      intro = "This emulator treats treatment and control response rates as independent beta-distributed trial-level quantities.",
      equations = c(
        sprintf("p_T,i    ~ Beta(%.2f, %.2f)", tx_shapes[[1]], tx_shapes[[2]]),
        sprintf("p_C,i    ~ Beta(%.2f, %.2f)", ct_shapes[[1]], ct_shapes[[2]]),
        "Delta_i  = p_T,i - p_C,i",
        "z_i      = Delta_i / SE_eff",
        sprintf("PoS_i    = 1[ 1 - Phi(z_i) < %.3f ]", em$alpha %||% 0.025)
      ),
      symbols = tibble::tibble(
        symbol = c("p_T,i", "p_C,i", "Delta_i", "SE_eff"),
        meaning = c(
          "trial-level treatment response rate in draw i",
          "trial-level control response rate in draw i",
          "between-arm treatment effect on the response-rate scale",
          "effective standard error calibrated to the published probability of success"
        )
      ),
      notes = c(
        sprintf(
          "The published treatment rate center is %.3f and the control rate center is %.3f.",
          em$treatment_center,
          em$control_center
        )
      )
    ))
  }

  if (identical(spec$archetype, "binary") && identical(em$mode, "threshold_rate")) {
    tx_shapes <- mc_beta_shapes_from_interval(
      em$treatment_center,
      em$treatment_lower,
      em$treatment_upper,
      em$uncertainty_scale %||% 1
    )

    return(mc_model_markdown(
      intro = "This emulator treats the trial-level response rate as a beta-distributed quantity and scores success against a practical threshold.",
      equations = c(
        sprintf("p_i      ~ Beta(%.2f, %.2f)", tx_shapes[[1]], tx_shapes[[2]]),
        sprintf("PoS_i    = 1[ p_i >= %.3f ]", em$success_threshold)
      ),
      symbols = tibble::tibble(
        symbol = c("p_i"),
        meaning = c("trial-level responder rate in Monte Carlo draw i")
      ),
      notes = c(
        sprintf(
          "The threshold %.3f is taken from the published competitive benchmark used on the forecast page.",
          em$success_threshold
        )
      )
    ))
  }

  if (identical(spec$archetype, "binary") && identical(em$mode, "threshold_count")) {
    sigma <- mc_sd_from_interval(em$count_lower, em$count_upper, scale = "identity") * (em$uncertainty_scale %||% 1)

    return(mc_model_markdown(
      intro = "This emulator models the trial as a responder-count problem.",
      equations = c(
        sprintf("R_i      ~ Round(TruncNormal(%.2f, %.2f; 0, %d))", em$count_center, sigma, em$n_total),
        sprintf("PoS_i    = 1[ R_i >= %d ]", em$threshold_count)
      ),
      symbols = tibble::tibble(
        symbol = c("R_i"),
        meaning = c("trial-level responder count in Monte Carlo draw i")
      ),
      notes = c(
        sprintf(
          "The threshold corresponds to the published success rule of at least %d responders among %d participants.",
          em$threshold_count,
          em$n_total
        )
      )
    ))
  }

  sigma <- mc_sd_from_interval(em$effect_lower, em$effect_upper, scale = "identity") * (em$uncertainty_scale %||% 1)

  mc_model_markdown(
    intro = "This emulator treats the latent endpoint effect as a truncated-normal trial-level quantity.",
    equations = c(
      sprintf("theta_i  ~ TruncNormal(%.3f, %.3f; L, U)", em$effect_center, sigma),
      sprintf("z_i      = (theta_i - %.3f) / SE_eff", em$null_value %||% 0),
      mc_pos_rule_line(em$direction %||% "higher"),
      sprintf("alpha    = %.3f", em$alpha %||% 0.025),
      sprintf("info     = %.2f", em$information_scale %||% 1)
    ),
    symbols = tibble::tibble(
      symbol = c("theta_i", "SE_eff", "alpha", "info"),
      meaning = c(
        "trial-level endpoint effect in Monte Carlo draw i",
        "effective standard error after calibration to the published probability of success",
        "one-sided significance threshold used by the emulator",
        "information multiplier that scales the effective information level"
      )
    ),
    notes = c(
      sprintf(
        "The null value is %.3f and the published 95%% interval is [%.3f, %.3f].",
        em$null_value %||% 0,
        em$effect_lower,
        em$effect_upper
      )
    )
  )
}

#' Produce a reconstruction-quality narrative for one forecast
#'
#' @param spec A forecast specification.
#' @param result Simulation result from [simulate_forecast()].
#'
#' @return A length-one markdown string.
#' @export
trial_reconstruction_markdown <- function(spec, result) {
  pos_gap_pp <- 100 * (result$summary$simulated_pos - spec$headline$pos)
  metric_gap <- result$summary$metric_center - spec$headline$primary_value
  interval_hit <- result$summary$metric_center >= spec$headline$primary_ci[[1]] &&
    result$summary$metric_center <= spec$headline$primary_ci[[2]]

  paste(
    sprintf(
      "The emulator reconstructs the published probability of success within **%.1f percentage points** (%s simulated versus %s published).",
      abs(pos_gap_pp),
      scales::percent(result$summary$simulated_pos, accuracy = 0.1),
      scales::percent(spec$headline$pos, accuracy = 0.1)
    ),
    "",
    sprintf(
      "Its simulated median for the primary metric is **%s**, a %s shift relative to the published headline value of **%s**.",
      mc_format_metric(result$summary$metric_center, result$summary$metric_scale),
      mc_metric_gap_text(metric_gap, result$summary$metric_scale),
      mc_format_metric(spec$headline$primary_value, result$summary$metric_scale)
    ),
    "",
    sprintf(
      "That median sits **%s** the published 95%% interval [%s, %s], which is what we want from a lightweight reconstruction rather than a byte-for-byte copy of Warpspeed's internal engine.",
      if (interval_hit) "inside" else "outside",
      mc_format_metric(spec$headline$primary_ci[[1]], result$summary$metric_scale),
      mc_format_metric(spec$headline$primary_ci[[2]], result$summary$metric_scale)
    ),
    sep = "\n"
  )
}

#' Render a narrative validation section
#'
#' @param spec A forecast specification.
#' @param result Simulation result from [simulate_forecast()].
#' @param validation Validation record from [get_trial_validation()].
#'
#' @return A length-one markdown string.
#' @export
trial_discussion_markdown <- function(spec, result, validation) {
  forecast_call <- if (spec$headline$pos >= 0.5) {
    "a favorable readout was more likely than not"
  } else {
    "failure or a non-readout was more likely than success"
  }

  actual_sentence <- if (!is.null(validation$actual_date)) {
    sprintf(
      "The latest public evidence in this article is dated **%s** and classifies the trial outcome as **%s**.",
      validation$actual_date,
      validation$actual_outcome %||% "unknown"
    )
  } else {
    sprintf(
      "As of **%s**, the trial outcome is still **%s**.",
      validation$as_of,
      validation$actual_outcome %||% "pending"
    )
  }

  secondary_line <- if (!is.null(validation$secondary_source_url)) {
    sprintf(
      "Secondary source: [%s](%s).",
      validation$secondary_source_date %||% "secondary source",
      validation$secondary_source_url
    )
  } else {
    NULL
  }

  paste(
    sprintf("Warpspeed's published probability of success for this forecast was **%s**, implying that %s.", scales::percent(spec$headline$pos, accuracy = 0.1), forecast_call),
    "",
    actual_sentence,
    "",
    validation$comparison_summary %||% "",
    "",
    sprintf("Primary validation source: [%s](%s).", validation$source_type, validation$source_url),
    secondary_line,
    sep = "\n"
  )
}

#' Plot the primary forecast distribution with any comparable actual metric
#'
#' @param result Simulation result from [simulate_forecast()].
#' @param validation Validation record from [get_trial_validation()].
#'
#' @return A ggplot object.
#' @export
plot_trial_primary_with_actual <- function(result, validation) {
  p <- plot_primary_distribution(result)

  if (isTRUE(validation$comparable_to_emulator_primary) && !is.null(validation$actual_metric_value)) {
    p <- p +
      ggplot2::geom_vline(
        xintercept = validation$actual_metric_value,
        color = "#2a9d8f",
        linewidth = 0.9
      ) +
      ggplot2::labs(
        caption = paste("Green line = actual/public metric:", validation$actual_metric_label %||% "actual metric")
      )
  } else if (!is.null(validation$actual_metric_value)) {
    p <- p + ggplot2::labs(
      caption = paste(
        "Public result available, but not on a directly comparable estimand:",
        validation$actual_metric_label %||% "actual metric"
      )
    )
  } else {
    p <- p + ggplot2::labs(caption = "No public efficacy metric available for overlay.")
  }

  p
}

#' Plot published, simulated, and actual metrics on one axis
#'
#' @param result Simulation result from [simulate_forecast()].
#' @param validation Validation record from [get_trial_validation()].
#'
#' @return A ggplot object.
#' @export
plot_trial_metric_comparison <- function(result, validation) {
  spec <- result$spec
  scale_type <- result$summary$metric_scale

  df <- tibble::tibble(
    label = c("Published", "Reconstructed"),
    value = c(spec$headline$primary_value, result$summary$metric_center)
  )

  caption <- NULL

  if (isTRUE(validation$comparable_to_emulator_primary) && !is.null(validation$actual_metric_value)) {
    df <- dplyr::bind_rows(
      df,
      tibble::tibble(label = "Actual", value = validation$actual_metric_value)
    )
    caption <- paste("Actual public metric:", validation$actual_metric_label %||% "actual metric")
  } else if (!is.null(validation$actual_metric_value)) {
    caption <- paste(
      "Public result exists but uses a different estimand:",
      validation$actual_metric_label %||% "actual metric"
    )
  } else {
    caption <- "No public efficacy metric available for direct comparison."
  }

  p <- ggplot2::ggplot(
    df,
    ggplot2::aes(x = .data$value, y = .data$label, color = .data$label)
  ) +
    ggplot2::geom_point(size = 3) +
    ggplot2::theme_minimal(base_size = 12) +
    ggplot2::labs(
      title = "Metric comparison",
      x = spec$headline$primary_label,
      y = NULL,
      color = NULL,
      caption = caption
    )

  if (identical(scale_type, "rate")) {
    p <- p + ggplot2::scale_x_continuous(labels = scales::percent_format(accuracy = 1))
  }

  p
}
