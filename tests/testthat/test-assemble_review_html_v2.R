# Tests for assemble_review_html_v2()
# -----------------------------------

make_test_review_html_v2 <- function(
    project_id = "example-project",
    table_id = "example-table",
    table_iri = "https://example.com/example-project/example-table",
    assembler = betwixt:::assemble_review_html_v2,
    review_comment = FALSE,
    provenance = NULL
) {
  args <- list(
    title = "Example Review",
    description = "Review the candidate assertions.",
    table_html = "<table></table>",
    css = "body { margin: 0; }",
    js = "console.log('test');",
    reviewer_name = "Example Reviewer",
    reviewer_iri = "https://orcid.org/0000-0001-2345-6789",
    project_id = project_id,
    table_id = table_id,
    table_iri = table_iri,
    sequence = 0L,
    original_filename = "example-review.html",
    original_created_at = "2026-11-22T12:00:00Z",
    filename_stem = "example-review"
  )

  # Accommodate the different internal assembler contracts.
  if (identical(assembler, betwixt:::assemble_review_html)) {
    args$review_comment_html <- ""
    args$provenance_footer <- ""
  } else {
    args$review_comment <- review_comment
    args["provenance"] <- list(provenance)
  }

  do.call(assembler, args)
}


# Compare HTML independently of formatting indentation.
normalise_review_document <- function(html) {
  document <- xml2::read_html(html, encoding = "UTF-8")
  nodes <- xml2::xml_find_all(document, "//*")

  lapply(nodes, function(node) {
    tag <- xml2::xml_name(node)
    attrs <- xml2::xml_attrs(node)

    if (length(attrs)) {
      attrs <- attrs[order(names(attrs))]
    }

    text <- xml2::xml_text(
      xml2::xml_find_all(node, "./text()")
    )

    text <- paste(text, collapse = " ")

    if (tag %in% c("script", "style")) {
      text <- trimws(text)
    } else if (!tag %in% c("textarea", "pre")) {
      text <- trimws(gsub("\\s+", " ", text, perl = TRUE))
    }

    list(
      tag = tag,
      attributes = attrs,
      text = text
    )
  })
}


# -------------------------------------------------------------------------
# Document equivalence
# -------------------------------------------------------------------------

test_that("Mustache assembler reproduces the original assembler", {
  original <- make_test_review_html_v2(
    assembler = betwixt:::assemble_review_html
  )

  revised <- make_test_review_html_v2()

  expect_identical(
    normalise_review_document(revised),
    normalise_review_document(original)
  )
})


test_that("Mustache assembler preserves HTML escaping", {
  original <- make_test_review_html_v2(
    project_id = "project&test",
    table_id = 'table"test',
    assembler = betwixt:::assemble_review_html
  )

  revised <- make_test_review_html_v2(
    project_id = "project&test",
    table_id = 'table"test'
  )

  expect_identical(
    normalise_review_document(revised),
    normalise_review_document(original)
  )

  expect_match(revised, "project&amp;test", fixed = TRUE)
  expect_match(revised, "table&quot;test", fixed = TRUE)
})


# -------------------------------------------------------------------------
# Optional review comment
# -------------------------------------------------------------------------

test_that("review comment is omitted by default", {
  document <- xml2::read_html(
    make_test_review_html_v2()
  )

  expect_length(
    xml2::xml_find_all(document, '//*[@id="review-comment"]'),
    0L
  )
})


test_that("review comment is rendered when requested", {
  document <- xml2::read_html(
    make_test_review_html_v2(review_comment = TRUE)
  )

  comment <- xml2::xml_find_all(
    document,
    '//textarea[@id="review-comment"]'
  )

  expect_length(comment, 1L)

  expect_identical(
    xml2::xml_attr(comment, "placeholder"),
    "Optional comment on review"
  )

  expect_identical(xml2::xml_text(comment), "")
})


# -------------------------------------------------------------------------
# Candidate provenance
# -------------------------------------------------------------------------

test_that("candidate provenance can be omitted", {
  document <- xml2::read_html(
    make_test_review_html_v2()
  )

  expect_length(
    xml2::xml_find_all(
      document,
      '//div[@class="candidate-provenance"]'
    ),
    0L
  )
})


test_that("structured provenance is rendered in the footer", {
  html <- make_test_review_html_v2(
    provenance = list(
      data_manager = "Research & review",
      table_id = "example-table",
      software_agent = "Betwixt",
      software_version = "0.0.9002"
    )
  )

  document <- xml2::read_html(html, encoding = "UTF-8")

  footer <- xml2::xml_find_all(
    document,
    '//div[@class="candidate-provenance"]'
  )

  expect_length(footer, 1L)

  expect_match(
    xml2::xml_text(footer),
    "Data manager: Research & review",
    fixed = TRUE
  )

  expect_match(
    xml2::xml_text(footer),
    "Table: example-table",
    fixed = TRUE
  )

  expect_match(
    xml2::xml_text(footer),
    "Betwixt 0.0.9002",
    fixed = TRUE
  )

  expect_match(
    html,
    "Research &amp; review",
    fixed = TRUE
  )
})


# -------------------------------------------------------------------------
# Embedded resources
# -------------------------------------------------------------------------

test_that("assembler preserves embedded CSS and JavaScript", {
  document <- xml2::read_html(
    make_test_review_html_v2()
  )

  css <- xml2::xml_find_all(document, "//style")
  js <- xml2::xml_find_all(document, "//script")

  expect_length(css, 1L)
  expect_length(js, 1L)

  expect_identical(
    trimws(xml2::xml_text(css)),
    "body { margin: 0; }"
  )

  expect_identical(
    trimws(xml2::xml_text(js)),
    "console.log('test');"
  )
})
