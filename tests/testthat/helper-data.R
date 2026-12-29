load_gss_data <- function(name) {
  env <- new.env()
  utils::data(list = name, package = "gssr", envir = env)
  env[[name]]
}

# Write a zipped Stata file laid out like NORC's and return its file:// URL base
local_gss_archive <- function(year, subdir = NULL, env = parent.frame()) {
  skip_if(Sys.which("zip") == "", "zip is not available")

  root <- withr::local_tempdir(.local_envir = env)
  withr::local_dir(root)

  dta <- paste0("GSS", year, ".dta")
  if (!is.null(subdir)) {
    dir.create(subdir)
    dta <- file.path(subdir, dta)
    writeLines("notes", file.path(subdir, "Release Notes.pdf"))
  }

  haven::write_dta(tibble::tibble(year = year, id = 1:3), dta)
  utils::zip(
    paste0(year, "_stata.zip"),
    if (is.null(subdir)) dta else subdir,
    flags = "-rq"
  )

  paste0("file://", normalizePath(root, winslash = "/"), "/")
}
