test_that("gss_svy() matches a design made directly with survey", {
  skip_if_not_installed("srvyr")
  withr::local_options(survey.lonely.psu = "adjust")
  gss24 <- load_gss_data("gss_sub") |>
    dplyr::filter(year == 2024) |>
    dplyr::mutate(agree = as.numeric(fefam <= 2))

  out <- gss_svy(gss24)
  expect_s3_class(out, "tbl_svy")

  plain <- as.data.frame(lapply(
    gss24[c("vpsu", "vstrat", "wtssps", "agree")],
    as.numeric
  ))
  expected <- survey::svydesign(
    ids = ~vpsu,
    strata = ~vstrat,
    weights = ~wtssps,
    nest = TRUE,
    data = plain
  )
  expect_equal(
    survey::svymean(~agree, out, na.rm = TRUE),
    survey::svymean(~agree, expected, na.rm = TRUE),
    ignore_attr = TRUE
  )
})

test_that("gss_svy() drops rows with no design information", {
  skip_if_not_installed("srvyr")
  gss_sub <- load_gss_data("gss_sub")
  expect_message(out <- gss_svy(gss_sub), "Dropped 4,601 rows")
  expect_equal(min(as.numeric(out$variables$year)), 1975)
})

test_that("gss_svy() accepts another weight", {
  skip_if_not_installed("srvyr")
  gss18 <- load_gss_data("gss_sub") |> dplyr::filter(year == 2018)
  out <- gss_svy(gss18, weight = wtssall)
  expect_equal(
    unname(stats::weights(out)),
    as.numeric(gss18$wtssall)
  )
})

test_that("gss_svy() has informative errors", {
  skip_if_not_installed("srvyr")
  gss_sub <- load_gss_data("gss_sub")
  expect_error(gss_svy(gss_sub["year"]), "vpsu")
  expect_error(gss_svy(gss_sub, weight = nope), "nope")
  expect_error(
    gss_svy(dplyr::filter(gss_sub, year == 1972)),
    "No rows in"
  )
})
