test_that("render_manifest accepts structured context", {
  template <- tempfile(fileext = ".mustache")

  writeLines(
    "<h1>{{title}}</h1>{{{content}}}",
    template
  )

  result <- render_manifest(
    title = "Research & review",
    template = template,
    context = list(content = "<p>Example</p>")
  )

  expect_type(result, "character")
  expect_length(result, 1L)

  expect_match(
    result, "<h1>Research &amp; review</h1>",
    fixed = TRUE
  )

  expect_match(result, "<p>Example</p>", fixed = TRUE)
})

test_that("render_manifest supports partials", {
  template <- tempfile(fileext = ".mustache")

  writeLines("{{>example}}", template)

  result <- render_manifest(
    template = template,
    partials = list(example = "<p>{{title}}</p>"),
    title = "Example"
  )

  expect_match(result, "<p>Example</p>", fixed = TRUE)
})

test_that("render_manifest embeds external resources", {
  template <- tempfile(fileext = ".mustache")
  css <- tempfile(fileext = ".css")
  js <- tempfile(fileext = ".js")

  writeLines(
    c(
      "<style>{{#css}}{{{content}}}{{/css}}</style>",
      "<script>{{#js}}{{{content}}}{{/js}}</script>"
    ),
    template
  )

  writeLines("body { margin: 0; }", css)
  writeLines("console.log('example');", js)

  result <- render_manifest(
    template = template,
    css = css,
    js = js
  )

  expect_match(result, "body { margin: 0; }", fixed = TRUE)
  expect_match(result, "console.log('example');", fixed = TRUE)
})

test_that("render_manifest rejects a missing template", {
  expect_error(
    render_manifest(template = tempfile(fileext = ".mustache")),
    "Template file does not exist.",
    fixed = TRUE
  )
})
