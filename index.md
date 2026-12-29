# gssr ![](reference/figures/gssr.png)

The General Social Survey Cumulative Data (1972-2024, release 3a) and
Panel Data files packaged for easy use in R. The companion package to
[gssr](https://github.com/kjhealy/gssr) is
[gssrdoc](https://kjhealy.github.io/gssrdoc), which integrates the GSS
codebook into R’s help system. I recommend you install both packages.

![](reference/figures/fefam_svy.png)

## Installation

[gssr](https://github.com/kjhealy/gssr) is a data package, bundling
several datasets into a convenient format. The relatively large size of
the data in the package means it is not suitable for hosting on
[CRAN](https://cran.r-project.org/), the core R package repository. The
same is true of `{gssrdoc}`.

### Install via R-Universe

My [R Universe](https://kjhealy.r-universe.dev/) provides binary
packages for [gssr](https://github.com/kjhealy/gssr) and `{gssrdoc}`. To
install both packages, copy and paste the following code to the R
console:

``` r

# Install 'gssr' from 'ropensci' universe
install.packages('gssr', repos =
  c('https://kjhealy.r-universe.dev', 'https://cloud.r-project.org'))

# Also recommended: install 'gssrdoc' as well
install.packages('gssrdoc', repos =
  c('https://kjhealy.r-universe.dev', 'https://cloud.r-project.org'))
```

Because the packages have dependencies that are on CRAN, we add CRAN as
well as the R Universe to the `repos` argument.

The binary packages will install noticeably quicker than building the
package from source. Plus, you can use
[`install.packages()`](https://rdrr.io/r/utils/install.packages.html)
directly.

### Install direct from GitHub

You can also install gssr from [GitHub](https://github.com/kjhealy/gssr)
with:

``` r

remotes::install_github("kjhealy/gssr")
```

## Loading the data

``` r

library(gssr)
#> Package loaded. To attach the GSS data, type data(gss_all) at the console.
#> For the panel data, type e.g. data(gss_panel08_long).
#> For the codebook and for help on GSS variables, install and load the gssrdoc package.
```

### Single GSS years

You can get the data for any single GSS year by using
[`gss_get_yr()`](https://kjhealy.github.io/gssr/reference/gss_get_yr.md)
to download it from NORC and put it directly into a tibble.

``` r

gss18 <- gss_get_yr(2018)
#> Fetching: https://gss.norc.org/documents/stata/2018_stata.zip

gss18
#> # A tibble: 2,348 × 1,146
#>    year         id wrkstat   hrs1        hrs2        evwork      wrkslf  wrkgovt
#>    <dbl+lbl> <dbl> <dbl+lbl> <dbl+lbl>   <dbl+lbl>   <dbl+lbl>   <dbl+l> <dbl+l>
#>  1 2018          1 3 [with … NA(i) [iap]    41       NA(i) [iap] 2 [som… 2 [pri…
#>  2 2018          2 5 [retir… NA(i) [iap] NA(i) [iap]     1 [yes] 2 [som… 2 [pri…
#>  3 2018          3 1 [worki…    40       NA(i) [iap] NA(i) [iap] 2 [som… 2 [pri…
#>  4 2018          4 1 [worki…    40       NA(i) [iap] NA(i) [iap] 2 [som… 2 [pri…
#>  5 2018          5 5 [retir… NA(i) [iap] NA(i) [iap]     1 [yes] 2 [som… 2 [pri…
#>  6 2018          6 5 [retir… NA(i) [iap] NA(i) [iap]     1 [yes] 2 [som… 2 [pri…
#>  7 2018          7 1 [worki…    35       NA(i) [iap] NA(i) [iap] 2 [som… 1 [gov…
#>  8 2018          8 1 [worki…    89 [89+… NA(i) [iap] NA(i) [iap] 2 [som… 2 [pri…
#>  9 2018          9 1 [worki…    40       NA(i) [iap] NA(i) [iap] 1 [sel… 2 [pri…
#> 10 2018         10 1 [worki…    40       NA(i) [iap] NA(i) [iap] 2 [som… 2 [pri…
#> # ℹ 2,338 more rows
#> # ℹ 1,138 more variables: occ10 <dbl+lbl>, prestg10 <dbl+lbl>,
#> #   prestg105plus <dbl+lbl>, indus10 <dbl+lbl>, marital <dbl+lbl>,
#> #   martype <dbl+lbl>, divorce <dbl+lbl>, widowed <dbl+lbl>,
#> #   spwrksta <dbl+lbl>, sphrs1 <dbl+lbl>, sphrs2 <dbl+lbl>, spevwork <dbl+lbl>,
#> #   cowrksta <dbl+lbl>, cowrkslf <dbl+lbl>, coevwork <dbl+lbl>,
#> #   cohrs1 <dbl+lbl>, cohrs2 <dbl+lbl>, spwrkslf <dbl+lbl>, …
```

### The Cumulative Data File

The GSS cumulative data file is large. It is included in`gssr` but not
loaded by default when you invoke the package. (That is, `gssr` does not
use R’s “lazy loading” facility. The data file is too big to do this
without error.) To load it (or the other) datasets, first load the
library and then use [`data()`](https://rdrr.io/r/utils/data.html) to
make the data available. For example, load the cumulative GSS file like
this:

``` r

data(gss_all)
```

This will take a moment. Once it is ready, the `gss_all` object is
available to use in the usual way:

``` r

gss_all
#> # A tibble: 75,699 × 6,943
#>    year         id wrkstat    hrs1        hrs2        evwork      occ   prestige
#>    <dbl+lbl> <dbl> <dbl+lbl>  <dbl+lbl>   <dbl+lbl>   <dbl+lbl>   <dbl> <dbl+lb>
#>  1 1972          1 1 [workin… NA(i) [iap] NA(i) [iap] NA(i) [iap] 205   50      
#>  2 1972          2 5 [retire… NA(i) [iap] NA(i) [iap]     1 [yes] 441   45      
#>  3 1972          3 2 [workin… NA(i) [iap] NA(i) [iap] NA(i) [iap] 270   44      
#>  4 1972          4 1 [workin… NA(i) [iap] NA(i) [iap] NA(i) [iap]   1   57      
#>  5 1972          5 7 [keepin… NA(i) [iap] NA(i) [iap]     1 [yes] 385   40      
#>  6 1972          6 1 [workin… NA(i) [iap] NA(i) [iap] NA(i) [iap] 281   49      
#>  7 1972          7 1 [workin… NA(i) [iap] NA(i) [iap] NA(i) [iap] 522   41      
#>  8 1972          8 1 [workin… NA(i) [iap] NA(i) [iap] NA(i) [iap] 314   36      
#>  9 1972          9 2 [workin… NA(i) [iap] NA(i) [iap] NA(i) [iap] 912   26      
#> 10 1972         10 1 [workin… NA(i) [iap] NA(i) [iap] NA(i) [iap] 984   18      
#> # ℹ 75,689 more rows
#> # ℹ 6,935 more variables: wrkslf <dbl+lbl>, wrkgovt <dbl+lbl>,
#> #   commute <dbl+lbl>, industry <dbl+lbl>, occ80 <dbl+lbl>, prestg80 <dbl+lbl>,
#> #   indus80 <dbl+lbl>, indus07 <dbl+lbl>, occonet <dbl+lbl>, found <dbl+lbl>,
#> #   occ10 <dbl+lbl>, occindv <dbl+lbl>, occstatus <dbl+lbl>, occtag <dbl+lbl>,
#> #   prestg10 <dbl+lbl>, prestg105plus <dbl+lbl>, indus10 <dbl+lbl>,
#> #   indstatus <dbl+lbl>, indtag <dbl+lbl>, marital <dbl+lbl>, …
```

## Integrated Help with `gssrdoc`

[gssr](https://github.com/kjhealy/gssr)’s companion package,
[gssrdoc](https://kjhealy.github.io/gssrdoc/) provides documentation for
all GSS variables in the cumulative data file via R’s help system. You
can browse variables by name in the package’s help file or type `?`
followed by the name of the variable at the console to get a standard R
help page containing information on the variable, the values it takes
and (in most cases) a crosstabulation of the variable’s values for each
year of the GSS. This facility is particularly convenient in an IDE such
as RStudio or Microsoft Visual Studio.

![](reference/figures/fefam_help.png)

## Which questions were asked in which years?

We often want to know which years a question or group of questions was
asked. We can find this out for one or more variables with
[`gss_which_years()`](https://kjhealy.github.io/gssr/reference/gss_which_years.md).

``` r

gss_which_years(gss_all, fefam)

#> # A tibble: 35 x 2
#>     year fefam
#>    <dbl> <lgl>
#>  1  1972 FALSE
#>  2  1973 FALSE
#>  3  1974 FALSE
#>  4  1975 FALSE
#>  5  1976 FALSE
#>  6  1977 TRUE 
#>  7  1978 FALSE
#>  8  1980 FALSE
#>  9  1982 FALSE
#> 10  1983 FALSE
#> # … with 25 more rows
  
```

When querying more than one variable, use
[`c()`](https://rdrr.io/r/base/c.html):

``` r
gss_all |> 
  gss_which_years(c(industry, indus80, wrkgovt, commute)) |> 
  print(n = Inf)

# A tibble: 35 × 5
   year      industry indus80 wrkgovt commute
   <dbl+lbl> <lgl>    <lgl>   <lgl>   <lgl>  
## 1972      TRUE     FALSE   FALSE   FALSE  
## 1973      TRUE     FALSE   FALSE   FALSE  
## 1974      TRUE     FALSE   FALSE   FALSE  
## 1975      TRUE     FALSE   FALSE   FALSE  
## 1976      TRUE     FALSE   FALSE   FALSE  
## 1977      TRUE     FALSE   FALSE   FALSE  
## 1978      TRUE     FALSE   FALSE   FALSE  
## 1980      TRUE     FALSE   FALSE   FALSE  
## 1982      TRUE     FALSE   FALSE   FALSE  
## 1983      TRUE     FALSE   FALSE   FALSE  
## 1984      TRUE     FALSE   FALSE   FALSE  
## 1985      TRUE     FALSE   TRUE    FALSE  
## 1986      TRUE     FALSE   TRUE    TRUE   
## 1987      TRUE     FALSE   FALSE   FALSE  
## 1988      TRUE     TRUE    FALSE   FALSE  
## 1989      TRUE     TRUE    FALSE   FALSE  
## 1990      TRUE     TRUE    FALSE   FALSE  
## 1991      FALSE    TRUE    FALSE   FALSE  
## 1993      FALSE    TRUE    FALSE   FALSE  
## 1994      FALSE    TRUE    FALSE   FALSE  
## 1996      FALSE    TRUE    FALSE   FALSE  
## 1998      FALSE    TRUE    FALSE   FALSE  
## 2000      FALSE    TRUE    TRUE    FALSE  
## 2002      FALSE    TRUE    TRUE    FALSE  
## 2004      FALSE    TRUE    TRUE    FALSE  
## 2006      FALSE    TRUE    TRUE    FALSE  
## 2008      FALSE    TRUE    TRUE    FALSE  
## 2010      FALSE    TRUE    TRUE    FALSE  
## 2012      FALSE    FALSE   TRUE    FALSE  
## 2014      FALSE    FALSE   TRUE    FALSE  
## 2016      FALSE    FALSE   TRUE    FALSE  
## 2018      FALSE    FALSE   TRUE    FALSE  
## 2021      FALSE    FALSE   FALSE   FALSE  
## 2022      FALSE    FALSE   FALSE   FALSE  
## 2024      FALSE    FALSE   FALSE   FALSE  
```

## Survey-weighted estimates

[`gss_svy()`](https://kjhealy.github.io/gssr/reference/gss_svy.md)
creates a survey design from GSS data. It uses the GSS weights, strata,
and primary sampling units. Use the result with the functions in the
[srvyr](https://github.com/gergness/srvyr) package. Recode variables
before you call
[`gss_svy()`](https://kjhealy.github.io/gssr/reference/gss_svy.md). To
select a subgroup, use [`filter()`](https://rdrr.io/r/stats/filter.html)
on the result.

``` r

data(gss_sub)

options(survey.lonely.psu = "adjust")

gss_sub |>
  mutate(fefam = haven::as_factor(haven::zap_missing(fefam))) |>
  gss_svy() |>
  filter(year == 2024, !is.na(fefam)) |>
  group_by(fefam) |>
  summarize(prop = srvyr::survey_mean())
#> # A tibble: 4 × 3
#>   fefam               prop prop_se
#>   <fct>              <dbl>   <dbl>
#> 1 strongly agree    0.0892 0.00988
#> 2 agree             0.229  0.0145 
#> 3 disagree          0.412  0.0172 
#> 4 strongly disagree 0.270  0.0156
```

## Panel data

In addition to the Cumulative Data File, the gssr package also includes
the GSS’s panel data. The current rotating panel design began in 2006. A
panel of respondents were interviewed that year and followed up on for
further interviews in 2008 and 2010. A second panel was interviewed
beginning in 2008, and was followed up on for further interviews in 2010
and 2012. And a third panel began in 2010, with follow-up interviews in
2012 and 2014. The `gssr` package provides three datasets, one for each
of three-wave panels. They are `gss_panel06_long`, `gss_panel08_long`,
and `gss_panel10_long`. The datasets are provided by the GSS in wide
format but (as their names suggest) they are packaged here in long
format. The 2020 panel is an exception to this, for reasons described
below. The variables are labelled vectors, as in the cumulative file.
They keep the numeric values, the value labels, and the codes for each
type of missing value. To convert a variable to a factor, use
[`haven::as_factor()`](https://forcats.tidyverse.org/reference/as_factor.html).
Conversion from long back to wide format is possible with the tools
provided in `panelr`.

The panel data objects must be loaded in the same way as the cumulative
data file, using [`data()`](https://rdrr.io/r/utils/data.html).

``` r

data("gss_panel06_long")

gss_panel06_long
#> # A tibble: 6,000 × 1,572
#>    firstid  wave ballot      form    formwt oversamp sampcode sample  samptype  
#>    <chr>   <dbl> <dbl+lbl>   <dbl+l>  <dbl>    <dbl> <dbl+lb> <dbl+l> <dbl+lbl> 
#>  1 0009        1 3 [ballot … 2 [alt…      1        1 501      9 [200… 2006 [200…
#>  2 0009        2 3 [ballot … 2 [alt…      1        1 501      9 [200… 2006 [200…
#>  3 0009        3 3 [ballot … 2 [alt…      1        1 501      9 [200… 2006 [200…
#>  4 0010        1 1 [ballot … 1 [sta…      1        1 501      9 [200… 2006 [200…
#>  5 0010        2 1 [ballot … 1 [sta…      1        1 501      9 [200… 2006 [200…
#>  6 0010        3 1 [ballot … 1 [sta…      1        1 501      9 [200… 2006 [200…
#>  7 0011        1 3 [ballot … 2 [alt…      1        1 501      9 [200… 2006 [200…
#>  8 0011        2 3 [ballot … 2 [alt…      1        1 501      9 [200… 2006 [200…
#>  9 0011        3 3 [ballot … 2 [alt…      1        1 501      9 [200… 2006 [200…
#> 10 0012        1 1 [ballot … 2 [alt…      1        1 501      9 [200… 2006 [200…
#> # ℹ 5,990 more rows
#> # ℹ 1,563 more variables: vstrat <dbl+lbl>, vpsu <dbl+lbl>, wtpan12 <dbl+lbl>,
#> #   wtpan123 <dbl+lbl>, wtpannr12 <dbl+lbl>, wtpannr123 <dbl+lbl>,
#> #   abany <dbl+lbl>, abdefect <dbl+lbl>, abhlth <dbl+lbl>, abnomore <dbl+lbl>,
#> #   abpoor <dbl+lbl>, abrape <dbl+lbl>, absingle <dbl+lbl>, accntsci <dbl+lbl>,
#> #   acqasian <dbl+lbl>, acqattnd <dbl+lbl>, acqblack <dbl+lbl>,
#> #   acqbrnda <dbl+lbl>, acqchild <dbl+lbl>, acqcohab <dbl+lbl>, …
```

Panel data objects are regular tibbles. You do not need to use `panelr`
to work with the data.

The column names in long format do not have wave identifiers. Rather,
`firstid` and `wave` variables track the cases. The `firstid` variable
is unique for every respondent in the panel and has no missing values.
The `wave` variable indexes responses from a given `firstid` panelist in
each wave (if observed). The `id` variable is from the GSS and indexes
individuals within waves.

``` r

data("gss_panel08_long")

gss_panel08_long  |>  
  select(firstid, wave, id, sex)
#> # A tibble: 6,069 × 4
#>    firstid  wave id          sex         
#>    <chr>   <dbl> <dbl+lbl>   <dbl+lbl>   
#>  1 0001        1     1           1 [male]
#>  2 0001        2  8001           1 [male]
#>  3 0001        3 NA(i) [IAP] NA(i) [IAP] 
#>  4 0002        1     2           1 [male]
#>  5 0002        2  8002           1 [male]
#>  6 0002        3  8001           1 [male]
#>  7 0003        1     3           1 [male]
#>  8 0003        2  8003           1 [male]
#>  9 0003        3  8002           1 [male]
#> 10 0004        1     4           1 [male]
#> # ℹ 6,059 more rows
```

We can look at attrition across waves with, e.g.:

``` r

gss_panel06_long |> 
  select(wave, id) |>
  group_by(wave) |>
  summarize(observed = n_distinct(id),
            missing = sum(is.na(id)))
#> # A tibble: 3 × 3
#>    wave observed missing
#>   <dbl>    <int>   <int>
#> 1     1     2000       0
#> 2     2     1537     464
#> 3     3     1277     724
```

## The 2020 Panel Data

The COVID-19 pandemic also affected the panel data design. In 2020, the
GSS was run as two studies; namely, (1) a panel re-interview of past
respondents from the 2016 and 2018 cross sectional GSS studies (referred
to as the 2016-2020 GSS Panel), and (2) an independent fresh
cross-sectional address-based sampling push to web study (referred to as
2020 cross-sectional survey). The `gssr` package provides the data for
the first study as `gss_panel20`. This study empaneled former 2016 and
2018 GSS respondents to answer a GSS questionnaire in 2020 (i.e., the
2016-2020 GSS panel). In the 2016-2020 GSS Panel, variables only contain
data from one of the three years. To differentiate between versions of
each variable, they have been appended with suffixes. Variables from
2016 (Wave 1a) have `_1a` appended, variables from 2018 (Wave 1b) have
`_1b` appended, and variables from 2020 (Wave 2) have `_2` appended.
Users can also track cases from 2016 and 2018, and reinterviews from
2020 with the variable `samptype`.

``` r

data("gss_panel20")
gss_panel20
#> # A tibble: 5,215 × 4,296
#>    samptype           yearid fileversion panstat wtssall_1a wtssall_1b wtssall_2
#>    <dbl+lbl>          <chr>  <chr>       <dbl+l>      <dbl>      <dbl>     <dbl>
#>  1 2016 [sample from… 20160… GSS 2020 P… 1 [sel…      0.957         NA     1.09 
#>  2 2016 [sample from… 20160… GSS 2020 P… 1 [sel…      0.478         NA     0.543
#>  3 2016 [sample from… 20160… GSS 2020 P… 0 [not…      0.957         NA    NA    
#>  4 2016 [sample from… 20160… GSS 2020 P… 1 [sel…      1.91          NA     2.17 
#>  5 2016 [sample from… 20160… GSS 2020 P… 0 [not…      1.44          NA    NA    
#>  6 2016 [sample from… 20160… GSS 2020 P… 2 [sel…      0.957         NA    NA    
#>  7 2016 [sample from… 20160… GSS 2020 P… 0 [not…      1.44          NA    NA    
#>  8 2016 [sample from… 20160… GSS 2020 P… 1 [sel…      0.957         NA     1.09 
#>  9 2016 [sample from… 20160… GSS 2020 P… 1 [sel…      0.957         NA     1.09 
#> 10 2016 [sample from… 20160… GSS 2020 P… 0 [not…      0.957         NA    NA    
#> # ℹ 5,205 more rows
#> # ℹ 4,289 more variables: wtssnr_1a <dbl>, wtssnr_1b <dbl>, wtssnr_2 <dbl>,
#> #   vstrat_1a <dbl>, vstrat_1b <dbl>, vstrat_2 <dbl>, vpsu_1a <dbl>,
#> #   vpsu_1b <dbl>, vpsu_2 <dbl>, year_1a <int>, year_1b <int>, year_2 <int>,
#> #   id_1a <dbl>, id_1b <dbl>, id_2 <dbl>, mar1_1a <dbl+lbl>, mar2_1a <dbl+lbl>,
#> #   mar3_1a <dbl+lbl>, mar4_1a <dbl+lbl>, mar5_1a <dbl+lbl>, mar6_1a <dbl+lbl>,
#> #   mar7_1a <dbl+lbl>, mar8_1a <dbl+lbl>, mar9_1a <dbl+lbl>, …
```

Unlike the other panels, these data are provided in wide format. Users
are strongly encouraged to read the [official
documentation](https://gss.norc.org/Documents/codebook/2016-2020%20GSS%20Panel%20Codebook%20-%20R1a.pdf)
at the NORC website.

## Official GSS Documentation

The [GSS Documentation
Page](https://gss.norc.org/us/en/gss/get-documentation.html) contains
links to extensive technical documentation for the survey, including the
[Codebook for the 1972-2024 R3a Cumulative
File](https://gss.norc.org/content/dam/gss/get-documentation/pdf/codebook/GSS%202024%20Codebook%20R3a.pdf)
and [What’s New in 2024
R3a](https://gss.norc.org/content/dam/gss/get-documentation/pdf/other/GSS%202024%20-%20Whats%20New%20R3a.pdf).

## Further details

The package is documented at <http://kjhealy.github.io/gssr/>. The GSS
homepage is at <http://gss.norc.org/>. While the `gssr` package
incorporates the publicly-available GSS cumulative data file, this
package is not associated with or endorsed by the National Opinion
Research Center or the General Social Survey.
