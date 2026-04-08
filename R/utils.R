`%||%` <- function(x, y) {
  if (is.null(x) || length(x) == 0 || all(is.na(x))) {
    return(y)
  }

  x
}

mcsim_extdata_path <- function(filename) {
  installed <- system.file("extdata", filename, package = "MCSim")

  if (nzchar(installed)) {
    return(installed)
  }

  local <- file.path("inst", "extdata", filename)
  if (file.exists(local)) {
    return(normalizePath(local, winslash = "/", mustWork = TRUE))
  }

  stop("Could not locate extdata file: ", filename, call. = FALSE)
}

mc_clamp <- function(x, lower = -Inf, upper = Inf) {
  pmin(pmax(x, lower), upper)
}

mc_interval <- function(x, probs = c(0.025, 0.975)) {
  stats::quantile(x, probs = probs, na.rm = TRUE, names = FALSE)
}

mc_sd_from_interval <- function(lower, upper, scale = c("identity", "log")) {
  scale <- match.arg(scale)

  if (scale == "log") {
    lower <- max(lower, .Machine$double.eps)
    upper <- max(upper, .Machine$double.eps)
    return((log(upper) - log(lower)) / (2 * stats::qnorm(0.975)))
  }

  (upper - lower) / (2 * stats::qnorm(0.975))
}

mc_rtruncnorm <- function(n, mean = 0, sd = 1, lower = -Inf, upper = Inf) {
  if (!is.finite(sd) || sd <= 0) {
    return(rep(mc_clamp(mean, lower, upper), n))
  }

  lower_p <- stats::pnorm((lower - mean) / sd)
  upper_p <- stats::pnorm((upper - mean) / sd)

  lower_p <- mc_clamp(lower_p, 1e-8, 1 - 1e-8)
  upper_p <- mc_clamp(upper_p, 1e-8, 1 - 1e-8)

  if (lower_p >= upper_p) {
    return(rep(mc_clamp(mean, lower, upper), n))
  }

  u <- stats::runif(n, min = lower_p, max = upper_p)
  mean + sd * stats::qnorm(u)
}

mc_beta_shapes_from_interval <- function(center, lower, upper, uncertainty_scale = 1) {
  center <- mc_clamp(center, 1e-4, 1 - 1e-4)
  sd <- mc_sd_from_interval(lower, upper, scale = "identity") * uncertainty_scale
  max_sd <- sqrt(center * (1 - center)) * 0.98
  sd <- min(max(sd, 1e-4), max_sd)

  precision <- center * (1 - center) / (sd^2) - 1
  if (!is.finite(precision) || precision <= 2) {
    precision <- 2
  }

  c(alpha = center * precision, beta = (1 - center) * precision)
}

mc_is_significant <- function(draws, se, null = 0, alpha = 0.025, direction = c("higher", "lower")) {
  direction <- match.arg(direction)
  se <- max(se, 1e-8)
  z <- (draws - null) / se

  if (direction == "higher") {
    stats::pnorm(z, lower.tail = FALSE) < alpha
  } else {
    stats::pnorm(z, lower.tail = TRUE) < alpha
  }
}

mc_calibrate_se_from_draws <- function(draws, target_pos, null = 0, alpha = 0.025, direction = c("higher", "lower")) {
  direction <- match.arg(direction)
  target_pos <- mc_clamp(target_pos, 1e-4, 0.9999)

  objective <- function(log_se) {
    se <- exp(log_se)
    mean(mc_is_significant(draws, se, null = null, alpha = alpha, direction = direction)) - target_pos
  }

  grid <- seq(log(1e-4), log(1e3), length.out = 400)
  values <- vapply(grid, objective, numeric(1))
  sign_change <- which(diff(sign(values)) != 0)

  if (length(sign_change)) {
    root <- stats::uniroot(objective, c(grid[sign_change[1]], grid[sign_change[1] + 1]))$root
    return(exp(root))
  }

  exp(grid[which.min(abs(values))])
}

mc_format_metric <- function(x, scale = c("identity", "ratio", "rate", "count")) {
  scale <- match.arg(scale)

  if (scale == "rate") {
    return(scales::percent(x, accuracy = 0.1))
  }

  sprintf("%.2f", x)
}

mc_format_interval <- function(interval, scale = c("identity", "ratio", "rate", "count")) {
  scale <- match.arg(scale)
  paste(mc_format_metric(interval[1], scale), mc_format_metric(interval[2], scale), sep = " to ")
}
