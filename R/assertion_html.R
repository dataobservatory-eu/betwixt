#' Render a semantic assertion
#' @keywords internal
#' @noRd
assertion_html <- function(assertion) {
  render_manifest(
    template = system.file(
      "templates", "partials", "assertion.mustache",
      package = "betwixt",
      mustWork = TRUE
    ),
    context = prepare_assertion_context(assertion)
  )
}
