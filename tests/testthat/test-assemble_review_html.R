make_test_review_html <- function(
    project_id = "example-project",
    table_id = "example-table",
    table_iri = "https://example.com/example-project/example-table",
    review_comment = FALSE,
    provenance = NULL
) {
  assemble_review_html(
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
    filename_stem = "example-review",
    review_comment = review_comment,
    provenance = provenance
  )
}


test_that("assembler produces a standalone review document", {
  html <- make_test_review_html()

  expect_type(html, "character")
  expect_length(html, 1L)

  expect_match(html, "<!doctype html>", fixed = TRUE)
  expect_match(html, '<html lang="en">', fixed = TRUE)
  expect_match(html, "<title>Example Review</title>", fixed = TRUE)
  expect_match(html, "<table></table>", fixed = TRUE)
  expect_match(html, "</html>", fixed = TRUE)
})

test_that("Mustache assembler preserves HTML escaping", {
  html <- make_test_review_html(
    project_id = "project&test",
    table_id = 'table"test'
  )

  expect_match(html, "project&amp;test", fixed = TRUE)
  expect_match(html, "table&quot;test", fixed = TRUE)
})


# -------------------------------------------------------------------------
# Optional review comment
# -------------------------------------------------------------------------

test_that("review comment is omitted by default", {
  document <- xml2::read_html(
    make_test_review_html()
  )

  expect_length(
    xml2::xml_find_all(document, '//*[@id="review-comment"]'),
    0L
  )
})


test_that("review comment is rendered when requested", {
  document <- xml2::read_html(
    make_test_review_html(review_comment = TRUE)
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
    make_test_review_html()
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
  html <- make_test_review_html(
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
    make_test_review_html()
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
