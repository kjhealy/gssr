# Create a survey design from GSS data

`gss_svy()` converts GSS data to a
[srvyr](http://gdfe.co/srvyr/reference/as_survey_design.md) survey
object. It uses the design variables in the cumulative data file. These
are `vpsu` (the primary sampling unit, or PSU) and `vstrat` (the
stratum). PSUs are nested in strata.

## Usage

``` r
gss_svy(data, weight = wtssps)
```

## Arguments

- data:

  A tibble of GSS data, such as `gss_all` or some of its columns. It
  must contain `vpsu`, `vstrat`, and the weight variable.

- weight:

  The name of the weight variable, without quotes. Defaults to `wtssps`.

## Value

A `tbl_svy` object.

## Details

Recode variables before you call `gss_svy()`. Then use srvyr functions,
such as `group_by()` and `summarize()`, on the result.

## Weights

The default weight is `wtssps`, the person post-stratification weight.
It is available for all years. The weight `wtssnrps` also adjusts for
nonresponse. It is available from 2004. The weight `wtssall` is
available until 2018. See the GSS Codebook for advice about weights.

## Missing design information

`gss_svy()` removes rows that have no weight, `vpsu`, or `vstrat`, and
shows a message. The GSS has no design variables for 1972, 1973, and
1974. The result does not include those years.

## Subgroups

To analyze a subgroup, create the survey design first. Then use
[`filter()`](https://rdrr.io/r/stats/filter.html) on the result. If you
remove cases before you create the design, the standard errors can be
incorrect.

## Strata with one PSU

The survey package gives an error when it calculates a variance for a
stratum with only one PSU. There is one such stratum in 1993. Subgroups
can also have them. To prevent the error, set
`options(survey.lonely.psu = "adjust")`.

## Examples

``` r
data(gss_sub)

options(survey.lonely.psu = "adjust")

gss_sub |>
  dplyr::mutate(fefam = haven::as_factor(haven::zap_missing(fefam))) |>
  gss_svy() |>
  dplyr::filter(year == 2024, !is.na(fefam)) |>
  dplyr::group_by(fefam) |>
  dplyr::summarize(prop = srvyr::survey_mean())
#> ! Dropped 4,601 rows missing `vpsu`, `vstrat`, or `wtssps`.
#> # A tibble: 4 × 3
#>   fefam               prop prop_se
#>   <fct>              <dbl>   <dbl>
#> 1 strongly agree    0.0892 0.00988
#> 2 agree             0.229  0.0145 
#> 3 disagree          0.412  0.0172 
#> 4 strongly disagree 0.270  0.0156 
```
