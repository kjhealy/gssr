test_that("gss_get_yr() reads an archive with the data at the top level", {
  url <- local_gss_archive(1972)

  expect_message(out <- gss_get_yr(1972, url = url), "Fetching")
  expect_s3_class(out, "tbl_df")
  expect_equal(as.numeric(out$year), rep(1972, 3))
})

test_that("gss_get_yr() reads an archive with a subdirectory and other files", {
  url <- local_gss_archive(2024, subdir = "2024")

  out <- suppressMessages(gss_get_yr(2024, url = url))
  expect_equal(dim(out), c(3, 2))
})

test_that("gss_get_yr() saves the file to `dest` only when asked", {
  url <- local_gss_archive(1972)
  dest <- file.path(withr::local_tempdir(), "new-dir")

  suppressMessages(gss_get_yr(1972, url = url, dest = dest))
  expect_false(dir.exists(dest))

  suppressMessages(
    gss_get_yr(1972, url = url, dest = dest, save_file = "y")
  )
  expect_equal(list.files(dest), "1972_stata.zip")
})

test_that("gss_get_yr() rejects years without a survey", {
  expect_error(gss_get_yr(1979), "must be a single GSS survey year")
  expect_error(gss_get_yr(c(1972, 1973)), "must be a single GSS survey year")
})

test_that("gss_get_yr() downloads from NORC", {
  skip_on_cran()
  skip_if_offline("gss.norc.org")

  gss72 <- suppressMessages(gss_get_yr(1972))
  expect_equal(nrow(gss72), 1613)

  gss21 <- suppressMessages(gss_get_yr(2021))
  expect_equal(nrow(gss21), 4032)
})

test_that("read_zipped_dta() errors when there is no Stata file", {
  skip_if(Sys.which("zip") == "", "zip is not available")
  withr::local_dir(withr::local_tempdir())
  writeLines("notes", "notes.txt")
  utils::zip("test.zip", "notes.txt", flags = "-q")

  expect_error(read_zipped_dta("test.zip"), "Expected one Stata file")
})

test_that("get_asked() is TRUE when there is any valid response", {
  expect_true(get_asked(c(1, 2, NA)))
  expect_true(get_asked(c(1, 1, 1)))
  expect_false(get_asked(c(NA, NA)))
})

test_that("get_asked() treats tagged missing values as missing", {
  x <- haven::labelled(
    haven::tagged_na("i", "d"),
    c(iap = haven::tagged_na("i"), "don't know" = haven::tagged_na("d"))
  )
  expect_false(get_asked(x))
})

test_that("gss_which_years() finds the years a question was asked", {
  gss_sub <- load_gss_data("gss_sub")
  out <- gss_which_years(gss_sub, fefam)

  expect_named(out, c("year", "fefam"))
  expect_equal(nrow(out), 35)
  asked <- as.numeric(out$year[out$fefam])
  expect_equal(head(asked, 4), c(1977, 1985, 1986, 1988))
  expect_equal(max(asked), 2024)
})

test_that("gss_which_years() handles several variables and constant values", {
  gss_sub <- load_gss_data("gss_sub")
  out <- gss_which_years(gss_sub, c(fefam, sample))

  expect_named(out, c("year", "fefam", "sample"))
  expect_true(all(out$sample))
})

test_that("gss_get_years() points to its replacement", {
  expect_message(gss_get_years(), "gss_which_years")
})
