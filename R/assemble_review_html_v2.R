#' Assemble a standalone HTML review document
#'
#' @description
#' Assembles a standalone Betwixt review document from a rendered review
#' table, document metadata, provenance, and presentation resources
#' using a Mustache template.
#'
#' @details
#' Separates document manifestation from semantic context preparation
#' and table rendering. The document template determines the structure
#' of the resulting HTML, while embedded CSS and JavaScript provide its
#' visual presentation and interactive behaviour.
#'
#' Candidate provenance is supplied as structured information and
#' prepared for presentation by `prepare_provenance_footer()`.
#' The optional review-level comment is controlled by a logical flag.
#'
#' The function preserves the supplied project, table, artefact, and
#' review-state identifiers. It does not generate identifiers, validate
#' candidate assertions, execute JavaScript, or write files.
#'
#' @param title Character string giving the review title.
#' @param description Character string containing review instructions.
#' @param table_html Character string containing the rendered review table.
#' @param css Character string containing the CSS to embed.
#' @param js Character string containing the JavaScript to embed.
#' @param reviewer_name Character string identifying the reviewer by name.
#' @param reviewer_iri Character string containing the reviewer's IRI.
#' @param project_id Identifier of the broader knowledge production project.
#' @param table_id Identifier of the table across successive review states.
#' @param table_iri IRI identifying the candidate table.
#' @param sequence Non-negative integer identifying the review sequence.
#' @param original_filename Original filename of the review artefact.
#' @param original_created_at Original creation timestamp in ISO 8601 format.
#' @param filename_stem Base filename used when persisting review states.
#' @param review_comment Logical indicating whether a review-level comment
#'   field should be included.
#' @param provenance Optional named list of candidate provenance information.
#'
#' @return A character string containing the standalone HTML document.
#'
#' @seealso `render_manifest()`, `prepare_provenance_footer()`,
#'   `review_context_html_v2()`
#'
#' @keywords internal
#' @noRd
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
  review_comment = FALSE,
  provenance = NULL
) {
  # Prepare optional candidate provenance.
  has_provenance <- !is.null(provenance)

  provenance_items <- if (has_provenance) {
    prepare_provenance_footer(provenance)
  } else {
    list()
  }

  # Render the standalone review document.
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
      review_comment = review_comment,
      has_provenance = has_provenance,
      provenance_items = provenance_items
    )
  )
}
