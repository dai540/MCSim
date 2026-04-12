#' Read the built-in forecast catalog
#'
#' @return A `data.frame` with one row per forecast.
#' @export
read_mcsim_catalog <- function() {
  data <- .mcsim_read_csv("forecasts.csv")

  numeric_cols <- c(
    "target_pos",
    "primary_value",
    "primary_lower",
    "primary_upper",
    "alpha",
    "null_value"
  )

  for (column in numeric_cols) {
    data[[column]] <- as.numeric(data[[column]])
  }

  data
}

#' List forecasts in compact form
#'
#' @return A `data.frame` with the package's forecast index.
#' @export
list_forecasts <- function() {
  catalog <- read_mcsim_catalog()
  catalog[, c("id", "title", "archetype", "target_pos", "primary_label")]
}

#' Get one forecast record
#'
#' @param id Forecast identifier such as `"exp-goss"`.
#' @param catalog Optional catalog returned by [read_mcsim_catalog()].
#'
#' @return A one-row `data.frame`.
#' @export
get_forecast <- function(id, catalog = NULL) {
  if (is.null(catalog)) {
    catalog <- read_mcsim_catalog()
  }

  hit <- catalog[catalog$id == id, , drop = FALSE]
  if (nrow(hit) != 1L) {
    stop("Unknown forecast id: ", id, call. = FALSE)
  }

  rownames(hit) <- NULL
  hit
}
