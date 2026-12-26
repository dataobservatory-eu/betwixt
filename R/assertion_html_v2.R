#' Render a semantic assertion
#' @keywords internal
#' @noRd
assertion_html_v2 <- function(assertion) {
  render_manifest(
    template = system.file(
      "templates", "partials", "assertion.mustache",
      package = "betwixt",
      mustWork = TRUE
    ),
    context = prepare_assertion_context(assertion)
  )
}
