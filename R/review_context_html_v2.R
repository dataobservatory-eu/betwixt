#' Render a wide review table
#' @keywords internal
#' @noRd
review_context_html_v2 <- function(
  context,
  cols = NULL,
  subheadings = NULL,
  row_comment = FALSE,
  input_link_target = "blank"
) {
  render_manifest(
    template = system.file(
      "templates", "partials", "review-wide.mustache",
      package = "betwixt",
      mustWork = TRUE
    ),
    partials = list(
      assertion = readLines(
        system.file(
          "templates", "partials", "assertion.mustache",
          package = "betwixt",
          mustWork = TRUE
        ),
        encoding = "UTF-8"
      )
    ),
    context = prepare_wide_review_context(
      context,
      cols = cols,
      subheadings = subheadings,
      row_comment = row_comment,
      input_link_target = input_link_target
    )
  )
}
