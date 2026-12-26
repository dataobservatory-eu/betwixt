#' Render a wide Betwixt review table
#'
#' @description
#' Renders a prepared Betwixt review context as an interactive HTML
#' table using Mustache templates.
#'
#' The function separates the semantic and structural representation of
#' a review from its human-readable manifestation. Presentation-specific
#' information is prepared by `prepare_wide_review_context()` and passed
#' to `render_manifest()`.
#'
#' @details
#' In the wide review representation, semantic predicates are associated
#' with column identities, and individual candidate assertions occupy
#' identifiable positions within observational rows. The manifestation
#' preserves these structural relationships without imposing an additional
#' domain-specific semantic model.
#'
#' The review table presents supplied input resources, descriptive fields,
#' candidate assertions, contextual information and review controls.
#' Input media are displayed inline, while other input resources are
#' presented as hyperlinks. Multiple resources can accompany an individual
#' observation.
#'
#' Primary and alternative labels and descriptions are rendered as editable
#' fields. Alternative descriptive columns are included only when
#' corresponding information is present in the review context.
#'
#' Individual assertions are manifested through a reusable assertion
#' template. Their presentation depends on the available candidate values,
#' permitted ranges and definitions. Controlled ranges are presented
#' through selection controls, resolved entities through hyperlinks,
#' and unresolved entities through editable controls.
#'
#' Reserved semantic responses and assertion qualification controls
#' retain their meanings independently of their visual presentation.
#'
#' Original candidate values and their structural coordinates are retained
#' in machine-readable HTML attributes independently of subsequent
#' reviewer edits. These attributes support the reconstruction of candidate
#' and reviewed states when a persisted review is read.
#'
#' Contextual information remains display-only and does not receive
#' assertion qualifications. Candidate provenance is retained in
#' machine-readable form independently of its visible presentation
#' elsewhere in the review document.
#'
#' The function uses a wide-table Mustache template and a reusable
#' assertion partial. CSS, JavaScript and document-level metadata are
#' incorporated separately during document assembly.
#'
#' The function does not modify the source candidate dataset, validate
#' semantic assertions, execute interactive behaviour, or write files.
#'
#' @param context A renderer-neutral review context produced by
#'   `prepare_review_context()`.
#' @param cols Optional named character vector specifying presentation
#'   labels for assertion-bearing and contextual columns.
#' @param subheadings Optional named character vector specifying
#'   supplementary presentation headings for assertion-bearing columns.
#' @param row_comment Logical indicating whether each review row should
#'   include an optional reviewer comment field. Defaults to `FALSE`.
#' @param input_link_target Character string specifying how input resource
#'   links are opened. `"blank"` opens resources in a new browser tab;
#'   `"modal"` opens resources within an embedded viewer.
#'
#' @return A character string containing the HTML manifestation of the
#'   wide review table and its machine-readable candidate provenance.
#'
#' @seealso `prepare_review_context()`, `prepare_wide_review_context()`,
#'   `prepare_assertion_context()`, `render_manifest()`,
#'   `assemble_review_html()`, `read_review()`
#'
#' @keywords internal
#' @noRd
review_context_html <- function(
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
