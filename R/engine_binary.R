simulate_binary_forecast <- function(spec, n_draws = 4000, seed = 123) {
  em <- utils::modifyList(
    list(
      mode = "arm_vs_arm",
      alpha = 0.025,
      uncertainty_scale = 1,
      information_scale = 1,
      metric_scale = "rate"
    ),
    spec$emulator
  )

  set.seed(seed)

  if (identical(em$mode, "arm_vs_arm")) {
    treatment_shapes <- mc_beta_shapes_from_interval(em$treatment_center, em$treatment_lower, em$treatment_upper, em$uncertainty_scale)
    control_shapes <- mc_beta_shapes_from_interval(em$control_center, em$control_lower, em$control_upper, em$uncertainty_scale)

    treatment_draws <- stats::rbeta(n_draws, shape1 = treatment_shapes["alpha"], shape2 = treatment_shapes["beta"])
    control_draws <- stats::rbeta(n_draws, shape1 = control_shapes["alpha"], shape2 = control_shapes["beta"])
    calibration_treatment <- stats::rbeta(max(3000, n_draws), shape1 = treatment_shapes["alpha"], shape2 = treatment_shapes["beta"])
    calibration_control <- stats::rbeta(max(3000, n_draws), shape1 = control_shapes["alpha"], shape2 = control_shapes["beta"])
    effect_draws <- treatment_draws - control_draws
    calibration_effect <- calibration_treatment - calibration_control

    se_base <- mc_calibrate_se_from_draws(
      draws = calibration_effect,
      target_pos = em$target_pos,
      null = 0,
      alpha = em$alpha,
      direction = "higher"
    )

    se_effective <- se_base / sqrt(em$information_scale)
    success <- mc_is_significant(effect_draws, se_effective, null = 0, alpha = em$alpha, direction = "higher")

    components <- tibble::tibble(
      group = rep(c(em$treatment_label %||% "Treatment", em$control_label %||% "Control"), each = n_draws),
      value = c(treatment_draws, control_draws)
    )

    references <- NULL
    metric_draws <- treatment_draws
  } else if (identical(em$mode, "threshold_rate")) {
    treatment_shapes <- mc_beta_shapes_from_interval(em$treatment_center, em$treatment_lower, em$treatment_upper, em$uncertainty_scale)
    treatment_draws <- stats::rbeta(n_draws, shape1 = treatment_shapes["alpha"], shape2 = treatment_shapes["beta"])
    effect_draws <- treatment_draws - em$success_threshold
    success <- treatment_draws >= em$success_threshold

    components <- tibble::tibble(
      group = em$treatment_label %||% "Treatment",
      value = treatment_draws
    )
    references <- tibble::tibble(
      label = em$threshold_label %||% "Threshold",
      value = em$success_threshold
    )
    metric_draws <- treatment_draws
    se_effective <- NA_real_
  } else {
    sd_count <- mc_sd_from_interval(em$count_lower, em$count_upper, scale = "identity") * em$uncertainty_scale
    metric_draws <- mc_rtruncnorm(n_draws, mean = em$count_center, sd = sd_count, lower = 0, upper = em$n_total)
    metric_draws <- round(metric_draws, 0)
    effect_draws <- metric_draws - em$threshold_count
    success <- metric_draws >= em$threshold_count

    rate_draws <- metric_draws / em$n_total
    components <- tibble::tibble(
      group = em$treatment_label %||% "Treatment",
      value = rate_draws
    )
    references <- tibble::tibble(
      label = em$threshold_label %||% "Threshold",
      value = em$threshold_count / em$n_total
    )
    se_effective <- NA_real_
    em$metric_scale <- "count"
  }

  list(
    spec = spec,
    draws = tibble::tibble(metric = metric_draws, effect = effect_draws, success = success),
    components = components,
    references = references,
    summary = list(
      target_pos = em$target_pos,
      simulated_pos = mean(success),
      metric_center = stats::median(metric_draws),
      metric_interval = mc_interval(metric_draws),
      metric_scale = em$metric_scale
    ),
    calibration = list(
      se_effective = se_effective,
      null = 0
    )
  )
}
