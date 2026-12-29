## Functions shared by the data-raw scripts

# haven 2.6.0 replaced the `format.stata` attribute with S7 metadata objects.
# Convert back, so that the packaged data does not depend on the version of
# haven a user has installed.
use_legacy_meta <- function(df) {
  attr(df, "haven_meta") <- NULL
  df[] <- lapply(df, \(x) {
    meta <- attr(x, "haven_meta", exact = TRUE)
    if (!is.null(meta)) {
      attr(x, "haven_meta") <- NULL
      attr(x, "format.stata") <- meta@format
    }
    x
  })
  df
}

read_norc <- function(...) {
  haven::read_stata(here::here("data-raw", "norc", ...)) |>
    use_legacy_meta()
}

# A key for each label that keeps the different tagged NAs distinct
label_key <- function(labels) {
  ifelse(
    is.na(labels),
    paste0("NA_", haven::na_tag(labels)),
    as.character(as.double(labels))
  )
}

# Stack the versions of a variable from each wave. The value labels are the
# union of the labels in each wave. The variable label is from the first wave.
stack_waves <- function(cols) {
  values <- unlist(lapply(cols, as.double))
  labels <- do.call(c, lapply(unname(cols), attr, "labels", exact = TRUE))
  var_label <- unlist(lapply(cols, attr, "label", exact = TRUE))[1]
  format <- unlist(lapply(cols, attr, "format.stata", exact = TRUE))[1]

  if (!is.null(labels)) {
    labels <- labels[!duplicated(label_key(labels))]
    values <- haven::labelled(values, labels)
  }
  if (!is.null(var_label)) {
    # Labels start with the wide name, e.g. "wrkstat_1: labor force status"
    attr(values, "label") <- sub("^\\w+_[0-9]: *", "", unname(var_label))
  }
  attr(values, "format.stata") <- unname(format)
  values
}

# Turn a wide three-wave panel into a long one, with one row per respondent and
# wave. Columns named `x_1`, `x_2`, `x_3` become `x`; others are repeated.
panel_to_long <- function(wide, waves = 1:3) {
  names(wide) <- janitor::make_clean_names(names(wide))
  suffix <- paste0("_[", paste(waves, collapse = ""), "]$")
  varying <- grepl(suffix, names(wide))
  stems <- unique(sub(suffix, "", names(wide)[varying]))
  n <- nrow(wide)
  firstid <- stringr::str_pad(as.character(as.double(wide$id_1)), 4, pad = "0")

  stopifnot(
    "Respondent ids must be unique" = !anyDuplicated(firstid),
    "A stem duplicates a fixed column" = !any(stems %in% names(wide)[!varying])
  )

  # An absent wave is all missing
  long_vars <- lapply(rlang::set_names(stems), \(stem) {
    cols <- lapply(waves, \(w) {
      wide[[paste0(stem, "_", w)]] %||% rep(NA_real_, n)
    })
    stack_waves(cols)
  })
  fixed <- wide[rep(seq_len(n), times = length(waves)), !varying]

  tibble::tibble(
    firstid = rep(firstid, times = length(waves)),
    wave = rep(as.numeric(waves), each = n),
    fixed,
    !!!long_vars
  ) |>
    dplyr::arrange(firstid, wave)
}
