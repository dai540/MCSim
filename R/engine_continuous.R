simulate_continuous_forecast <- function(spec, n_draws = 4000, seed = 123) {
  em <- utils::modifyList(
    list(
      alpha = 0.025,
      null_value = 0,
      direction = "higher",
      uncertainty_scale = 1,
      information_scale = 1,
      metric_scale = "identity"
    ),
    spec$emulator
  )

  set.seed(seed)

  sd_effect <- mc_sd_from_interval(em$effect_lower, em$effect_upper, scale = "identity") * em$uncertainty_scale
  metric_draws <- mc_rtruncnorm(
    n_draws,
    mean = em$effect_center,
    sd = sd_effect,
    lower = em$lower_bound %||% -Inf,
    upper = em$upper_bound %||% Inf
  )

  calibration_draws <- mc_rtruncnorm(
    max(3000, n_draws),
    mean = em$effect_center,
    sd = sd_effect,
    lower = em$lower_bound %||% -Inf,
    upper = em$upper_bound %||% Inf
  )

  se_base <- mc_calibrate_se_from_draws(
    draws = calibration_draws,
    target_pos = em$target_pos,
    null = em$null_value,
    alpha = em$alpha,
    direction = em$direction
  )

  se_effective <- se_base / sqrt(em$information_scale)
  success <- mc_is_significant(metric_draws, se_effective, null = em$null_value, alpha = em$alpha, direction = em$direction)

  list(
    spec = spec,
    draws = tibble::tibble(metric = metric_draws, success = success),
    components = NULL,
    references = tibble::tibble(label = "Null", value = em$null_value),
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
