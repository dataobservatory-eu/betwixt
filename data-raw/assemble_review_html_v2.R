library(betwixt)

candidate <- tibble::tibble(
  row_id = 1:2,
  subject = c("Farmhouse", "Barn"),
  label = c("Farmhouse", "Barn"),
  instance_of = c("farmhouse", "barn"),
  instance_of_range = c(
    "farmhouse | residential building",
    "barn | agricultural building"
  ),
  instance_of_definition =
    "https://www.wikidata.org/wiki/Property:P31"
)

validate_candidate_dataset(candidate)

context <- betwixt:::prepare_review_context(candidate)

str(context)

context$rows[[1]]


table_html <- betwixt:::review_context_html(context)

cat(table_html)


css <- paste(
  readLines(system.file(
    "templates", "css", "betwixt-review.css",
    package = "betwixt"
  )),
  collapse = "\n"
)

js <- paste(
  readLines(system.file(
    "templates", "js", "betwixt-review.js",
    package = "betwixt"
  )),
  collapse = "\n"
)


html <- betwixt:::assemble_review_html(
  title = "Minimal review",
  description = "Review the proposed assertions.",
  table_html = table_html,
  css = css,
  js = js,
  reviewer_name = "",
  reviewer_iri = "",
  project_id = "experiment",
  table_id = "minimal",
  table_iri = "urn:experiment:minimal",
  sequence = 0L,
  original_filename = "minimal.html",
  original_created_at = format(
    Sys.time(),
    "%Y-%m-%dT%H:%M:%SZ",
    tz = "UTC"
  ),
  filename_stem = "minimal",
  review_comment_html = "",
  provenance_footer = ""
)

writeLines(html, "minimal.html")
browseURL("minimal.html")


template <- sub(
  table_html, "{{{table_html}}}",
  html, fixed = TRUE
)

template <- sub(
  "(?s)<style>.*?</style>",
  "<style>\n{{#css}}{{{content}}}{{/css}}\n</style>",
  template, perl = TRUE
)

template <- sub(
  "(?s)<script>.*?</script>",
  "<script>\n{{#js}}{{{content}}}{{/js}}\n</script>",
  template, perl = TRUE
)

writeLines(template, "data-raw/minimal.mustache")


html_manifest <- manifest::render_manifest(
  template = "data-raw/minimal.mustache",
  context = list(table_html = table_html),
  css = system.file(
    "templates/css/betwixt-review.css",
    package = "betwixt"
  ),
  js = system.file(
    "templates/js/betwixt-review.js",
    package = "betwixt"
  )
)

writeLines(html_manifest, "minimal-manifest.html")
browseURL("minimal-manifest.html")


template <- betwixt:::assemble_review_html(
  title = "{{title}}",
  description = "{{description}}",
  table_html = "{{{table_html}}}",
  css = "{{#css}}{{{content}}}{{/css}}",
  js = "{{#js}}{{{content}}}{{/js}}",
  reviewer_name = "{{reviewer_name}}",
  reviewer_iri = "{{reviewer_iri}}",
  project_id = "{{project_id}}",
  table_id = "{{table_id}}",
  table_iri = "{{table_iri}}",
  sequence = "{{sequence}}",
  original_filename = "{{original_filename}}",
  original_created_at = "{{original_created_at}}",
  filename_stem = "{{filename_stem}}",
  review_comment_html = "{{{review_comment_html}}}",
  provenance_footer = "{{{provenance_footer}}}"
)

writeLines(template, "data-raw/betwixt-review.mustache")


review_context <- list(
  table_html = table_html,
  reviewer_name = "Jane Doe",
  reviewer_iri = "",
  project_id = "experiment",
  table_id = "minimal",
  table_iri = "urn:experiment:minimal",
  sequence = 0L,
  original_filename = "minimal-v2.html",
  original_created_at = format(
    Sys.time(),
    "%Y-%m-%dT%H:%M:%SZ",
    tz = "UTC"
  ),
  filename_stem = "minimal-v2",
  review_comment_html = "",
  provenance_footer = ""
)

html_manifest <- manifest::render_manifest(
  title = "Minimal review",
  description = "Review the proposed assertions.",
  template = "data-raw/betwixt-review.mustache",
  context = review_context,
  css = system.file(
    "templates/css/betwixt-review.css",
    package = "betwixt"
  ),
  js = system.file(
    "templates/js/betwixt-review.js",
    package = "betwixt"
  )
)

writeLines(html_manifest, "minimal-v2.html")
browseURL("minimal-v2.html")


review <- read_review("minimal-v2_1-draft.html")

review$candidate
review$reviewed
review$metadata
review$provenance


stopifnot(
  identical(
    review$candidate$instance_of,
    c("farmhouse", "barn")
  ),
  identical(
    review$reviewed$instance_of,
    c("residential building", "barn")
  ),
  all(review$reviewed$finalised)
)

## ------ experiment 2 -----------------------

data <- candidate[1, c(
  "row_id", "subject", "label", "instance_of"
)]

profiles <- list(
  label = list(
    editor = "http://www.w3.org/ns/shacl-ui/TextFieldEditor"
  ),
  instance_of = list(
    editor = "http://www.w3.org/ns/shacl-ui/EnumSelectEditor",
    permitted_values = c(
      "farmhouse", "residential building"
    ),
    seeAlso = "https://www.wikidata.org/wiki/Property:P31"
  )
)

manifest_table <- manifest::prepare_table(
  data = data,
  profiles = profiles
)

str(manifest_table)


html <- manifest::render_manifest(
  title = "Experimental review table",
  tables = list(manifest_table)
)

writeLines(html, "experimental-table.html")
browseURL("experimental-table.html")


wide_rows <- lapply(context$rows, function(row) {
  row$assertions <- lapply(row$assertions, function(a) {
    list(html = betwixt:::assertion_html(a))
  })

  if (is.na(row$description)) {
    row$description <- ""
  }

  row
})

wide_table <- list(
  columns = lapply(
    context$candidate_columns,
    function(x) list(name = x)
  ),
  rows = wide_rows,
  candidate_provenance_html = sub(
    "(?s)^.*?</table>", "",
    table_html,
    perl = TRUE
  )
)


html <- manifest::render_manifest(
  title = "Wide review experiment",
  description = "Review the proposed assertions.",
  template = "data-raw/betwixt-wide.mustache",
  partials = list(
    wide_table = readLines("data-raw/review-wide.mustache")
  ),
  context = modifyList(review_context, wide_table),
  css = system.file(
    "templates/css/betwixt-review.css",
    package = "betwixt"
  ),
  js = system.file(
    "templates/js/betwixt-review.js",
    package = "betwixt"
  )
)

writeLines(html, "wide-experiment.html")
browseURL("wide-experiment.html")

wide_table$rows <- lapply(context$rows, function(row) {
  row$assertions <- lapply(row$assertions, function(a) {
    a$options <- lapply(a$range, function(option) {
      list(
        value = option,
        label = option,
        selected = identical(option, a$value)
      )
    })

    a$has_definition <- !is.na(a$definition) &&
      nzchar(a$definition)

    a
  })

  if (is.na(row$description)) {
    row$description <- ""
  }

  row
})
