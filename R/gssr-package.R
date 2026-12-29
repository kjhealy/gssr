#' @importFrom curl curl_download
NULL

#' @importFrom tibble tibble
NULL

#' @importFrom fs dir_create file_copy path
NULL

#' @importFrom haven read_stata
NULL

#' @importFrom magrittr %>%
#' @export
magrittr::`%>%`


#' @keywords internal
"_PACKAGE"

# The following block is used by usethis to automatically manage
# roxygen namespace tags. Modify with care!
## usethis namespace: start
## usethis namespace: end
NULL


#' @title fmt_nc
#' @description Format fmt_nc in df
#' @param x df
#' @return formatted string
#' @details use in fn documentation
#' @keywords internal
#' @examples
#' \dontrun{
#' if(interactive()){
#'  #EXAMPLE1
#'  }
#' }
#' @rdname fmt_nc
#' @author Kieran Healy
fmt_nc <- function(x) {
  prettyNum(ncol(x), big.mark = ",", scientific = FALSE)
}

#' @title fmt_nr
#' @name fmt_nr
#' @description Format fmt_nr in df
#' @param x df
#' @return formatted string
#' @details use in fn documentation
#' @keywords internal
#' @author Kieran Healy
#' @examples
#' \dontrun{
#' if(interactive()){
#'  #EXAMPLE1
#'  }
#' }
fmt_nr <- function(x) {
  prettyNum(nrow(x), big.mark = ",", scientific = FALSE)
}


#' Get whether a question was asked
#'
#' `get_asked()` returns `TRUE` if there is at least one valid response. Tagged
#' missing values, such as `NA(i)` ("inapplicable"), are not valid responses.
#'
#' @name get_asked
#'
#' @param x The GSS variable being assessed
#'
#' @return TRUE or FALSE depending on whether it passes the test
#'
#' @keywords internal
get_asked <- function(x) {
  any(!is.na(x))
}


#' What years was a particular question asked in the GSS?
#'
#' @title gss_which_years
#' @name gss_which_years
#' @description See which years a particular question was asked in the GSS.
#'
#' @param data A tibble of data, usually `gss_all`
#' @param variable The variable or variables we want to check. Provide variables in tidyselect style, i.e. unquoted, and for multiple variables enclose unquoted in c()
#' @param year The grouping variable; defaults to and should always be `year`
#' @return A tibble showing whether the question or questions were asked in each of the GSS years
#' @export
#'
#' @examples
#' \dontrun{
#' data(gss_all)
#' gss_all %>%
#'   gss_which_years(fefam)
#'
#' gss_all %>%
#'   gss_which_years(c(industry, indus80, wrkgovt, commute))
#' }
gss_which_years <- function(data, variable, year = year) {
  data %>%
    dplyr::select({{ year }}, {{ variable }}) %>%
    dplyr::group_by({{ year }}) %>%
    dplyr::summarize(
      dplyr::across(dplyr::everything(), get_asked),
      .groups = "drop"
    )
}


#' (DEPRECATED) What years was a particular question asked in the GSS?
#'
#' This function is deprecated. Use `gss_which_years()` instead.
#'
#' @name gss_get_years
#' @export
#' @keywords internal
gss_get_years <- function() {
  message("This function is deprecated. Use `gss_which_years()` instead.")
}


#' Download GSS data file for a single year from NORC
#'
#' Use `gss_get_yr()` to get GSS data for a single year from
#' NORC's GSS website (where it is available as a zipped Stata file)
#' and put it directly into a tibble.
#'
#' @param year The desired GSS survey year, as a number (i.e., not in quotes). Defaults to 2024.
#' @param url Location of the file. Defaults to the current NORC URL for Stata files.
#' @param fname Non-year filename component. Defaults to '_stata'. Usually should not be changed.
#' @param ext File name extension. Defaults to 'zip'. Usually should not be changed.
#' @param dest If `save_file` is "y", the directory to put the file in. Defaults to `data-raw` in the current directory. The function creates the directory if it does not exist.
#' @param save_file Save the data file as well as loading it as an object. Defaults to 'n'.
#'
#' @return A tibble with the requested year's GSS data.
#' @name gss_get_yr
#' @export
#'
#' @examples
#' \donttest{
#' gss80 <- gss_get_yr(1980)
#' }
gss_get_yr <- function(
  year = 2024,
  url = "https://gss.norc.org/documents/stata/",
  fname = "_stata",
  ext = "zip",
  dest = "data-raw/",
  save_file = c("n", "y")
) {
  check_gss_year(year)
  save_file <- match.arg(save_file)

  zip_name <- paste0(year, fname, ".", ext)
  target <- paste0(url, zip_name)
  message("Fetching: ", target)

  tf <- tempfile(fileext = paste0(".", ext))
  on.exit(unlink(tf), add = TRUE)
  curl::curl_download(target, tf)

  if (save_file == "y") {
    fs::dir_create(dest)
    fs::file_copy(tf, fs::path(dest, zip_name))
  }

  read_zipped_dta(tf)
}

gss_years <- c(
  1972:1978,
  1980,
  1982:1991,
  1993,
  seq(1994, 2018, 2),
  2021,
  2022,
  2024
)

check_gss_year <- function(year, call = rlang::caller_env()) {
  if (length(year) != 1 || !year %in% gss_years) {
    cli::cli_abort(
      c(
        "{.arg year} must be a single GSS survey year.",
        "x" = "There is no GSS data file for {.val {year}}.",
        "i" = "Available years: {.val {gss_years}}."
      ),
      call = call
    )
  }
}

# Extract the archive before reading: haven 2.6.0 and later do not read
# compressed files. Some archives also hold PDFs and use a subdirectory.
read_zipped_dta <- function(path, call = rlang::caller_env()) {
  files <- utils::unzip(path, list = TRUE)$Name
  dta <- files[grepl("\\.dta$", files, ignore.case = TRUE)]

  if (length(dta) != 1) {
    cli::cli_abort(
      "Expected one Stata file in the downloaded archive, not {length(dta)}.",
      call = call
    )
  }

  exdir <- tempfile("gssr-")
  on.exit(unlink(exdir, recursive = TRUE), add = TRUE)
  haven::read_stata(utils::unzip(path, files = dta, exdir = exdir))
}
