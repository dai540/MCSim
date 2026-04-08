mcsim_catalog_path <- function() {
  mcsim_extdata_path("warpspeed_catalog.yml")
}

#' Read the Warpspeed forecast catalog
#'
#' Loads the YAML catalog that summarizes the 15 supplied Warpspeed PDF
#' forecasts and their emulator settings.
#'
#' @param path Path to the catalog YAML file.
#'
#' @return A list of forecast specifications.
#' @export
read_mcsim_catalog <- function(path = mcsim_catalog_path()) {
  suppressWarnings(yaml::read_yaml(path)$forecasts)
}

#' Get one forecast specification by id
#'
#' @param id A forecast id such as `"exp-amgn"`.
#' @param catalog A catalog returned by [read_mcsim_catalog()].
#'
#' @return A single forecast specification.
#' @export
get_forecast_spec <- function(id, catalog = read_mcsim_catalog()) {
  hit <- purrr::detect(catalog, function(x) identical(x$id, id))

  if (is.null(hit)) {
    stop("Unknown forecast id: ", id, call. = FALSE)
  }

  hit
}

#' List forecasts in tabular form
#'
#' @param catalog A catalog returned by [read_mcsim_catalog()].
#'
#' @return A tibble with one row per forecast.
#' @export
list_forecasts <- function(catalog = read_mcsim_catalog()) {
  tibble::tibble(
    id = purrr::map_chr(catalog, "id"),
    title = purrr::map_chr(catalog, "title"),
    archetype = purrr::map_chr(catalog, "archetype"),
    published_pos = purrr::map_dbl(catalog, ~ .x$headline$pos %||% NA_real_),
    primary_metric = purrr::map_chr(catalog, ~ .x$headline$primary_label %||% NA_character_),
    primary_value = purrr::map_dbl(catalog, ~ .x$headline$primary_value %||% NA_real_)
  )
}

mc_published_parameters <- function(spec) {
  params <- spec$published_parameters %||% list()
  if (!length(params)) {
    return(tibble::tibble(label = character(), value = character()))
  }

  tibble::tibble(
    label = purrr::map_chr(params, "label"),
    value = purrr::map_chr(params, ~ as.character(.x$value %||% ""))
  )
}

mc_apply_overrides <- function(spec, overrides = list()) {
  if (!length(overrides)) {
    return(spec)
  }

  for (name in names(overrides)) {
    spec$emulator[[name]] <- overrides[[name]]
  }

  spec
}
