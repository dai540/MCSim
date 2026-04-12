#' MCSim
#'
#' Minimal Monte Carlo reconstruction of public Warpspeed forecast summaries.
#'
#' The package ships compact built-in metadata and a generic interval-based
#' emulator. It is designed to stay small and transparent rather than mirror
#' every latent component of the original forecast pages.
#'
#' @keywords internal
"_PACKAGE"

.mcsim_extdata <- function(name) {
  installed <- system.file("extdata", name, package = "MCSim")
  if (nzchar(installed)) {
    return(installed)
  }

  file.path("inst", "extdata", name)
}

.mcsim_read_csv <- function(name) {
  utils::read.csv(
    .mcsim_extdata(name),
    stringsAsFactors = FALSE,
    na.strings = c("", "NA")
  )
}
