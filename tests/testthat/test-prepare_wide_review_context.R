test_that("wide context prepares presentation headings", {
  result <- prepare_wide_review_context(
    prepare_review_context(delini),
    cols = c(instance_of = "Type"),
    subheadings = c(instance_of = "Classification")
  )

  i <- match(
    "instance_of",
    prepare_review_context(delini)$candidate_columns
  )

  header <- result$assertion_headers[[i]]

  expect_identical(header$heading, "Type")
  expect_identical(header$subheading, "Classification")
  expect_true(header$has_subheading)
})


test_that("wide context prepares multiple evidence resources", {
  x <- create_candidate_dataset(
    subject = "Example",
    input_url = "https://example.org/a | https://example.org/b",
    input_media_url = "https://example.org/image.jpg",
    input_description = "Evidence"
  )

  result <- prepare_wide_review_context(
    prepare_review_context(x),
    input_link_target = "modal"
  )

  row <- result$rows[[1]]

  expect_true(result$modal)
  expect_length(row$input_media, 1L)
  expect_length(row$input_links, 2L)
  expect_identical(row$input_description, "Evidence")
  expect_identical(
    row$input_links[[2]]$url,
    "https://example.org/b"
  )
})

test_that("wide context handles optional descriptive fields", {
  x <- create_candidate_dataset(
    subject = c("Object A", "Object B"),
    alternative_label = c("Alternative A", NA_character_)
  )

  result <- prepare_wide_review_context(
    prepare_review_context(x),
    row_comment = TRUE
  )

  expect_true(result$has_alternative_label)
  expect_false(result$has_alternative_description)
  expect_true(result$row_comment)

  expect_identical(
    result$rows[[1]]$alternative_label,
    "Alternative A"
  )
  expect_identical(
    result$rows[[2]]$alternative_label,
    ""
  )
})

test_that("wide context preserves display-only context", {
  x <- create_candidate_dataset(
    subject = "Example"
  )

  x$context_year <- 1896L

  result <- prepare_wide_review_context(
    prepare_review_context(x),
    cols = c(context_year = "Year")
  )

  expect_identical(
    result$context_headers[[1]]$heading,
    "Year"
  )

  expect_identical(
    result$rows[[1]]$context[[1]]$name,
    "context_year"
  )

  expect_identical(
    result$rows[[1]]$context[[1]]$value,
    "1896"
  )
})

test_that("wide context preserves candidate provenance", {
  x <- create_candidate_dataset(
    subject = "Example",
    data_manager_name = "Example reviewer",
    table_id = "example-table"
  )

  result <- prepare_wide_review_context(
    prepare_review_context(x)
  )

  provenance <- result$candidate_provenance

  values <- setNames(
    vapply(provenance, `[[`, character(1), "value"),
    vapply(provenance, `[[`, character(1), "name")
  )

  expect_identical(
    values[["data_manager"]],
    "Example reviewer"
  )

  expect_identical(
    values[["table_id"]],
    "example-table"
  )
})
