##' .onAttach
##'
##' A message shown when attaching the package, to make clear what the
##'     main data objects are.
##' @title .onAttach
##' @param libname gssr
##' @param pkgname gssr
##' @return Message
##' @author Kieran Healy
##' @keywords internal
.onAttach <- function(libname, pkgname) {
  packageStartupMessage(
    "Package loaded. To attach the GSS data, type data(gss_all) at the console.\nFor the panel data, type e.g. data(gss_panel08_long).\nFor the codebook and for help on GSS variables, install and load the gssrdoc package."
  )
}
