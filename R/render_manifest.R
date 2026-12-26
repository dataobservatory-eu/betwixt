#' Render an HTML manifestation
#'
#' Render a Mustache template using structured information and optional
#' embedded CSS and JavaScript resources.
#'
#' @param title Character string providing the document title.
#' @param description Character string providing the document description.
#' @param tables A list of contexts created with `prepare_table()`.
#' @param template Path to an existing Mustache template file.
#' @param partials A named list of Mustache partial template contents.
#' @param context A named list of additional template variables,
#'   overriding corresponding default context values.
#' @param css Character vector of CSS file paths.
#' @param js Character vector of JavaScript file paths.
#'
#' @return A character string containing the rendered HTML.
#'
#' @details
#' CSS and JavaScript files are read as UTF-8 and supplied to the
#' template through the reserved `css` and `js` context variables.
#' Their inclusion depends on the template.
#' The function does not validate HTML, execute JavaScript or write files.
#'
#' @keywords internal
#' @noRd
render_manifest <- function(
  title = "",
  description = "",
  tables = list(),
  template = system.file(
    "templates/document.mustache",
    package = "manifest",
    mustWork = TRUE
  ),
  partials = list(
    table = readLines(system.file(
      "templates/partials/table.mustache",
      package = "manifest",
      mustWork = TRUE
    ))
  ),
  context = list(),
  css = character(),
  js = character()
) {
  if (!file.exists(template)) {
    stop("Template file does not exist.", call. = FALSE)
  }

  # Prepare the document context.
  data <- modifyList(
    list(
      title = title,
      description = description,
      tables = tables
    ),
    context
  )

  # Read embedded resources.
  data$css <- lapply(css, function(file) {
    list(content = paste(readLines(file, encoding = "UTF-8"),
      collapse = "\n"
    ))
  })

  data$js <- lapply(js, function(file) {
    list(content = paste(readLines(file, encoding = "UTF-8"),
      collapse = "\n"
    ))
  })

  # Render the document.
  whisker::whisker.render(
    template = readLines(template, encoding = "UTF-8"),
    data = data,
    partials = partials
  )
}
