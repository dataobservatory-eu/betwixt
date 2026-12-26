#' Assemble a standalone HTML review document
#' @keywords internal
assemble_review_html_v2 <- function(
    title,
    description,
    table_html,
    css,
    js,
    reviewer_name,
    reviewer_iri,
    project_id,
    table_id,
    table_iri,
    sequence,
    original_filename,
    original_created_at,
    filename_stem,
    review_comment_html,
    provenance_footer
) {
  render_manifest(
    title = title,
    description = description,
    template = system.file(
      "templates", "betwixt-review.mustache",
      package = "betwixt",
      mustWork = TRUE
    ),
    partials = list(),
    context = list(
      table_html = table_html,
      review_css = css,
      review_js = js,
      reviewer_name = reviewer_name,
      reviewer_iri = reviewer_iri,
      project_id = project_id,
      table_id = table_id,
      table_iri = table_iri,
      sequence = as.character(sequence),
      original_filename = original_filename,
      original_created_at = original_created_at,
      filename_stem = filename_stem,
      review_comment_html = review_comment_html,
      provenance_footer = provenance_footer
    )
  )
}
