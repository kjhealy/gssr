# Get whether a question was asked

`get_asked()` returns `TRUE` if there is at least one valid response.
Tagged missing values, such as `NA(i)` ("inapplicable"), are not valid
responses.

## Usage

``` r
get_asked(x)
```

## Arguments

- x:

  The GSS variable being assessed

## Value

TRUE or FALSE depending on whether it passes the test
