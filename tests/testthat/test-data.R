test_that("gss_sub has the documented shape and keeps its labels", {
  gss_sub <- load_gss_data("gss_sub")

  expect_equal(dim(gss_sub), c(75699, 20))
  expect_equal(anyDuplicated(gss_sub[c("year", "id")]), 0)
  expect_s3_class(gss_sub$fefam, "haven_labelled")
  expect_true("strongly agree" %in% names(attr(gss_sub$fefam, "labels")))
  expect_setequal(
    unique(haven::na_tag(gss_sub$fefam[is.na(gss_sub$fefam)])),
    c("d", "i", "n", "s")
  )
})

test_that("gss_all has the documented shape and agrees with gss_sub", {
  skip_on_ci() # Needs about 4GB of memory
  gss_all <- load_gss_data("gss_all")
  gss_sub <- load_gss_data("gss_sub")

  expect_equal(dim(gss_all), c(75699, 6943))
  expect_equal(anyDuplicated(names(gss_all)), 0)
  expect_equal(anyDuplicated(gss_all[c("year", "id")]), 0)
  expect_setequal(unique(as.numeric(gss_all$year)), gss_years)

  strip <- \(df) lapply(df, as.double)
  expect_equal(strip(gss_all[names(gss_sub)]), strip(gss_sub))
})

test_that("three-wave panels have one row per respondent and wave", {
  panels <- list(
    gss_panel06_long = c(6000, 1572),
    gss_panel08_long = c(6069, 1243),
    gss_panel10_long = c(6132, 1191)
  )

  for (name in names(panels)) {
    panel <- load_gss_data(name)
    expect_equal(dim(panel), panels[[name]], info = name)
    expect_equal(
      anyDuplicated(panel[c("firstid", "wave")]),
      0,
      info = name
    )
    expect_true(all(table(panel$firstid) == 3), info = name)
  }
})

test_that("panel waves carry the matching survey year", {
  years <- list(
    gss_panel06_long = c(2006, 2008, 2010),
    gss_panel08_long = c(2008, 2010, 2012),
    gss_panel10_long = c(2010, 2012, 2014)
  )

  for (name in names(years)) {
    panel <- load_gss_data(name)
    observed <- unique(panel[!is.na(panel$year), c("wave", "year")])
    observed <- observed[order(observed$wave), ]
    expect_equal(
      as.numeric(observed$year),
      years[[name]],
      info = name
    )
  }
})

test_that("panel variables keep their values, labels, and missing codes", {
  panel <- load_gss_data("gss_panel06_long")

  first <- panel[panel$firstid == "0009", ]
  expect_equal(as.numeric(first$age), c(23, 25, 27))
  expect_s3_class(panel$homosex, "haven_labelled")
  expect_equal(attr(panel$wrkstat, "label"), "labor force status")
  expect_setequal(
    unique(haven::na_tag(panel$homosex[is.na(panel$homosex)])),
    c("d", "i", "n")
  )
})

test_that("data does not carry haven 2.6 metadata objects", {
  panel <- load_gss_data("gss_panel06_long")
  gss_sub <- load_gss_data("gss_sub")
  has_meta <- \(x) !is.null(attr(x, "haven_meta", exact = TRUE))

  expect_false(any(vapply(panel, has_meta, logical(1))))
  expect_false(any(vapply(gss_sub, has_meta, logical(1))))
  expect_equal(attr(gss_sub$fefam, "format.stata"), "%29.0g")
})

test_that("gss_panel20 has the documented shape", {
  gss_panel20 <- load_gss_data("gss_panel20")
  expect_equal(dim(gss_panel20), c(5215, 4296))
})
