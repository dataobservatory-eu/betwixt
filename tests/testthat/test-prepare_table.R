test_that("prepare_table prepares unprofiled columns", {
  result <- prepare_table(
    data.frame(title = "Violin", year = 1896L)
  )

  expect_type(result, "list")
  expect_length(result$columns, 2L)
  expect_length(result$rows, 1L)

  expect_true(result$rows[[1]]$cells[[1]]$is_read_only)
  expect_identical(result$rows[[1]]$cells[[2]]$value, "1896")
})

test_that("prepare_table accepts empty data frames", {
  result <- prepare_table(data.frame())

  expect_length(result$columns, 0L)
  expect_length(result$rows, 0L)
})

test_that("prepare_table applies column profiles", {
  result <- prepare_table(
    data.frame(title = "Violin"),
    profiles = list(
      title = list(
        label = "Object title",
        definition = "The preferred title of an object."
      )
    )
  )

  expect_identical(result$columns[[1]]$label, "Object title")
  expect_true(result$has_definitions)
})

test_that("prepare_table prepares enumeration editors", {
  result <- prepare_table(
    data.frame(type = "violin"),
    profiles = list(
      type = list(
        editor = "http://www.w3.org/ns/shacl-ui/EnumSelectEditor",
        permitted_values = c("violin", "viola"),
        value_labels = c(
          violin = "Violin",
          viola = "Viola"
        )
      )
    )
  )

  cell <- result$rows[[1]]$cells[[1]]

  expect_true(cell$is_select)
  expect_false(cell$is_read_only)
  expect_identical(cell$label, "Violin")
  expect_length(cell$options, 2L)
  expect_true(cell$options[[1]]$selected)
  expect_false(cell$options[[2]]$selected)
})

test_that("read-only profiles override editors", {
  result <- prepare_table(
    data.frame(title = "Violin"),
    profiles = list(
      title = list(
        editor = "http://www.w3.org/ns/shacl-ui/TextFieldEditor",
        read_only = TRUE
      )
    )
  )

  expect_true(result$rows[[1]]$cells[[1]]$is_read_only)
  expect_false(result$rows[[1]]$cells[[1]]$is_text)
})
