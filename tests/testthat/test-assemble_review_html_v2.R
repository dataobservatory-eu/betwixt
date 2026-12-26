# Tests for assemble_review_html()
# --------------------------------

make_test_review_html <- function(
  project_id = "example-project",
  table_id = "example-table",
  table_iri = "https://example.com/example-project/example-table",
  assembler = betwixt:::assemble_review_html
) {
  assembler(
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
    review_comment_html = "",
    provenance_footer = "<div>Candidate provenance</div>"
  )
}

test_that("Mustache assembler reproduces the original assembler", {
  original <- make_test_review_html()

  revised <- make_test_review_html(
    assembler = betwixt:::assemble_review_html_v2
  )

  expect_identical(
    trimws(revised),
    trimws(original)
  )
})

test_that("Mustache assembler preserves HTML escaping", {
  original <- make_test_review_html(
    project_id = "project&test",
    table_id = 'table"test'
  )

  revised <- make_test_review_html(
    project_id = "project&test",
    table_id = 'table"test',
    assembler = betwixt:::assemble_review_html_v2
  )

  expect_identical(
    trimws(revised),
    trimws(original)
  )
})
