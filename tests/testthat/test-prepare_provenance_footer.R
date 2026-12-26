test_that("provenance footer omits missing values", {
  result <- prepare_provenance_footer(list(
    data_manager = "Example reviewer",
    data_manager_iri = "",
    project_id = NA_character_,
    table_id = "example-table",
    table_iri = "",
    generated_at = NA_character_,
    software_agent = "Betwixt",
    software_version = "0.0.9002"
  ))

  expect_length(result, 3L)

  expect_identical(
    result[[1]]$label,
    "Data manager: "
  )

  expect_identical(
    result[[2]]$value,
    "example-table"
  )

  expect_identical(
    result[[3]]$value,
    "Betwixt 0.0.9002"
  )

  expect_false(result[[1]]$separator)
  expect_true(result[[2]]$separator)
  expect_true(result[[3]]$separator)
})


test_that("provenance footer retains software identity", {
  result <- prepare_provenance_footer(list(
    software_agent = "Betwixt",
    software_version = "0.0.9002"
  ))

  expect_length(result, 1L)

  expect_identical(
    result[[1]]$value,
    "Betwixt 0.0.9002"
  )

  expect_false(result[[1]]$separator)
})
