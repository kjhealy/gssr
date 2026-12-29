## Ingest the panel datasets

library(tidyverse)
library(here)

source(here("data-raw", "helpers.R"))

## 2020 panel (wide). Respondent ids and years are not labelled vectors.
gss_panel20 <- read_norc("old", "gss2020panel_r1a.dta") |>
  mutate(
    yearid = as.character(yearid),
    across(c(year_1a, year_1b, year_2), as.integer)
  )

## Three-wave panels (long)

# `letin1a` (2006) and `vetyear2` (2008) appear without a wave suffix as well as
# with one. The extra copies have only leftover missing-value codes: drop them.
gss_panel06_long <- read_norc("old", "GSS_panel06w123_R6a-stata.dta") |>
  select(-letin1a) |>
  panel_to_long()

gss_panel08_long <- read_norc("old", "GSS_panel08w123_R6-stata.dta") |>
  select(-vetyear2) |>
  panel_to_long()

gss_panel10_long <- read_norc("old", "GSS_panel10w123_R6-stata.dta") |>
  panel_to_long()

## Save out
usethis::use_data(
  gss_panel20,
  gss_panel06_long,
  gss_panel08_long,
  gss_panel10_long,
  overwrite = TRUE,
  compress = "xz"
)
