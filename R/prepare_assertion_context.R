#' Prepare a semantic assertion for manifestation
#' @keywords internal
#' @noRd
prepare_assertion_context <- function(assertion) {
  has_range <- length(assertion$range) > 0L

  has_definition <- !is.na(assertion$definition) &&
    nzchar(assertion$definition)

  is_url <- grepl(
    "^https?://",
    as.character(assertion$value),
    ignore.case = TRUE
  )

  is_link <- !has_range &&
    (has_definition ||
      (is_url && assertion$name != "subject"))

  options <- lapply(assertion$range, function(option) {
    list(
      value = switch(option,
        "Other\u2026" = "__other__",
        "Other..." = "__other__",
        "<other>" = "__other__",
        "<unknown>" = "__unknown__",
        "<no-value>" = "__no_value__",
        option
      ),
      label = switch(option,
        "Other\u2026" = "Other [curator entered]",
        "Other..." = "Other [curator entered]",
        "<other>" = "Other [curator entered]",
        "<unknown>" = "Value unknown",
        "<no-value>" = "No value possible",
        option
      ),
      selected = identical(option, assertion$value)
    )
  })

  list(
    name = assertion$name,
    value = paste0(assertion$value),
    definition = assertion$definition,
    has_range = has_range,
    has_definition = has_definition,
    is_link = is_link,
    is_unresolved = !has_range && !is_link,
    entity_url = if (has_definition) {
      assertion$definition
    } else {
      assertion$value
    },
    options = options
  )
}
