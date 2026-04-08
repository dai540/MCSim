#' Simulate a single forecast
#'
#' @param spec A forecast specification from [get_forecast_spec()].
#' @param n_draws Number of Monte Carlo draws.
#' @param seed Random seed.
#' @param overrides Named list of emulator parameter overrides.
#'
#' @return A list containing draw-level output, summary metrics, and
#'   plotting components.
#' @export
simulate_forecast <- function(spec, n_draws = 4000, seed = 123, overrides = list()) {
  spec <- mc_apply_overrides(spec, overrides)

  switch(
    spec$archetype,
    tte = simulate_tte_forecast(spec, n_draws = n_draws, seed = seed),
    binary = simulate_binary_forecast(spec, n_draws = n_draws, seed = seed),
    continuous = simulate_continuous_forecast(spec, n_draws = n_draws, seed = seed),
    stop("Unsupported archetype: ", spec$archetype, call. = FALSE)
  )
}
