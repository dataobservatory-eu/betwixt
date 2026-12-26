#' Prepare provenance for document manifestation
#' @keywords internal
#' @noRd
prepare_provenance_footer <- function(provenance) {
  labels <- c(
    data_manager = "Data manager: ",
    data_manager_iri = "IRI: ",
    project_id = "Project: ",
    table_id = "Table: ",
    table_iri = "Table IRI: ",
    generated_at = "Generated: "
  )

  items <- lapply(names(labels), function(field) {
    value <- provenance[[field]]

    if (is.null(value) || is.na(value) || !nzchar(value)) {
      return(NULL)
    }

    list(
      label = labels[[field]],
      value = as.character(value)
    )
  })

  items <- Filter(Negate(is.null), items)

  items <- c(items, list(list(
    label = "",
    value = paste(
      provenance$software_agent,
      provenance$software_version
    )
  )))

  lapply(seq_along(items), function(i) {
    items[[i]]$separator <- i > 1L
    items[[i]]
  })
}
