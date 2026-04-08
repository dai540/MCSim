simulate_tte_forecast <- function(spec, n_draws = 4000, seed = 123) {
  em <- utils::modifyList(
    list(
      alpha = 0.025,
      null_value = 1.0,
      direction = "lower",
      uncertainty_scale = 1,
      information_scale = 1,
      metric_scale = "ratio"
    ),
    spec$emulator
  )

  set.seed(seed)

  sdlog <- mc_sd_from_interval(em$effect_lower, em$effect_upper, scale = "log") * em$uncertainty_scale
  metric_draws <- stats::rlnorm(n_draws, meanlog = log(em$effect_center), sdlog = sdlog)
  calibration_draws <- stats::rlnorm(max(3000, n_draws), meanlog = log(em$effect_center), sdlog = sdlog)

  se_base <- mc_calibrate_se_from_draws(
    draws = log(calibration_draws),
    target_pos = em$target_pos,
    null = log(em$null_value),
    alpha = em$alpha,
    direction = em$direction
  )

  se_effective <- se_base / sqrt(em$information_scale)
  success <- mc_is_significant(log(metric_draws), se_effective, null = log(em$null_value), alpha = em$alpha, direction = em$direction)

  components <- NULL
  references <- NULL

  if (!is.null(em$control_center)) {
    components <- tibble::tibble(
      group = em$treatment_label %||% "Treatment",
      value = em$control_center / metric_draws
    )
    references <- tibble::tibble(
      label = em$control_label %||% "Control",
      value = em$control_center
    )
  } else {
    references <- tibble::tibble(label = "Null", value = em$null_value)
  }

  list(
    spec = spec,
    draws = tibble::tibble(metric = metric_draws, success = success),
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
      null = em$null_value
    )
  )
}
