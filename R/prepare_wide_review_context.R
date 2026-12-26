#' Prepare a wide review table for manifestation
#' @keywords internal
#' @noRd
prepare_wide_review_context <- function(
  context,
  cols = NULL,
  subheadings = NULL,
  row_comment = FALSE,
  input_link_target = "blank"
) {
  column_label <- function(x, labels) {
    if (is.null(labels) || !x %in% names(labels)) {
      return(x)
    }

    labels[[x]]
  }

  empty_if_missing <- function(x) {
    if (is.null(x) || is.na(x)) "" else as.character(x)
  }

  has_alternative <- function(field) {
    any(vapply(
      context$rows,
      function(row) {
        nzchar(empty_if_missing(row[[field]]))
      },
      logical(1)
    ))
  }

  assertion_headers <- lapply(
    context$candidate_columns,
    function(x) {
      subheading <- column_label(x, subheadings)

      list(
        heading = column_label(x, cols),
        subheading = subheading,
        has_subheading = !identical(subheading, x)
      )
    }
  )

  context_headers <- lapply(
    context$context_columns,
    function(x) {
      list(heading = column_label(x, cols))
    }
  )

  rows <- lapply(context$rows, function(row) {
    row$input_description <- empty_if_missing(
      row$input_description
    )

    row$input_media <- lapply(
      row$input_media_url,
      function(url) list(url = url)
    )

    row$input_links <- lapply(
      row$input_url,
      function(url) list(url = url)
    )

    row$label <- paste0(row$label)
    row$description <- paste0(row$description)

    row$alternative_label <- empty_if_missing(
      row$alternative_label
    )

    row$alternative_description <- empty_if_missing(
      row$alternative_description
    )

    row$assertions <- lapply(
      row$assertions,
      prepare_assertion_context
    )

    row$context <- lapply(row$context, function(item) {
      list(
        name = item$name,
        value = paste0(item$value)
      )
    })

    row
  })

  provenance_fields <- c(
    "data_manager",
    "data_manager_iri",
    "data_manager_email",
    "table_id",
    "generated_at",
    "software_agent",
    "software_version"
  )

  candidate_provenance <- lapply(
    provenance_fields,
    function(x) {
      list(
        name = x,
        value = paste0(context$provenance[[x]])
      )
    }
  )

  list(
    assertion_headers = assertion_headers,
    context_headers = context_headers,
    has_alternative_label = has_alternative(
      "alternative_label"
    ),
    has_alternative_description = has_alternative(
      "alternative_description"
    ),
    row_comment = row_comment,
    modal = identical(input_link_target, "modal"),
    rows = rows,
    candidate_provenance = candidate_provenance
  )
}
