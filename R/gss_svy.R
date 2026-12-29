#' Create a survey design from GSS data
#'
#' `gss_svy()` converts GSS data to a [srvyr][srvyr::as_survey_design] survey
#' object. It uses the design variables in the cumulative data file. These are
#' `vpsu` (the primary sampling unit, or PSU) and `vstrat` (the stratum). PSUs
#' are nested in strata.
#'
#' Recode variables before you call `gss_svy()`. Then use srvyr functions, such
#' as `group_by()` and `summarize()`, on the result.
#'
#' @section Weights:
#' The default weight is `wtssps`, the person post-stratification weight. It is
#' available for all years. The weight `wtssnrps` also adjusts for nonresponse.
#' It is available from 2004. The weight `wtssall` is available until 2018. See
#' the GSS Codebook for advice about weights.
#'
#' @section Missing design information:
#' `gss_svy()` removes rows that have no weight, `vpsu`, or `vstrat`, and shows a
#' message. The GSS has no design variables for 1972, 1973, and 1974. The result
#' does not include those years.
#'
#' @section Subgroups:
#' To analyze a subgroup, create the survey design first. Then use `filter()` on
#' the result. If you remove cases before you create the design, the standard
#' errors can be incorrect.
#'
#' @section Strata with one PSU:
#' The survey package gives an error when it calculates a variance for a stratum
#' with only one PSU. There is one such stratum in 1993. Subgroups can also have
#' them. To prevent the error, set `options(survey.lonely.psu = "adjust")`.
#'
#' @param data A tibble of GSS data, such as `gss_all` or some of its columns. It
#'   must contain `vpsu`, `vstrat`, and the weight variable.
#' @param weight The name of the weight variable, without quotes. Defaults to
#'   `wtssps`.
#'
#' @return A `tbl_svy` object.
#' @export
#'
#' @examplesIf rlang::is_installed("srvyr")
#' data(gss_sub)
#'
#' options(survey.lonely.psu = "adjust")
#'
#' gss_sub |>
#'   dplyr::mutate(fefam = haven::as_factor(haven::zap_missing(fefam))) |>
#'   gss_svy() |>
#'   dplyr::filter(year == 2024, !is.na(fefam)) |>
#'   dplyr::group_by(fefam) |>
#'   dplyr::summarize(prop = srvyr::survey_mean())
gss_svy <- function(data, weight = wtssps) {
  rlang::check_installed("srvyr", reason = "to create a survey design.")

  weight <- rlang::as_name(rlang::ensym(weight))
  design_vars <- c("vpsu", "vstrat", weight)

  missing_vars <- setdiff(design_vars, names(data))
  if (length(missing_vars) > 0) {
    cli::cli_abort(c(
      "{.arg data} must have the survey design variables.",
      "x" = "Not found: {.var {missing_vars}}."
    ))
  }

  # Labelled vectors are not needed here and survey does not expect them
  data[design_vars] <- lapply(
    data[design_vars],
    \(x) as.double(haven::zap_labels(x))
  )

  usable <- stats::complete.cases(as.data.frame(data[design_vars]))
  if (!any(usable)) {
    cli::cli_abort(
      "No rows in {.arg data} have both design information and {.var {weight}}."
    )
  }
  if (!all(usable)) {
    n_dropped <- format(sum(!usable), big.mark = ",")
    cli::cli_inform(c(
      "!" = "Dropped {n_dropped} row{cli::qty(sum(!usable))}{?s} missing {.var vpsu}, {.var vstrat}, or {.var {weight}}."
    ))
  }

  srvyr::as_survey_design(
    data[usable, ],
    ids = "vpsu",
    strata = "vstrat",
    weights = dplyr::all_of(weight),
    nest = TRUE
  )
}

# The default for `weight` in gss_svy() is a column name
utils::globalVariables("wtssps")
