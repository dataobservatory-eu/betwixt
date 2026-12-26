#' Prepare a table for manifestation
#'
#' Transform a data frame and optional semantic column profiles into
#' a Mustache-compatible table context.
#'
#' @param data A data frame with scalar cell values.
#' @param caption A character string providing the table caption.
#' @param profiles A named list of column profiles, typically created
#'   with `read_column_profile()`. Names correspond to columns in
#'   `data`. Unprofiled columns retain their names and are read-only.
#'
#' @return A named list containing:
#' \describe{
#'   \item{caption}{Table caption.}
#'   \item{columns}{Column profiles and derived presentation flags.}
#'   \item{has_definitions}{Logical indicating whether any column
#'     has a definition.}
#'   \item{has_see_also}{Logical indicating whether any column
#'     has an external reference.}
#'   \item{rows}{Table rows containing cell contexts with lexical
#'     values, display labels, interaction flags and selectable options.}
#' }
#'
#' @details
#' Cell values are converted to character representations independently
#' of their display labels. Declared datatypes and node kinds are
#' retained in column profiles but are not used for coercion or validation.
#'
#' Supported editors are `shui:EnumSelectEditor` and
#' `shui:TextFieldEditor`. Explicit read-only declarations override
#' editor selection. Candidate values are not validated against
#' permitted ranges.
#'
#' @keywords internal
#' @noRd
prepare_table <- function(data,
                          caption = "",
                          profiles = list()
                          ) {

  # Prepare column profiles ------------------------------------------------

  columns <- lapply(names(data), function(x) {
    profile <- profiles[[x]]

    if (is.null(profile)) {
      profile <- list()
    }

    profile <- utils::modifyList(
      list(
        label = x,
        definition = "",
        seeAlso = "",
        datatype = "",
        node_kind = ""
      ),
      profile
    )

    # Derive presentation and interaction flags.
    profile$has_seeAlso <- nzchar(profile$seeAlso)

    profile$is_select <- !isTRUE(profile$read_only) &&
      identical(
        profile$editor,
        "http://www.w3.org/ns/shacl-ui/EnumSelectEditor"
      )

    profile$is_text <- !isTRUE(profile$read_only) &&
      identical(
        profile$editor,
        "http://www.w3.org/ns/shacl-ui/TextFieldEditor"
      )

    profile
  })

  # Prepare table rows and cells -------------------------------------------

  rows <- lapply(seq_len(nrow(data)), function(i) {
    cells <- lapply(seq_along(data), function(j) {
      column <- columns[[j]]

      # Retrieve the candidate value and its preferred label.
      value <- as.character(data[[j]][i])
      label <- unname(column$value_labels[value])

      if (!length(label) || is.na(label)) {
        label <- value
      }

      # Combine the permitted values and special responses.
      permitted_options <- c(
        column$permitted_values,
        column$permitted_responses
      )

      # Prepare the selectable options.
      options <- lapply(permitted_options, function(id) {
        option_label <- unname(column$value_labels[id])

        if (!length(option_label) || is.na(option_label)) {
          option_label <- id
        }

        list(
          value = id,
          label = option_label,
          selected = identical(id, value)
        )
      })

      # Assemble the cell.
      list(
        value = value,
        label = label,
        has_link = !is.na(value) && grepl("^https?://", value),
        is_select = column$is_select,
        is_text = column$is_text,
        is_read_only = !column$is_select && !column$is_text,
        options = options
      )
    })

    list(cells = cells)
  })

  # Determine which optional header rows are required ----------------------

  has_definitions <- any(vapply(
    columns, function(x) nzchar(x$definition), logical(1)
  ))

  has_see_also <- any(vapply(
    columns, function(x) nzchar(x$seeAlso), logical(1)
  ))

  # Assemble the table context ---------------------------------------------

  list(
    caption = caption,
    columns = columns,
    has_definitions = has_definitions,
    has_see_also = has_see_also,
    rows = rows
  )
}
